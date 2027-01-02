#!/usr/bin/env python3
# Copyright 2027 Paul Maddern (paul@arcadegeek.co.uk)
import sys
import os
import argparse
import textwrap
from collections import OrderedDict

try:
    from skoolkit.snapshot import get_snapshot
    from skoolkit import tap2sna
except ImportError:
    SKOOLKIT_HOME = os.environ.get('SKOOLKIT_HOME')
    if not SKOOLKIT_HOME:
        sys.stderr.write('SKOOLKIT_HOME is not set; aborting\n')
        sys.exit(1)
    if not os.path.isdir(SKOOLKIT_HOME):
        sys.stderr.write('SKOOLKIT_HOME={}; directory not found\n'.format(SKOOLKIT_HOME))
        sys.exit(1)
    sys.path.insert(0, SKOOLKIT_HOME)
    from skoolkit.snapshot import get_snapshot
    from skoolkit import tap2sna

WEF_HOME = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BUILD_DIR = '{}/sources'.format(WEF_HOME)
WEF_Z80 = '{}/WayOfTheExplodingFistThe.z80'.format(WEF_HOME)

BACKGROUNDS = 0x602B
BACKGROUNDS_END = 0x8000
ANIMATIONS = 0x9368
ANIMATIONS_END = 0x95D4
ATTACK_TABLES = 0xA90D
ATTACK_REACHES = 0xBA00
ATTACK_REACHES_END = 0xBF13
FRAME_TABLE = 0xC440
FRAMES_BASE = 0x44CC

MOVES = 0x19
FRAMES = 0x3B

# The animation names, starting from animation $01. The first $18 are also the
# moves.
ANIMATION_NAMES = (
    'stand',
    'walk forwards',
    'walk backwards',
    'crouch',
    'jump',
    'punch',
    'low punch',
    'somersault backwards',
    'somersault forwards',
    'low sweep',
    'low kick',
    'kick',
    'high kick',
    'flying kick',
    'kick behind',
    'low sweep behind',
    'turning kick',
    'turn',
    'low block',
    'high block',
    'end of a turning kick',
    'fall backwards',
    'bow',
    'short punch',
    'win or draw',
    'fall forwards',
    'double over',
    'stand facing the front'
)

# How the fighter frames are stored, for the description of the graphics.
FRAME_FORMAT = (
    '. #TABLE(default,centre,centre)',
    '. { =h Byte | =h Meaning }',
    '. { #N$01 | How many pieces the frame is made from }',
    '. { #N$02 | Width, in units of two pixels }',
    '. { #N$03 | Height in pixels }',
    '. TABLE#',
    '. There are up to three pieces. Each one starts with five bytes;',
    '. #TABLE(default,centre,centre)',
    '. { =h Byte | =h Meaning }',
    '. { #N$01 | Horizontal offset, which is always #N$00 }',
    '. { #N$02 | Vertical offset, or #N$FF to stay on the ground during a jump }',
    '. { #N$03-#N$04 | Length of the rest of the piece }',
    '. { #N$05 | Width in bytes }',
    '. TABLE#',
    '. Next are the scanlines. Each one is a control byte followed by its pixels, and',
    '. a control byte of #N$00 ends the piece;',
    '. #TABLE(default,centre,centre)',
    '. { =h Control Bits | =h Meaning }',
    '. { 0-2 | How many bytes of pixels follow }',
    '. { 3-5 | How many bytes to leave empty on the left, if bit 6 is set }',
    ". { 6 | Set if there's an empty space on the left }",
    '. { 7 | Always set }',
    '. TABLE#',
    ". The eight bytes after each frame aren't used."
)


def label(name):
    return name.title().replace(' ', '_')


def wrap(text):
    # Continuation lines start with a dot and a space.
    return textwrap.wrap(text, 80, subsequent_indent='. ',
                         break_long_words=False, break_on_hyphens=False)


class ExplodingFist:
    def __init__(self, snapshot):
        self.snapshot = snapshot

    def word(self, addr):
        return self.snapshot[addr] + self.snapshot[addr + 1] * 0x100

    def packed_end(self, addr):
        # Packed data ends with two zeroes. This returns their address.
        while self.snapshot[addr] or self.snapshot[addr + 1]:
            addr += 2 if self.snapshot[addr] & 0x80 else 1
        return addr

    def get_packed(self, addr, title, label, usage, comment=''):
        end = self.packed_end(addr)
        return end + 2, [
            f'b ${addr:04X} {title}',
            f'@ ${addr:04X} label={label}',
            f'D ${addr:04X} See #R${usage:04X} for usage.',
            f'  ${addr:04X},${end - addr:02X}{comment}',
            f'  ${end:04X},$02 Terminator.'
        ]

    def get_backgrounds(self):
        # Each block is stored as (end address, lines), by its start address.
        blocks = {}
        for number in range(1, 4):
            addr = BACKGROUNDS + (number - 1) * 0x12
            name = f'Background {number}'
            label = f'Background_{number}'
            blocks[addr] = (addr + 0x12, [
                f'w ${addr:04X} {name} Address References',
                f'@ ${addr:04X} label={label}_Addresses',
                f'D ${addr:04X} The data blocks containing UDG, positioning '
                'and attribute data.',
                f'N ${addr:04X} #BACKGROUND${number:02X},$01(background_{number})',
                *(f'  ${addr + block * 4:04X},$04 Block #N${block + 1:02X}.'
                  for block in range(4)),
                f'@ ${addr + 0x10:04X} label={label}_Attribute_Data',
                f'  ${addr + 0x10:04X},$02 Attribute data.'
            ])
            attributes = self.word(addr + 0x10)
            blocks[attributes] = self.get_packed(
                attributes, f'{name} Attribute Data', f'{label}_Attributes',
                0x6010)
            for block in range(1, 5):
                tiles = self.word(addr + block * 4 - 4)
                positions = self.word(addr + block * 4 - 2)
                blocks[positions] = self.get_packed(
                    positions, f'{name} Positioning Data Block {block}',
                    f'{label}_Positioning_Block_{block}', 0x5F80,
                    f' #CALL(position_data(#PC, ${tiles:04X}, '
                    f'position_{number}_{block}, $01))')
                count = max(self.unpack(positions)) + 1
                blocks[tiles] = (tiles + count * 8, [
                    f'b ${tiles:04X} Graphics: {name} Tiles Block {block}',
                    f'@ ${tiles:04X} label=Graphics_{label}_Tiles_Block_'
                    f'{block}',
                    f'D ${tiles:04X} The tiles which are arranged by '
                    f'#R${positions:04X}.',
                    f'  ${tiles:04X},$08 #UDG(#PC,attr=$38)',
                    f'L ${tiles:04X},$08,${count:02X}'
                ])
        lines = []
        addr = BACKGROUNDS
        while addr < BACKGROUNDS_END:
            if addr in blocks:
                addr, block = blocks[addr]
            else:
                # Nothing uses the bytes before the next block.
                end = min([a for a in blocks if a > addr] + [BACKGROUNDS_END])
                block = [f'u ${addr:04X}', f'  ${addr:04X},${end - addr:02X}']
                addr = end
            lines += block + ['']
        return lines[:-1]

    def unpack(self, addr):
        data = []
        end = self.packed_end(addr)
        while addr < end:
            value = self.snapshot[addr]
            addr += 1
            if value & 0x80:
                data += [value & 0x7F] * self.snapshot[addr]
                addr += 1
            else:
                data.append(value)
        return data

    def get_animations(self):
        count = len(ANIMATION_NAMES)
        first = self.word(ANIMATIONS + 2)
        lines = [
            f'b ${ANIMATIONS:04X} Animation Data',
            f'@ ${ANIMATIONS:04X} label=Animation_Data',
            f'D ${ANIMATIONS:04X} The animation for each move, used by '
            '#R$95D4.',
            *wrap(f'N ${ANIMATIONS:04X} Pointers to each animation. Entry '
                  "#N$00 isn't used, and the last one marks the end of "
                  f'animation #N${count:02X}.'),
            f'W ${ANIMATIONS:04X},$02',
            f'W ${ANIMATIONS + 2:04X},${count * 2:02X},$02 Animation '
            f'#N((#PC-${ANIMATIONS:04X})/$02):',
            '. #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).',
            f'W ${ANIMATIONS + 2 + count * 2:04X},$02 End of the last '
            'animation.',
            f'N ${first:04X} Each step of an animation is four bytes.',
            '. #TABLE(default,centre,centre)',
            '. { =h Byte | =h Meaning }',
            '. { #N$01 | How long to show the step for }',
            '. { #N$02 | Frame }',
            '. { #N$03 | Vertical movement }',
            '. { #N$04 | Horizontal movement }',
            '. TABLE#'
        ]
        for number, name in enumerate(ANIMATION_NAMES, 1):
            addr = self.word(ANIMATIONS + number * 2)
            end = self.word(ANIMATIONS + number * 2 + 2)
            lines.append(f'@ ${addr:04X} label=Animation_{label(name)}')
            lines.append(f'  ${addr:04X},${end - addr:02X},$04 Animation '
                         f'#N${number:02X}: {name}.')
        return lines

    def attacks(self):
        return [move for move in range(MOVES)
                if self.snapshot[ATTACK_TABLES + move]]

    def get_pointers(self, addr, reaches):
        # The pointers for moves which aren't attacks are zero.
        lines = []
        move = 0
        attacks = self.attacks()
        while move < MOVES:
            start = addr + move * 2
            if move not in attacks:
                end = min([m for m in attacks if m > move] + [MOVES])
                lines.append(f'W ${start:04X},${(end - move) * 2:02X},$02')
                move = end
                continue
            table = reaches + attacks.index(move) * FRAMES
            pointer = self.word(start)
            if pointer == table:
                lines.append(f'W ${start:04X},$02 Move #N${move:02X}: '
                             f'#R${pointer:04X}.')
            else:
                nearest = reaches + (pointer - reaches) // FRAMES * FRAMES
                lines += wrap(
                    f'N ${start:04X} This is a mistake. The other '
                    f'tables are #N${FRAMES:02X} bytes apart, so this should '
                    f'be #R${table:04X}. As it stands, move #N${move:02X} uses '
                    'the wrong reaches when both fighters are facing the same '
                    f'way, and #R${table:04X} is never used. See '
                    '#BUG(the_kick_behind,The Kick Behind).')
                lines += [
                    f'W ${start:04X},$02 Move #N${move:02X}: '
                    f'#R${nearest:04X}(#N${pointer:04X}).',
                    f'N ${start + 2:04X} The rest of the pointers are as '
                    'expected.'
                ]
            move += 1
        return lines

    def get_attack_tables(self):
        base = ATTACK_TABLES
        hits = base + MOVES * 4
        opposite = base + MOVES * 5
        same = opposite + MOVES * 2
        lines = [
            f'b ${base:04X} Attack Tables',
            f'@ ${base:04X} label=Move_Is_Attack',
            *wrap(f'D ${base:04X} Each table has one entry for each of the '
                  f'moves #N$00 to #N${MOVES - 1:02X}. These are the attacks, '
                  'with the frame they land on;'),
            '. #TABLE(default,centre,centre,centre)',
            '. { =h Move | =h Frame | =h Attack }'
        ]
        for move in self.attacks():
            name = ANIMATION_NAMES[move - 1]
            lines.append(f'. {{ #N${move:02X} | '
                         f'#N${self.snapshot[hits + move]:02X} | '
                         f'{name[0].upper()}{name[1:]} }}')
        lines.append('. TABLE#')
        tables = (
            ('', '#N$01 if the move is an attack.'),
            ('Move_Block', 'The move #R$9920 blocks this attack with.'),
            ('Move_Full_Point_Limit', 'How far off the reach can be and still '
             'score a full yin-yang.'),
            ('Move_Half_Point_Limit', 'How far off the reach can be and still '
             'score half a yin-yang.'),
            ('Move_Hit_Frame', 'The frame the attack lands on.')
        )
        for index, (label, text) in enumerate(tables):
            addr = base + index * MOVES
            lines += wrap(f'N ${addr:04X} {text}')
            if label:
                lines.append(f'@ ${addr:04X} label={label}')
            lines.append(f'  ${addr:04X},${MOVES:02X}')
        lines += [
            f'N ${opposite:04X} Reach tables for fighters facing in opposite '
            'directions.',
            f'@ ${opposite:04X} label=Move_Reach_Opposite_Directions',
            *self.get_pointers(opposite, ATTACK_REACHES),
            f'N ${same:04X} Reach tables for fighters facing the same way.',
            f'@ ${same:04X} label=Move_Reach_Same_Direction',
            *self.get_pointers(same, ATTACK_REACHES
                               + len(self.attacks()) * FRAMES)
        ]
        return lines

    def get_attack_reaches(self):
        opposite = ATTACK_TABLES + MOVES * 5
        same = opposite + MOVES * 2
        lines = [
            f'b ${ATTACK_REACHES:04X} Attack Reaches',
            f'@ ${ATTACK_REACHES:04X} label=Attack_Reaches',
            *wrap(f'D ${ATTACK_REACHES:04X} One table for each attack, pointed '
                  f'to by #R${opposite:04X} and #R${same:04X}. Each has the '
                  'distance where the attack lands, for every frame the '
                  "opponent could be in. #N$80 means the opponent can't be hit "
                  'in that frame.')
        ]
        addr = ATTACK_REACHES
        for pointers, direction, text in (
            (opposite, 'Opposite_Directions', 'The fighters are facing in opposite directions, so '
             'this is how far the opponent is in front of the attacker.'),
            (same, 'Same_Direction', 'The fighters are facing the same way, '
             'so this is how far '
             "the attacker is ahead of the opponent. It's negative when the "
             'opponent is in front.')
        ):
            lines += wrap(f'N ${addr:04X} {text}')
            for move in self.attacks():
                text = f'Move #N${move:02X}.'
                if self.word(pointers + move * 2) != addr:
                    text = (f'Move #N(${move:02X}), but nothing points here '
                            f'(see #R${pointers:04X}).')
                if addr != ATTACK_REACHES:
                    name = label(ANIMATION_NAMES[move - 1])
                    lines.append(f'@ ${addr:04X} label=Reach_{direction}_{name}')
                lines.append(f'  ${addr:04X},${FRAMES:02X},$08 {text}')
                addr += FRAMES
        lines.append(f'  ${addr:04X},${ATTACK_REACHES_END - addr:02X}')
        return lines

    def get_scanlines(self, addr):
        lines = []
        while self.snapshot[addr]:
            count = self.snapshot[addr] & 0x07
            lines += [
                f'  ${addr:04X},$01 Pixel bytes = #N(#PEEK(#PC)&$07).'
                '#IF(#PEEK(#PC)&$40)( Indent =',
                '. #N((#PEEK(#PC)/$08)&$07).)'
            ]
            addr += 1
            if count:
                udgs = '(#PC)'
                if count > 1:
                    udgs += f'-(#PC+${count - 1:02X})'
                lines.append(
                    f'  ${addr:04X},${count:02X},${count:02X} '
                    f'#UDGARRAY${count:02X},scale=$04({udgs})'
                    f'{{$00,$00,${count * 0x20:02X},$04}}(s{addr:04X})')
            addr += count
        lines.append(f'  ${addr:04X},$01 Terminator.')
        return addr + 1, lines

    def get_fighter_frames(self):
        frames = [(self.word(FRAME_TABLE + frame * 2) + FRAMES_BASE) & 0xFFFF
                  for frame in range(FRAMES)]
        table_end = FRAME_TABLE + FRAMES * 2
        pieces = [self.snapshot[addr] for addr in frames]
        lines = [
            f'g ${FRAME_TABLE:04X} Frame Table',
            f'@ ${FRAME_TABLE:04X} label=Frame_Table',
            *wrap(f'D ${FRAME_TABLE:04X} Where to find the graphics for each of '
                  f'the #N${FRAMES:02X} fighter frames. Each word is #N$8000 '
                  f'more than the distance from #R${frames[0]:04X} to the '
                  'frame, and #R$BF13 turns it into an address.'),
            f'W ${FRAME_TABLE:04X},$02 #N((#PC-${FRAME_TABLE:04X})/$02): '
            f'#R(#PEEK(#PC+$01)*$100+#PEEK(#PC)+${FRAMES_BASE:04X}).',
            f'L ${FRAME_TABLE:04X},$02,${FRAMES:02X}',
            '',
            f'u ${table_end:04X}',
            f'  ${table_end:04X},${frames[0] - table_end:02X}',
            '',
            f'b ${frames[0]:04X} Graphics: Fighter Frames',
            f'@ ${frames[0]:04X} label=Graphics_FighterFrames',
            *wrap(f'D ${frames[0]:04X} The graphics for the #N${FRAMES:02X} '
                  f'fighter frames. #R${FRAME_TABLE:04X} is used to find each '
                  'one. A frame starts with three bytes;'),
            *FRAME_FORMAT
        ]
        for frame, addr in enumerate(frames):
            lines.append(f'N ${addr:04X} #FIGHTER${frame:02X},$02'
                         f'(fighter_{frame:02})')
            if frame:
                lines.append(f'@ ${addr:04X} label=Frame_{frame}')
            lines += [
                f'  ${addr:04X},$01 Piece count = #N(#PEEK(#PC)).',
                f'  ${addr + 1:04X},$01 Width = #N(#PEEK(#PC)) two-pixel '
                'units.',
                f'  ${addr + 2:04X},$01 Height = #N(#PEEK(#PC)) pixels.'
            ]
            addr += 3
            for _ in range(pieces[frame]):
                vertical = 'Vertical offset = #N(#PEEK(#PC)).'
                if self.snapshot[addr + 1] == 0xFF:
                    vertical = 'Placed from the ground line.'
                lines += [
                    f'  ${addr:04X},$01 Horizontal offset = #N(#PEEK(#PC)).',
                    f'  ${addr + 1:04X},$01 {vertical}',
                    f'W ${addr + 2:04X},$02 Length = '
                    '#N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.',
                    f'  ${addr + 4:04X},$01 Width = #N(#PEEK(#PC)) bytes.'
                ]
                addr, scanlines = self.get_scanlines(addr + 5)
                lines += scanlines
            if frame < FRAMES - 1:
                lines.append(f'  ${addr:04X},${frames[frame + 1] - addr:02X} '
                             'Not used.')
        return lines


def run(subcommand):
    if not os.path.isdir(BUILD_DIR):
        os.mkdir(BUILD_DIR)
    if not os.path.isfile(WEF_Z80):
        tap2sna.main(('-d', WEF_HOME, '@{}/wayoftheexplodingfist.t2s'.format(WEF_HOME)))
    fist = ExplodingFist(get_snapshot(WEF_Z80))
    ctlfile = '{}/{}.ctl'.format(BUILD_DIR, subcommand)
    lines = getattr(fist, methods[subcommand][0])()
    with open(ctlfile, 'wt') as f:
        f.write('\n'.join(lines) + '\n')


###############################################################################
# Begin
###############################################################################
methods = OrderedDict((
    ('animations', ('get_animations', 'Animation Data (37736-38355)')),
    ('attack_reaches', ('get_attack_reaches', 'Attack Reaches (47616-48914)')),
    ('attack_tables', ('get_attack_tables', 'Attack Tables (43277-43501)')),
    ('backgrounds', ('get_backgrounds', 'Backgrounds (24619-32767)')),
    ('fighter_frames', ('get_fighter_frames', 'Fighter Frames (50240-63271)'))
))
subcommands = '\n'.join('  {} - {}'.format(k, v[1]) for k, v in methods.items())
parser = argparse.ArgumentParser(
    usage='%(prog)s SUBCOMMAND',
    description="Produce a ctl file snippet for \"The Way Of The Exploding Fist\". SUBCOMMAND must be one of:\n\n{}".format(
        subcommands),
    formatter_class=argparse.RawTextHelpFormatter,
    add_help=False
)
parser.add_argument('subcommand', help=argparse.SUPPRESS, nargs='?')
namespace, unknown_args = parser.parse_known_args()
if unknown_args or namespace.subcommand not in methods:
    parser.exit(2, parser.format_help())
run(namespace.subcommand)
