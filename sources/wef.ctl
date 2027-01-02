; Copyright Melbourne House 1985, 2027 ArcadeGeek LTD.
; Label naming is loosely based on Action_ActionName_SubAction e.g.
; Print_HighScore_Loop.
> $4000 @start
> $4000 @expand=#DEF(#BUG()(anchor,text) #LINK(Bugs#$anchor)($text))
> $4000 @expand=#DEF(#FACT()(anchor,text) #LINK(Facts#$anchor)($text))
> $4000 @expand=#DEF(#POKE()(anchor,text) #LINK(Pokes#$anchor)($text))
> $4000 @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK:#MAP({ink})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER:#MAP({paper})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#INK(id)#LET(bright=$id&$40)#LET(flash=$id&$80)#LET(ink=$id&$07)#IF({ink}>=$00)(#MAP({ink})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE))#IF({bright}>$00)( (BRIGHT))#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $4000 @set-handle-unsupported-macros=1

b $4000 Loading Screen
@ $4000 org=$4000
@ $4000 label=Loading
D $4000 Shown while the game is loading.
N $4000 #UDGTABLE
. { #SCR$02(loading) | The Way Of The Exploding Fist Loading Screen. }
. UDGTABLE#
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

s $5B00
  $5B00,$0400

g $5F00 Background Reference
@ $5F00 label=Background_Reference
D $5F00 Which background is shown. This is #N($01), #N$02 or #N$03.
  $5F00,$01

u $5F01
  $5F01,$01

g $5F02 Background Variables
@ $5F02 label=Background_Screen_Address
D $5F02 Used by the routines at #R$5F22 and #R$5F80.
W $5F02,$02 Screen address of the block being drawn.
@ $5F04 label=Background_Current_Tile
W $5F04,$02 Address of the tile being drawn.
W $5F06,$02 Not used.
@ $5F08 label=Background_Tiles
W $5F08,$02 Address of the tiles for the block being drawn.
N $5F0A The routine which sets up each background. #R$5F22 jumps to one of
. these.
@ $5F0A label=Background_Routine_1
W $5F0A,$02 Background #N$01: #R$5F53.
@ $5F0C label=Background_Routine_2
W $5F0C,$02 Background #N$02: #R$5F62.
@ $5F0E label=Background_Routine_3
W $5F0E,$02 Background #N$03: #R$5F71.

g $5F10 Background Address Buffer
@ $5F10 label=Background_Data_Buffer
D $5F10 The addresses for the background being drawn, copied from #R$602B,
. #R$603D or #R$604F. Each block has the address of its tiles, and then of its
. positioning data.
W $5F10,$04 Block #N$01.
W $5F14,$04 Block #N$02.
W $5F18,$04 Block #N$03.
W $5F1C,$04 Block #N$04.
W $5F20,$02 Attribute data.

c $5F22 Change Background
@ $5F22 label=Change_Background
D $5F22 Clears the screen and draws the background chosen by *#R$5F00.
N $5F22 Clear the screen.
  $5F22,$0D Write #COLOUR$3F to all #N$0300 bytes of the attribute buffer.
  $5F2F,$0D Write #N$00 to all #N$1800 bytes of the screen buffer.
N $5F3C Find the routine for this background.
  $5F3C,$04 Fetch *#R$5F00, keeping its address in #REGhl.
  $5F40,$05 Subtract one as the backgrounds start from #N($01), and double it to
. get an offset into a table of addresses.
  $5F45,$01 Write #N$00 back to *#R$5F00.
  $5F46,$04 Point #REGhl at the entry for this background in #R$5F0A.
  $5F4A,$04 Fetch the address of the routine into #REGhl.
  $5F4E,$03 Call #R$5F52.
N $5F51 The background has been drawn by the time it gets here.
@ $5F51 label=Change_Background_Return
  $5F51,$01 Return.
N $5F52 The routine it jumps to returns to #R$5F51.
@ $5F52 label=Indirect_Jump
  $5F52,$01 Jump to the routine for this background.
. #TABLE(default,centre,centre)
. { =h Background | =h Routine }
. { #N$01 | #R$5F53 }
. { #N$02 | #R$5F62 }
. { #N$03 | #R$5F71 }
. TABLE#
N $5F53 Set up background #N$01.
@ $5F53 label=Set_Up_Background_1
  $5F53,$0B Copy the addresses for this background from #R$602B to #R$5F10.
  $5F5E,$03 Call #R$5F80.
  $5F61,$01 Return.
N $5F62 Set up background #N$02.
@ $5F62 label=Set_Up_Background_2
  $5F62,$0B Copy the addresses for this background from #R$603D to #R$5F10.
  $5F6D,$03 Call #R$5F80.
  $5F70,$01 Return.
N $5F71 Set up background #N$03.
@ $5F71 label=Set_Up_Background_3
  $5F71,$0B Copy the addresses for this background from #R$604F to #R$5F10.
  $5F7C,$03 Call #R$5F80.
  $5F7F,$01 Return.

c $5F80 Create Background Image
@ $5F80 label=Create_Background
D $5F80 Draws the background using the addresses in #R$5F10. The picture is
. #N$10 characters tall, starting from the fifth row of the screen. It's made
. from four blocks of four rows, and each block has its own tiles and
. positioning data. For example, #R$602B(background 1) uses;
. #TABLE(default,centre,centre,centre)
. { =h Block | =h Tiles | =h Positioning Data }
. { #N$01 | #R$626A | #R$6102 }
. { #N$02 | #R$648A | #R$6157 }
. { #N$03 | #R$685A | #R$61D9 }
. { #N$04 | #R$6AE2 | #R$624D }
. { =h,c2 Attribute Data | #R$6061 }
. TABLE#
N $5F80 The four rows above the picture are left clear for the scores.
  $5F80,$06 Write #N$4080 (screen buffer) to *#R$5F02.
  $5F86,$03 Point #REGhl at the addresses in #R$5F10.
  $5F89,$02 Set a counter for the four blocks.
N $5F8B Each pass draws one block, which is four rows of characters.
@ $5F8B label=Create_Background_Loop
  $5F8B,$01 Stash the block counter on the stack.
  $5F8C,$08 Write the address of this block's tiles to *#R$5F08.
  $5F94,$04 Fetch the address of its positioning data into #REGde.
  $5F98,$01 Stash the position in the address buffer on the stack.
  $5F99,$04 Point #REGhl at the positioning data, and #REGde at *#R$5F02.
  $5F9D,$03 Call #R$5FBE to draw the block.
N $5FA0 Move the screen address down four rows, ready for the next block.
  $5FA0,$07 Add #N($0080,$04,$04) to *#R$5F02.
  $5FA7,$04 Jump to #R$5FAF if this is still in the same third of the screen.
  $5FAB,$04 Add #N$07 to the high byte, to move to the next third.
N $5FAF #REGhl is now where the next block starts, whichever third it's in.
@ $5FAF label=Background_No_Boundary
  $5FAF,$03 Write the new address to *#R$5F02.
  $5FB2,$02 Restore the position in the address buffer and the block counter
. from the stack.
  $5FB4,$02 Repeat for all four blocks.
N $5FB6 The picture is finished, so colour it in.
  $5FB6,$04 Point #REGhl at the attribute data, which is the last address in the
. buffer.
  $5FBA,$03 Call #R$6010.
  $5FBD,$01 Return.
N $5FBE Draw one block. Each byte of the positioning data is a tile number. If
. bit 7 is set, the byte after it is how many times to draw the tile.
@ $5FBE label=Background_Fetch_Next
  $5FBE,$02 Fetch the next tile number.
  $5FC0,$06 Jump to #R$5FF3 if this byte and the next one are both zero, as this
. is the end of the data.
N $5FC6 This isn't the end of the data, so there's a tile to draw.
@ $5FC6 label=Background_Process
  $5FC6,$04 Test bit 7 and then clear it, to leave the tile number.
  $5FCA,$01 Stash the result of the test on the stack.
N $5FCB Work out the address of the tile.
  $5FCB,$01 Switch to the shadow registers.
  $5FCC,$03 Copy the tile number to #REGbc.
  $5FCF,$05 Multiply it by #N($08), the number of bytes in each tile.
  $5FD4,$08 Add this to *#R$5F08 and write the result to *#R$5F04.
  $5FDC,$01 Switch back to the normal registers.
  $5FDD,$03 Call #R$5FF4.
  $5FE0,$03 Call #R$6007.
  $5FE3,$03 Restore the result of the test from the stack, and jump back to
. #R$5FBE if this tile isn't repeated.
  $5FE6,$03 Fetch the number of times to draw it, and take off the one which has
. already been drawn.
N $5FE9 The tile is repeated, so draw the rest of the copies.
@ $5FE9 label=Background_Repeat_Copy
  $5FE9,$03 Call #R$5FF4.
  $5FEC,$03 Call #R$6007.
  $5FEF,$02 Repeat for all of the copies.
  $5FF1,$02 Jump to #R$5FBE.
N $5FF3 The block is finished.
@ $5FF3 label=Background_Return
  $5FF3,$01 Return.
N $5FF4 Draw the tile at *#R$5F04.
@ $5FF4 label=Copy_Tile
  $5FF4,$02 Stash the screen address and the positioning data pointer on the
. stack.
  $5FF6,$05 Set a counter for #N$08 pixel rows, and point #REGhl at the tile.
N $5FFB Each pass draws one pixel row of the tile.
@ $5FFB label=Copy_Tile_Loop
  $5FFB,$01 Keep the counter in the shadow #REGaf register.
  $5FFC,$02 Copy one row of the tile to the screen.
  $5FFE,$02 Move on to the next row of the tile, and down one pixel row on the
. screen.
  $6000,$04 Repeat for all of the rows.
  $6004,$02 Restore the positioning data pointer and the screen address from the
. stack.
  $6006,$01 Return.
N $6007 Move the screen address right by one character. This also moves down to
. the start of the next row when it reaches the edge.
@ $6007 label=Background_Next_Character
  $6007,$04 Move right, and return if this is still in the same third of the
. screen.
  $600B,$04 Add #N$07 to the high byte, to move to the next third.
  $600F,$01 Return.

c $6010 Unpack Background Attribute Data
@ $6010 label=Background_Attributes
D $6010 Colours in the whole screen. The data is packed in the same way as the
. positioning data. If bit 7 (FLASH) of an attribute is set, the byte after it
. is how many times to use the attribute. For example, #R$6061 starts with;
. #TABLE(default,centre,centre,centre)
. { =h Value | =h Attribute | =h Times }
. { #N(#PEEK($6061)) | #N(#PEEK($6061)&$7F) | #N(#PEEK($6062)) }
. TABLE#
R $6010 HL The attribute data, either #R$6061, #R$6B83 or #R$7766
  $6010,$03 Point #REGde at #N$5800 (attribute buffer).
N $6013 Each pass deals with one attribute, and any repeats of it.
@ $6013 label=Background_Attributes_Loop
  $6013,$02 Fetch the next attribute.
  $6015,$05 Return if this byte and the next one are both zero, as this is the
. end of the data.
N $601A This isn't the end of the data, so there's an attribute to write.
@ $601A label=Background_Attributes_Write
  $601A,$04 Test bit 7 and then clear it, to leave the attribute.
  $601E,$02 Write the attribute, and move on to the next character.
  $6020,$02 Jump back to #R$6013 if this attribute isn't repeated.
  $6022,$03 Fetch the number of times to use it, and take off the one which has
. already been written.
N $6025 The attribute is repeated, so write the rest of the copies.
@ $6025 label=Background_Copy_Attribute_Repeat
  $6025,$02 Write the attribute, and move on to the next character.
  $6027,$02 Repeat for all of the copies.
  $6029,$02 Jump to #R$6013.

w $602B Background 1 Address References
@ $602B label=Background_1_Addresses
D $602B The data blocks containing UDG, positioning and attribute data.
N $602B #BACKGROUND$01,$01(background_1)
  $602B,$04 Block #N$01.
  $602F,$04 Block #N$02.
  $6033,$04 Block #N$03.
  $6037,$04 Block #N$04.
@ $603B label=Background_1_Attribute_Data
  $603B,$02 Attribute data.

w $603D Background 2 Address References
@ $603D label=Background_2_Addresses
D $603D The data blocks containing UDG, positioning and attribute data.
N $603D #BACKGROUND$02,$01(background_2)
  $603D,$04 Block #N$01.
  $6041,$04 Block #N$02.
  $6045,$04 Block #N$03.
  $6049,$04 Block #N$04.
@ $604D label=Background_2_Attribute_Data
  $604D,$02 Attribute data.

w $604F Background 3 Address References
@ $604F label=Background_3_Addresses
D $604F The data blocks containing UDG, positioning and attribute data.
N $604F #BACKGROUND$03,$01(background_3)
  $604F,$04 Block #N$01.
  $6053,$04 Block #N$02.
  $6057,$04 Block #N$03.
  $605B,$04 Block #N$04.
@ $605F label=Background_3_Attribute_Data
  $605F,$02 Attribute data.

b $6061 Background 1 Attribute Data
@ $6061 label=Background_1_Attributes
D $6061 See #R$6010 for usage.
  $6061,$9F
  $6100,$02 Terminator.

b $6102 Background 1 Positioning Data Block 1
@ $6102 label=Background_1_Positioning_Block_1
D $6102 See #R$5F80 for usage.
  $6102,$53 #CALL(position_data(#PC, $626A, position_1_1, $01))
  $6155,$02 Terminator.

b $6157 Background 1 Positioning Data Block 2
@ $6157 label=Background_1_Positioning_Block_2
D $6157 See #R$5F80 for usage.
  $6157,$80 #CALL(position_data(#PC, $648A, position_1_2, $01))
  $61D7,$02 Terminator.

b $61D9 Background 1 Positioning Data Block 3
@ $61D9 label=Background_1_Positioning_Block_3
D $61D9 See #R$5F80 for usage.
  $61D9,$72 #CALL(position_data(#PC, $685A, position_1_3, $01))
  $624B,$02 Terminator.

b $624D Background 1 Positioning Data Block 4
@ $624D label=Background_1_Positioning_Block_4
D $624D See #R$5F80 for usage.
  $624D,$1B #CALL(position_data(#PC, $6AE2, position_1_4, $01))
  $6268,$02 Terminator.

b $626A Graphics: Background 1 Tiles Block 1
@ $626A label=Graphics_Background_1_Tiles_Block_1
D $626A The tiles which are arranged by #R$6102.
  $626A,$08 #UDG(#PC,attr=$38)
L $626A,$08,$44

b $648A Graphics: Background 1 Tiles Block 2
@ $648A label=Graphics_Background_1_Tiles_Block_2
D $648A The tiles which are arranged by #R$6157.
  $648A,$08 #UDG(#PC,attr=$38)
L $648A,$08,$7A

b $685A Graphics: Background 1 Tiles Block 3
@ $685A label=Graphics_Background_1_Tiles_Block_3
D $685A The tiles which are arranged by #R$61D9.
  $685A,$08 #UDG(#PC,attr=$38)
L $685A,$08,$51

b $6AE2 Graphics: Background 1 Tiles Block 4
@ $6AE2 label=Graphics_Background_1_Tiles_Block_4
D $6AE2 The tiles which are arranged by #R$624D.
  $6AE2,$08 #UDG(#PC,attr=$38)
L $6AE2,$08,$14

u $6B82
  $6B82,$01

b $6B83 Background 2 Attribute Data
@ $6B83 label=Background_2_Attributes
D $6B83 See #R$6010 for usage.
  $6B83,$C6
  $6C49,$02 Terminator.

b $6C4B Background 2 Positioning Data Block 1
@ $6C4B label=Background_2_Positioning_Block_1
D $6C4B See #R$5F80 for usage.
  $6C4B,$2C #CALL(position_data(#PC, $6DAE, position_2_1, $01))
  $6C77,$02 Terminator.

b $6C79 Background 2 Positioning Data Block 2
@ $6C79 label=Background_2_Positioning_Block_2
D $6C79 See #R$5F80 for usage.
  $6C79,$7C #CALL(position_data(#PC, $6E96, position_2_2, $01))
  $6CF5,$02 Terminator.

b $6CF7 Background 2 Positioning Data Block 3
@ $6CF7 label=Background_2_Positioning_Block_3
D $6CF7 See #R$5F80 for usage.
  $6CF7,$80 #CALL(position_data(#PC, $720E, position_2_3, $01))
  $6D77,$02 Terminator.

b $6D79 Background 2 Positioning Data Block 4
@ $6D79 label=Background_2_Positioning_Block_4
D $6D79 See #R$5F80 for usage.
  $6D79,$33 #CALL(position_data(#PC, $7606, position_2_4, $01))
  $6DAC,$02 Terminator.

b $6DAE Graphics: Background 2 Tiles Block 1
@ $6DAE label=Graphics_Background_2_Tiles_Block_1
D $6DAE The tiles which are arranged by #R$6C4B.
  $6DAE,$08 #UDG(#PC,attr=$38)
L $6DAE,$08,$1D

b $6E96 Graphics: Background 2 Tiles Block 2
@ $6E96 label=Graphics_Background_2_Tiles_Block_2
D $6E96 The tiles which are arranged by #R$6C79.
  $6E96,$08 #UDG(#PC,attr=$38)
L $6E96,$08,$6F

b $720E Graphics: Background 2 Tiles Block 3
@ $720E label=Graphics_Background_2_Tiles_Block_3
D $720E The tiles which are arranged by #R$6CF7.
  $720E,$08 #UDG(#PC,attr=$38)
L $720E,$08,$7F

b $7606 Graphics: Background 2 Tiles Block 4
@ $7606 label=Graphics_Background_2_Tiles_Block_4
D $7606 The tiles which are arranged by #R$6D79.
  $7606,$08 #UDG(#PC,attr=$38)
L $7606,$08,$2C

b $7766 Background 3 Attribute Data
@ $7766 label=Background_3_Attributes
D $7766 See #R$6010 for usage.
  $7766,$E7
  $784D,$02 Terminator.

b $784F Background 3 Positioning Data Block 1
@ $784F label=Background_3_Positioning_Block_1
D $784F See #R$5F80 for usage.
  $784F,$42 #CALL(position_data(#PC, $79B1, position_3_1, $01))
  $7891,$02 Terminator.

b $7893 Background 3 Positioning Data Block 2
@ $7893 label=Background_3_Positioning_Block_2
D $7893 See #R$5F80 for usage.
  $7893,$7B #CALL(position_data(#PC, $7BB1, position_3_2, $01))
  $790E,$02 Terminator.

b $7910 Background 3 Positioning Data Block 3
@ $7910 label=Background_3_Positioning_Block_3
D $7910 See #R$5F80 for usage.
  $7910,$7F #CALL(position_data(#PC, $7D09, position_3_3, $01))
  $798F,$02 Terminator.

b $7991 Background 3 Positioning Data Block 4
@ $7991 label=Background_3_Positioning_Block_4
D $7991 See #R$5F80 for usage.
  $7991,$1E #CALL(position_data(#PC, $7F39, position_3_4, $01))
  $79AF,$02 Terminator.

b $79B1 Graphics: Background 3 Tiles Block 1
@ $79B1 label=Graphics_Background_3_Tiles_Block_1
D $79B1 The tiles which are arranged by #R$784F.
  $79B1,$08 #UDG(#PC,attr=$38)
L $79B1,$08,$40

b $7BB1 Graphics: Background 3 Tiles Block 2
@ $7BB1 label=Graphics_Background_3_Tiles_Block_2
D $7BB1 The tiles which are arranged by #R$7893.
  $7BB1,$08 #UDG(#PC,attr=$38)
L $7BB1,$08,$2B

b $7D09 Graphics: Background 3 Tiles Block 3
@ $7D09 label=Graphics_Background_3_Tiles_Block_3
D $7D09 The tiles which are arranged by #R$7910.
  $7D09,$08 #UDG(#PC,attr=$38)
L $7D09,$08,$46

b $7F39 Graphics: Background 3 Tiles Block 4
@ $7F39 label=Graphics_Background_3_Tiles_Block_4
D $7F39 The tiles which are arranged by #R$7991.
  $7F39,$08 #UDG(#PC,attr=$38)
L $7F39,$08,$0E

u $7FA9
  $7FA9,$57

b $8000 Shadow Buffer
@ $8000 label=Shadow_Buffer
D $8000 Once a background is unpacked and displayed, #N$4820-#N$5020 (screen
. buffer) are copied to this shadow buffer to allow the background layer to be
. drawn quickly (without rerunning the unpacking routines at #R$5F80).
N $8000 #UDGTABLE
. { #SHADOWBUFF$01,$02{y=$50}(shadow-screen-1) }
. { #SHADOWBUFF$02,$02{y=$50}(shadow-screen-2) }
. { #SHADOWBUFF$03,$02{y=$50}(shadow-screen-3) }
. UDGTABLE#
  $8000,$0800,$20

c $8800 Game Entry Point
@ $8800 label=GameEntryPoint
D $8800 Jumps to the start of the game.
  $8800,$03 Jump to #R$9C2E.

c $8803 Draw Graphic
@ $8803 label=Draw_Graphic
D $8803 Draws one graphic into the fighter buffer at #R$F730, which already
. holds a copy of the background. The masks at #R$B500 and #R$B600 keep the
. background showing beside the left and right edges of the graphic. #R$C40E
. says if it's mirrored, and how far it's shifted right.
R $8803 DE Where to draw it
R $8803 HL Graphic
  $8803,$03 Fetch *#R$C40E.
  $8806,$02,b$01 Keep only bits 1-7.
  $8808,$03 Jump to #R$8813 if the graphic isn't shifted.
  $880B,$05 Write #N$01 to *#R$8B0A.
  $8810,$03 Jump to #R$8817.
N $8813 The graphic isn't shifted.
@ $8813 label=Draw_Graphic_Not_Shifted
  $8813,$04 Write #N$00 to *#R$8B0A.
N $8817 Every graphic starts with the same shading, so clear the flag.
@ $8817 label=Draw_Graphic_Width
  $8817,$05 Write #N$00 to *#R$8AF3.
  $881C,$08 Write the graphic's width in bytes to *#R$8B1C and *#R$8B1B.
  $8824,$07 Jump to #R$8832 if *#R$8B0A is zero.
  $882B,$07 Add one to *#R$8B1C, as a shifted graphic can spread into another
. byte.
N $8832 The widths are ready, so move past the width byte to the scanlines.
@ $8832 label=Draw_Graphic_First_Scanline
  $8832,$01 Point to the first scanline.
E $8803 Continue on to #R$8833.

c $8833 Draw Scanlines
@ $8833 label=Draw_Scanline
D $8833 Draws each scanline of a graphic, until a control byte of #N$00. See
. #R$C4CC for the format.
R $8833 DE Where to draw it
R $8833 HL Scanline
N $8833 Swap between the two shading tables on each scanline.
M $8833,$08 Flip bit 0 of *#R$8AF3.
  $8833,$03 Fetch *#R$8AF3.
  $8836,$02,b$01 Flip bit 0.
  $8838,$03 Write it back to *#R$8AF3.
  $883B,$07 Write #N$00 to *#R$8AFF and *#R$8AFE.
  $8842,$05 Jump to #R$8AD0 if this is the end of the graphic.
  $8847,$0C Work out where the next scanline is drawn, using the fighter
. buffer width in *#R$C408, and write it to *#R$8B16.
  $8853,$05 Jump to #R$8875 if the control byte has bit 7 set.
N $8858 Without bit 7 there's no control byte, only a full row of pixels. None
. of the fighter frames use this.
  $8858,$06 Set #REGbc to the graphic's width from *#R$8B1B.
  $885E,$06 Write the address of the scanline after this one to *#R$8B14.
  $8864,$04 Stash the drawing address on the stack, and point #REGde at #R$8AE9.
  $8868,$02,b$01 Set bit 7, to make a control byte from the width.
  $886A,$04 Write the control byte to the buffer, followed by the pixels.
  $886E,$04 Point #REGhl at #R$8AE9, and restore the drawing address from the
. stack.
  $8872,$03 Jump to #R$8882.
N $8875 Find the scanline after this one.
@ $8875 label=Draw_Scanline_Control_Byte
  $8875,$01 Restore the control byte.
  $8876,$02,b$01 Keep only bits 0-2, the number of pixel bytes.
  $8878,$04 Add one for the control byte itself, and store the result in #REGbc.
  $887C,$06 Write the address of the scanline after this one to *#R$8B14.
N $8882 2UP's clothes are shaded, to tell the fighters apart.
@ $8882 label=Draw_Scanline_Test_Shading
  $8882,$07 Jump to #R$88A5 if *#R$C407 is zero.
  $8889,$01 Stash the drawing address on the stack.
  $888A,$07 Copy the control byte to #R$8AF4.
  $8891,$02,b$01 Keep only bits 0-2, the number of pixel bytes.
  $8893,$05 Jump to #R$88A1 if there aren't any.
N $8898 Each pass shades one byte.
@ $8898 label=Draw_Scanline_Shade_Loop
  $8898,$07 Copy a pixel byte to the buffer, using #R$8AD1 to shade it.
  $889F,$02 Repeat for all of the pixel bytes.
N $88A1 From here on, use the shaded copy instead of the original scanline.
@ $88A1 label=Draw_Scanline_Shaded
  $88A1,$03 Point #REGhl at #R$8AF4.
  $88A4,$01 Restore the drawing address from the stack.
N $88A5 The graphics all face right, so mirror them for a fighter who's facing
. left.
@ $88A5 label=Draw_Scanline_Test_Mirror
  $88A5,$08 Jump to #R$88F7 if bit 0 of *#R$C40E isn't set.
  $88AD,$04 Stash the drawing address on the stack, and point #REGde at #R$8B0B.
  $88B1,$01 Fetch the control byte.
  $88B2,$02,b$01 Keep only bits 0-2, the number of pixel bytes.
  $88B4,$01 Store it in #REGc.
  $88B5,$04 Move the indent into bits 0-2.
  $88B9,$02,b$01 Keep only bits 0-2.
  $88BB,$01 Store the indent in #REGb.
N $88BC The new indent is whatever was left on the other side.
  $88BC,$05 Subtract the indent and the number of pixel bytes from *#R$8B1B.
  $88C1,$06 Move the new indent into bits 3-5.
  $88C7,$04 Jump to #R$88CD if it's zero.
  $88CB,$02,b$01 Set bit 6, as there's an indent.
N $88CD #REGa now holds the new indent, so finish the control byte around it.
@ $88CD label=Draw_Scanline_Mirror_Control_Byte
  $88CD,$02,b$01 Set bit 7.
  $88CF,$02 Store this in #REGb, and fetch the old control byte.
  $88D1,$02,b$01 Keep only bits 0-2, the number of pixel bytes.
  $88D3,$03 Merge in the new bits, and write the new control byte to the buffer.
  $88D6,$01 Fetch the old control byte again.
  $88D7,$02,b$01 Keep only bits 0-2, the number of pixel bytes.
  $88D9,$08 Point #REGhl at the first pixel byte, and #REGde at the last one in
. the buffer.
  $88E1,$06 Jump to #R$88F3 if there aren't any pixel bytes.
N $88E7 The bytes are read from left to right but written from right to left,
. so the whole scanline is mirrored.
@ $88E7 label=Draw_Scanline_Mirror_Loop
  $88E7,$07 Fetch a pixel byte, and reverse it using #R$B700.
  $88EE,$05 Write it to the buffer, and repeat from right to left for all of the
. pixel bytes.
N $88F3 From here on, use the mirrored copy instead.
@ $88F3 label=Draw_Scanline_Mirrored
  $88F3,$04 Restore the drawing address from the stack, and point #REGhl at
. #R$8B0B.
N $88F7 Positions are in units of two pixels, so a scanline may need to be
. shifted right by two, four or six pixels.
@ $88F7 label=Draw_Scanline_Test_Shift_Two
  $88F7,$08 Jump to #R$8965 if bit 1 of *#R$C40E isn't set.
N $88FF Shift the scanline right by two pixels.
  $88FF,$08 Copy the control byte to #R$8B01.
  $8907,$02,b$01 Keep only bits 0-2, the number of pixel bytes.
  $8909,$03 Jump to #R$895F if there aren't any.
  $890C,$03 Write the number to *#R$8B00.
  $890F,$01 Stash the drawing address on the stack.
  $8910,$03 Point #REGde at #R$8B02.
  $8913,$03 Set #REGbc to the number of pixel bytes.
  $8916,$06 Jump to #R$8921 unless the first byte will be empty after the shift.
  $891C,$05 Write #N$01 to *#R$8AFE.
N $8921 The empty byte added here gives the pixels somewhere to go when
. they're shifted off the end.
@ $8921 label=Draw_Scanline_Shift_Two_Copy
  $8921,$01 Stash the buffer address on the stack.
  $8922,$05 The jump to #R$895A is never taken, as the number isn't zero.
  $8927,$02 Copy the pixel bytes to the buffer.
  $8929,$01 Restore the buffer address from the stack.
  $892A,$02 Add an empty byte to the end of the buffer.
  $892C,$01 Restore the drawing address from the stack.
  $892D,$06 Set both #REGb and #REGc to the number of bytes, including the extra
. one.
  $8933,$06 Clear the carry flag. The jump to #R$8954 is never taken, as the
. number isn't zero.
  $8939,$01 Stash the buffer address on the stack.
N $893A The carry flag takes the last pixel of each byte across to the next
. one.
@ $893A label=Draw_Scanline_Shift_Two_First_Loop
  $893A,$06 Shift the whole row right by one pixel.
  $8940,$03 Restore the buffer address from the stack, reset the counter and
. clear the carry flag.
N $8943 Each pass only shifts by one pixel, so go through the row again.
@ $8943 label=Draw_Scanline_Shift_Two_Second_Loop
  $8943,$06 Shift the whole row right by one more pixel.
  $8949,$06 Jump to #R$8954 if the last byte isn't empty.
  $894F,$05 Write #N$01 to *#R$8AFF.
N $8954 The shift is finished, so use the shifted copy from here on.
@ $8954 label=Draw_Scanline_Shift_Two_Done
  $8954,$03 Point #REGhl at #R$8B01.
  $8957,$03 Jump to #R$8A30.
N $895A This is never used, as there's always at least one byte here.
@ $895A label=Draw_Scanline_Shift_Unused
  $895A,$02 Restore the stack.
  $895C,$03 Jump to #R$8A30.
N $895F There aren't any pixel bytes to shift.
@ $895F label=Draw_Scanline_Shift_Empty
  $895F,$03 Point #REGhl at #R$8B01.
  $8962,$03 Jump to #R$8A30.
N $8965 Not two pixels, so try four.
@ $8965 label=Draw_Scanline_Test_Shift_Four
  $8965,$08 Jump to #R$89C2 if bit 2 of *#R$C40E isn't set.
N $896D Shift the scanline right by four pixels.
  $896D,$08 Copy the control byte to #R$8B01.
  $8975,$02,b$01 Keep only bits 0-2, the number of pixel bytes.
  $8977,$03 Jump to #R$89BC if there aren't any.
  $897A,$03 Write the number to *#R$8B00.
  $897D,$01 Stash the drawing address on the stack.
  $897E,$03 Point #REGde at #R$8B02.
  $8981,$03 Set #REGbc to the number of pixel bytes.
  $8984,$06 Jump to #R$898F unless the first byte will be empty after the shift.
  $898A,$05 Write #N$01 to *#R$8AFE.
N $898F As with the two pixel shift, leave an empty byte at the end for the
. pixels to move into.
@ $898F label=Draw_Scanline_Shift_Four_Copy
  $898F,$01 Stash the buffer address on the stack.
  $8990,$05 The jump to #R$89B7 is never taken, as the number isn't zero.
  $8995,$02 Copy the pixel bytes to the buffer.
  $8997,$01 Restore the buffer address from the stack.
  $8998,$02 Add an empty byte to the end of the buffer.
  $899A,$01 Restore the drawing address from the stack.
  $899B,$06 Set #REGb to the number of bytes, including the extra one, and clear
. #REGa.
N $89A1 This shifts half a byte at a time, so it only needs to go through the
. row once.
@ $89A1 label=Draw_Scanline_Shift_Four_Loop
  $89A1,$05 Shift the whole row right by four pixels.
  $89A6,$06 Jump to #R$89B1 if the last byte isn't empty.
  $89AC,$05 Write #N$01 to *#R$8AFF.
N $89B1 The shift is finished, so use the shifted copy from here on.
@ $89B1 label=Draw_Scanline_Shift_Four_Done
  $89B1,$03 Point #REGhl at #R$8B01.
  $89B4,$03 Jump to #R$8A30.
N $89B7 This is never used, as there's always at least one byte here.
@ $89B7 label=Draw_Scanline_Shift_Four_Unused
  $89B7,$02 Restore the stack.
  $89B9,$03 Jump to #R$8A30.
N $89BC There aren't any pixel bytes to shift.
@ $89BC label=Draw_Scanline_Shift_Four_Empty
  $89BC,$03 Point #REGhl at #R$8B01.
  $89BF,$03 Jump to #R$8A30.
N $89C2 Not four pixels either, so try six.
@ $89C2 label=Draw_Scanline_Test_Shift_Six
  $89C2,$08 Jump to #R$8A30 if bit 3 of *#R$C40E isn't set.
N $89CA Move the scanline right by a whole byte and then shift it left by two
. pixels, which is the same as shifting it right by six.
  $89CA,$08 Copy the control byte to #R$8B01.
  $89D2,$02,b$01 Keep only bits 0-2, the number of pixel bytes.
  $89D4,$03 Jump to #R$895F if there aren't any.
  $89D7,$03 Write the number to *#R$8B00.
  $89DA,$01 Stash the drawing address on the stack.
  $89DB,$03 Point #REGde at #R$8B02.
  $89DE,$03 Set #REGbc to the number of pixel bytes.
  $89E1,$01 Stash the buffer address on the stack.
  $89E2,$03 Add an empty byte to the start of the buffer.
  $89E5,$06 Jump to #R$89F0 unless the first byte will be empty after the shift.
  $89EB,$05 Write #N$01 to *#R$8AFE.
N $89F0 The copy goes after the empty byte, which is the same as moving it
. right by eight pixels.
@ $89F0 label=Draw_Scanline_Shift_Six_Copy
  $89F0,$05 The jump to #R$895A is never taken, as the number isn't zero.
  $89F5,$02 Copy the pixel bytes to the buffer.
  $89F7,$02 Restore both addresses from the stack.
  $89F9,$06 Set both #REGb and #REGc to the number of bytes, including the extra
. one.
  $89FF,$05 The jump to #R$8A2A is never taken, as the number isn't zero.
  $8A04,$09 Point #REGhl at the last byte in the buffer.
  $8A0D,$03 Stash this address on the stack twice, and clear the carry flag.
N $8A10 This shift goes left, so it works backwards from the last byte.
@ $8A10 label=Draw_Scanline_Shift_Six_First_Loop
  $8A10,$06 Shift the whole row left by one pixel.
  $8A16,$03 Restore the address from the stack, reset the counter and clear the
. carry flag.
N $8A19 Go through the row again for the second pixel.
@ $8A19 label=Draw_Scanline_Shift_Six_Second_Loop
  $8A19,$06 Shift the whole row left by one more pixel.
  $8A1F,$01 Restore the address of the last byte from the stack.
  $8A20,$05 Jump to #R$8A2A if the last byte isn't empty.
  $8A25,$05 Write #N$01 to *#R$8AFF.
N $8A2A The shift is finished, so use the shifted copy from here on.
@ $8A2A label=Draw_Scanline_Shift_Six_Done
  $8A2A,$03 Point #REGhl at #R$8B01.
  $8A2D,$03 Jump to #R$8A30.
N $8A30 The scanline is ready to draw. Start with the indent.
@ $8A30 label=Draw_Scanline_Merge
  $8A30,$04 Fetch *#R$8B1C into #REGb, although nothing uses it.
  $8A34,$06 Jump to #R$8A4B if bit 6 of the control byte isn't set, as there's
. no indent.
  $8A3A,$05 Move the indent into bits 0-2.
  $8A3F,$02,b$01 Keep only bits 0-2.
  $8A41,$07 Move the drawing address right by the indent.
  $8A48,$03 Fetch the control byte again.
N $8A4B Work out how many bytes to draw, leaving out an empty one at either
. end.
@ $8A4B label=Draw_Scanline_Merge_Count
  $8A4B,$02 Put the control byte back as it was.
  $8A4D,$02,b$01 Keep only bits 0-2, the number of pixel bytes.
  $8A4F,$03 Jump to #R$8AC6 if there aren't any.
  $8A52,$08 Store the number in #REGb, and jump to #R$8A5B if *#R$8B0A shows the
. scanline wasn't shifted.
  $8A5A,$01 Count the extra byte too.
N $8A5B #REGb is now the number of bytes, including the extra one if the
. scanline was shifted.
@ $8A5B label=Draw_Scanline_Merge_Skip_Empty
  $8A5B,$02 Point to the first pixel byte, and leave it out of the count.
  $8A5D,$07 Jump to #R$8A65 if *#R$8AFF shows the last byte isn't empty.
  $8A64,$01 Leave the last byte out.
N $8A65 The last byte has been dealt with, so check the first one.
@ $8A65 label=Draw_Scanline_Merge_Skip_First
  $8A65,$07 Jump to #R$8A6F if *#R$8AFE shows the first byte isn't empty.
  $8A6C,$03 Skip the first byte.
N $8A6F #REGhl now points at the first byte which has something in it.
@ $8A6F label=Draw_Scanline_Merge_Test_Single
  $8A6F,$05 Jump to #R$8AA5 if there's only one byte to draw.
N $8A74 The first and last bytes keep whatever is already in the fighter
. buffer beside the fighter. The bytes between them replace it.
  $8A74,$0E Mask the byte in the fighter buffer using #R$B500, and merge in
. the first pixel byte.
  $8A82,$02 Move on to the next byte.
  $8A84,$04 Jump to #R$8A8D if this is the last byte.
  $8A88,$05 Copy all of the bytes between the first and the last.
N $8A8D Only the last byte of the scanline is left to draw.
@ $8A8D label=Draw_Scanline_Merge_Last
  $8A8D,$0E Mask the byte in the fighter buffer using #R$B600, and merge in
. the last pixel byte.
  $8A9B,$07 Fetch the addresses for the next scanline from *#R$8B14 and
. *#R$8B16.
  $8AA2,$03 Jump to #R$8833.
N $8AA5 There's only one byte, so it needs both masks.
@ $8AA5 label=Draw_Scanline_Merge_Single
  $8AA5,$16 Combine the masks from #R$B500 and #R$B600, use them on the byte
. in the fighter buffer and merge in the pixel byte.
  $8ABB,$01 Switch back to the main accumulator.
  $8ABC,$07 Fetch the addresses for the next scanline from *#R$8B14 and
. *#R$8B16.
  $8AC3,$03 Jump to #R$8833.
N $8AC6 This scanline is empty.
@ $8AC6 label=Draw_Scanline_Merge_Empty
  $8AC6,$07 Fetch the addresses for the next scanline from *#R$8B14 and
. *#R$8B16.
  $8ACD,$03 Jump to #R$8833.
N $8AD0 The whole graphic has been drawn.
@ $8AD0 label=Draw_Scanline_Finished
  $8AD0,$01 Return.

c $8AD1 Shade Pixels
@ $8AD1 label=Shade_Pixels
D $8AD1 Shades one byte of 2UP's clothes, using a different table for alternate
. scanlines.
R $8AD1 A Pixel byte
R $8AD1 O:A Shaded pixel byte
  $8AD1,$01 Stash the pixel byte on the stack.
  $8AD2,$07 Jump to #R$8AE1 if *#R$8AF3 is zero.
  $8AD9,$07 Restore the pixel byte from the stack, and look it up in #R$B800.
  $8AE0,$01 Return.
N $8AE1 Use the other table.
@ $8AE1 label=Shade_Pixels_Second_Table
  $8AE1,$07 Restore the pixel byte from the stack, and look it up in #R$B900.
  $8AE8,$01 Return.

g $8AE9 Sprite Drawing Variables
@ $8AE9 label=Sprite_Drawing_Variables
D $8AE9 Buffers and variables used by #R$8803 and #R$8833.
N $8AE9 Receives a control byte and the pixel bytes which follow it.
  $8AE9,$0A
N $8AF3 Flipped by #R$8833 on each scanline. #R$8AD1 looks up #R$B800 when it's
. set and #R$B900 when it's zero.
@ $8AF3 label=Shading_Table_Flag
  $8AF3,$01
N $8AF4 A copy of the scanline after it's been shaded.
@ $8AF4 label=Shaded_Scanline
  $8AF4,$0A
@ $8AFE label=First_Byte_Empty
  $8AFE,$01 Set when a shift leaves the first byte empty.
@ $8AFF label=Last_Byte_Empty
  $8AFF,$01 Set when a shift leaves the last byte empty.
@ $8B00 label=Shifted_Byte_Count
  $8B00,$01 Number of pixel bytes being shifted.
N $8B01 A copy of the scanline after it's been shifted.
@ $8B01 label=Shifted_Scanline
  $8B01,$01 Control byte.
@ $8B02 label=Shifted_Scanline_Pixels
  $8B02,$08 Pixel bytes.
@ $8B0A label=Graphic_Shifted
  $8B0A,$01 Set when the graphic is shifted.
N $8B0B A copy of the scanline after it's been mirrored.
@ $8B0B label=Mirrored_Scanline
  $8B0B,$09
@ $8B14 label=Next_Scanline_Address
W $8B14,$02 Address of the next scanline.
@ $8B16 label=Next_Drawing_Address
W $8B16,$02 Where to draw the next scanline.
  $8B18,$03
@ $8B1B label=Graphic_Width
  $8B1B,$01 Width of the graphic in bytes.
@ $8B1C label=Shifted_Graphic_Width
  $8B1C,$01 The same, plus one if it's shifted.
  $8B1D,$02

c $8B1F Read Controls
@ $8B1F label=Read_Controls
D $8B1F Reads the keys or joystick a player is using.
R $8B1F A Player number
R $8B1F O:A Controls being pressed (bit 0 is up, bit 1 is down, bit 2 is left, bit 3 is right and bit 4 is fire)
  $8B1F,$05 Jump to #R$8B2A if this is for 2UP.
  $8B24,$03 Point #REGhl at 1UP's controls, using *#R$8BD2.
  $8B27,$03 Jump to #R$8B2D.
N $8B2A 2UP has their own controls.
@ $8B2A label=Read_Controls_2UP
  $8B2A,$03 Point #REGhl at 2UP's controls, using *#R$8BE6.
N $8B2D A Kempston joystick is read differently to the keyboard, so find out if
. this is one.
@ $8B2D label=Read_Controls_Test_Kempston
  $8B2D,$05 Write #N$00 to *#R$900D.
  $8B32,$02 Stash #REGde and the controls pointer on the stack.
  $8B34,$09 Jump to #R$8B42 if the controls aren't #R$8C42.
  $8B3D,$05 Write #N$01 to *#R$900D.
N $8B42 Test each control in turn. The diagonals have their own keys, which set
. two bits at once.
@ $8B42 label=Read_Controls_Start
  $8B42,$02 Restore the controls pointer and #REGde from the stack.
  $8B44,$02 Start with nothing pressed in #REGc.
  $8B46,$06 Jump to #R$8B4E if "up" isn't pressed.
  $8B4C,$02 Set bit 0.
N $8B4E The keys for the diagonals come between the keys for the directions
. they're made from.
@ $8B4E label=Read_Controls_Up_Right
  $8B4E,$02 Move on to the next control.
  $8B50,$06 Jump to #R$8B5A if "up and right" isn't pressed.
  $8B56,$04 Set bits 0 and 3.
N $8B5A This is on its own, so it only sets one bit.
@ $8B5A label=Read_Controls_Right
  $8B5A,$02 Move on to the next control.
  $8B5C,$06 Jump to #R$8B64 if "right" isn't pressed.
  $8B62,$02 Set bit 3.
N $8B64 This is the same as holding "down" and "right" together.
@ $8B64 label=Read_Controls_Down_Right
  $8B64,$02 Move on to the next control.
  $8B66,$06 Jump to #R$8B70 if "down and right" isn't pressed.
  $8B6C,$04 Set bits 1 and 3.
N $8B70 This is the key for crouching.
@ $8B70 label=Read_Controls_Down
  $8B70,$02 Move on to the next control.
  $8B72,$06 Jump to #R$8B7A if "down" isn't pressed.
  $8B78,$02 Set bit 1.
N $8B7A This is the same as holding "down" and "left" together.
@ $8B7A label=Read_Controls_Down_Left
  $8B7A,$02 Move on to the next control.
  $8B7C,$06 Jump to #R$8B86 if "down and left" isn't pressed.
  $8B82,$04 Set bits 1 and 2.
N $8B86 The last of the four main directions.
@ $8B86 label=Read_Controls_Left
  $8B86,$02 Move on to the next control.
  $8B88,$06 Jump to #R$8B90 if "left" isn't pressed.
  $8B8E,$02 Set bit 2.
N $8B90 This is the same as holding "up" and "left" together.
@ $8B90 label=Read_Controls_Up_Left
  $8B90,$02 Move on to the next control.
  $8B92,$06 Jump to #R$8B9C if "up and left" isn't pressed.
  $8B98,$04 Set bits 0 and 2.
N $8B9C Fire is the last control. It can be held along with any direction.
@ $8B9C label=Read_Controls_Fire
  $8B9C,$02 Move on to the next control.
  $8B9E,$06 Jump to #R$8BA6 if "fire" isn't pressed.
  $8BA4,$02 Set bit 4.
N $8BA6 All nine controls have been tested.
@ $8BA6 label=Read_Controls_Return
  $8BA6,$01 Copy the result to #REGa.
  $8BA7,$01 Return.
N $8BA8 Tests one control. The first byte is the bit to test, and the second is
. the high byte of the keyboard port. The zero flag is set if the control isn't
. pressed.
@ $8BA8 label=Test_Control
  $8BA8,$03 Stash the controls pointer, the result and #REGde on the stack.
  $8BAB,$03 Fetch the bit into #REGd, and the port into #REGb.
  $8BAE,$0C Jump to #R$8BBF if *#R$900D is set, keeping the port in #REGa.
  $8BBA,$02 Read from the keyboard.
  $8BBC,$03 Jump to #R$8BC3.
N $8BBF Read the joystick instead.
@ $8BBF label=Test_Control_Kempston
  $8BBF,$04 Read from the Kempston joystick.
N $8BC3 A pressed key reads as zero but a joystick reads as one, so make them
. match.
@ $8BC3 label=Test_Control_Check
  $8BC3,$09 Jump to #R$8BCD if *#R$900D is set, keeping the reading in #REGa.
  $8BCC,$01 Flip all of the bits, as a pressed key reads as zero.
N $8BCD A control which is being pressed is now a one, for both the keyboard
. and the joystick.
@ $8BCD label=Test_Control_Return
  $8BCD,$01 Keep only the bit for this control.
  $8BCE,$03 Restore #REGde, the result and the controls pointer from the stack.
  $8BD1,$01 Return.

g $8BD2 1UP Controls
@ $8BD2 label=1UP_Controls
D $8BD2 Points to the address containing the 1UP control address mappings.
W $8BD2,$02 1UP control address mappings.

g $8BD4 1UP Redefined Keys
@ $8BD4 label=1UP_Up
D $8BD4 When 1UP is using the keyboard, these byte pairs will be populated
. with the corresponding keys.
N $8BD4 #TABLE(default,centre,centre)
. { =h MSB | =h LSB }
. { Port | Bits }
. TABLE#
. See #R$8E3A.
B $8BD4,$02 1UP - "up" key.
@ $8BD6 label=1UP_Up_Right
B $8BD6,$02 1UP - "up and right" key.
@ $8BD8 label=1UP_Right
B $8BD8,$02 1UP - "right" key.
@ $8BDA label=1UP_Down_Right
B $8BDA,$02 1UP - "down and right" key.
@ $8BDC label=1UP_Down
B $8BDC,$02 1UP - "down" key.
@ $8BDE label=1UP_Down_Left
B $8BDE,$02 1UP - "down and left" key.
@ $8BE0 label=1UP_Left
B $8BE0,$02 1UP - "left" key.
@ $8BE2 label=1UP_Up_Left
B $8BE2,$02 1UP - "up and left" key.
@ $8BE4 label=1UP_Fire
B $8BE4,$02 1UP - "fire" key.

g $8BE6 2UP Controls
@ $8BE6 label=2UP_Controls
D $8BE6 Points to the address containing the 2UP control address mappings.
W $8BE6,$02 2UP control address mappings.

g $8BE8 2UP Redefined Keys
@ $8BE8 label=2UP_Up
D $8BE8 When 2UP is using the keyboard, these byte pairs will be populated
. with the corresponding keys.
N $8BE8 #TABLE(default,centre,centre)
. { =h MSB | =h LSB }
. { Port | Bits }
. TABLE#
. See #R$8E3A.
B $8BE8,$02 2UP - "up" key.
@ $8BEA label=2UP_Up_Right
B $8BEA,$02 2UP - "up and right" key.
@ $8BEC label=2UP_Right
B $8BEC,$02 2UP - "right" key.
@ $8BEE label=2UP_Down_Right
B $8BEE,$02 2UP - "down and right" key.
@ $8BF0 label=2UP_Down
B $8BF0,$02 2UP - "down" key.
@ $8BF2 label=2UP_Down_Left
B $8BF2,$02 2UP - "down and left" key.
@ $8BF4 label=2UP_Left
B $8BF4,$02 2UP - "left" key.
@ $8BF6 label=2UP_Up_Left
B $8BF6,$02 2UP - "up and left" key.
@ $8BF8 label=2UP_Fire
B $8BF8,$02 2UP - "fire" key.

g $8BFA 1UP Default Keys
@ $8BFA label=1UP_Default_Keys
D $8BFA See #R$8E3A for key mappings.
B $8BFA,$12,$02 #TABLE(default,centre,centre,centre,centre)
. { =h Port Number | =h Bit | =h Action | =h Key }
. { #N(#PEEK($8BFB)) | #EVAL(#PEEK($8BFA),$02,$08) | Up
. | "#CALL(get_key(#PEEK($8BFB), #PEEK($8BFA)))" }
. { #N(#PEEK($8BFD)) | #EVAL(#PEEK($8BFC),$02,$08) | Up-Right
. | "#CALL(get_key(#PEEK($8BFD), #PEEK($8BFC)))" }
. { #N(#PEEK($8BFF)) | #EVAL(#PEEK($8BFE),$02,$08) | Right
. | "#CALL(get_key(#PEEK($8BFF), #PEEK($8BFE)))" }
. { #N(#PEEK($8C01)) | #EVAL(#PEEK($8C00),$02,$08) | Down-Right
. | "#CALL(get_key(#PEEK($8C01), #PEEK($8C00)))" }
. { #N(#PEEK($8C03)) | #EVAL(#PEEK($8C02),$02,$08) | Down
. | "#CALL(get_key(#PEEK($8C03), #PEEK($8C02)))" }
. { #N(#PEEK($8C05)) | #EVAL(#PEEK($8C04),$02,$08) | Down-Left
. | "#CALL(get_key(#PEEK($8C05), #PEEK($8C04)))" }
. { #N(#PEEK($8C07)) | #EVAL(#PEEK($8C06),$02,$08) | Left
. | "#CALL(get_key(#PEEK($8C07), #PEEK($8C06)))" }
. { #N(#PEEK($8C09)) | #EVAL(#PEEK($8C08),$02,$08) | Up-Left
. | "#CALL(get_key(#PEEK($8C09), #PEEK($8C08)))" }
. { #N(#PEEK($8C0B)) | #EVAL(#PEEK($8C0A),$02,$08) | Fire
. | "#CALL(get_key(#PEEK($8C0B), #PEEK($8C0A)))" }
. TABLE#

g $8C0C 2UP Default Keys
@ $8C0C label=2UP_Default_Keys
D $8C0C See #R$8E3A for key mappings.
B $8C0C,$12,$02 #TABLE(default,centre,centre,centre,centre)
. { =h Port Number | =h Bit | =h Action | =h Key }
. { #N(#PEEK($8C0D)) | #EVAL(#PEEK($8C0C),$02,$08) | Up
. | "#CALL(get_key(#PEEK($8C0D), #PEEK($8C0C)))" }
. { #N(#PEEK($8C0F)) | #EVAL(#PEEK($8C0E),$02,$08) | Up-Right
. | "#CALL(get_key(#PEEK($8C0F), #PEEK($8C0E)))" }
. { #N(#PEEK($8C11)) | #EVAL(#PEEK($8C10),$02,$08) | Right
. | "#CALL(get_key(#PEEK($8C11), #PEEK($8C10)))" }
. { #N(#PEEK($8C13)) | #EVAL(#PEEK($8C12),$02,$08) | Down-Right
. | "#CALL(get_key(#PEEK($8C13), #PEEK($8C12)))" }
. { #N(#PEEK($8C15)) | #EVAL(#PEEK($8C14),$02,$08) | Down
. | "#CALL(get_key(#PEEK($8C15), #PEEK($8C14)))" }
. { #N(#PEEK($8C17)) | #EVAL(#PEEK($8C16),$02,$08) | Down-Left
. | "#CALL(get_key(#PEEK($8C17), #PEEK($8C16)))" }
. { #N(#PEEK($8C19)) | #EVAL(#PEEK($8C18),$02,$08) | Left
. | "#CALL(get_key(#PEEK($8C19), #PEEK($8C18)))" }
. { #N(#PEEK($8C1B)) | #EVAL(#PEEK($8C1A),$02,$08) | Up-Left
. | "#CALL(get_key(#PEEK($8C1B), #PEEK($8C1A)))" }
. { #N(#PEEK($8C1D)) | #EVAL(#PEEK($8C1C),$02,$08) | Fire
. | "#CALL(get_key(#PEEK($8C1D), #PEEK($8C1C)))" }
. TABLE#

g $8C1E Sinclair Joystick #2
@ $8C1E label=Sinclair_2
D $8C1E See #R$8E3A for key mappings.
N $8C1E Note the Sinclair joystick maps directional movements and fire to keys.
B $8C1E,$12,$02 #TABLE(default,centre,centre,centre,centre)
. { =h Port Number | =h Bit | =h Action | =h Key }
. { #N(#PEEK($8C1F)) | #EVAL(#PEEK($8C1E),$02,$08) | Up
. | "#CALL(get_key(#PEEK($8C1F), #PEEK($8C1E)))" }
. { #N(#PEEK($8C21)) | #EVAL(#PEEK($8C20),$02,$08) | Up-Right | - }
. { #N(#PEEK($8C23)) | #EVAL(#PEEK($8C22),$02,$08) | Right
. | "#CALL(get_key(#PEEK($8C23), #PEEK($8C22)))" }
. { #N(#PEEK($8C25)) | #EVAL(#PEEK($8C24),$02,$08) | Down-Right | - }
. { #N(#PEEK($8C27)) | #EVAL(#PEEK($8C26),$02,$08) | Down
. | "#CALL(get_key(#PEEK($8C27), #PEEK($8C26)))" }
. { #N(#PEEK($8C29)) | #EVAL(#PEEK($8C28),$02,$08) | Down-Left | - }
. { #N(#PEEK($8C2B)) | #EVAL(#PEEK($8C2A),$02,$08) | Left
. | "#CALL(get_key(#PEEK($8C2B), #PEEK($8C2A)))" }
. { #N(#PEEK($8C2D)) | #EVAL(#PEEK($8C2C),$02,$08) | Up-Left | - }
. { #N(#PEEK($8C2F)) | #EVAL(#PEEK($8C2E),$02,$08) | Fire
. | "#CALL(get_key(#PEEK($8C2F), #PEEK($8C2E)))" }
. TABLE#

g $8C30 Sinclair Joystick #1
@ $8C30 label=Sinclair_1
D $8C30 See #R$8E3A for key mappings.
N $8C30 Note the Sinclair joystick maps directional movements and fire to keys.
B $8C30,$12,$02 #TABLE(default,centre,centre,centre,centre)
. { =h Port Number | =h Bit | =h Action | =h Key }
. { #N(#PEEK($8C31)) | #EVAL(#PEEK($8C30),$02,$08) | Up
. | "#CALL(get_key(#PEEK($8C31), #PEEK($8C30)))" }
. { #N(#PEEK($8C33)) | #EVAL(#PEEK($8C32),$02,$08) | Up-Right | - }
. { #N(#PEEK($8C35)) | #EVAL(#PEEK($8C34),$02,$08) | Right
. | "#CALL(get_key(#PEEK($8C35), #PEEK($8C34)))" }
. { #N(#PEEK($8C37)) | #EVAL(#PEEK($8C36),$02,$08) | Down-Right | - }
. { #N(#PEEK($8C39)) | #EVAL(#PEEK($8C38),$02,$08) | Down
. | "#CALL(get_key(#PEEK($8C39), #PEEK($8C38)))" }
. { #N(#PEEK($8C3B)) | #EVAL(#PEEK($8C3A),$02,$08) | Down-Left | - }
. { #N(#PEEK($8C3D)) | #EVAL(#PEEK($8C3C),$02,$08) | Left
. | "#CALL(get_key(#PEEK($8C3D), #PEEK($8C3C)))" }
. { #N(#PEEK($8C3F)) | #EVAL(#PEEK($8C3E),$02,$08) | Up-Left | - }
. { #N(#PEEK($8C41)) | #EVAL(#PEEK($8C40),$02,$08) | Fire
. | "#CALL(get_key(#PEEK($8C41), #PEEK($8C40)))" }
. TABLE#

g $8C42 Kempston Joystick
@ $8C42 label=Kempston
D $8C42 Used by the routines at #R$8B1F and #R$8CDB.
B $8C42,$12,$02 #TABLE(default,centre,centre,centre,centre)
. { =h Port Number | =h Bit | =h Action | =h Joystick }
. { #N(#PEEK($8C43)) | #EVAL(#PEEK($8C42),$02,$08) | Up
. | "#CALL(get_kempston(#PEEK($8C43), #PEEK($8C42)))" }
. { #N(#PEEK($8C45)) | #EVAL(#PEEK($8C44),$02,$08) | Up-Right | - }
. { #N(#PEEK($8C47)) | #EVAL(#PEEK($8C46),$02,$08) | Right
. | "#CALL(get_kempston(#PEEK($8C47), #PEEK($8C46)))" }
. { #N(#PEEK($8C49)) | #EVAL(#PEEK($8C48),$02,$08) | Down-Right | - }
. { #N(#PEEK($8C4B)) | #EVAL(#PEEK($8C4A),$02,$08) | Down
. | "#CALL(get_kempston(#PEEK($8C4B), #PEEK($8C4A)))" }
. { #N(#PEEK($8C4D)) | #EVAL(#PEEK($8C4C),$02,$08) | Down-Left | - }
. { #N(#PEEK($8C4F)) | #EVAL(#PEEK($8C4E),$02,$08) | Left
. | "#CALL(get_kempston(#PEEK($8C4F), #PEEK($8C4E)))" }
. { #N(#PEEK($8C51)) | #EVAL(#PEEK($8C50),$02,$08) | Up-Left | - }
. { #N(#PEEK($8C53)) | #EVAL(#PEEK($8C52),$02,$08) | Fire
. | "#CALL(get_kempston(#PEEK($8C53), #PEEK($8C52)))" }
. TABLE#

c $8C54 Game Settings
@ $8C54 label=Game_Settings_Main
D $8C54 The main settings page, used for directing to the controls for 1UP and
. 2UP, and turning the sound on or off.
  $8C54,$03 Call #R$8E4C.
  $8C57,$09 Point to #R$8E6B and call #R$92E4.
  $8C60,$09 Point to #R$8E8C and call #R$92E4.
  $8C69,$09 Point to #R$8E99 and call #R$92E4.
  $8C72,$09 Point to #R$8EA6 and call #R$92E4.
  $8C7B,$09 Point to #R$8EB3 and call #R$92E4.
  $8C84,$09 Point to #R$8EC6 and call #R$92E4.
N $8C8D Does the player want to change 1UP's input method?
@ $8C8D label=Game_Settings_1UP
  $8C8D,$05 Check if "1" key is pressed.
  $8C92,$03 Jump to #R$8C9E if it isn't.
  $8C95,$06 Write #R$8BD2 to *#R$8E69.
  $8C9B,$03 Jump to #R$8CDB.
N $8C9E Does the player want to change 2UP's input method?
@ $8C9E label=Game_Settings_2UP
  $8C9E,$05 Check if "2" key is pressed.
  $8CA3,$03 Jump to #R$8CAF if it isn't.
  $8CA6,$06 Write #R$8BE6 to *#R$8E69.
  $8CAC,$03 Jump to #R$8CDB.
N $8CAF Does the player want to exit the settings page and go back to the demo
. mode?
@ $8CAF label=Game_Settings_Exit
  $8CAF,$05 Check if "E" key is pressed.
  $8CB4,$03 Jump to #R$8CDA if it is.
N $8CB7 Does the player want to turn the sound on?
@ $8CB7 label=Game_Settings_Sound_On
  $8CB7,$05 Check if "3" key is pressed.
  $8CBC,$03 Jump to #R$8CC7 if it isn't.
  $8CBF,$05 Write #N$01 to *#R$B2FA.
  $8CC4,$03 Jump to #R$8CDA.
N $8CC7 Does the player want to turn the sound off?
@ $8CC7 label=Game_Settings_Sound_Off
  $8CC7,$05 Check if "4" key is pressed.
  $8CCC,$03 Jump to #R$8CD7 if it isn't.
  $8CCF,$05 Write #N$00 to *#R$B2FA.
  $8CD4,$03 Jump to #R$8CDA.
N $8CD7 None of the option keys were pressed, so keep checking.
@ $8CD7 label=Game_Settings_End
  $8CD7,$03 Jump to #R$8C8D.
N $8CDA An option has been dealt with, so leave the settings page.
@ $8CDA label=Game_Settings_Return
  $8CDA,$01 Return.

c $8CDB Game Control Settings
@ $8CDB label=Game_Settings_Controls
D $8CDB The player controls menu. Used for either player, references the
. currently targeted player at #R$8E69.
  $8CDB,$03 Call #R$8E4C.
  $8CDE,$09 Point to #R$8ED6 and call #R$92E4.
  $8CE7,$09 Point to #R$8EF4 and call #R$92E4.
  $8CF0,$09 Point to #R$8F0F and call #R$92E4.
  $8CF9,$09 Point to #R$8F2A and call #R$92E4.
  $8D02,$09 Point to #R$8F41 and call #R$92E4.
  $8D0B,$09 Point to #R$8F59 and call #R$92E4.
  $8D14,$06 Call #R$8E42 twice, so one key press isn't read as two.
N $8D1A Does the player want to revert to the default control method?
@ $8D1A label=Game_Controls_Defaults
  $8D1A,$05 Check if "1" key is pressed.
  $8D1F,$03 Jump to #R$8D25 if it isn't.
  $8D22,$03 Jump to #R$8D57.
N $8D25 Change player to use "Sinclair Joystick #1"?
@ $8D25 label=Game_Controls_Sinclair_1
  $8D25,$05 Check if "2" key is pressed.
  $8D2A,$03 Jump to #R$8D30 if it isn't.
  $8D2D,$03 Jump to #R$8D75.
N $8D30 Change player to use "Sinclair Joystick #2"?
@ $8D30 label=Game_Controls_Sinclair_2
  $8D30,$05 Check if "3" key is pressed.
  $8D35,$03 Jump to #R$8D3B if it isn't.
  $8D38,$03 Jump to #R$8D81.
N $8D3B Change player to use "Kempston" joystick?
@ $8D3B label=Game_Controls_Kempston
  $8D3B,$05 Check if "5" key is pressed.
  $8D40,$03 Jump to #R$8D46 if it isn't.
  $8D43,$03 Jump to #R$8D8D.
N $8D46 Redefine keys for player.
@ $8D46 label=Game_Controls_Keyboard
  $8D46,$05 Check if "4" key is pressed.
  $8D4B,$03 Jump to #R$8D1A if it isn't.
  $8D4E,$06 Call #R$8E42 twice, so one key press isn't read as two.
  $8D54,$03 Jump to #R$8D99.
N $8D57 Set the keyboard controls for the player back to the defaults.
@ $8D57 label=Game_Controls_Set_Default
  $8D57,$09 Compare *#R$8E69 with #R$8BD2.
  $8D60,$03 Jump to #R$8D6C if this is for 2UP.
  $8D63,$06 Write #R$8BFA to *#R$8BD2.
  $8D69,$03 Jump to #R$8CDA.
N $8D6C 2UP is being altered, so restore their default keys instead.
@ $8D6C label=Game_Controls_Set_Default_2UP
  $8D6C,$06 Write #R$8C0C to *#R$8BE6.
  $8D72,$03 Jump to #R$8CDA.

N $8D75 Set the player to use Sinclair Joystick #1.
@ $8D75 label=Game_Controls_Set_Sinclair_1
  $8D75,$03 Point #REGhl at the current player's controls, using *#R$8E69.
  $8D78,$06 Set their controls to #R$8C30.
  $8D7E,$03 Jump to #R$8CDA.

N $8D81 Set the player to use Sinclair Joystick #2.
@ $8D81 label=Game_Controls_Set_Sinclair_2
  $8D81,$03 Point #REGhl at the current player's controls, using *#R$8E69.
  $8D84,$06 Set their controls to #R$8C1E.
  $8D8A,$03 Jump to #R$8CDA.

N $8D8D Set the player to use Kempston Joystick.
@ $8D8D label=Game_Controls_Set_Kempston
  $8D8D,$03 Point #REGhl at the current player's controls, using *#R$8E69.
  $8D90,$06 Set their controls to #R$8C42.
  $8D96,$03 Jump to #R$8CDA.

c $8D99 Game Settings - Redefine Keys
@ $8D99 label=Game_Settings_Keys
D $8D99 Asks the player for a key for each direction and for fire.
  $8D99,$03 Call #R$8E4C.
N $8D9C Print the instructions.
  $8D9C,$09 Point to #R$8F6B and call #R$92E4.
  $8DA5,$09 Point to #R$8F89 and call #R$92E4.
  $8DAE,$09 Point to #R$8FA7 and call #R$92E4.
N $8DB7 Set that this player should use the "redefined keys" for their input.
  $8DB7,$07 Point #REGhl and #REGde at the current player's controls, using
. *#R$8E69.
  $8DBE,$02 Point #REGde at their redefined keys, which come next.
  $8DC0,$03 Set their controls to #R$8BD4 or #R$8BE8.
N $8DC3 Ask for each key in turn.
  $8DC3,$06 Point to #R$8FBB and call #R$8DFC.
  $8DC9,$06 Point to #R$8FBE and call #R$8DFC.
  $8DCF,$06 Point to #R$8FC7 and call #R$8DFC.
  $8DD5,$06 Point to #R$8FCD and call #R$8DFC.
  $8DDB,$06 Point to #R$8FD8 and call #R$8DFC.
  $8DE1,$06 Point to #R$8FDD and call #R$8DFC.
  $8DE7,$06 Point to #R$8FE7 and call #R$8DFC.
  $8DED,$06 Point to #R$8FEC and call #R$8DFC.
  $8DF3,$06 Point to #R$8FF4 and call #R$8DFC.
  $8DF9,$03 Jump to #R$8CDA.
N $8DFC Ask for one key, and write it to the player's redefined keys.
@ $8DFC label=Redefine_Key
  $8DFC,$01 Stash the address for this key on the stack.
  $8DFD,$07 Call #R$92E4 to print which key to press.
  $8E04,$02 Restore the address from the stack, but leave it there.
  $8E06,$03 Call #R$8E22.
  $8E09,$01 Restore the address from the stack.
  $8E0A,$06 Write the key's bit and port, and move on to the next key.
  $8E10,$01 Stash the address for the next key on the stack.
  $8E11,$09 Print spaces over the message.
  $8E1A,$06 Call #R$8E42 twice, so one key press isn't read as two.
  $8E20,$01 Restore the address for the next key from the stack.
  $8E21,$01 Return.
N $8E22 Wait for a key to be pressed.
@ $8E22 label=Get_Key
  $8E22,$03 Point #REGde at the ports in #R$8E3A.
  $8E25,$02 Set a counter for the #N$08 half rows of the keyboard.
N $8E27 Each pass tests one half row, until a pressed key is found.
@ $8E27 label=Get_Key_Loop
  $8E27,$03 Read this half row of the keyboard.
M $8E2A,$03 Find out which keys are being pressed.
  $8E2A,$01 Flip the bits so that a pressed key is set.
  $8E2B,$02,b$01 Keep only bits 0-4.
  $8E2D,$03 Jump to #R$8E36 if there are any.
  $8E30,$01 Move on to the next half row.
  $8E31,$02 Repeat for all of the half rows.
  $8E33,$03 Nothing is being pressed, so jump to #R$8E22 to try again.
N $8E36 Return the bit in #REGl and the port in #REGh.
@ $8E36 label=Store_Key
  $8E36,$01 Store the bit in #REGl.
  $8E37,$02 Store the port in #REGh.
  $8E39,$01 Return.

N $8E3A The keyboard is split into 8 sections - 4 'half rows' on each side, and
. each with a unique port number.
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FE | CAPS SHIFT | Z | X | C | V }
. { #N$FD | A | S | D | F | G }
. { #N$FB | Q | W | E | R | T }
. { #N$F7 | 1 | 2 | 3 | 4 | 5 }
. { #N$EF | 0 | 9 | 8 | 7 | 6 }
. { #N$DF | P | O | I | U | Y }
. { #N$BF | ENTER | L | K | J | H }
. { #N$7F | SPACE | SYMBOL SHIFT | M | N | B }
. TABLE#
@ $8E3A label=Key_Data
B $8E3A,$08 Key data.

c $8E42 Short Delay
@ $8E42 label=Settings_Delay
D $8E42 Pauses briefly, so one key press isn't read twice.
  $8E42,$03 Set a counter of #N$EA60.
N $8E45 This does nothing except waste time.
@ $8E45 label=Settings_Delay_Loop
  $8E45,$06 Count down to zero.
  $8E4B,$01 Return.

c $8E4C Clear Screen Buffer
@ $8E4C label=Clear_Screen
D $8E4C Blanks the screen buffer and resets the attribute buffer.
  $8E4C,$0E Write #N$00 to all #N$1800 bytes of the screen buffer.
  $8E5A,$0E Write #COLOUR$0D to all #N$0300 bytes of the attribute buffer.
  $8E68,$01 Return.

w $8E69 Current Player Being Altered
@ $8E69 label=Current_Player_Settings
D $8E69 Will hold either;
. #TABLE(default,centre,centre)
. { =h #R$8BD2 | #N$8BD2 }
. { =h #R$8BE6 | #N$8BE6 }
. TABLE#
  $8E69,$02

t $8E6B Messaging: "Player 1 Controls"
@ $8E6B label=Text_1UP_Controls
  $8E6B,$21,$20:$01 "#STR(#PC)".

t $8E8C Messaging: "Player 2 Controls"
@ $8E8C label=Text_2UP_Controls
  $8E8C,$0D,$0C:$01 "#STR(#PC)".

t $8E99 Messaging: "Sound On"
@ $8E99 label=Text_Sound_On
  $8E99,$0D,$0C:$01 "#STR(#PC)".

t $8EA6 Messaging: "Sound Off"
@ $8EA6 label=Text_Sound_Off
  $8EA6,$0D,$0C:$01 "#STR(#PC)".

t $8EB3 Messaging: "Options Type"
@ $8EB3 label=Text_Options_Type
  $8EB3,$13,$12:$01 "#STR(#PC)".

t $8EC6 Messaging: "Exit"
@ $8EC6 label=Text_Exit
  $8EC6,$10,$0F:$01 "#STR(#PC)".

t $8ED6 Messaging: "Default Keyboard"
@ $8ED6 label=Text_Default_Layout
  $8ED6,$1E,$1D:$01 "#STR(#PC)".

t $8EF4 Messaging: "Port 1 Sinclair"
@ $8EF4 label=Text_Port_1_Sinclair
  $8EF4,$1B,$1A:$01 "#STR(#PC)".

t $8F0F Messaging: "Port 2 Sinclair"
@ $8F0F label=Text_Port_2_Sinclair
  $8F0F,$1B,$1A:$01 "#STR(#PC)".

t $8F2A Messaging: "Reconfigure Keyboard"
@ $8F2A label=Text_Reconfigure_Keyboard
  $8F2A,$17,$16:$01 "#STR(#PC)".

t $8F41 Messaging: "Kempston"
@ $8F41 label=Text_Kempston
  $8F41,$18,$17:$01 "#STR(#PC)".

t $8F59 Messaging: "Choose Control Type"
@ $8F59 label=Text_Choose_Control_Type
  $8F59,$12,$11:$01 "#STR(#PC)".

t $8F6B Messaging: "Change Keys" Line 1
@ $8F6B label=Text_Change_Keys_Line_1
  $8F6B,$1E,$1D:$01 "#STR(#PC)".

t $8F89 Messaging: "Change Keys" Line 2
@ $8F89 label=Text_Change_Keys_Line_2
  $8F89,$1E,$1D:$01 "#STR(#PC)".

t $8FA7 Messaging: "Change Keys" Line 3
@ $8FA7 label=Text_Change_Keys_Line_3
  $8FA7,$14,$13:$01 "#STR(#PC)".

t $8FBB Messaging: "Up"
@ $8FBB label=Text_Up
  $8FBB,$03,$02:$01 "#STR(#PC)".

t $8FBE Messaging: "Up-Right"
@ $8FBE label=Text_Up_Right
  $8FBE,$09,$08:$01 "#STR(#PC)".

t $8FC7 Messaging: "Right"
@ $8FC7 label=Text_Right
  $8FC7,$06,$05:$01 "#STR(#PC)".

t $8FCD Messaging: "Down-Right"
@ $8FCD label=Text_Down_Right
  $8FCD,$0B,$0A:$01 "#STR(#PC)".

t $8FD8 Messaging: "Down"
@ $8FD8 label=Text_Down
  $8FD8,$05,$04:$01 "#STR(#PC)".

t $8FDD Messaging: "Down-Left"
@ $8FDD label=Text_Down_Left
  $8FDD,$0A,$09:$01 "#STR(#PC)".

t $8FE7 Messaging: "Left"
@ $8FE7 label=Text_Left
  $8FE7,$05,$04:$01 "#STR(#PC)".

t $8FEC Messaging: "Up-Left"
@ $8FEC label=Text_Up_Left
  $8FEC,$08,$07:$01 "#STR(#PC)".

t $8FF4 Messaging: "Fire"
@ $8FF4 label=Text_Fire
  $8FF4,$0C,$0B:$01 "#STR(#PC)".

t $9000 Messaging: "Blank" Text
@ $9000 label=Text_Blank_Key
  $9000,$0D,$0C:$01 "#STR(#PC)".

g $900D Kempston Flag
@ $900D label=Flag_Kempston
D $900D Set by #R$8B1F when the controls being read are a Kempston joystick.
  $900D,$01

c $900E Update Yin-Yangs
@ $900E label=Yin_Yang_1UP
D $900E Adds any points just awarded to each player's total, and draws the
. yin-yangs for it.
N $900E Update 1UP.
  $900E,$07 Jump to #R$9057 if *#R$AA08 is zero, as 1UP has no points to add.
N $9015 Each half yin-yang counts as one.
  $9015,$05 Add this to *#R$AA01.
N $901A One half yin-yang.
  $901A,$04 Jump to #R$9028 if the total isn't #N$01.
  $901E,$09 Call #R$9255 to print #R$92AA.
  $9027,$01 Return.
N $9028 One full yin-yang.
@ $9028 label=Yin_Yang_1UP_Test_Two
  $9028,$04 Jump to #R$9036 if the total isn't #N$02.
  $902C,$09 Call #R$9255 to print #R$928A.
  $9035,$01 Return.
N $9036 One full yin-yang, and one half.
@ $9036 label=Yin_Yang_1UP_Test_Three
  $9036,$04 Jump to #R$904D if the total isn't #N$03.
  $903A,$09 Call #R$9255 to print #R$928A.
  $9043,$09 Call #R$9255 to print #R$92AA next to it.
  $904C,$01 Return.
N $904D Two full yin-yangs. The first one is already on the screen.
@ $904D label=Yin_Yang_1UP_Four
  $904D,$09 Call #R$9255 to print #R$928A.
  $9056,$01 Return.
N $9057 Now do the same for 2UP.
N $9057 See #POKE(cpu_doesnt_score,CPU doesn't score).
@ $9057 label=Yin_Yang_2UP
  $9057,$05 Return if *#R$AA48 is zero, as 2UP has no points to add.
N $905C Each half yin-yang counts as one.
  $905C,$05 Add this to *#R$AA41.
N $9061 One half yin-yang.
  $9061,$04 Jump to #R$906F if the total isn't #N$01.
  $9065,$09 Call #R$9255 to print #R$92AA.
  $906E,$01 Return.
N $906F One full yin-yang.
@ $906F label=Yin_Yang_2UP_Test_Two
  $906F,$04 Jump to #R$907D if the total isn't #N$02.
  $9073,$09 Call #R$9255 to print #R$928A.
  $907C,$01 Return.
N $907D One full yin-yang, and one half.
@ $907D label=Yin_Yang_2UP_Test_Three
  $907D,$04 Jump to #R$9094 if the total isn't #N$03.
  $9081,$09 Call #R$9255 to print #R$928A.
  $908A,$09 Call #R$9255 to print #R$92AA next to it.
  $9093,$01 Return.
N $9094 Two full yin-yangs. The first one is already on the screen.
@ $9094 label=Yin_Yang_2UP_Four
  $9094,$09 Call #R$9255 to print #R$928A.
  $909D,$01 Return.

c $909E New Round
@ $909E label=New_Round
D $909E Clears both players' yin-yangs, ready for a new round.
  $909E,$0D Write #N$00 to;
. #LIST
. { *#R$AA01 }
. { *#R$AA41 }
. { *#R$AA02 }
. { *#R$AA42 }
. LIST#
N $90AB Print spaces over all of the yin-yangs. Each one is two rows tall.
  $90AB,$09 Clear the top row for 1UP, using #R$B060($B064).
  $90B4,$09 Clear the bottom row for 1UP.
  $90BD,$09 Clear the top row for 2UP.
  $90C6,$09 Clear the bottom row for 2UP.
  $90CF,$01 Return.

c $90D0 Intro Music
@ $90D0 label=Intro_Music_Port
D $90D0 Plays the intro music, unless the sound is turned off.
B $90D0,b$01 The border is #INK$05. Bits 3 and 4 are set for the sound.
N $90D1 #HTML(#AUDIO0(intro-music.wav)(#INCLUDE(IntroMusic)))
@ $90D1 label=Intro_Music
  $90D1,$01 Disable interrupts.
  $90D2,$05 Return if *#R$B2FA shows the sound is turned off.
  $90D7,$03 Fetch *#R$90D0.
  $90DA,$02,b$01 Keep only bits 0-4.
  $90DC,$01 Store this in #REGh, for turning the speaker on.
  $90DD,$02,b$01 Keep only bits 0-2, the border colour.
  $90DF,$01 Store this in #REGl, for turning the speaker off.
  $90E0,$04 Point #REGix at #R$9128.
N $90E4 Fetch the next note. The first two bytes are its pitch delay and the
. last two are its length.
@ $90E4 label=Intro_Music_Loop
  $90E4,$06 Fetch the low byte of the pitch, and return if it's zero as the
. music has finished.
  $90EA,$07 Fetch the high byte of the pitch, so it's all in #REGbc.
  $90F1,$0A Fetch the length into #REGde, and move on to the next note.
  $90FB,$04 Jump to #R$910D if the high byte of the pitch isn't zero.
  $90FF,$04 Jump to #R$910D unless the pitch is #N($0001,$04,$04), which is a
. rest.
N $9103 This is a rest, so wait without making a sound.
  $9103,$03 Set a counter of #N$0AF4.
N $9106 A rest always lasts for the same time, as the length of the note isn't
. used.
@ $9106 label=Intro_Music_Delay
  $9106,$05 Count down to zero.
  $910B,$02 Jump to #R$90E4.
N $910D Play the note, by turning the speaker on and off. The pitch is how long
. to wait each time.
@ $910D label=Intro_Music_Play
  $910D,$01 Stash the pitch on the stack.
  $910E,$03 Turn the speaker on, using #REGh.
N $9111 The speaker is on for the whole of this delay. A longer delay makes a
. lower note.
@ $9111 label=Intro_Music_On_Delay
  $9111,$05 Count the pitch down to zero.
  $9116,$03 Turn the speaker off, using #REGl.
  $9119,$02 Restore the pitch from the stack, but leave it there.
N $911B The speaker is off for just as long as it was on.
@ $911B label=Intro_Music_Off_Delay
  $911B,$05 Count the pitch down to zero again.
  $9120,$01 Restore the pitch from the stack.
  $9121,$05 Take one off the length, and jump to #R$910D until the note has
. finished.
  $9126,$02 Jump to #R$90E4.
N $9128 Four bytes for each note, ending with #N$00.
@ $9128 label=Intro_Music_Data
B $9128,$A8,$04
B $91D0,$01 Terminator.
N $91D1 A copy of part of #R$685A(#N$68D1), which nothing uses.
B $91D1,$2F

c $9200 Draw Background
@ $9200 label=Draw_Background
D $9200 Draws a background and copies the play area to #R$8000.
R $9200 A Background to display
  $9200,$06 Write the background to *#R$5F00, and call #R$5F22 to draw it.
N $9206 Copy the play area to the shadow buffer.
  $9206,$05 Call #R$C203 to point #REGhl at pixel row #N($48), which is #N$4820
. (screen buffer).
  $920B,$02 Set a counter for #N$40 pixel rows.
  $920D,$03 Point #REGde at #R$8000.
N $9210 Each pass copies one pixel row.
@ $9210 label=Draw_Background_Loop
  $9210,$03 Stash the screen address, the shadow buffer address and the counter
. on the stack.
  $9213,$05 Copy one pixel row, which is #N$20 bytes.
  $9218,$03 Restore the counter, the shadow buffer address and the screen
. address from the stack.
  $921B,$03 Call #R$9229 to move down one pixel row on the screen.
  $921E,$08 Move down one row in the shadow buffer too.
  $9226,$02 Repeat for all of the rows.
  $9228,$01 Return.

c $9229 Screen Address One Pixel Below
@ $9229 label=Screen_Address_One_Pixel_Below
D $9229 Moves a screen buffer address down by one pixel row.
R $9229 HL Screen buffer address
R $9229 O:HL Screen buffer address one pixel row below
  $9229,$02 Move down one pixel row, and copy the high byte to #REGa.
  $922B,$02,b$01 Keep only bits 0-2.
  $922D,$02 Jump to #R$9239 if this is still the same character row.
  $922F,$04 Add #N$20 to the low byte, to move to the next character row.
  $9233,$02 Jump to #R$9239 if that's in the next third of the screen.
  $9235,$04 Subtract #N$08 from the high byte, to stay in the same third.
N $9239 #REGhl is now one pixel row further down the screen.
@ $9239 label=Screen_Address_One_Pixel_Below_Return
  $9239,$01 Return.

c $923A Print Character
@ $923A label=Print_Character
D $923A Prints one character, using the font in the ROM at
. #SKOOLKID$3D00(CHARSET).
R $923A A Character
R $923A HL Screen buffer address
  $923A,$01 Stash the screen address on the stack.
  $923B,$02 Subtract #N($20), as the font starts with a space.
  $923D,$06 Multiply this by #N($08), the number of bytes in each character.
  $9243,$04 Add the start of the font, to point #REGhl at the character.
  $9247,$01 Restore the screen address from the stack.
  $9248,$02 Set a counter for #N$08 pixel rows.
N $924A Each pass prints one pixel row of the character.
@ $924A label=Print_Character_Loop
  $924A,$02 Copy one row to the screen.
  $924C,$01 Move on to the next row of the character.
  $924D,$05 Move the screen address down one pixel row, using #R$9229.
  $9252,$02 Repeat for all of the rows.
  $9254,$01 Return.

c $9255 Print Yin-Yang
@ $9255 label=Yin_Yang_Copy
D $9255 Prints a yin-yang, which is two tiles wide and two tiles tall.
. #TABLE(default,centre,centre,centre)
. { =h #REGde | =h,c2 Yin-yang UDG }
. { #R$92AA($92AA) | =c2 Half }
. { #R$928A($928A) | =c2 Full }
. { =h #REGhl | =h,c2 Screen Position }
. { #N$0108 | 1 | 8 }
. { #N$0408 | 4 | 8 }
. { #N$1A08 | 26 | 8 }
. { #N$1D08 | 29 | 8 }
. TABLE#
R $9255 DE Yin-yang UDG
R $9255 HL Screen coordinates
  $9255,$05 Stash the UDG address and the screen coordinates on the stack, and
. call #R$92CA to print the top left tile.
  $925A,$03 Restore both from the stack, but leave the coordinates there.
  $925D,$01 Move right by one character.
  $925E,$07 Move on to the next tile, and stash its address on the stack.
  $9265,$03 Call #R$92CA to print the top right tile.
  $9268,$03 Restore both from the stack, but leave the coordinates there.
  $926B,$04 Move down by #N$08 pixel rows.
  $926F,$07 Move on to the next tile, and stash its address on the stack.
  $9276,$03 Call #R$92CA to print the bottom left tile.
  $9279,$02 Restore both from the stack.
  $927B,$05 Move right by one character, and down by #N$08 pixel rows.
  $9280,$06 Move on to the last tile.
  $9286,$03 Call #R$92CA to print the bottom right tile.
  $9289,$01 Return.
N $928A Full yin-yang UDG.
@ $928A label=Yin_Yang_UDG_Full
B $928A,$20,$08 #UDGARRAY$02,scale=$04((#PC)-(#PC+$1C)-$08)(full-yin-yang)
N $92AA Half yin-yang UDG.
@ $92AA label=Yin_Yang_UDG_Half
B $92AA,$20,$08 #UDGARRAY$02,scale=$04((#PC)-(#PC+$1C)-$08)(half-yin-yang)
N $92CA Print one tile.
@ $92CA label=Yin_Yang_Copy_Line
  $92CA,$02 Stash the tile address and the screen coordinates on the stack.
  $92CC,$04 Turn the pixel row into a screen address.
  $92D0,$05 Restore the coordinates from the stack, and add the column to the
. screen address.
  $92D5,$02 Restore the tile address from the stack into #REGhl, with the screen
. address in #REGde.
  $92D7,$02 Set a counter for #N$08 pixel rows.
N $92D9 Each pass prints one pixel row of the tile.
@ $92D9 label=Yin_Yang_Copy_Loop
  $92D9,$03 Copy one row to the screen, and move on to the next one.
  $92DC,$05 Call #R$9229 to move the screen address down one pixel row.
  $92E1,$02 Repeat for all of the rows.
  $92E3,$01 Return.

c $92E4 Print String
@ $92E4 label=Print_String
D $92E4 Prints a string which ends with #N$00.
R $92E4 DE Memory location of the string
R $92E4 HL X/Y position on screen
  $92E4,$02 Stash the string pointer and the position on the stack.
  $92E6,$04 Turn the pixel row into a screen address.
  $92EA,$05 Restore the position from the stack, and add the column to the
. screen address.
  $92EF,$01 Restore the string pointer from the stack.
N $92F0 Each pass prints one character.
@ $92F0 label=Print_String_Loop
  $92F0,$03 Fetch a character, and return if it's the end of the string.
  $92F3,$02 Stash the screen address and the string pointer on the stack.
  $92F5,$03 Call #R$923A.
  $92F8,$02 Restore the string pointer and the screen address from the stack.
  $92FA,$02 Move right by one character, and on to the next one in the string.
  $92FC,$03 Jump to #R$92F0.

c $92FF Expand Time Byte To ASCII
@ $92FF label=Time_Counter
D $92FF Turns the remaining time into five ASCII digits. The data here is the
. amount to take off for each digit. These are negative numbers, so that they
. can be added.
W $92FF,$02 Minus #N($2710), for the first digit.
W $9301,$02 Minus #N($03E8), for the second digit.
W $9303,$02 Minus #N($0064,$04,$04), for the third digit.
W $9305,$02 Minus #N($000A,$04,$04), for the fourth digit.
W $9307,$02 Minus #N($0001,$04,$04), for the last digit. This is the only one
. with a low byte of #N($FF), which ends the loop.
N $9309 Convert the time in #REGhl, and write the digits to the buffer at
. #REGix.
@ $9309 label=Process_Time
  $9309,$03 Stash #REGhl, #REGde and #REGbc on the stack.
  $930C,$03 Point #REGde at #R$92FF.
N $930F Each pass works out one digit.
@ $930F label=Process_Time_Loop
  $930F,$07 Fetch the amount for this digit into #REGbc, and stash the position
. in the table on the stack.
  $9316,$02 Start from the character before "0".
N $9318 The digit is the number of times the amount can be taken off.
@ $9318 label=Process_Time_Character
  $9318,$01 Move on to the next character.
  $9319,$02 Keep a copy of the time in #REGde.
  $931B,$03 Take the amount off, and jump to #R$9318 if there was enough time
. left.
  $931E,$01 Go back to the time before it went below zero.
  $931F,$05 Write the digit to the buffer, and move on to the next one.
  $9324,$01 Restore the position in the table from the stack.
  $9325,$03 Jump to #R$930F until the last digit is done.
  $9328,$03 Restore #REGbc, #REGde and #REGhl from the stack.
  $932B,$01 Return.

c $932C Process Remaining Time
@ $932C label=Time_Buffer
D $932C Prints the remaining time without any leading zeroes.
R $932C DE Where to print it
R $932C HL Remaining time
N $932C The time is written here before it's printed.
T $932C,$06,$05:$01 Five digits, and a terminator.
S $9332,$04 Not used, as the buffer only needs six bytes.
N $9336 The routine starts here, after its buffer.
@ $9336 label=Process_Print_Time
  $9336,$01 Stash the screen position on the stack.
  $9337,$07 Call #R$9309 to write the digits to #R$932C.
  $933E,$06 Write a terminator after the last digit.
  $9344,$01 Restore the screen position from the stack.
N $9345 Replace the leading zeroes with spaces.
  $9345,$03 Point #REGde at #R$932C.
N $9348 This also stops at the terminator, as that isn't "0" either.
@ $9348 label=Time_Zero_To_Spaces
  $9348,$06 Jump to #R$9355 if this character isn't "0".
  $934E,$03 Replace it with a space.
  $9351,$01 Move on to the next character.
  $9352,$03 Jump to #R$9348.
N $9355 If there's no time left then every digit is now a space, so put the last
. "0" back.
@ $9355 label=Time_Check_Last
  $9355,$09 Jump to #R$9361 if the last digit at #R$932C(#N$9330) isn't a space.
  $935E,$03 Write "0" to the last digit.
N $9361 The time is ready to print.
@ $9361 label=Print_Time_Screen
  $9361,$06 Point to #R$932C and call #R$92E4.
  $9367,$01 Return.

b $9368 Animation Data
@ $9368 label=Animation_Data
D $9368 The animation for each move, used by #R$95D4.
N $9368 Pointers to each animation. Entry #N$00 isn't used, and the last one
. marks the end of animation #N$1C.
W $9368,$02
W $936A,$38,$02 Animation #N((#PC-$9368)/$02):
. #R(#PEEK(#PC)+#PEEK(#PC+$01)*$0100).
W $93A2,$02 End of the last animation.
N $93A4 Each step of an animation is four bytes.
. #TABLE(default,centre,centre)
. { =h Byte | =h Meaning }
. { #N$01 | How long to show the step for }
. { #N$02 | Frame }
. { #N$03 | Vertical movement }
. { #N$04 | Horizontal movement }
. TABLE#
@ $93A4 label=Animation_Stand
  $93A4,$04,$04 Animation #N$01: stand.
@ $93A8 label=Animation_Walk_Forwards
  $93A8,$54,$04 Animation #N$02: walk forwards.
@ $93FC label=Animation_Walk_Backwards
  $93FC,$54,$04 Animation #N$03: walk backwards.
@ $9450 label=Animation_Crouch
  $9450,$04,$04 Animation #N$04: crouch.
@ $9454 label=Animation_Jump
  $9454,$24,$04 Animation #N$05: jump.
@ $9478 label=Animation_Punch
  $9478,$0C,$04 Animation #N$06: punch.
@ $9484 label=Animation_Low_Punch
  $9484,$04,$04 Animation #N$07: low punch.
@ $9488 label=Animation_Somersault_Backwards
  $9488,$24,$04 Animation #N$08: somersault backwards.
@ $94AC label=Animation_Somersault_Forwards
  $94AC,$24,$04 Animation #N$09: somersault forwards.
@ $94D0 label=Animation_Low_Sweep
  $94D0,$08,$04 Animation #N$0A: low sweep.
@ $94D8 label=Animation_Low_Kick
  $94D8,$08,$04 Animation #N$0B: low kick.
@ $94E0 label=Animation_Kick
  $94E0,$0C,$04 Animation #N$0C: kick.
@ $94EC label=Animation_High_Kick
  $94EC,$0C,$04 Animation #N$0D: high kick.
@ $94F8 label=Animation_Flying_Kick
  $94F8,$28,$04 Animation #N$0E: flying kick.
@ $9520 label=Animation_Kick_Behind
  $9520,$0C,$04 Animation #N$0F: kick behind.
@ $952C label=Animation_Low_Sweep_Behind
  $952C,$10,$04 Animation #N$10: low sweep behind.
@ $953C label=Animation_Turning_Kick
  $953C,$10,$04 Animation #N$11: turning kick.
@ $954C label=Animation_Turn
  $954C,$04,$04 Animation #N$12: turn.
@ $9550 label=Animation_Low_Block
  $9550,$04,$04 Animation #N$13: low block.
@ $9554 label=Animation_High_Block
  $9554,$04,$04 Animation #N$14: high block.
@ $9558 label=Animation_End_Of_A_Turning_Kick
  $9558,$08,$04 Animation #N$15: end of a turning kick.
@ $9560 label=Animation_Fall_Backwards
  $9560,$20,$04 Animation #N$16: fall backwards.
@ $9580 label=Animation_Bow
  $9580,$14,$04 Animation #N$17: bow.
@ $9594 label=Animation_Short_Punch
  $9594,$0C,$04 Animation #N$18: short punch.
@ $95A0 label=Animation_Win_Or_Draw
  $95A0,$14,$04 Animation #N$19: win or draw.
@ $95B4 label=Animation_Fall_Forwards
  $95B4,$10,$04 Animation #N$1A: fall forwards.
@ $95C4 label=Animation_Double_Over
  $95C4,$0C,$04 Animation #N$1B: double over.
@ $95D0 label=Animation_Stand_Facing_The_Front
  $95D0,$04,$04 Animation #N$1C: stand facing the front.

c $95D4 Advance Animations
@ $95D4 label=Advance_Animations
D $95D4 Moves both fighters on to the next part of their animation.
  $95D4,$06 Call #R$95E1 using #R$AA16.
  $95DA,$06 Call #R$95E1 using #R$AA56.
  $95E0,$01 Return.
N $95E1 Advance one fighter's animation. #REGhl points to their "playing
. backwards" flag. The comments below give the 1UP addresses, but 2UP's are used
. in the same way.
@ $95E1 label=Advance_Animation
  $95E1,$04 Copy the flag to *#R$9743.
  $95E5,$06 Point #REGhl at the next animation (see #R$AA0C).
  $95EB,$03 Return if there isn't one.
  $95EE,$07 Jump to #R$96CE to start it if there's no current animation (see
. #R$AA0B).
N $95F5 The animation is already running, so see if it's time for the next step.
  $95F5,$06 Point #REGhl and #REGde at the step counter (see #R$AA10).
  $95FB,$07 Jump to #R$961A if the animation is playing backwards.
N $9602 Forwards, both counters count down to zero.
  $9602,$03 Jump to #R$9609 if this step has finished.
  $9605,$01 Decrease the step counter by one.
  $9606,$03 Jump to #R$9698.
N $9609 The step has finished, so move on to the next one.
@ $9609 label=Advance_Animation_Next_Step
  $9609,$06 Jump to #R$9613 if there are no steps left (see #R$AA0E).
  $960F,$01 Decrease the number of steps left by one.
  $9610,$03 Jump to #R$962B.
N $9613 That was the last step.
@ $9613 label=Advance_Animation_Finished
  $9613,$03 Set the "finished" flag (see #R$AA0D).
  $9616,$03 Clear the next animation (see #R$AA0C).
  $9619,$01 Return.
N $961A Backwards, both counters count up instead.
@ $961A label=Advance_Animation_Backwards
  $961A,$05 Jump to #R$9623 if the step counter has reached this step's full
. time (see #R$AA11).
  $961F,$01 Increase the step counter by one.
  $9620,$03 Jump to #R$9698.
N $9623 The step has finished, so move on to the previous one.
@ $9623 label=Advance_Animation_Previous_Step
  $9623,$07 Jump to #R$9613 if this was the animation's first step (see #R$AA0E
. and #R$AA0F).
  $962A,$01 Increase the number of steps left by one.
N $962B Point to the new step.
@ $962B label=Advance_Animation_Change_Step
  $962B,$06 Clear the copy of the current frame (see #R$AA13).
  $9631,$08 Fetch the low byte of the step pointer (see #R$AA14), and jump to
. #R$9642 if the animation is playing forwards.
  $9639,$09 Move the pointer back by four bytes and jump to #R$9649.
N $9642 The animation is playing forwards.
@ $9642 label=Advance_Animation_Change_Step_Forwards
  $9642,$07 Move the pointer on by four bytes.
N $9649 Set up the new step.
@ $9649 label=Advance_Animation_Start_Step
  $9649,$01 Stash the address of the step counter on the stack.
  $964A,$04 Fetch the step pointer into #REGhl.
  $964E,$03 Set the step counter to #N($01), for playing backwards.
  $9651,$07 Fetch how long to show the step for, and jump to #R$965C if the
. animation is playing backwards.
  $9658,$04 Set the step counter to one less than this instead.
N $965C The step counter is ready, so show the step's frame.
@ $965C label=Advance_Animation_Set_Frame
  $965C,$02 Store the step's full time (see #R$AA11).
  $965E,$06 Store the step's frame as both the current frame (see #R$AA12) and
. its copy (see #R$AA13).
N $9664 Copy nine pairs of bytes for this frame to #R$AA1A. The addresses are in
. the ROM, so the values are meaningless, but nothing else uses them.
  $9664,$08 Point #REGde at #R$AA1A, and #REGhl at #N$3100 plus the frame.
  $966C,$05 Write #N$09 to *#R$9744.
N $9671 Each pass copies one pair. The values for a frame are #N$3B bytes
. apart, as there are #N$3B frames.
@ $9671 label=Advance_Animation_Copy_Loop
  $9671,$03 Point #REGbc at #N$3900 plus the byte at #REGhl.
  $9674,$07 Copy the byte at #REGbc, and the one #N$0100 bytes after it.
  $967B,$09 Decrease *#R$9744 by one, and jump to #R$968B once it reaches zero.
  $9684,$07 Move #REGhl on by #N$3B bytes and jump to #R$9671.
N $968B Swap some of the pairs over if the fighter is facing left.
@ $968B label=Advance_Animation_Copy_Done
  $968B,$02 Fetch the address of the step counter from the stack, but leave it
. there.
  $968D,$0A Call #R$971E if the fighter is facing left (see #R$AA17).
  $9697,$01 Restore the address of the step counter from the stack.
N $9698 Move the fighter. This happens every time, not just when the step
. changes.
@ $9698 label=Advance_Animation_Move
  $9698,$08 Fetch the step pointer into #REGde (see #R$AA14).
  $96A0,$06 Combine the "playing backwards" flag with the direction (see
. #R$AA17), and write the result to *#R$9743. It's #N$01 if the horizontal
. movement needs to be reversed.
  $96A6,$06 Add the step's vertical movement to the vertical position (see
. #R$AA18).
  $96AC,$0B Fetch the horizontal movement into #REGb and the horizontal position
. into #REGa (see #R$AA19). Jump to #R$96BA if the movement isn't reversed.
  $96B7,$03 Subtract the movement and jump to #R$96BB.
N $96BA The movement isn't reversed.
@ $96BA label=Advance_Animation_Move_Right
  $96BA,$01 Add the movement.
N $96BB Keep the fighter on the screen.
@ $96BB label=Advance_Animation_Test_Edges
  $96BB,$03 Jump to #R$96C1. The carry flag is always clear here.
N $96BE #R$96C1 jumps back here when the fighter has gone past the left edge.
@ $96BE label=Advance_Animation_Left_Edge
  $96BE,$02 Write #N$00 to the horizontal position.
  $96C0,$01 Return.
N $96C1 Check both edges.
@ $96C1 label=Advance_Animation_Test_Right_Edge
  $96C1,$04 Jump to #R$96CC if the position is less than #N$5F.
  $96C5,$04 Jump to #R$96BE if it's #N$C8 or more, as the fighter has gone past
. the left edge.
  $96C9,$02 Write #N$5F to the horizontal position, as they've reached the right
. edge.
  $96CB,$01 Return.
N $96CC The position is fine as it is.
@ $96CC label=Advance_Animation_Store_Position
  $96CC,$01 Store the horizontal position.
  $96CD,$01 Return.
N $96CE Start a new animation. #REGhl points to the next animation (see
. #R$AA0C).
@ $96CE label=Start_Animation
  $96CE,$03 Make it the current animation too (see #R$AA0B).
  $96D1,$04 Clear the "finished" flag (see #R$AA0D).
  $96D5,$02 Stash the address of the number of steps left on the stack (see
. #R$AA0E).
  $96D7,$05 Point #REGde at the step pointer (see #R$AA14).
  $96DC,$05 Point #REGhl at the animation's entry in #R$9368.
  $96E1,$04 Fetch the address of its first step into #REGbc.
  $96E5,$04 Fetch the address of the animation after it into #REGhl.
  $96E9,$04 Work out the animation's length, and stash it on the stack.
  $96ED,$06 Jump to #R$96FC if the animation is playing forwards.
  $96F3,$09 Point #REGbc at the last step instead of the first.
N $96FC #REGbc now points at the first step to play, whichever the direction.
@ $96FC label=Start_Animation_Set_Step
  $96FC,$05 Store the step pointer.
  $9701,$0A Divide the length by four, to get the number of steps in #REGb.
  $970B,$01 Restore the address of the number of steps left from the stack.
  $970C,$02 Set the number of steps left to #N($00), for playing backwards.
  $970E,$06 Jump to #R$9717 if the animation is playing backwards.
  $9714,$03 Set the number of steps left to one less than the total.
N $9717 The number of steps left is ready for either direction.
@ $9717 label=Start_Animation_Set_Total
  $9717,$02 Store the total number of steps (see #R$AA0F).
  $9719,$02 Point #REGhl at the high byte of the step pointer, and #REGde at the
. step counter (see #R$AA10).
  $971B,$03 Jump to #R$9649.
N $971E The nine pairs are in three groups. Swap the first and last pair of each
. group. #REGhl points to the fighter's direction (see #R$AA17).
@ $971E label=Swap_Pairs
  $971E,$02 Point #REGhl just before #R$AA1A.
  $9720,$05 Write #N$03 to *#R$9744.
  $9725,$02 The last pair of each group is #N$04 bytes after the first.
N $9727 Each pass swaps one group. The middle pair of the group stays where it
. is.
@ $9727 label=Swap_Pairs_Loop
  $9727,$06 Point #REGde at the first pair, and #REGhl at the last pair.
  $972D,$05 Swap the first byte of each pair.
  $9732,$02 Move on to the second bytes.
  $9734,$05 Swap them too.
  $9739,$09 Decrease *#R$9744 by one, and jump to #R$9727 until it reaches zero.
  $9742,$01 Return.
N $9743 Set when the animation is playing backwards, and later when the
. horizontal movement needs to be reversed.
@ $9743 label=Animation_Reverse
B $9743,$01
N $9744 Counts the pairs being copied or swapped.
@ $9744 label=Animation_Pair_Counter
B $9744,$01

c $9745 Update Fight
@ $9745 label=Update_Fight
D $9745 Runs one pass of the fight, for both the game and the demo.
R $9745 O:F Sign flag set if a game was started or stopped, or the settings were opened
  $9745,$03 Call #R$9C6F.
  $9748,$03 Call #R$9ED2.
  $974B,$03 Call #R$9D29.
N $974E The sound effect is fetched twice, but the second one isn't needed.
  $974E,$09 Call #R$B15A with *#R$B150.
  $9757,$05 Call #R$97CB and return if a game was started or stopped.
N $975C Update 1UP, with 2UP as the opponent.
  $975C,$05 Write #N$40 to *#R$9C29.
  $9761,$05 Call #R$97BB with #REGc set to #N$00.
N $9766 Update 2UP, with 1UP as the opponent.
  $9766,$02 Set #REGc to #N$40.
  $9768,$04 Write #N$00 to *#R$9C29.
  $976C,$03 Call #R$97BB.
N $976F In a two player game the yin-yangs only show the points for the latest
. hit.
  $976F,$07 Jump to #R$978D if *#R$9C2C isn't #N$02.
  $9776,$06 Call #R$AF01 and jump to #R$9783 if one fighter has been hit.
  $977C,$07 Write #N$00 to;
. #LIST
. { *#R$AA08 }
. { *#R$AA48 }
. LIST#
N $9783 Update the yin-yangs on the screen, then clear both counts for the
. next hit.
@ $9783 label=Update_Fight_Yin_Yang
  $9783,$03 Call #R$900E.
  $9786,$07 Write #N$00 to;
. #LIST
. { *#R$AA01 }
. { *#R$AA41 }
. LIST#
N $978D Animate and draw both fighters.
@ $978D label=Update_Fight_Draw
  $978D,$03 Call #R$95D4.
  $9790,$03 Call #R$BF13.
N $9793 Deal with any animation which has just finished, first for 1UP.
  $9793,$02 Set #REGc to #N$00.
  $9795,$05 Write #N$40 to *#R$9C29.
  $979A,$03 Call #R$9AD7.
  $979D,$03 Call #R$9B9D.
N $97A0 Now do the same for 2UP.
  $97A0,$02 Set #REGc to #N$40.
  $97A2,$04 Write #N$00 to *#R$9C29.
  $97A6,$03 Call #R$9AD7.
  $97A9,$03 Call #R$9B9D.
  $97AC,$01 Return.
N $97AD Nothing uses this. It copies the positions of both fighters to where
. #R$9AD7 looks for them.
@ $97AD label=Unused_Copy_Positions
  $97AD,$06 Write *#R$AA19 to *#R$AA36.
  $97B3,$06 Write *#R$AA59 to *#R$AA76.
  $97B9,$01 Set #REGa to #N$00.
  $97BA,$01 Return.
N $97BB Updates one fighter. #REGc is #N$00 for 1UP or #N$40 for 2UP.
@ $97BB label=Update_Fighter
  $97BB,$03 Call #R$9B93.
  $97BE,$03 Call #R$9920.
  $97C1,$03 Call #R$9994.
  $97C4,$03 Call #R$9AA1.
  $97C7,$03 Call #R$9B9D.
  $97CA,$01 Return.
N $97CB Checks the keys for starting a game, or for quitting one.
@ $97CB label=Check_Game_Keys
  $97CB,$07 Jump to #R$9827 if *#R$9C2C shows a game is being played.
  $97D2,$02 Fetch a random number, which isn't used.
  $97D4,$08 Write #N$01 to;
. #LIST
. { *#R$AA46 }
. { *#R$AA06 }
. LIST#

N $97DC Does the player want to start a 1 player game?
  $97DC,$05 Check if "1" key is pressed.
  $97E1,$02 Jump to #R$97EF if it is.
  $97E3,$02 Read from the Kempston joystick.
  $97E5,$05 Jump to #R$9801 if bit 5 is set, as a Kempston joystick never sets
. it.
M $97EA,$05 Jump to #R$9801 if the fire button isn't being pressed.
  $97EA,$02,b$01 Keep only bit 4.
  $97EC,$03 Jump to #R$9801 if it's not set.
N $97EF Starts a 1 player game.
@ $97EF label=Start_1UP
  $97EF,$08 Write #N$01 to;
. #LIST
. { *#R$9C2C }
. { *#R$AA46 }
. LIST#
  $97F7,$04 Write #N$00 to *#R$AA06.
  $97FB,$03 Call #R$909E.
  $97FE,$02 Set #REGa to #N($80), to show that a game was started.
  $9800,$01 Return.

N $9801 Does the player want to start a 2 player game?
@ $9801 label=Check_Start_2UP
  $9801,$05 Check if "2" key is pressed.
  $9806,$02 Jump to #R$981A if it isn't.
N $9808 Starts a 2 player game.
@ $9808 label=Start_2UP
  $9808,$05 Write #N$02 to *#R$9C2C.
  $980D,$07 Write #N$00 to;
. #LIST
. { *#R$AA06 }
. { *#R$AA46 }
. LIST#
  $9814,$03 Call #R$909E.
  $9817,$02 Set #REGa to #N($80), to show that a game was started.
  $9819,$01 Return.

N $981A Does the player want to open the settings page?
@ $981A label=Check_Open_Settings
  $981A,$05 Check if "0" key is pressed.
  $981F,$02 Jump to #R$983D if it isn't.
  $9821,$03 Call #R$8C54.
  $9824,$02 Set #REGa to #N$80.
  $9826,$01 Return.

N $9827 Checks if "G" and "H" are being held to quit a game.
@ $9827 label=Check_Quit_Game
  $9827,$05 Check if "H" key is pressed.
  $982C,$02 Jump to #R$983D if it isn't.
  $982E,$05 Check if "G" key is pressed.
  $9833,$02 Jump to #R$983D if it isn't.
  $9835,$04 Write #N$00 to *#R$9C2C.
  $9839,$03 Set #REGa to #N($80), and set the sign flag to match.
  $983C,$01 Return.
N $983D No game is being started or stopped, so find out which move each fighter
. wants to make. Being hit comes before everything else.
@ $983D label=Request_1UP_Move
  $983D,$06 Jump to #R$9849 if *#R$AA03 is zero.
  $9843,$03 Write the fall to *#R$AA05.
  $9846,$03 Jump to #R$986E.
N $9849 1UP hasn't been hit.
@ $9849 label=Request_1UP_Move_Test_Computer
  $9849,$06 Jump to #R$9860 if *#R$AA06 shows a player is controlling 1UP.
N $984F Let the computer choose 1UP's move.
  $984F,$03 Call #R$AADC.
  $9852,$03 Call #R$AB0A.
  $9855,$03 Call #R$A090.
  $9858,$03 Call #R$AAF3.
  $985B,$03 Call #R$AB16.
  $985E,$02 Jump to #R$986E.
N $9860 Read 1UP's controls.
@ $9860 label=Request_1UP_Move_Controls
  $9860,$05 Call #R$8B1F with #REGa set to #N$01.
  $9865,$05 Call #R$98A0 with #REGc set to #N$00.
  $986A,$04 Write the move to *#R$AA05.
N $986E Now do the same for 2UP.
@ $986E label=Request_2UP_Move
  $986E,$06 Jump to #R$987A if *#R$AA43 is zero.
  $9874,$03 Write the fall to *#R$AA45.
  $9877,$02 Set #REGa to #N$01.
  $9879,$01 Return.
N $987A 2UP hasn't been hit.
@ $987A label=Request_2UP_Move_Test_Computer
  $987A,$06 Jump to #R$9891 if *#R$AA46 shows a player is controlling 2UP.
N $9880 Let the computer choose 2UP's move.
  $9880,$03 Call #R$AB22.
  $9883,$03 Call #R$AB50.
  $9886,$03 Call #R$A090.
  $9889,$03 Call #R$AB39.
  $988C,$03 Call #R$AB5C.
  $988F,$01 Set #REGa to #N$00.
  $9890,$01 Return.
N $9891 Read 2UP's controls.
@ $9891 label=Request_2UP_Move_Controls
  $9891,$05 Call #R$8B1F with #REGa set to #N$02.
  $9896,$05 Call #R$98A0 with #REGc set to #N$40.
  $989B,$04 Write the move to *#R$AA45.
  $989F,$01 Return.
N $98A0 Turn the controls in #REGa into a move. #REGhl is left pointing at the
. move.
@ $98A0 label=Controls_To_Move
  $98A0,$04 Jump to #R$98A6 if bit 5 isn't set.
  $98A4,$02 Set bit 4 (fire). #R$8B1F never sets bit 5, so this isn't used.
N $98A6 Only the directions and fire are needed to look up the move.
@ $98A6 label=Controls_To_Move_Fetch
  $98A6,$02,b$01 Keep only bits 0-4.
  $98A8,$07 Point #REGhl at the entry for these controls in #R$98DD.
  $98AF,$01 Stash it on the stack.
  $98B0,$0A Restore it from the stack, and return if the fighter is facing right
. (see #R$AA17).
  $98BA,$04 Use the entry from #R$98FE instead.
  $98BE,$01 Return.

c $98BF Print Player Count
@ $98BF label=Print_Player_Count
D $98BF Prints the player count from #R$9C2C, then the text at #R$B03E.
  $98BF,$08 Format one byte of the player count into the score buffer.
  $98C7,$03 Terminate the digit and turn a leading zero into a space.
  $98CA,$09 Print that digit at #N($0019,$04,$04).
  $98D3,$09 Print #R$B03E at #N$0319.
  $98DC,$01 Return.

b $98DD Control Moves
@ $98DD label=Control_Moves_Facing_Right
D $98DD The move for each combination of controls, used by #R$98A0. Bits 0-4 of
. the index are up, down, left, right and fire.
N $98DD When the fighter is facing right.
. #TABLE(default,centre,centre,centre)
. { =h Direction | =h Move | =h Move with fire }
. { None | Stand | Stand }
. { Up | Jump | Flying kick }
. { Up and right | Punch | High kick }
. { Right | Walk forwards | Kick }
. { Down and right | Low punch | Low kick }
. { Down | Crouch | Low sweep }
. { Down and left | Somersault backwards | Low sweep behind }
. { Left | Walk backwards | Turning kick }
. { Up and left | Somersault forwards | Kick behind }
. TABLE#
  $98DD,$21
N $98FE When the fighter is facing left.
. #TABLE(default,centre,centre,centre)
. { =h Direction | =h Move | =h Move with fire }
. { None | Stand | Stand }
. { Up | Jump | Flying kick }
. { Up and right | Somersault forwards | Kick behind }
. { Right | Walk backwards | Turning kick }
. { Down and right | Somersault backwards | Low sweep behind }
. { Down | Crouch | Low sweep }
. { Down and left | Low punch | Low kick }
. { Left | Walk forwards | Kick }
. { Up and left | Punch | High kick }
. TABLE#
@ $98FE label=Control_Moves_Facing_Left
  $98FE,$21
  $991F,$01

c $9920 Handler: Fighter Moves
@ $9920 label=Handler_FighterMoves
D $9920 The first of a set of routines which turn the move a player asks for
. into the move their fighter makes. #R$97BB calls them for each fighter in
. turn.
R $9920 C Offset of the fighter's data (#N$00 for 1UP, #N$40 for 2UP)
R $9920 D Current move
R $9920 E Requested move
R $9920 O:D Current move
R $9920 O:E Requested move
N $9920 Walking backwards also blocks. *#R$9C29 is the offset of the opponent's
. data.
  $9920,$05 Jump to #R$9986 if the requested move isn't #N$03 (walk backwards).
  $9925,$09 Jump to #R$9930 if the fighter isn't already making a block (#N$13
. or #N$14).
N $992E Carry on with the same block for as long as the player holds it.
@ $992E label=Keep_Blocking
  $992E,$01 Request the current move again.
  $992F,$01 Return.
N $9930 See if there's an attack to block.
@ $9930 label=Check_Block
  $9930,$0B Return if the opponent's attack is being pulled back (see #R$AA16).
  $993B,$0B Return if the opponent's attack is already at full stretch (see
. #R$AA09).
  $9946,$09 Fetch the opponent's current move (see #R$AA04).
  $994F,$06 Return if it's one of the low sweeps (#N$10 or #N$0A), as they can't
. be blocked.
  $9955,$08 Return if it isn't an attack, according to #R$A90D.
  $995D,$07 Call #R$9BA7 and return if the opponent isn't in range.
N $9964 Swap walking backwards for the block which stops this attack.
  $9964,$0F Request the block for the opponent's move from #R$A926.
  $9973,$08 Clear the fighter's "held" flag (see #R$AA09).
  $997B,$0A Clear the opponent's "pulling back" flag (see #R$AA16). It's always
. clear already, as it was checked at #R$9930.
  $9985,$01 Return.
N $9986 The low punch can only be made from a crouch.
@ $9986 label=Check_Low_Punch
  $9986,$04 Return if the requested move isn't #N$07 (low punch).
  $998A,$07 Return if the current move is #N$04 (crouch) or #N$07.
  $9991,$02 Request move #N$18 (short punch) instead.
  $9993,$01 Return.
N $9994 Decide the fighter's next move. Being hit overrides everything else.
@ $9994 label=Update_Move
  $9994,$0D Jump to #R$99DD unless the requested move is a fall (#N($1A), #N$1B
. or #N$16).
N $99A1 The fighter has been hit, so drop whatever they were doing.
@ $99A1 label=Update_Move_Fall
  $99A1,$01 Make the fall the current move.
  $99A2,$08 Put the fighter back on the ground, by writing #N$7A to their
. vertical position (see #R$AA18).
  $99AA,$04 Clear the fighter's "pulling back" flag (see #R$AA16).
  $99AE,$08 Clear the fighter's "held" flag (see #R$AA09).
N $99B6 Play a sound as the fighter lands.
  $99B6,$09 Return if the fighter's frame is zero (see #R$AA13).
  $99BF,$07 Fetch the fighter's current frame (see #R$AA12).
  $99C6,$07 Return unless they're lying down, in frame #N$2C or #N$28.
N $99CD The fighter is on the ground, so play the sound, but only once.
@ $99CD label=Update_Move_Landed
  $99CD,$05 Return if *#R$9CA7 shows the sound has already been played.
  $99D2,$05 Write #N$01 to *#R$9CA7.
N $99D7 #HTML(#AUDIO0(two-tones.wav)(#INCLUDE(TwoTones)))
  $99D7,$05 Write #N$05 to *#R$B150.
  $99DC,$01 Return.
N $99DD The fighter hasn't been hit.
@ $99DD label=Update_Move_Test_Change
  $99DD,$03 Return if the requested move is the same as the current move.
  $99E0,$04 Jump to #R$99FD if the fighter isn't standing (move #N$01).
N $99E4 Any move can be started from standing, but some have to go through
. another move first.
  $99E4,$05 Jump to #R$99EC if the requested move isn't #N$11 (turning kick).
  $99E9,$02 Start with move #N$12 (turn).
  $99EB,$01 Return.
N $99EC The low punch and both sweeps start with a crouch.
@ $99EC label=Update_Move_Test_Low
  $99EC,$0C Jump to #R$99FB unless the requested move is #N($07), #N$10 or
. #N$0A.
N $99F8 The move itself can start once the crouch has finished, if the player
. is still asking for it.
@ $99F8 label=Update_Move_Crouch
  $99F8,$02 Start with move #N$04 (crouch).
  $99FA,$01 Return.
N $99FB Everything else can start straight away.
@ $99FB label=Update_Move_Start
  $99FB,$01 Make the requested move the current move.
  $99FC,$01 Return.
N $99FD The fighter is already in the middle of a move.
@ $99FD label=Update_Move_Interrupt
  $99FD,$0D Jump to #R$9A27 unless the requested move is #N($07), #N$10 or
. #N$0A.
N $9A0A One of the low moves has been requested, so check if the fighter is
. ready for it.
@ $9A0A label=Update_Move_Low
  $9A0A,$05 Jump to #R$9A1B if the fighter isn't crouching (move #N$04).
  $9A0F,$0A Return if they haven't finished crouching (see #R$AA09).
  $9A19,$01 Make the requested move the current move.
  $9A1A,$01 Return.
N $9A1B A low move can't be made from a turn, so undo the turn first.
@ $9A1B label=Update_Move_Undo_Turn
  $9A1B,$03 Return if the fighter isn't turning (move #N$12).
  $9A1E,$08 Set the fighter's "pulling back" flag (see #R$AA16).
  $9A26,$01 Return.
N $9A27 See if this is the second part of a turning kick.
@ $9A27 label=Update_Move_Test_Turning_Kick
  $9A27,$0A Jump to #R$9A3D unless the fighter is turning (move #N$12) and the
. turning kick (move #N$11) is requested.
  $9A31,$0A Return if they haven't finished turning (see #R$AA09).
  $9A3B,$01 Make the turning kick the current move.
  $9A3C,$01 Return.
N $9A3D See if a turning kick has been let go.
@ $9A3D label=Update_Move_End_Turning_Kick
  $9A3D,$05 Jump to #R$9A70 if the current move isn't #N$11 (turning kick).
  $9A42,$0B Jump to #R$9A70 if the kick isn't at full stretch (see #R$AA09).
N $9A4D A completed turning kick isn't played backwards like the other attacks.
. It ends with move #N$15 instead, which is.
  $9A4D,$02 Make #N$15 the current move.
  $9A4F,$08 Set the fighter's "pulling back" flag (see #R$AA16).
  $9A57,$08 Write #N$00 to the fighter's copy of #R$AA07.
  $9A5F,$08 Clear the fighter's current animation (see #R$AA0B).
  $9A67,$08 Clear the fighter's "held" flag (see #R$AA09).
  $9A6F,$01 Return.
N $9A70 What happens next depends on the type of the current move.
@ $9A70 label=Update_Move_By_Type
  $9A70,$07 Fetch the type of the current move from #R$B462.
  $9A77,$04 Jump to #R$9A8D if it isn't #N$80 (walking).
N $9A7B Walking can be interrupted at any time.
  $9A7B,$08 Clear the fighter's "held" flag (see #R$AA09).
  $9A83,$05 Jump to #R$9A8B if the requested move isn't #N$11 (turning kick).
  $9A88,$02 Start with move #N$12 (turn).
  $9A8A,$01 Return.
N $9A8B Any other move can start straight away.
@ $9A8B label=Update_Move_From_Walking
  $9A8B,$01 Make the requested move the current move.
  $9A8C,$01 Return.
N $9A8D Moves of type #N$01 play through to the end, but the rest are pulled
. back as soon as something else is requested.
@ $9A8D label=Update_Move_Pull_Back
  $9A8D,$03 Jump to #R$9A98 if the type isn't #N$00.
  $9A90,$08 Set the fighter's "pulling back" flag (see #R$AA16).
N $9A98 Whichever type of move it was, it isn't being held any more.
@ $9A98 label=Update_Move_Clear_Held
  $9A98,$08 Clear the fighter's "held" flag (see #R$AA09).
  $9AA0,$01 Return.
N $9AA1 Set the animation to match the current move.
@ $9AA1 label=Update_Animation
  $9AA1,$0A Jump to #R$9AB9 if the current move is already being animated (see
. #R$AA0B).
N $9AAB This is a new move, so play its animation from the start.
  $9AAB,$05 Make this the next animation (see #R$AA0C), and clear the current
. one.
  $9AB0,$08 Clear the fighter's "held" flag (see #R$AA09).
  $9AB8,$01 Return.
N $9AB9 The animation is already playing.
@ $9AB9 label=Update_Animation_Test_Held
  $9AB9,$0B Jump to #R$9ACD if the move isn't being held (see #R$AA09).
  $9AC4,$08 Clear the next animation (see #R$AA0C), so the fighter stays in the
. last frame.
  $9ACC,$01 Return.
N $9ACD Keep the animation going.
@ $9ACD label=Update_Animation_Continue
  $9ACD,$09 Copy the current animation (see #R$AA0B) to the next one (see
. #R$AA0C).
  $9AD6,$01 Return.
N $9AD7 Deal with an animation which has finished.
@ $9AD7 label=Finish_Animation
  $9AD7,$03 Call #R$9B93.
N $9ADA This compares the fighter's position with #R$AA36 when they're walking,
. but does nothing with the result.
  $9ADA,$09 Jump to #R$9AF4 unless the current move is #N$03 or #N$02 (walking).
N $9AE3 The fighter is walking, so compare the positions.
@ $9AE3 label=Finish_Animation_Unused_Test
  $9AE3,$07 Fetch the fighter's horizontal position (see #R$AA19).
  $9AEA,$0A Subtract it from the other value. #R$9AF4 is next either way.
N $9AF4 Every move continues here, walking or not.
@ $9AF4 label=Finish_Animation_Test
  $9AF4,$09 Return if the animation hasn't finished (see #R$AA0D).
  $9AFD,$02 Clear the "finished" flag.
  $9AFF,$0A Jump to #R$9B0E if the fighter hasn't been hit (see #R$AA03).
N $9B09 The fighter has finished falling, so end the round.
  $9B09,$04 Write the fall to *#R$9C28, and make it the requested move.
  $9B0D,$01 Return.
N $9B0E See if the fighter has finished pulling back.
@ $9B0E label=Finish_Animation_Test_Pull_Back
  $9B0E,$0B Jump to #R$9B67 if the fighter isn't pulling back (see #R$AA16).
N $9B19 A turning kick which is let go early leaves the fighter facing the other
. way.
  $9B19,$05 Jump to #R$9B23 if the current move isn't #N$11 (turning kick).
M $9B1E,$05 Flip the fighter's direction (see #R$AA17).
  $9B1E,$02 Fetch the fighter's direction.
  $9B20,$02,b$01 Flip bit 0.
  $9B22,$01 Write it back.
N $9B23 Go back to standing.
@ $9B23 label=Finish_Animation_Stand
  $9B23,$08 Write #N$00 to the fighter's copy of #R$AA07.
  $9B2B,$04 Clear the fighter's "held" flag (see #R$AA09).
  $9B2F,$04 Clear the fighter's current animation (see #R$AA0B).
  $9B33,$02 Make #N$01 (stand) the current move.
  $9B35,$03 Make it the next animation too (see #R$AA0C).
  $9B38,$08 Clear the fighter's "pulling back" flag (see #R$AA16).
  $9B40,$01 Return.
N $9B41 Nothing uses this. It would send the low punch and both sweeps back to a
. crouch, instead of straight back to standing.
@ $9B41 label=Unused_Finish_Animation
  $9B41,$0D Jump to #R$9B51 if the current move is #N($0A), #N$10 or #N$07.
  $9B4E,$02 Make #N$01 (stand) the current move.
  $9B50,$01 Return.
N $9B51 This is also unused.
@ $9B51 label=Unused_Finish_Animation_Crouch
  $9B51,$02 Make #N$04 (crouch) the current move.
  $9B53,$08 Set the fighter's "pulling back" flag (see #R$AA16).
  $9B5B,$08 Make the crouch the next animation (see #R$AA0C).
  $9B63,$03 Clear the fighter's current animation (see #R$AA0B).
  $9B66,$01 Return.
N $9B67 The animation reached its last frame while playing forwards.
@ $9B67 label=Finish_Animation_Forwards
  $9B67,$0A Jump to #R$9B8A if the type of the current move from #R$B462 is
. #N$00.
N $9B71 The move is over, so go back to standing.
  $9B71,$03 Make #N$01 (stand) the current move.
  $9B74,$07 Write it to the computer player's last choice too (see #R$AA00).
  $9B7B,$08 Write #N$00 to the fighter's copy of #R$AA07.
  $9B83,$06 Clear the fighter's current animation (see #R$AA0B).
  $9B89,$01 Return.
N $9B8A Hold the last frame until the player asks for something else.
@ $9B8A label=Finish_Animation_Hold
  $9B8A,$08 Set the fighter's "held" flag (see #R$AA09).
  $9B92,$01 Return.
N $9B93 Fetch a fighter's moves.
@ $9B93 label=Fetch_Moves
  $9B93,$07 Fetch the requested move into #REGe (see #R$AA05).
  $9B9A,$02 Fetch the current move into #REGd (see #R$AA04).
  $9B9C,$01 Return.
N $9B9D Store a fighter's moves.
@ $9B9D label=Store_Moves
  $9B9D,$07 Store the current move from #REGd (see #R$AA04).
  $9BA4,$02 Store the requested move from #REGe (see #R$AA05).
  $9BA6,$01 Return.
N $9BA7 Check if the opponent is close enough for their attack to be blocked.
. This returns #N$01 in #REGa if so, or #N$00 if not.
@ $9BA7 label=Is_Opponent_In_Range
  $9BA7,$07 Fetch the fighter's horizontal position into #REGd (see #R$AA19).
  $9BAE,$09 Fetch the opponent's horizontal position into #REGe.
  $9BB7,$09 Jump to #R$9BF5 if *#R$AA17 is the same as *#R$AA57.
N $9BC0 The fighters are facing in opposite directions. Work out how far the
. opponent is in front.
  $9BC0,$0A Jump to #R$9BCE if the fighter is facing left (see #R$AA17).
  $9BCA,$02 Subtract the fighter's position from the opponent's position.
  $9BCC,$02 Jump to #R$9BD0.
N $9BCE The fighter is facing left, so the distance is the other way around.
@ $9BCE label=Is_Opponent_In_Range_Opposite_Left
  $9BCE,$02 Subtract the opponent's position from the fighter's position.
N $9BD0 Test the distance.
@ $9BD0 label=Is_Opponent_In_Range_Opposite_Test
  $9BD0,$03 Write the distance to *#R$9C2D.
  $9BD3,$12 Jump to #R$9BF0 if #R$B47E shows the opponent's move strikes behind.
  $9BE5,$0B Jump to #R$9BF2 if the distance is at least minus #N$11 but less
. than #N$16.
N $9BF0 The opponent isn't in range.
@ $9BF0 label=Is_Opponent_In_Range_No
  $9BF0,$01 Set #REGa to #N$00.
  $9BF1,$01 Return.
N $9BF2 The opponent is in range.
@ $9BF2 label=Is_Opponent_In_Range_Yes
  $9BF2,$02 Set #REGa to #N$01.
  $9BF4,$01 Return.
N $9BF5 Both fighters are facing the same way. Work out how far the opponent is
. in front.
@ $9BF5 label=Is_Opponent_In_Range_Same
  $9BF5,$0A Jump to #R$9C03 if the fighter is facing right (see #R$AA17).
  $9BFF,$02 Subtract the opponent's position from the fighter's position.
  $9C01,$02 Jump to #R$9C05.
N $9C03 The fighter is facing right, so the distance is the other way around.
@ $9C03 label=Is_Opponent_In_Range_Same_Right
  $9C03,$02 Subtract the fighter's position from the opponent's position.
N $9C05 The opponent has their back to the fighter, so only a move which strikes
. behind can be blocked.
@ $9C05 label=Is_Opponent_In_Range_Same_Test
  $9C05,$03 Write the distance to *#R$9C2D.
  $9C08,$12 Jump to #R$9BF0 unless #R$B47E shows the opponent's move strikes
. behind.
  $9C1A,$0B Jump to #R$9BF0 unless the distance is at least #N$03 but less than
. #N$10.
  $9C25,$02 Set #REGa to #N$01.
  $9C27,$01 Return.

g $9C28 Round Over
@ $9C28 label=Round_Over
D $9C28 Used by the routines at #R$9920, #R$9CA8 and #R$AE26.
  $9C28,$01

g $9C29 Opponent Offset
@ $9C29 label=Opponent_Offset
D $9C29 Used by the routines at #R$9745 and #R$9920.
  $9C29,$01

u $9C2A
  $9C2A,$01

g $9C2B Time Up
@ $9C2B label=Time_Up
D $9C2B Used by the routines at #R$9C6F, #R$9CA8, #R$AB70, #R$ABC8, #R$AD18,
. #R$AD9C, #R$AE14 and #R$AE26.
  $9C2B,$01

g $9C2C Number Of Players
@ $9C2C label=Number_Of_Players
D $9C2C Used by the routines at #R$9745, #R$98BF, #R$A647, #R$AB70, #R$AC05 and
. #R$AF36.
  $9C2C,$01

g $9C2D Opponent Distance
@ $9C2D label=Opponent_Distance
D $9C2D Used by the routine at #R$9920.
  $9C2D,$01

c $9C2E Start Game
@ $9C2E label=Start_Game
D $9C2E Sets the game up and starts the main loop.
  $9C2E,$01 Disable interrupts.
  $9C2F,$04 Set the border colour to #INK$05.
  $9C33,$04 Set the stack pointer to #N$5BFF.
  $9C37,$03 Call #R$B138.

N $9C3A The snapshot used for this disassembly already has this data in place.
  $9C3A,$0B Copy #N$2100 bytes from #N$6000 down to #R$5F00.
  $9C45,$0B Write #N($0000,$04,$04) to;
. #LIST
. { *#R$C423 }
. { *#R$C425 }
. LIST#
  $9C50,$03 Jump to #R$AC05.

c $9C53 Read Key Input
@ $9C53 label=Keyboard_Test
D $9C53 Tests a single key.
R $9C53 A Key to test
R $9C53 O:F Carry flag reset if the key is being pressed
N $9C53 Annotated by Stephen Jones; Spectrum Discovery Club.
  $9C53,$01 Key to test in #REGc.
  $9C54,$02,b$01 Keep only bits 0-2, for the row.
  $9C56,$01 In range #N$01-#N$08.
  $9C57,$01 Place in #REGb.
  $9C58,$06 Divide #REGc by #N$08 to find position within row.
  $9C5E,$02 Only #N$05 keys per row.
  $9C60,$01 Subtract position.
  $9C61,$01 Put into #REGc.
  $9C62,$02 High byte of port to read.
N $9C64 The one bit which is reset picks the row to read, so move it along to
. the right place.
@ $9C64 label=Keyboard_Find_Row
  $9C64,$01 Rotate into position.
  $9C65,$02 Repeat until we've found the relevant row.
  $9C67,$02 Read port (#REGa=high, #N$FE=low).
N $9C69 A pressed key reads as zero, so the carry flag ends up reset if the
. key is down.
@ $9C69 label=Keyboard_Rotate_Loop
  $9C69,$01 Rotate bit out of result.
  $9C6A,$01 Loop counter.
  $9C6B,$02 Repeat until bit for position in carry flag.
  $9C6D,$01 Return.

u $9C6E
  $9C6E,$01

c $9C6F Update Time
@ $9C6F label=Update_Time
D $9C6F Takes one off the time whenever #R$9CA6 runs out, unless the clock is
. stopped.
  $9C6F,$05 Return if *#R$9C2B shows the clock is stopped.
  $9C74,$08 Return if *#R$AA03 or *#R$AA43 shows a fighter has been hit.
  $9C7C,$06 Return if *#R$AA04 is #N$17 (bow).
N $9C82 See #POKE(combat_without_time,Combat without time).
  $9C82,$05 Take one off *#R$9CA6, and return if it isn't zero yet.
  $9C87,$02 Write #N$0D to *#R$9CA6, to start the count again.
  $9C89,$05 Call #R$9CA0, and jump to #R$9C93 if there's still time left.
  $9C8E,$05 Write #N$01 to *#R$9C2B, as the time has run out.
E $9C6F Continue on to #R$9C93.

c $9C93 Print Remaining Time
@ $9C93 label=Print_Time
D $9C93 Prints the time held at #R$9CA5.
  $9C93,$06 Fetch *#R$9CA5 into #REGhl.
  $9C99,$03 Set the screen position to #N$0B00.
  $9C9C,$03 Call #R$9336.
  $9C9F,$01 Return.

c $9CA0 Countdown Time
@ $9CA0 label=Time_Tick
D $9CA0 Takes one off the time held at #R$9CA5.
N $9CA0 See #POKE(combat_without_time,Combat without time).
  $9CA0,$04 Take one off *#R$9CA5.
  $9CA4,$01 Return.

g $9CA5 Time
@ $9CA5 label=Time
D $9CA5 Used by the routines at #R$9C93, #R$9CA0, #R$AD18 and #R$AEF8.
  $9CA5,$01

g $9CA6 Time Countdown
@ $9CA6 label=Time_Countdown
D $9CA6 Counts down from #N$0D. #R$9C6F takes one off #R$9CA5 each time this
. reaches zero.
  $9CA6,$01
N $9CA7 Set by #R$9920 once the sound of a fighter landing has been played, so
. it only plays once. Cleared by #R$9CA8.
@ $9CA7 label=Landing_Sound_Played
  $9CA7,$01

c $9CA8 Initialise Round
@ $9CA8 label=Initialise_Round
D $9CA8 Puts both fighters back at their starting positions, ready to bow.
  $9CA8,$05 Write a value from the memory refresh register to *#R$A645.
  $9CAD,$2B Write #N$00 to;
. #LIST
. { *#R$9C2B }
. { *#R$9CA7 }
. { *#R$AA4D }
. { *#R$AA0D }
. { *#R$AA03 }
. { *#R$AA43 }
. { *#R$AA16 }
. { *#R$AA56 }
. { *#R$AA17 }
. { *#R$AA0B }
. { *#R$AA4B }
. { *#R$AA09 }
. { *#R$AA49 }
. { *#R$9C28 }
. LIST#
N $9CD8 1UP starts on the left and 2UP on the right, at the same height.
  $9CD8,$05 Write #N$20 to *#R$AA19.
  $9CDD,$05 Write #N$3C to *#R$AA59.
  $9CE2,$08 Write #N$7A to;
. #LIST
. { *#R$AA18 }
. { *#R$AA58 }
. LIST#
N $9CEA Move #N$17 is the bow. The clock doesn't run until 1UP has finished it.
  $9CEA,$14 Write #N$17 to;
. #LIST
. { *#R$AA0C }
. { *#R$AA4C }
. { *#R$AA05 }
. { *#R$AA45 }
. { *#R$AA04 }
. { *#R$AA44 }
. LIST#
  $9CFE,$08 Write #N$01 to;
. #LIST
. { *#R$AA0A }
. { *#R$AA4A }
. LIST#
N $9D06 1UP is already facing right, so turn 2UP to face left.
  $9D06,$05 Write #N$01 to *#R$AA57.
N $9D0B Prepare the settings used when the computer controls 1UP.
  $9D0B,$03 Call #R$AADC.
  $9D0E,$03 Call #R$AB0A.
  $9D11,$03 Call #R$A402.
  $9D14,$03 Call #R$AAF3.
  $9D17,$03 Call #R$AB16.
N $9D1A Do the same for 2UP.
  $9D1A,$03 Call #R$AB22.
  $9D1D,$03 Call #R$AB50.
  $9D20,$03 Call #R$A402.
  $9D23,$03 Call #R$AB39.
  $9D26,$03 Call #R$AB5C.
E $9CA8 Continue on to #R$9D29.

c $9D29 Check 1UP Attack
@ $9D29 label=Check_1UP_Attack
D $9D29 Checks if 1UP's attack has hit 2UP, and if so awards the points and
. chooses how 2UP falls.
N $9D29 Both this routine and #R$9ED2 use these copies of the positions. #R$9745
. calls #R$9ED2 first, so 2UP's attack is checked with the positions from the
. previous pass.
  $9D29,$06 Write *#R$AA19 to *#R$A071.
  $9D2F,$06 Write *#R$AA59 to *#R$A072.
N $9D35 Rule out everything which can't be a hit.
@ $9D35 label=1UP_Attack_Test_Move
  $9D35,$0D Return if *#R$AA04 isn't an attack, according to #R$A90D.
  $9D42,$05 Return if *#R$AA13 is zero.
  $9D47,$05 Return if *#R$AA16 is set, as the attack is being pulled back.
  $9D4C,$05 Return if *#R$AA09 is set, as the attack has already had its chance
. to land.
N $9D51 An attack can only land on the frame where it's fully extended.
  $9D51,$0C Return if *#R$AA12 isn't this move's frame from #R$A971.
N $9D5D The reach depends on whether 1UP is facing 2UP or both are facing the
. same way.
  $9D5D,$09 Jump to #R$9D7C if *#R$AA17 is the same as *#R$AA57.
  $9D66,$14 Write this move's reach table from #R$A98A to *#R$A06F.
  $9D7A,$02 Jump to #R$9D93.
N $9D7C Both fighters are facing the same way.
@ $9D7C label=1UP_Attack_Same_Direction
  $9D7C,$14 Write this move's reach table from #R$A9BC to *#R$A06F.
  $9D90,$03 Jump to #R$9E12.
N $9D93 The fighters are facing in opposite directions. How far the attack
. reaches depends on what 2UP is doing.
@ $9D93 label=1UP_Attack_Opposite_Directions
  $9D93,$0C Fetch the reach for 2UP's frame (*#R$AA52) from the table at
. *#R$A06F.
  $9D9F,$03 Return if this is #N($80), as 2UP can't be hit in this frame.
  $9DA2,$03 Add #N$80 to the reach so negative distances compare correctly, and
. store it in #REGe.
N $9DA5 Work out how far 2UP is in front of 1UP.
  $9DA5,$06 Jump to #R$9DB4 if *#R$AA17 shows 1UP is facing left.
  $9DAB,$07 Subtract 1UP's position from 2UP's position.
  $9DB2,$02 Jump to #R$9DBB.
N $9DB4 1UP is facing left, so the distance is the other way around.
@ $9DB4 label=1UP_Attack_Opposite_Facing_Left
  $9DB4,$07 Subtract 2UP's position from 1UP's position.
N $9DBB Compare the distance with the reach.
@ $9DBB label=1UP_Attack_Opposite_Compare
  $9DBB,$03 Add #N$80 to the distance as well, and store it in #REGc.
  $9DBE,$0A Jump to #R$9DE6 if #R$B47E shows this move strikes behind.
  $9DC8,$04 Jump to #R$9DCF if the distance is less than the reach.
  $9DCC,$02 Jump to #R$9E02 if the distance is exactly right.
  $9DCE,$01 Return, as 2UP is too far away.
N $9DCF 2UP is closer than the full reach, so see if they're too close.
@ $9DCF label=1UP_Attack_Opposite_Front
  $9DCF,$0B Jump to #R$9E02 if the difference is within this move's limit from
. #R$A93F.
  $9DDA,$0B Jump to #R$9E0A if the difference is within this move's limit from
. #R$A958.
  $9DE5,$01 Return, as the attack missed.
N $9DE6 The move strikes behind, so everything is compared the other way around.
@ $9DE6 label=1UP_Attack_Opposite_Behind
  $9DE6,$04 Jump to #R$9E02 if the distance is exactly right.
  $9DEA,$01 Return if 2UP is too far away.
  $9DEB,$0B Jump to #R$9E02 if the difference is less than this move's limit
. from #R$A93F.
  $9DF6,$0B Jump to #R$9E0A if the difference is less than this move's limit
. from #R$A958.
  $9E01,$01 Return, as the attack missed.
N $9E02 A clean hit is worth a full yin-yang.
@ $9E02 label=1UP_Attack_Award_Full_Point
  $9E02,$05 Write #N$02 to *#R$AA08.
  $9E07,$03 Jump to #R$9E7F.
N $9E0A A less accurate hit is worth half a yin-yang.
@ $9E0A label=1UP_Attack_Award_Half_Point
  $9E0A,$05 Write #N$01 to *#R$AA08.
  $9E0F,$03 Jump to #R$9E7F.
N $9E12 Both fighters are facing the same way.
@ $9E12 label=1UP_Attack_Same_Direction_Reach
  $9E12,$0C Fetch the reach for 2UP's frame (*#R$AA52) from the table at
. *#R$A06F.
  $9E1E,$03 Return if this is #N($80), as 2UP can't be hit in this frame.
  $9E21,$03 Add #N$80 to the reach so negative distances compare correctly, and
. store it in #REGe.
N $9E24 Work out how far 1UP is ahead of 2UP. It's negative when 2UP is the one
. in front.
  $9E24,$06 Jump to #R$9E33 if *#R$AA17 shows 1UP is facing right.
  $9E2A,$07 Subtract 1UP's position from 2UP's position.
  $9E31,$02 Jump to #R$9E3A.
N $9E33 1UP is facing right, so the distance is the other way around.
@ $9E33 label=1UP_Attack_Same_Facing_Right
  $9E33,$07 Subtract 2UP's position from 1UP's position.
N $9E3A Compare the distance with the reach.
@ $9E3A label=1UP_Attack_Same_Compare
  $9E3A,$03 Add #N$80 to the distance as well, and store it in #REGc.
  $9E3D,$0A Jump to #R$9E63 if #R$B47E shows this move strikes behind.
  $9E47,$04 Jump to #R$9E02 if the distance is exactly right.
  $9E4B,$01 Return if 2UP is too far away.
  $9E4C,$0B Jump to #R$9E02 if the difference is less than this move's limit
. from #R$A93F.
  $9E57,$0B Jump to #R$9E0A if the difference is less than this move's limit
. from #R$A958.
  $9E62,$01 Return, as the attack missed.
N $9E63 The move strikes behind, so everything is compared the other way around.
@ $9E63 label=1UP_Attack_Same_Behind
  $9E63,$04 Jump to #R$9E02 if the distance is exactly right.
  $9E67,$01 Return if 2UP is too far away.
  $9E68,$0B Jump to #R$9E02 if the difference is within this move's limit from
. #R$A93F.
  $9E73,$0B Jump to #R$9E0A if the difference is within this move's limit from
. #R$A958.
  $9E7E,$01 Return, as the attack missed.
N $9E7F The attack landed.
@ $9E7F label=1UP_Attack_Landed
  $9E7F,$04 Write the move to *#R$AA3F, which #R$AF36 uses to look up its score.
  $9E83,$0B Write this move's sound effect from #R$A073 to *#R$B150.
N $9E8E Choose how 2UP falls. It depends on which side they were hit from.
  $9E8E,$09 Jump to #R$9EC5 if *#R$AA17 is the same as *#R$AA57.
  $9E97,$0A Jump to #R$9EBF if #R$B47E shows this move strikes behind.
N $9EA1 2UP was hit from the front. Some moves make them double over instead of
. knocking them backwards.
  $9EA1,$0D Jump to #R$9EB9 unless this is move #N($18), #N$07 or #N$0C.
N $9EAE Make 2UP double over.
@ $9EAE label=1UP_Attack_Double_Over
  $9EAE,$05 Write #N$1B to *#R$AA43.
N $9EB3 #HTML(#AUDIO0(pulse.wav)(#INCLUDE(Pulse)))
  $9EB3,$05 Write #N$04 to *#R$B150, replacing the move's own sound effect.
  $9EB8,$01 Return.
N $9EB9 Knock 2UP onto their back.
@ $9EB9 label=1UP_Attack_Fall_Backwards
  $9EB9,$05 Write #N$16 to *#R$AA43.
  $9EBE,$01 Return.
N $9EBF 2UP was hit from behind, so knock them onto their front.
@ $9EBF label=1UP_Attack_Fall_Forwards
  $9EBF,$05 Write #N$1A to *#R$AA43.
  $9EC4,$01 Return.
N $9EC5 Both fighters are facing the same way, so a normal move hits 2UP from
. behind and one which strikes behind hits them from the front.
@ $9EC5 label=1UP_Attack_Fall_Same_Direction
  $9EC5,$0A Jump to #R$9EBF unless #R$B47E shows this move strikes behind.
  $9ECF,$03 Jump to #R$9EB9.

c $9ED2 Check 2UP Attack
@ $9ED2 label=Check_2UP_Attack
D $9ED2 Checks if 2UP's attack has hit 1UP, and if so awards the points and
. chooses how 1UP falls. This is the same as #R$9D29 with the fighters swapped.
N $9ED2 Rule out everything which can't be a hit.
  $9ED2,$0D Return if *#R$AA44 isn't an attack, according to #R$A90D.
  $9EDF,$05 Return if *#R$AA53 is zero.
  $9EE4,$05 Return if *#R$AA56 is set, as the attack is being pulled back.
  $9EE9,$05 Return if *#R$AA49 is set, as the attack has already had its chance
. to land.
N $9EEE An attack can only land on the frame where it's fully extended.
  $9EEE,$0C Return if *#R$AA52 isn't this move's frame from #R$A971.
N $9EFA The reach depends on whether 2UP is facing 1UP or both are facing the
. same way.
  $9EFA,$09 Jump to #R$9F19 if *#R$AA57 is the same as *#R$AA17.
  $9F03,$14 Write this move's reach table from #R$A98A to *#R$A06F.
  $9F17,$02 Jump to #R$9F30.
N $9F19 Both fighters are facing the same way.
@ $9F19 label=2UP_Attack_Same_Direction
  $9F19,$14 Write this move's reach table from #R$A9BC to *#R$A06F.
  $9F2D,$03 Jump to #R$9FAF.
N $9F30 The fighters are facing in opposite directions. How far the attack
. reaches depends on what 1UP is doing.
@ $9F30 label=2UP_Attack_Opposite_Directions
  $9F30,$0C Fetch the reach for 1UP's frame (*#R$AA12) from the table at
. *#R$A06F.
  $9F3C,$03 Return if this is #N($80), as 1UP can't be hit in this frame.
  $9F3F,$03 Add #N$80 to the reach so negative distances compare correctly, and
. store it in #REGe.
N $9F42 Work out how far 1UP is in front of 2UP.
  $9F42,$06 Jump to #R$9F51 if *#R$AA57 shows 2UP is facing left.
  $9F48,$07 Subtract 2UP's position from 1UP's position.
  $9F4F,$02 Jump to #R$9F58.
N $9F51 2UP is facing left, so the distance is the other way around.
@ $9F51 label=2UP_Attack_Opposite_Facing_Left
  $9F51,$07 Subtract 1UP's position from 2UP's position.
N $9F58 Compare the distance with the reach.
@ $9F58 label=2UP_Attack_Opposite_Compare
  $9F58,$03 Add #N$80 to the distance as well, and store it in #REGc.
  $9F5B,$0A Jump to #R$9F83 if #R$B47E shows this move strikes behind.
  $9F65,$04 Jump to #R$9F6C if the distance is less than the reach.
  $9F69,$02 Jump to #R$9F9F if the distance is exactly right.
  $9F6B,$01 Return, as 1UP is too far away.
N $9F6C 1UP is closer than the full reach, so see if they're too close.
@ $9F6C label=2UP_Attack_Opposite_Front
  $9F6C,$0B Jump to #R$9F9F if the difference is within this move's limit from
. #R$A93F.
  $9F77,$0B Jump to #R$9FA7 if the difference is within this move's limit from
. #R$A958.
  $9F82,$01 Return, as the attack missed.
N $9F83 The move strikes behind, so everything is compared the other way around.
@ $9F83 label=2UP_Attack_Opposite_Behind
  $9F83,$04 Jump to #R$9F9F if the distance is exactly right.
  $9F87,$01 Return if 1UP is too far away.
  $9F88,$0B Jump to #R$9F9F if the difference is less than this move's limit
. from #R$A93F.
  $9F93,$0B Jump to #R$9FA7 if the difference is less than this move's limit
. from #R$A958.
  $9F9E,$01 Return, as the attack missed.
N $9F9F A clean hit is worth a full yin-yang.
@ $9F9F label=2UP_Attack_Award_Full_Point
  $9F9F,$05 Write #N$02 to *#R$AA48.
  $9FA4,$03 Jump to #R$A01C.
N $9FA7 A less accurate hit is worth half a yin-yang.
@ $9FA7 label=2UP_Attack_Award_Half_Point
  $9FA7,$05 Write #N$01 to *#R$AA48.
  $9FAC,$03 Jump to #R$A01C.
N $9FAF Both fighters are facing the same way.
@ $9FAF label=2UP_Attack_Same_Direction_Reach
  $9FAF,$0C Fetch the reach for 1UP's frame (*#R$AA12) from the table at
. *#R$A06F.
  $9FBB,$03 Return if this is #N($80), as 1UP can't be hit in this frame.
  $9FBE,$03 Add #N$80 to the reach so negative distances compare correctly, and
. store it in #REGe.
N $9FC1 Work out how far 2UP is ahead of 1UP. It's negative when 1UP is the one
. in front.
  $9FC1,$06 Jump to #R$9FD0 if *#R$AA57 shows 2UP is facing right.
  $9FC7,$07 Subtract 2UP's position from 1UP's position.
  $9FCE,$02 Jump to #R$9FD7.
N $9FD0 2UP is facing right, so the distance is the other way around.
@ $9FD0 label=2UP_Attack_Same_Facing_Right
  $9FD0,$07 Subtract 1UP's position from 2UP's position.
N $9FD7 Compare the distance with the reach.
@ $9FD7 label=2UP_Attack_Same_Compare
  $9FD7,$03 Add #N$80 to the distance as well, and store it in #REGc.
  $9FDA,$0A Jump to #R$A000 if #R$B47E shows this move strikes behind.
  $9FE4,$04 Jump to #R$9F9F if the distance is exactly right.
  $9FE8,$01 Return if 1UP is too far away.
  $9FE9,$0B Jump to #R$9F9F if the difference is less than this move's limit
. from #R$A93F.
  $9FF4,$0B Jump to #R$9FA7 if the difference is less than this move's limit
. from #R$A958.
  $9FFF,$01 Return, as the attack missed.
N $A000 The move strikes behind, so everything is compared the other way around.
@ $A000 label=2UP_Attack_Same_Behind
  $A000,$04 Jump to #R$9F9F if the distance is exactly right.
  $A004,$01 Return if 1UP is too far away.
  $A005,$0B Jump to #R$9F9F if the difference is within this move's limit from
. #R$A93F.
  $A010,$0B Jump to #R$9FA7 if the difference is within this move's limit from
. #R$A958.
  $A01B,$01 Return, as the attack missed.
N $A01C The attack landed.
@ $A01C label=2UP_Attack_Landed
  $A01C,$04 Write the move to *#R$AA3F, which #R$AF36 uses to look up its score.
  $A020,$0B Write this move's sound effect from #R$A073 to *#R$B150.
N $A02B Choose how 1UP falls. It depends on which side they were hit from.
  $A02B,$09 Jump to #R$A062 if *#R$AA57 is the same as *#R$AA17.
  $A034,$0A Jump to #R$A05C if #R$B47E shows this move strikes behind.
N $A03E 1UP was hit from the front. Some moves make them double over instead of
. knocking them backwards.
  $A03E,$0D Jump to #R$A056 unless this is move #N($18), #N$07 or #N$0C.
N $A04B Make 1UP double over.
@ $A04B label=2UP_Attack_Double_Over
  $A04B,$05 Write #N$1B to *#R$AA03.
N $A050 #HTML(#AUDIO0(pulse.wav)(#INCLUDE(Pulse)))
  $A050,$05 Write #N$04 to *#R$B150, replacing the move's own sound effect.
  $A055,$01 Return.
N $A056 Knock 1UP onto their back.
@ $A056 label=2UP_Attack_Fall_Backwards
  $A056,$05 Write #N$16 to *#R$AA03.
  $A05B,$01 Return.
N $A05C 1UP was hit from behind, so knock them onto their front.
@ $A05C label=2UP_Attack_Fall_Forwards
  $A05C,$05 Write #N$1A to *#R$AA03.
  $A061,$01 Return.
N $A062 Both fighters are facing the same way, so a normal move hits 1UP from
. behind and one which strikes behind hits them from the front.
@ $A062 label=2UP_Attack_Fall_Same_Direction
  $A062,$0A Jump to #R$A05C unless #R$B47E shows this move strikes behind.
  $A06C,$03 Jump to #R$A056.

g $A06F Working Variables
@ $A06F label=Working_Variables
D $A06F Used by the routines at #R$9D29 and #R$9ED2.
W $A06F,$02 Pointer to the reach table for the current attack.
@ $A071 label=1UP_Working_Position
  $A071,$01 1UP's horizontal position.
@ $A072 label=2UP_Working_Position
  $A072,$01 2UP's horizontal position.
N $A073 The sound effect for each move when it lands (see #R$B150).
@ $A073 label=Move_Sound_Effects
  $A073,$18
N $A08B The short punch has no sound of its own, and the #N$06 after it isn't
. for an attack. See #BUG(the_silent_punch,The Silent Punch).
  $A08B,$05

c $A090 Handler: Computer Player
@ $A090 label=Handler_ComputerPlayer
D $A090 Chooses the next move for a fighter controlled by the computer. The
. fighter's data is at #R$A5F1, and their opponent's data is at #R$A62B.
N $A090 If the fighter has been hit then all they can do is fall.
  $A090,$06 Jump to #R$A09A if *#R$A5F4 is zero.
  $A096,$03 Write the fall to *#R$A5F6.
  $A099,$01 Return.
N $A09A Store both positions, for working out distances.
@ $A09A label=Computer_Player_Positions
  $A09A,$06 Write *#R$A60A to *#R$A5EC.
  $A0A0,$06 Write *#R$A644 to *#R$A5ED.
  $A0A6,$06 Jump to #R$A0BE if *#R$A62E shows the opponent hasn't been hit.
N $A0AC The opponent has been hit, so wait a moment and then stand. A flying
. kick is ended straight away.
  $A0AC,$07 Jump to #R$A0B8 if *#R$A5F5 is #N$0E (flying kick).
  $A0B3,$05 Decrease *#R$A616 by one, and return until it reaches zero.
N $A0B8 Either the wait is over, or the fighter needs to end a flying kick.
@ $A0B8 label=Computer_Player_Opponent_Hit
  $A0B8,$05 Write #N$01 (stand) to *#R$A5F6.
  $A0BD,$01 Return.
N $A0BE Carry on with a plan, if there is one.
@ $A0BE label=Computer_Player_Test_Plan
  $A0BE,$07 Jump to #R$A553 if *#R$A618 isn't zero.
N $A0C5 See if the opponent is attacking.
  $A0C5,$07 Jump to #R$A1B5 if *#R$A641 shows the opponent is pulling back.
  $A0CC,$0D Jump to #R$A1B5 if *#R$A62F isn't an attack, according to #R$A90D.
N $A0D9 The opponent is attacking. If the fighter is blocking, check it's the
. right block.
  $A0D9,$0B Jump to #R$A0FC if *#R$A5F5 isn't a block (#N$13 or #N$14).
N $A0E4 The fighter is already blocking, but each block only stops some of the
. attacks.
@ $A0E4 label=Computer_Player_Check_Block
  $A0E4,$0F Jump to #R$A13E if #R$A926 shows this block stops the opponent's
. move.
N $A0F3 Stop whatever the fighter is doing.
@ $A0F3 label=Computer_Player_Stand
  $A0F3,$08 Write #N$01 (stand) to *#R$A5F6 and *#R$A5F1.
  $A0FB,$01 Return.
N $A0FC The fighter isn't blocking.
@ $A0FC label=Computer_Player_Not_Blocking
  $A0FC,$08 Jump to #R$A1B5 if *#R$A5F5 is #N$12 (turn).
  $A104,$0C Jump to #R$A145 if it's #N$01 (stand), #N$03 or #N$02 (walk).
N $A110 The fighter is in the middle of another move, so decide whether to carry
. on.
  $A110,$06 Jump to #R$A0F3 if *#R$A5FA shows the move is being held.
  $A116,$06 Jump to #R$A0F3 if *#R$A607 shows the fighter is pulling back.
  $A11C,$0B Jump to #R$A13E if *#R$A62F isn't a low sweep (#N$0A or #N$10).
N $A127 Against a sweep, only carry on with a sweep, a crouch, a low punch or a
. low kick.
@ $A127 label=Computer_Player_Against_Sweep
  $A127,$17 Jump to #R$A0F3 unless *#R$A5F5 is #N($0A), #N($10), #N($04), #N$07
. or #N$0B.
N $A13E Carry on with the last move which was chosen.
@ $A13E label=Computer_Player_Repeat_Move
  $A13E,$06 Write *#R$A5F1 to *#R$A5F6.
  $A144,$01 Return.
N $A145 The fighter is free to respond to the attack.
@ $A145 label=Computer_Player_Respond
  $A145,$07 Call #R$A583 and jump to #R$A1B5 if the opponent isn't in range.
N $A14C Wait before responding. The highest bit of the count is set when a new
. count is needed.
  $A14C,$06 Jump to #R$A16D if *#R$A61B is zero.
  $A152,$03 Jump to #R$A161 if the count has already started.
  $A155,$09 Call #R$A3FF, keep only the bits set in *#R$A60B, and jump to
. #R$A16D if the result is zero.
  $A15E,$03 Write the result to *#R$A61B.
N $A161 Count down until it's time to respond.
@ $A161 label=Computer_Player_Respond_Wait
  $A161,$07 Decrease *#R$A61B by one, and jump to #R$A1B5 until it reaches zero.
  $A168,$05 Write #N$80 to *#R$A61B, so the next response starts a new count.
N $A16D Choose the response at random. #R$A646 sets how likely each one is.
@ $A16D label=Computer_Player_Choose_Response
  $A16D,$0A Call #R$A3FF, keep only the bits set in *#R$A646, and jump to
. #R$A2E7 if bit 7 is set.
  $A177,$01 Store the result in #REGb.
  $A178,$02,b$01 Keep only bits 4-6.
  $A17A,$02 Jump to #R$A1A5 if any of them are set.
  $A17C,$01 Restore the result from #REGb.
  $A17D,$02,b$01 Keep only bits 0-3.
  $A17F,$02 Jump to #R$A195 if any of them are set.
N $A181 Nothing was set, so either kick low or somersault forwards.
  $A181,$07 Call #R$A3FF and jump to #R$A18C if bit 7 is set.
  $A188,$04 Jump to #R$A18E with #N$0B (low kick) unless the random number is
. zero.
N $A18C Jump over the attack instead of kicking.
@ $A18C label=Computer_Player_Choose_Somersault
  $A18C,$02 Set #REGa to #N$09 (somersault forwards).
N $A18E Make whichever move was chosen.
@ $A18E label=Computer_Player_Store_Response
  $A18E,$06 Write #REGa to *#R$A5F6 and *#R$A5F1.
  $A194,$01 Return.
N $A195 Start a plan to counter the opponent's move.
@ $A195 label=Computer_Player_Choose_Counter
  $A195,$0C Jump to #R$A1A5 if the opponent's move doesn't have a plan in
. #R$B3BD.
  $A1A1,$03 Write the plan to *#R$A618.
  $A1A4,$01 Return.
N $A1A5 Block the opponent's move.
@ $A1A5 label=Computer_Player_Block
  $A1A5,$09 Fetch the block for *#R$A62F from #R$A926.
  $A1AE,$06 Write it to *#R$A5F6 and *#R$A5F1.
  $A1B4,$01 Return.
N $A1B5 There's no attack to respond to. See if the fighter is already doing
. something.
@ $A1B5 label=Computer_Player_No_Threat
  $A1B5,$06 Jump to #R$A22A if *#R$A607 shows the fighter is pulling back.
  $A1BB,$06 Jump to #R$A21B if *#R$A5FA shows they aren't holding a move.
  $A1C1,$07 Jump to #R$A22A if *#R$A5F5 is #N$04 (crouch).
  $A1C8,$04 Jump to #R$A1F4 if it isn't #N$12 (turn).
  $A1CC,$06 Jump to #R$A22A if *#R$A60E shows this is only the start of a
. turning kick.
N $A1D2 The turn has finished, so the fighter stands facing the other way.
  $A1D2,$0E Write #N$01 (stand) to;
. #LIST
. { *#R$A5F1 }
. { *#R$A5F6 }
. { *#R$A5F5 }
. { *#R$A5FD }
. LIST#
M $A1E0,$08 Flip the direction at *#R$A608.
  $A1E0,$03 Fetch *#R$A608.
  $A1E3,$02,b$01 Flip bit 0.
  $A1E5,$03 Write it back to *#R$A608.
  $A1E8,$0B Write #N$00 to;
. #LIST
. { *#R$A5FA }
. { *#R$A60E }
. { *#R$A5FC }
. LIST#
  $A1F3,$01 Return.
N $A1F4 The fighter is holding an attack or a block. Decide how long for.
@ $A1F4 label=Computer_Player_Hold_Move
  $A1F4,$07 Jump to #R$A207 if *#R$A61C shows the count has already started.
  $A1FB,$0A Call #R$A3FF, keep only the bits set in *#R$A60F, and write the
. result to *#R$A61C.
  $A205,$02 Jump to #R$A22A.
N $A207 Count down until it's time to let go.
@ $A207 label=Computer_Player_Hold_Move_Wait
  $A207,$06 Decrease *#R$A61C by one, and jump to #R$A22A until it reaches zero.
  $A20D,$08 Write #N$01 (stand) to *#R$A5F6 and *#R$A5F1.
  $A215,$05 Write #N$80 to *#R$A61C, so the next move starts a new count.
  $A21A,$01 Return.
N $A21B Only a fighter who is standing or walking can choose something new.
@ $A21B label=Computer_Player_Test_Free
  $A21B,$0F Jump to #R$A231 if *#R$A5F5 is #N$01 (stand), #N$03 or #N$02 (walk).
N $A22A Carry on with the last move which was chosen.
@ $A22A label=Computer_Player_Keep_Move
  $A22A,$06 Write *#R$A5F1 to *#R$A5F6.
  $A230,$01 Return.
N $A231 Decide whether to attack, walk or turn around. It depends on how far
. away the opponent is.
@ $A231 label=Computer_Player_Test_Distance
  $A231,$09 Jump to #R$A2A0 if *#R$A608 is the same as *#R$A642.
N $A23A The fighters are facing in opposite directions. Work out how far the
. opponent is in front.
  $A23A,$04 Jump to #R$A247 if the fighter is facing left.
  $A23E,$07 Subtract *#R$A5EC from *#R$A5ED.
  $A245,$02 Jump to #R$A24E.
N $A247 The fighter is facing left, so the distance is the other way around.
@ $A247 label=Computer_Player_Opposite_Left
  $A247,$07 Subtract *#R$A5ED from *#R$A5EC.
N $A24E Test the distance.
@ $A24E label=Computer_Player_Opposite_Test
  $A24E,$03 Write the distance to *#R$A5EE.
  $A251,$08 Jump to #R$A2C7 if the opponent is less than #N$15 in front or no
. more than #N$2B behind.
  $A259,$04 Jump to #R$A292 if the opponent is further behind than that.
N $A25D The opponent is too far in front, so walk towards them. Change between
. walking and standing each time the count runs out.
@ $A25D label=Computer_Player_Approach
  $A25D,$06 Decrease *#R$A610 by one, and jump to #R$A22A until it reaches zero.
  $A263,$07 Jump to #R$A27F if *#R$A5F5 isn't #N$02 (walk forwards).
  $A26A,$09 Call #R$A3FF, keep only the bits set in *#R$A61A, and jump to
. #R$A27F if the result is zero.
  $A273,$03 Write the result to *#R$A610.
  $A276,$08 Write #N$01 (stand) to *#R$A5F6 and *#R$A5F1.
  $A27E,$01 Return.
N $A27F Walk for a while.
@ $A27F label=Computer_Player_Walk_Forwards
  $A27F,$0A Call #R$A3FF, keep only the bits set in *#R$A619, and write the
. result to *#R$A610.
  $A289,$08 Write #N$02 (walk forwards) to *#R$A5F6 and *#R$A5F1.
  $A291,$01 Return.
N $A292 The opponent is a long way behind, so turn around.
@ $A292 label=Computer_Player_Turn_Around
  $A292,$08 Write #N$12 (turn) to *#R$A5F6 and *#R$A5F1.
  $A29A,$05 Write #N$01 to *#R$A60E.
  $A29F,$01 Return.
N $A2A0 Both fighters are facing the same way. Work out how far the fighter is
. ahead of their opponent.
@ $A2A0 label=Computer_Player_Same_Direction
  $A2A0,$06 Jump to #R$A2AF if *#R$A608 shows the fighter is facing right.
  $A2A6,$07 Subtract *#R$A5EC from *#R$A5ED.
  $A2AD,$02 Jump to #R$A2B6.
N $A2AF The fighter is facing right, so the distance is the other way around.
@ $A2AF label=Computer_Player_Same_Right
  $A2AF,$07 Subtract *#R$A5ED from *#R$A5EC.
N $A2B6 Test the distance.
@ $A2B6 label=Computer_Player_Same_Test
  $A2B6,$03 Write the distance to *#R$A5EE.
  $A2B9,$08 Jump to #R$A2C7 if the opponent is less than #N$1F behind or no more
. than #N$21 in front.
  $A2C1,$04 Jump to #R$A25D if the opponent is further in front than that.
  $A2C5,$02 Jump to #R$A292, as the opponent is further behind than that.
N $A2C7 The opponent is close enough to attack. Wait before starting.
@ $A2C7 label=Computer_Player_Attack_Delay
  $A2C7,$07 Jump to #R$A2DB if *#R$A611 shows the count has already started.
  $A2CE,$0A Call #R$A3FF, keep only the bits set in *#R$A617, and write the
. result to *#R$A611.
  $A2D8,$03 Jump to #R$A35F.
N $A2DB Count down until it's time to attack.
@ $A2DB label=Computer_Player_Attack_Delay_Wait
  $A2DB,$07 Decrease *#R$A611 by one, and jump to #R$A35F until it reaches zero.
  $A2E2,$05 Write #N$80 to *#R$A611, so the next attack starts a new count.
N $A2E7 Choose an attack.
@ $A2E7 label=Computer_Player_Attack
  $A2E7,$0A Jump to #R$A3AF if *#R$A608 is the same as *#R$A642.
N $A2F1 If the opponent is blocking then use an attack which their block doesn't
. stop.
  $A2F1,$0B Jump to #R$A313 if *#R$A62F is #N($13), or to #R$A325 if it isn't
. #N$14 either.
  $A2FC,$03 Call #R$A3FF.
  $A2FF,$02,b$01 Keep only bits 0-1.
  $A301,$06 Fetch an attack from #R$A904.
  $A307,$05 Jump to #R$A3A1 if it's #N$07 (low punch), as that needs a crouch
. first.
  $A30C,$06 Write the attack to *#R$A5F6 and *#R$A5F1.
  $A312,$01 Return.
N $A313 The opponent is using block #N$13.
@ $A313 label=Computer_Player_Attack_Block
  $A313,$03 Call #R$A3FF.
  $A316,$02,b$01 Keep only bits 0-1.
  $A318,$06 Fetch an attack from #R$A900.
  $A31E,$06 Write the attack to *#R$A5F6 and *#R$A5F1.
  $A324,$01 Return.
N $A325 The opponent isn't blocking, so choose an attack to suit the distance.
@ $A325 label=Computer_Player_Attack_By_Distance
  $A325,$08 Add #N$33 to *#R$A5EE and write the result to *#R$A613.
  $A32D,$07 Call #R$A3FF and keep only the bits set in *#R$A612.
  $A334,$0A Add *#R$A613, and use the result to fetch a move from #R$B300.
  $A33E,$04 Jump to #R$A383 if it's #N$0E (flying kick).
  $A342,$03 Call #R$A47C.
  $A345,$04 Jump to #R$A390 if it's now #N$0A (low sweep).
  $A349,$05 Jump to #R$A3A1 if it's #N$07 (low punch), as that needs a crouch
. first.
  $A34E,$0A Jump to #R$A3DA if it's #N$0F or #N($10), which both strike behind.
N $A358 The move has been decided. A flying kick which was turned into a walk
. also ends up here.
@ $A358 label=Computer_Player_Store_Attack
  $A358,$06 Write the move to *#R$A5F6 and *#R$A5F1.
  $A35E,$01 Return.
N $A35F The fighter is still waiting to attack. Stand still if the opponent has
. just started an attack.
@ $A35F label=Computer_Player_Attack_Waiting
  $A35F,$07 Jump to #R$A22A if *#R$A641 shows the opponent is pulling back.
  $A366,$07 Jump to #R$A22A if *#R$A634 shows the opponent is holding a move.
  $A36D,$0D Jump to #R$A22A if *#R$A62F isn't an attack, according to #R$A90D.
  $A37A,$08 Write #N$01 (stand) to *#R$A5F6 and *#R$A5F1.
  $A382,$01 Return.
N $A383 Better computer players don't use the flying kick.
@ $A383 label=Computer_Player_Test_Flying_Kick
  $A383,$09 Jump to #R$A358 to use it if *#R$A614 is less than #N$07.
  $A38C,$04 Jump to #R$A358 with #N$02 (walk forwards) if it's more than #N$07.
. A level of exactly #N$07 uses the low sweep below.
N $A390 The two worst computer players don't use the low sweep.
@ $A390 label=Computer_Player_Test_Sweep
  $A390,$07 Jump to #R$A398 if *#R$A614 is #N$02 or more.
  $A397,$01 Return.
N $A398 Use the low sweep.
@ $A398 label=Computer_Player_Sweep
  $A398,$08 Write #N$0A (low sweep) to *#R$A5F6 and *#R$A5F1.
  $A3A0,$01 Return.
N $A3A1 Plan a low punch, starting with a crouch.
@ $A3A1 label=Computer_Player_Plan_Low_Punch
  $A3A1,$05 Write #N$05 to *#R$A618, which is the plan at #R$A4E2.
  $A3A6,$08 Write #N$04 (crouch) to *#R$A5F6 and *#R$A5F1.
  $A3AE,$01 Return.
N $A3AF Both fighters are facing the same way, so choose from a different set of
. moves.
@ $A3AF label=Computer_Player_Attack_Same_Direction
  $A3AF,$08 Add #N$29 to *#R$A5EE and write the result to *#R$A613.
  $A3B7,$07 Call #R$A3FF and keep only the bits set in *#R$A612.
  $A3BE,$0A Add *#R$A613, and use the result to fetch a move from #R$B352.
  $A3C8,$03 Call #R$A47C.
  $A3CB,$08 Jump to #R$A3DA if it's #N$0F or #N($10), which both strike behind.
  $A3D3,$06 Write the move to *#R$A5F6 and *#R$A5F1.
  $A3D9,$01 Return.
N $A3DA The opponent is behind. Sometimes move away or turn around instead of
. using the attack.
@ $A3DA label=Computer_Player_Attack_Behind
  $A3DA,$0B Call #R$A3FF, keep only the bits set in *#R$A615, and jump to
. #R$A292 if bit 7 is set. The attack is kept in #REGb.
  $A3E5,$04 Jump to #R$A3F7 if the result is #N$40 or more.
  $A3E9,$04 Jump to #R$A3EF if it's less than #N$20.
  $A3ED,$02 Replace the attack with #N$08 (somersault backwards).
N $A3EF Make either the attack or the somersault.
@ $A3EF label=Computer_Player_Store_Attack_Behind
  $A3EF,$07 Write the move to *#R$A5F6 and *#R$A5F1.
  $A3F6,$01 Return.
N $A3F7 Walk backwards instead.
@ $A3F7 label=Computer_Player_Walk_Backwards
  $A3F7,$08 Write #N$03 (walk backwards) to *#R$A5F6 and *#R$A5F1.
E $A090 Continue on to #R$A3FF.

c $A3FF Random Number
@ $A3FF label=Random_Number
D $A3FF Semi-random number generator using the refresh register.
N $A3FF Nothing in the game writes to the refresh register, so bit 7 never
. changes. Any test of bit 7 will always go the same way. See
. #BUG(the_stuck_random_bit,The Stuck Random Bit).
  $A3FF,$02 Fetch the refresh register.
  $A401,$01 Return.

c $A402 Initialise Computer Player
@ $A402 label=Initialise_ComputerPlayer
D $A402 Sets how a fighter behaves when the computer controls them. Most of the
. settings come from tables with one entry for each skill level.
  $A402,$04 Fetch the skill level from *#R$A614 into #REGb.
  $A406,$09 Write this level's entry from #R$B3D6 to *#R$A60F.
  $A40F,$05 Write #N$02 to *#R$A616.
  $A414,$0A Write this level's entry from #R$B3EC to *#R$A612.
  $A41E,$0A Write this level's entry from #R$B426 to *#R$A615.
  $A428,$05 Write #N$80 to *#R$A61C.
  $A42D,$05 Write #N$01 (stand) to *#R$A5F1.
  $A432,$0A Write this level's entry from #R$B401 to *#R$A617.
  $A43C,$05 Write #N$80 to *#R$A611.
  $A441,$08 Write #N$00 to;
. #LIST
. { *#R$A60E }
. { *#R$A618 }
. LIST#
  $A449,$0A Write this level's entry from #R$B432 to *#R$A646.
  $A453,$0A Write this level's entry from #R$B40D to *#R$A619.
  $A45D,$0A Write this level's entry from #R$B41A to *#R$A61A.
  $A467,$05 Write #N$01 to *#R$A610.
  $A46C,$05 Write #N$80 to *#R$A61B.
  $A471,$0A Write this level's entry from #R$B43E to *#R$A60B.
  $A47B,$01 Return.

c $A47C Change Attack For Low Opponent
@ $A47C label=Change_Attack_Low_Opponent
D $A47C Swaps a move for a lower one if the opponent is close to the ground.
R $A47C A Move
R $A47C O:A Move to use
  $A47C,$01 Store the move in #REGb.
  $A47D,$13 Jump to #R$A492 if *#R$A62F is #N($0A), #N($10), #N$04 or #N$07.
  $A490,$01 Restore the move from #REGb.
  $A491,$01 Return.
N $A492 The opponent is low.
@ $A492 label=Change_Attack_Low_Opponent_Fetch
  $A492,$07 Fetch the replacement move from #R$B449.
  $A499,$01 Return.

c $A49A Plan: Wait Then Sweep
@ $A49A label=Plan_Wait_Then_Sweep
D $A49A Plan #N$01. Crouches until the opponent lands or stands, then sweeps
. them.
  $A49A,$07 Jump to #R$A4BE if *#R$A614 is less than #N$07.
  $A4A1,$07 Jump to #R$A4B1 if *#R$A63D is frame #N($19), which jumps and
. somersaults start and end with.
N $A4A8 It's too soon, so stay in the crouch.
@ $A4A8 label=Plan_Wait_Then_Sweep_Crouch
  $A4A8,$08 Write #N$04 (crouch) to *#R$A5F6 and *#R$A5F1.
  $A4B0,$01 Return.
N $A4B1 Now sweep.
@ $A4B1 label=Plan_Wait_Then_Sweep_Attack
  $A4B1,$08 Write #N$0A (low sweep) to *#R$A5F6 and *#R$A5F1.
  $A4B9,$04 Write #N$00 to *#R$A618, as the plan is finished.
  $A4BD,$01 Return.
N $A4BE Lower levels react more slowly, by waiting for the opponent to stand.
@ $A4BE label=Plan_Wait_Then_Sweep_Slow
  $A4BE,$07 Jump to #R$A4A8 if *#R$A62F isn't #N$01 (stand).
  $A4C5,$03 Jump to #R$A4B1.

c $A4C8 Plan: Flying Kick
@ $A4C8 label=Plan_Flying_Kick
D $A4C8 Plan #N$03.
  $A4C8,$08 Write #N$0E (flying kick) to *#R$A5F6 and *#R$A5F1.
  $A4D0,$04 Write #N$00 to *#R$A618, as the plan is finished.
  $A4D4,$01 Return.

c $A4D5 Plan: Somersault
@ $A4D5 label=Plan_Somersault
D $A4D5 Plan #N$04.
  $A4D5,$08 Write #N$09 (somersault forwards) to *#R$A5F6 and *#R$A5F1.
  $A4DD,$04 Write #N$00 to *#R$A618, as the plan is finished.
  $A4E1,$01 Return.

c $A4E2 Plan: Low Punch
@ $A4E2 label=Plan_Low_Punch
D $A4E2 Plan #N$05. Crouches first, as the low punch can only be made from
. there.
  $A4E2,$06 Jump to #R$A4F5 if *#R$A5FA shows the fighter hasn't finished
. crouching.
  $A4E8,$08 Write #N$07 (low punch) to *#R$A5F6 and *#R$A5F1.
  $A4F0,$04 Write #N$00 to *#R$A618, as the plan is finished.
  $A4F4,$01 Return.
N $A4F5 Keep crouching.
@ $A4F5 label=Plan_Low_Punch_Crouch
  $A4F5,$08 Write #N$04 (crouch) to *#R$A5F6 and *#R$A5F1.
  $A4FD,$01 Return.

c $A4FE Plan: Punch
@ $A4FE label=Plan_Punch
D $A4FE Plan #N$08. Chooses between the low punch and the short punch.
  $A4FE,$07 Call #R$A3FF and jump to #R$A50C if the random number is less than
. #N$80.
  $A505,$05 Write #N$05 to *#R$A618.
  $A50A,$02 Jump to #R$A4E2.
N $A50C Plan #N$06 starts here.
@ $A50C label=Plan_Short_Punch
  $A50C,$07 Call #R$A3FF but ignore the random number, and jump to #R$A517.
N $A513 This is never reached. It would sometimes use the other punch.
  $A513,$04 Jump to #R$A519 with #N$06 (punch) if the random number isn't zero.
N $A517 Use the short punch.
@ $A517 label=Plan_Short_Punch_Choose
  $A517,$02 Set #REGa to #N$18 (short punch).
N $A519 As the code above is never reached, this is always the short punch.
@ $A519 label=Plan_Short_Punch_Store
  $A519,$06 Write #REGa to *#R$A5F6 and *#R$A5F1.
  $A51F,$04 Write #N$00 to *#R$A618, as the plan is finished.
  $A523,$01 Return.

c $A524 Plan: Sweep Either Way
@ $A524 label=Plan_Sweep_Either_Way
D $A524 Plan #N$07. Sweeps in front or behind, depending on where the opponent
. is.
  $A524,$09 Jump to #R$A531 if *#R$A608 is the same as *#R$A642.
  $A52D,$04 Jump to #R$A533 with #N$10 (low sweep behind).
N $A531 Both fighters are facing the same way.
@ $A531 label=Plan_Sweep_Forwards
  $A531,$02 Set #REGa to #N$0A (low sweep).
N $A533 Make whichever sweep was chosen.
@ $A533 label=Plan_Sweep_Store
  $A533,$06 Write #REGa to *#R$A5F6 and *#R$A5F1.
  $A539,$04 Write #N$00 to *#R$A618, as the plan is finished.
  $A53D,$01 Return.

c $A53E Plan: Sweep
@ $A53E label=Plan_Sweep
D $A53E Plan #N$02. Keeps asking for the low sweep until the fighter starts it.
  $A53E,$07 Jump to #R$A54E if *#R$A5F5 is #N$0A (low sweep).
  $A545,$08 Write #N$0A (low sweep) to *#R$A5F6 and *#R$A5F1.
  $A54D,$01 Return.
N $A54E The sweep has started.
@ $A54E label=Plan_Sweep_Finished
  $A54E,$04 Write #N$00 to *#R$A618, as the plan is finished.
  $A552,$01 Return.

c $A553 Run Plan
@ $A553 label=Run_Plan
D $A553 Jumps to the routine for the current plan.
R $A553 A Plan number
  $A553,$07 Point #REGde at this plan's entry in #R$B3A9.
  $A55A,$05 Fetch the routine's address into #REGhl.
  $A55F,$01 Jump to the routine.

c $A560 Plan: Counter Flying Kick
@ $A560 label=Plan_Counter_Flying_Kick
D $A560 Plan #N$09. Better players sometimes kick straight away, but otherwise
. this waits for the opponent to land.
  $A560,$07 Jump to #R$A57B if *#R$A614 is less than #N$07.
N $A567 This is a better player, so choose between kicking now and waiting.
@ $A567 label=Plan_Counter_Flying_Kick_Choose
  $A567,$07 Call #R$A3FF and jump to #R$A57B if bit 7 is set.
  $A56E,$04 Write #N$00 to *#R$A618, as the plan is finished.
  $A572,$08 Write #N$0B (low kick) to *#R$A5F6 and *#R$A5F1.
  $A57A,$01 Return.
N $A57B Change to plan #N$01.
@ $A57B label=Plan_Counter_Flying_Kick_Wait
  $A57B,$05 Write #N$01 to *#R$A618.
  $A580,$03 Jump to #R$A49A.

c $A583 Check Threat Range
@ $A583 label=Check_Threat_Range
D $A583 Checks if the opponent is close enough for their attack to matter. This
. works like #R$9BA7, but both positions are doubled first, so the opponent has
. to be about twice as close.
R $A583 O:A #N$01 if the opponent is in range, or #N$00 if not
  $A583,$04 Fetch the fighter's position from *#R$A60A into #REGd.
  $A587,$04 Fetch the opponent's position from *#R$A644 into #REGe.
  $A58B,$04 Double both positions.
  $A58F,$09 Jump to #R$A5C3 if *#R$A608 is the same as *#R$A642.
N $A598 The fighters are facing in opposite directions. Work out how far the
. opponent is in front.
  $A598,$06 Jump to #R$A5A2 if *#R$A608 shows the fighter is facing left.
  $A59E,$02 Subtract the fighter's position from the opponent's position.
  $A5A0,$02 Jump to #R$A5A4.
N $A5A2 The fighter is facing left, so the distance is the other way around.
@ $A5A2 label=Check_Threat_Range_Opposite_Left
  $A5A2,$02 Subtract the opponent's position from the fighter's position.
N $A5A4 Test the distance.
@ $A5A4 label=Check_Threat_Range_Opposite_Test
  $A5A4,$03 Write the distance to *#R$A5EE.
  $A5A7,$0C Jump to #R$A5BE if #R$B47E shows the opponent's move strikes behind.
  $A5B3,$0B Jump to #R$A5C0 if the distance is at least minus #N$11 but less
. than #N$16.
N $A5BE The opponent isn't in range.
@ $A5BE label=Check_Threat_Range_No
  $A5BE,$01 Set #REGa to #N$00.
  $A5BF,$01 Return.
N $A5C0 The opponent is in range.
@ $A5C0 label=Check_Threat_Range_Yes
  $A5C0,$02 Set #REGa to #N$01.
  $A5C2,$01 Return.
N $A5C3 Both fighters are facing the same way. Work out how far the opponent is
. in front.
@ $A5C3 label=Check_Threat_Range_Same
  $A5C3,$06 Jump to #R$A5CD if *#R$A608 shows the fighter is facing right.
  $A5C9,$02 Subtract the opponent's position from the fighter's position.
  $A5CB,$02 Jump to #R$A5CF.
N $A5CD The fighter is facing right, so the distance is the other way around.
@ $A5CD label=Check_Threat_Range_Same_Right
  $A5CD,$02 Subtract the fighter's position from the opponent's position.
N $A5CF The opponent has their back to the fighter, so only a move which strikes
. behind is a threat.
@ $A5CF label=Check_Threat_Range_Same_Test
  $A5CF,$03 Write the distance to *#R$A5EE.
  $A5D2,$0C Jump to #R$A5BE unless #R$B47E shows the opponent's move strikes
. behind.
  $A5DE,$0B Jump to #R$A5BE unless the distance is at least #N$03 but less than
. #N$10.
  $A5E9,$02 Set #REGa to #N$01.
  $A5EB,$01 Return.

g $A5EC Fighter Workspace
@ $A5EC label=Fighter_Workspace
D $A5EC Copies of both fighters' data, along with the variables #R$A090 and
. #R$A402 use to work on them.
  $A5EC,$01 The fighter's horizontal position.
@ $A5ED label=Workspace_Opponent_Position
  $A5ED,$01 The opponent's horizontal position.
@ $A5EE label=Workspace_Distance
  $A5EE,$01 Distance between the fighters.
  $A5EF,$02 Not used.
N $A5F1 The fighter. Copied from #R$AA00 by #R$AADC, or from #R$AA40 by #R$AB22.
@ $A5F1 label=Fighter_Last_Computer_Move
  $A5F1,$01 Last move the computer chose.
@ $A5F2 label=Fighter_Yin_Yang
  $A5F2,$01 Yin-yang count.
@ $A5F3 label=Fighter_Bout_Points
  $A5F3,$01 Points scored in this bout.
@ $A5F4 label=Fighter_Forced_Move
  $A5F4,$01 Move forced by being hit, or #N$00 if not hit.
@ $A5F5 label=Fighter_Current_Move
  $A5F5,$01 Current move.
@ $A5F6 label=Fighter_Requested_Move
  $A5F6,$01 Requested move.
@ $A5F7 label=Fighter_Computer_Controlled
  $A5F7,$01 Set when the computer is controlling the fighter.
  $A5F8,$01 Not used.
@ $A5F9 label=Fighter_Points_Awarded
  $A5F9,$01 Points just awarded.
@ $A5FA label=Fighter_Move_Held
  $A5FA,$01 Set when the move is being held on its last frame.
  $A5FB,$01 Not used.
@ $A5FC label=Fighter_Current_Animation
  $A5FC,$01 Animation being played.
@ $A5FD label=Fighter_Next_Animation
  $A5FD,$01 Animation to play next.
@ $A5FE label=Fighter_Animation_Finished
  $A5FE,$01 Set when the animation has finished.
@ $A5FF label=Fighter_Steps_Left
  $A5FF,$01 Number of steps left in the animation.
@ $A600 label=Fighter_Total_Steps
  $A600,$01 Total number of steps in the animation.
@ $A601 label=Fighter_Step_Counter
  $A601,$01 Step counter.
@ $A602 label=Fighter_Step_Time
  $A602,$01 How long to show the current step for.
@ $A603 label=Fighter_Current_Frame
  $A603,$01 Current frame.
@ $A604 label=Fighter_Copied_Frame
  $A604,$01 Copy of the current frame.
@ $A605 label=Fighter_Step_Pointer
W $A605,$02 Pointer to the current step in #R$9368.
@ $A607 label=Fighter_Playing_Backwards
  $A607,$01 Set when the animation is playing backwards.
@ $A608 label=Fighter_Direction
  $A608,$01 Direction (#N$00 is right, #N$01 is left).
@ $A609 label=Fighter_Vertical_Position
  $A609,$01 Vertical position.
@ $A60A label=Fighter_Horizontal_Position
  $A60A,$01 Horizontal position.
N $A60B The computer player's settings. Copied from #R$AA8B by #R$AB0A, or from
. #R$AA77 by #R$AB50. Each limit is a mask for a random number.
@ $A60B label=Computer_Response_Delay_Limit
  $A60B,$01 Limit for the delay before responding to an attack.
  $A60C,$02 Not used.
@ $A60E label=Computer_Turning_Around
  $A60E,$01 Set when turning around.
@ $A60F label=Computer_Hold_Limit
  $A60F,$01 Limit for how long a move is held.
@ $A610 label=Computer_Walk_Or_Stand_Count
  $A610,$01 Count until changing between walking and standing.
@ $A611 label=Computer_Attack_Count
  $A611,$01 Count until the next attack.
@ $A612 label=Computer_Attack_Variation_Limit
  $A612,$01 Limit for how much the choice of attack varies.
@ $A613 label=Computer_Attack_Distance
  $A613,$01 Distance used for choosing an attack.
@ $A614 label=Computer_Skill_Level
  $A614,$01 Skill level.
@ $A615 label=Computer_Behind_Choice_Limit
  $A615,$01 Limit for the choice made when the opponent is behind.
@ $A616 label=Computer_After_Hit_Count
  $A616,$01 Count until standing after hitting the opponent.
@ $A617 label=Computer_Attack_Delay_Limit
  $A617,$01 Limit for the delay before attacking.
@ $A618 label=Computer_Current_Plan
  $A618,$01 Current plan (see #R$B3A9), or #N$00 if there isn't one.
@ $A619 label=Computer_Walk_Limit
  $A619,$01 Limit for how long to walk.
@ $A61A label=Computer_Stand_Limit
  $A61A,$01 Limit for how long to stand between walks.
@ $A61B label=Computer_Response_Count
  $A61B,$01 Count until responding to an attack.
@ $A61C label=Computer_Release_Count
  $A61C,$01 Count until letting go of a held move.
  $A61D,$0E Not used.
N $A62B The opponent. Copied from #R$AA40 by #R$AADC, or from #R$AA00 by
. #R$AB22.
@ $A62B label=Opponent_Last_Computer_Move
  $A62B,$01 Last move the computer chose.
@ $A62C label=Opponent_Yin_Yang
  $A62C,$01 Yin-yang count.
@ $A62D label=Opponent_Bout_Points
  $A62D,$01 Points scored in this bout.
@ $A62E label=Opponent_Forced_Move
  $A62E,$01 Move forced by being hit, or #N$00 if not hit.
@ $A62F label=Opponent_Current_Move
  $A62F,$01 Current move.
@ $A630 label=Opponent_Requested_Move
  $A630,$01 Requested move.
@ $A631 label=Opponent_Computer_Controlled
  $A631,$01 Set when the computer is controlling the opponent.
  $A632,$01 Not used.
@ $A633 label=Opponent_Points_Awarded
  $A633,$01 Points just awarded.
@ $A634 label=Opponent_Move_Held
  $A634,$01 Set when the move is being held on its last frame.
  $A635,$01 Not used.
@ $A636 label=Opponent_Current_Animation
  $A636,$01 Animation being played.
@ $A637 label=Opponent_Next_Animation
  $A637,$01 Animation to play next.
@ $A638 label=Opponent_Animation_Finished
  $A638,$01 Set when the animation has finished.
@ $A639 label=Opponent_Steps_Left
  $A639,$01 Number of steps left in the animation.
@ $A63A label=Opponent_Total_Steps
  $A63A,$01 Total number of steps in the animation.
@ $A63B label=Opponent_Step_Counter
  $A63B,$01 Step counter.
@ $A63C label=Opponent_Step_Time
  $A63C,$01 How long to show the current step for.
@ $A63D label=Opponent_Current_Frame
  $A63D,$01 Current frame.
@ $A63E label=Opponent_Copied_Frame
  $A63E,$01 Copy of the current frame.
@ $A63F label=Opponent_Step_Pointer
W $A63F,$02 Pointer to the current step in #R$9368.
@ $A641 label=Opponent_Playing_Backwards
  $A641,$01 Set when the animation is playing backwards.
@ $A642 label=Opponent_Direction
  $A642,$01 Direction (#N$00 is right, #N$01 is left).
@ $A643 label=Opponent_Vertical_Position
  $A643,$01 Vertical position.
@ $A644 label=Opponent_Horizontal_Position
  $A644,$01 Horizontal position.
@ $A645 label=Workspace_Unused_Byte
  $A645,$01 Written by #R$9CA8, but never used.
N $A646 This isn't copied for each fighter, so when the computer controls both
. of them they share the value which was set last.
@ $A646 label=Computer_Response_Choice_Limit
  $A646,$01 Limit for the choice of response to an attack.

c $A647 Check High Score
@ $A647 label=Check_HighScore
D $A647 Check if either player has broken the high score.
  $A647,$03 Point #REGhl at the last byte of #R$B033.
  $A64A,$03 Point #REGde at the last byte of #R$B02D.
N $A64D Only the 1UP score needs to be tested in a one player game.
  $A64D,$07 Jump to #R$A679 if *#R$9C2C isn't #N$02 (a two player game).
N $A654 In a two player game, find the winner first. Assume it's 2UP.
  $A654,$03 Write #N$02 to *#R$A6B6.
N $A657 Compare the 1UP score with the 2UP score.
  $A657,$06 Call #R$A697 with #REGhl pointing at the last byte of #R$B030.
  $A65D,$02 Jump to #R$A669 if 1UP isn't behind 2UP.
N $A65F 2UP won, so only their score can be a new high score. Move it to where
. the high score check expects to find it.
  $A65F,$05 Copy the 2UP score over the 1UP score.
  $A664,$03 Point #REGde at the last byte of #R$B02D, which now holds the 2UP
. score.
  $A667,$02 Jump to #R$A676.
N $A669 Either 1UP won, or the match is a draw. It's a draw when all three bytes
. of the scores are the same.
@ $A669 label=Check_HighScore_Test_Draw
  $A669,$05 Compare *#R$A6B7 with #N$03.
  $A66E,$04 Jump to #R$A673 with #REGa set to #N$01 (1UP won) if the scores are
. different.
N $A672 The scores are the same, so there's no winner.
  $A672,$01 Set #REGa to #N$00.
N $A673 Record the result for #R$ADF3.
@ $A673 label=Check_HighScore_Store_Winner
  $A673,$03 Write #REGa to *#R$A6B6.
N $A676 Two player games have their own high score.
@ $A676 label=Check_HighScore_Two_Player
  $A676,$03 Point #REGhl at the last byte of #R$B036.
N $A679 #REGhl points at the high score for this type of game, so see if it's
. been beaten.
@ $A679 label=Check_HighScore_1UP
  $A679,$03 Call #R$A697.
  $A67C,$01 Return if this is not a new high score.
N $A67D Overwrite the high score with the winning score.
  $A67D,$01 Stash the high score address on the stack.
  $A67E,$06 Overwrite the high score.
  $A684,$01 Restore the high score address from the stack.
E $A647 Continue on to #R$A685.

c $A685 Print High Score
@ $A685 label=Print_HighScore
D $A685 Prints a high score.
R $A685 HL Last byte of the high score
  $A685,$02 Set a counter for the #N$03 bytes of the score.
  $A687,$03 Call #R$AFDA.
  $A68A,$03 Call #R$AFED.
  $A68D,$09 Point to #R$B024 and call #R$92E4.
  $A696,$01 Return.

c $A697 Check Player Score Against High Score
@ $A697 label=Is_HighScore
D $A697 Compares two scores, starting from their last (highest) bytes. #R$A647
. also uses this to compare the 1UP and 2UP scores.
R $A697 DE Last byte of the score to check
R $A697 HL Last byte of the score to beat
R $A697 O:F Carry flag set if the score to beat is higher
  $A697,$05 Write #N$00 to *#R$A6B7.
  $A69C,$02 Stash both score addresses on the stack.
  $A69E,$02 Set a counter for the #N$03 bytes of each score.
N $A6A0 The highest byte matters the most, so that's compared first.
@ $A6A0 label=Is_HighScore_Loop
  $A6A0,$02 Compare this byte of both scores.
  $A6A2,$02 Jump to #R$A6B3 if the score to beat is higher.
  $A6A4,$02 Jump to #R$A6AD if it's lower.
  $A6A6,$07 Add one to *#R$A6B7, as these bytes are the same.
N $A6AD See #BUG(the_unbeaten_high_score,The Unbeaten High Score).
@ $A6AD label=Is_HighScore_Skip
  $A6AD,$02 Move on to the next byte of each score.
  $A6AF,$02 Repeat for all of the bytes.
  $A6B1,$02 Clear the carry flag.
N $A6B3 If the score wasn't high enough then the carry flag is still set from
. the comparison.
@ $A6B3 label=Is_HighScore_Return
  $A6B3,$02 Restore both score addresses from the stack.
  $A6B5,$01 Return.

g $A6B6 Match Winner
@ $A6B6 label=Match_Winner
D $A6B6 The result of a two player game, set by #R$A647.
. #TABLE(default,centre,centre)
. { =h Value | =h Result }
. { #N$00 | Draw }
. { #N$01 | 1UP won }
. { #N$02 | 2UP won }
. TABLE#
  $A6B6,$01

g $A6B7 Matching Score Bytes
@ $A6B7 label=Matching_Score_Bytes
D $A6B7 How many bytes were the same when #R$A697 last compared two scores. It's
. #N$03 when the scores are equal.
  $A6B7,$01

u $A6B8
B $A6B8,$01F1 A copy of part of the tiles from #R$7D09(#N$7DB8).
B $A8A9,$57 A copy of part of #R$E522.

b $A900 Attacks Against Blocks
@ $A900 label=Attacks_Against_First_Block
D $A900 Two lists of four attacks, one for each block. #R$A090 picks from them.
N $A900 Attacks which block #N$13 doesn't stop.
  $A900,$04
N $A904 Attacks which block #N$14 doesn't stop.
@ $A904 label=Attacks_Against_Second_Block
  $A904,$04

u $A908
  $A908,$05

b $A90D Attack Tables
@ $A90D label=Move_Is_Attack
D $A90D Each table has one entry for each of the moves #N$00 to #N$18. These are
. the attacks, with the frame they land on;
. #TABLE(default,centre,centre,centre)
. { =h Move | =h Frame | =h Attack }
. { #N$06 | #N$07 | Punch }
. { #N$07 | #N$0D | Low punch }
. { #N$0A | #N$10 | Low sweep }
. { #N$0B | #N$08 | Low kick }
. { #N$0C | #N$05 | Kick }
. { #N$0D | #N$0B | High kick }
. { #N$0E | #N$3A | Flying kick }
. { #N$0F | #N$12 | Kick behind }
. { #N$10 | #N$39 | Low sweep behind }
. { #N$11 | #N$24 | Turning kick }
. { #N$18 | #N$13 | Short punch }
. TABLE#
N $A90D #N$01 if the move is an attack.
  $A90D,$19
N $A926 The move #R$9920 blocks this attack with.
@ $A926 label=Move_Block
  $A926,$19
N $A93F How far off the reach can be and still score a full yin-yang.
@ $A93F label=Move_Full_Point_Limit
  $A93F,$19
N $A958 How far off the reach can be and still score half a yin-yang.
@ $A958 label=Move_Half_Point_Limit
  $A958,$19
N $A971 The frame the attack lands on.
@ $A971 label=Move_Hit_Frame
  $A971,$19
N $A98A Reach tables for fighters facing in opposite directions.
@ $A98A label=Move_Reach_Opposite_Directions
W $A98A,$0C,$02
W $A996,$02 Move #N$06: #R$BA00.
W $A998,$02 Move #N$07: #R$BA3B.
W $A99A,$04,$02
W $A99E,$02 Move #N$0A: #R$BA76.
W $A9A0,$02 Move #N$0B: #R$BAB1.
W $A9A2,$02 Move #N$0C: #R$BAEC.
W $A9A4,$02 Move #N$0D: #R$BB27.
W $A9A6,$02 Move #N$0E: #R$BB62.
W $A9A8,$02 Move #N$0F: #R$BB9D.
W $A9AA,$02 Move #N$10: #R$BBD8.
W $A9AC,$02 Move #N$11: #R$BC13.
W $A9AE,$0C,$02
W $A9BA,$02 Move #N$18: #R$BC4E.
N $A9BC Reach tables for fighters facing the same way.
@ $A9BC label=Move_Reach_Same_Direction
W $A9BC,$0C,$02
W $A9C8,$02 Move #N$06: #R$BC89.
W $A9CA,$02 Move #N$07: #R$BCC4.
W $A9CC,$04,$02
W $A9D0,$02 Move #N$0A: #R$BCFF.
W $A9D2,$02 Move #N$0B: #R$BD3A.
W $A9D4,$02 Move #N$0C: #R$BD75.
W $A9D6,$02 Move #N$0D: #R$BDB0.
W $A9D8,$02 Move #N$0E: #R$BDEB.
N $A9DA This is a mistake. The other tables are #N$3B bytes apart, so this
. should be #R$BE26. As it stands, move #N$0F uses the wrong reaches when both
. fighters are facing the same way, and #R$BE26 is never used. See
. #BUG(the_kick_behind,The Kick Behind).
W $A9DA,$02 Move #N$0F: #R$BE9C(#N$BEA6).
N $A9DC The rest of the pointers are as expected.
W $A9DC,$02 Move #N$10: #R$BE61.
W $A9DE,$02 Move #N$11: #R$BE9C.
W $A9E0,$0C,$02
W $A9EC,$02 Move #N$18: #R$BED7.

u $A9EE
B $A9EE,$12 A copy of part of #R$E61B.

g $AA00 1UP Last Computer Move
@ $AA00 label=1UP_Last_Computer_Move
D $AA00 Used by the routines at #R$9920 and #R$AADC.
  $AA00,$01 Last move the computer chose for 1UP.

g $AA01 1UP Yin-Yang Count
@ $AA01 label=1UP_Yin_Yang
D $AA01 Used by the routines at #R$900E, #R$909E, #R$9745, #R$9920, #R$9C6F,
. #R$9CA8, #R$9D29, #R$9ED2, #R$ABC8, #R$AC3E, #R$ACE8, #R$AD18, #R$AE26,
. #R$AE7A, #R$AF01 and #R$AF36.
B $AA01,$01
@ $AA02 label=1UP_Bout_Points
B $AA02,$01 Points scored in this bout.
@ $AA03 label=1UP_Forced_Move
  $AA03,$01 Move forced by being hit, or #N$00 if not hit.

@ $AA04 label=1UP_Current_Move
B $AA04,$01 Current move.
@ $AA05 label=1UP_Requested_Move
  $AA05,$01 Requested move.

g $AA06 1UP Computer Controlled
@ $AA06 label=1UP_Computer_Controlled
D $AA06 Set when the computer is controlling 1UP. This is zero when a player is.
. *#R$AA46 is the same for 2UP.
B $AA06,$01
@ $AA07 label=1UP_Unused_Flag
  $AA07,$01 Cleared by #R$9920, but never used.

@ $AA08 label=1UP_Points_Awarded
B $AA08,$01 Points just awarded (#N$01 for each half yin-yang).
@ $AA09 label=1UP_Move_Held
  $AA09,$01 Set when the move is being held on its last frame.
@ $AA0A label=1UP_Unused_Byte
B $AA0A,$01 Written by #R$9CA8, but never used.
@ $AA0B label=1UP_Current_Animation
B $AA0B,$01 Animation being played.
@ $AA0C label=1UP_Next_Animation
  $AA0C,$01 Animation to play next.
@ $AA0D label=1UP_Animation_Finished
B $AA0D,$01 Set when the animation has finished.
@ $AA0E label=1UP_Steps_Left
  $AA0E,$01 Number of steps left in the animation.
@ $AA0F label=1UP_Total_Steps
  $AA0F,$01 Total number of steps in the animation.
@ $AA10 label=1UP_Step_Counter
  $AA10,$01 Step counter.
@ $AA11 label=1UP_Step_Time
  $AA11,$01 How long to show the current step for.
@ $AA12 label=1UP_Current_Frame
  $AA12,$01 Current frame.
@ $AA13 label=1UP_Copied_Frame
  $AA13,$01 Copy of the current frame.
@ $AA14 label=1UP_Step_Pointer
W $AA14,$02 Pointer to the current step in #R$9368.
@ $AA16 label=1UP_Playing_Backwards
B $AA16,$01 Set when the animation is playing backwards.
@ $AA17 label=1UP_Direction
  $AA17,$01 Direction (#N$00 is right, #N$01 is left).
@ $AA18 label=1UP_Vertical_Position
B $AA18,$01 Vertical position.
@ $AA19 label=1UP_Horizontal_Position
  $AA19,$01 Horizontal position.
@ $AA1A label=1UP_Unused_Step_Data
W $AA1A,$12,$06 Written by #R$95E1, but never used.
  $AA2C,$0A Not used.
@ $AA36 label=1UP_Unused_Position
  $AA36,$01 Only used by #R$9AD7, which ignores it.
  $AA37,$05 Not used.
@ $AA3C label=1UP_Bouts_Left
B $AA3C,$01 Bouts left to win before moving up a rank.
  $AA3D,$02 Not used.
@ $AA3F label=Last_Landed_Move
  $AA3F,$01 Last move to land, for looking up its score.

g $AA40 2UP Last Computer Move
@ $AA40 label=2UP_Last_Computer_Move
D $AA40 Used by the routine at #R$AADC.
  $AA40,$01 Last move the computer chose for 2UP.

g $AA41 2UP Yin-Yang Count
@ $AA41 label=2UP_Yin_Yang
D $AA41 Used by the routines at #R$900E, #R$909E, #R$95D4, #R$9745, #R$9920,
. #R$9C6F, #R$9CA8, #R$9D29, #R$9ED2, #R$AADC, #R$AB70, #R$ABC8, #R$AC3E,
. #R$ACE8, #R$AD18, #R$AD9C, #R$AE26, #R$AE7A, #R$AF01, #R$AF36 and #R$BF13.
B $AA41,$01

@ $AA42 label=2UP_Bout_Points
B $AA42,$01 Points scored in this bout.
@ $AA43 label=2UP_Forced_Move
  $AA43,$01 Move forced by being hit, or #N$00 if not hit.
@ $AA44 label=2UP_Current_Move
B $AA44,$01 Current move.
@ $AA45 label=2UP_Requested_Move
B $AA45,$01 Requested move.
@ $AA46 label=2UP_Computer_Controlled
B $AA46,$01 Set when the computer is controlling 2UP.
@ $AA47 label=2UP_Unused_Flag
  $AA47,$01 Cleared by #R$9920, but never used.
@ $AA48 label=2UP_Points_Awarded
B $AA48,$01 Points just awarded (#N$01 for each half yin-yang).
@ $AA49 label=2UP_Move_Held
  $AA49,$01 Set when the move is being held on its last frame.
@ $AA4A label=2UP_Unused_Byte
B $AA4A,$01 Written by #R$9CA8, but never used.
@ $AA4B label=2UP_Current_Animation
B $AA4B,$01 Animation being played.
@ $AA4C label=2UP_Next_Animation
  $AA4C,$01 Animation to play next.
@ $AA4D label=2UP_Animation_Finished
B $AA4D,$01 Set when the animation has finished.
@ $AA4E label=2UP_Steps_Left
  $AA4E,$01 Number of steps left in the animation.
@ $AA4F label=2UP_Total_Steps
  $AA4F,$01 Total number of steps in the animation.
@ $AA50 label=2UP_Step_Counter
  $AA50,$01 Step counter.
@ $AA51 label=2UP_Step_Time
  $AA51,$01 How long to show the current step for.
@ $AA52 label=2UP_Current_Frame
  $AA52,$01 Current frame.
@ $AA53 label=2UP_Copied_Frame
  $AA53,$01 Copy of the current frame.
@ $AA54 label=2UP_Step_Pointer
W $AA54,$02 Pointer to the current step in #R$9368.
@ $AA56 label=2UP_Playing_Backwards
B $AA56,$01 Set when the animation is playing backwards.
@ $AA57 label=2UP_Direction
  $AA57,$01 Direction (#N$00 is right, #N$01 is left).
@ $AA58 label=2UP_Vertical_Position
B $AA58,$01 Vertical position.
@ $AA59 label=2UP_Horizontal_Position
  $AA59,$01 Horizontal position.
@ $AA5A label=2UP_Unused_Step_Data
W $AA5A,$12,$06 Written by #R$95E1, but never used.
  $AA6C,$0A Not used.
@ $AA76 label=2UP_Unused_Position
  $AA76,$01 Only used by #R$9AD7, which ignores it.

g $AA77 2UP Computer Settings
@ $AA77 label=2UP_Computer_Settings
D $AA77 Used when the computer is controlling 2UP. #R$AB50 copies them to
. #R$A60B, and #R$A402 sets most of them at the start of a round. Each limit is
. a mask for a random number.
  $AA77,$01 Limit for the delay before responding to an attack.
  $AA78,$02 Not used.
  $AA7A,$01 Set when turning around.
  $AA7B,$01 Limit for how long a move is held.
  $AA7C,$01 Count until changing between walking and standing.
  $AA7D,$01 Count until the next attack.
  $AA7E,$01 Limit for how much the choice of attack varies.
  $AA7F,$01 Distance used for choosing an attack.
@ $AA80 label=2UP_Skill_Level
  $AA80,$01 Skill level.
  $AA81,$01 Limit for the choice made when the opponent is behind.
  $AA82,$01 Count until standing after hitting the opponent.
  $AA83,$01 Limit for the delay before attacking.
  $AA84,$01 Current plan (see #R$B3A9), or #N$00 if there isn't one.
  $AA85,$01 Limit for how long to walk.
  $AA86,$01 Limit for how long to stand between walks.
  $AA87,$01 Count until responding to an attack.
  $AA88,$01 Count until letting go of a held move.
  $AA89,$02 Not used.

g $AA8B 1UP Computer Settings
@ $AA8B label=1UP_Computer_Settings
D $AA8B Used when the computer is controlling 1UP. #R$AB0A copies them to
. #R$A60B, and #R$A402 sets most of them at the start of a round. Each limit is
. a mask for a random number.
  $AA8B,$01 Limit for the delay before responding to an attack.
  $AA8C,$02 Not used.
  $AA8E,$01 Set when turning around.
  $AA8F,$01 Limit for how long a move is held.
  $AA90,$01 Count until changing between walking and standing.
  $AA91,$01 Count until the next attack.
  $AA92,$01 Limit for how much the choice of attack varies.
  $AA93,$01 Distance used for choosing an attack.
@ $AA94 label=1UP_Skill_Level
  $AA94,$01 Skill level.
  $AA95,$01 Limit for the choice made when the opponent is behind.
  $AA96,$01 Count until standing after hitting the opponent.
  $AA97,$01 Limit for the delay before attacking.
  $AA98,$01 Current plan (see #R$B3A9), or #N$00 if there isn't one.
  $AA99,$01 Limit for how long to walk.
  $AA9A,$01 Limit for how long to stand between walks.
  $AA9B,$01 Count until responding to an attack.
  $AA9C,$01 Count until letting go of a held move.

u $AA9D
N $AA9D Nothing uses this text, and it doesn't have the terminators which
. #R$92E4 needs.
T $AA9D,$04 "DEMO".
T $AAA1,$06 "PLAYER".
T $AAA7,$07 "NOVICE", and a space.
T $AAAE,$08,$02 The endings for "1st", "2nd", "3rd" and "4th".
T $AAB6,$04 "DAN", after a space.
T $AABA,$08 "JOYSTICK".
T $AAC2,$08 "KEYBOARD".
B $AACA,$02
T $AACC,$0E Whitespace, and then "00".
B $AADA,$02

c $AADC Copy Fighter Workspace
@ $AADC label=Workspace_Load_1UP
D $AADC Copies fighter data to #R$A5EC and back again. The fighter being worked
. on goes to #R$A5F1 and their opponent goes to #R$A62B.
  $AADC,$0B Copy #N$1A bytes from #R$AA00 to #R$A5F1.
  $AAE7,$0B Copy #N$1A bytes from #R$AA40 to #R$A62B.
  $AAF2,$01 Return.

N $AAF3 Copy both fighters back after working on 1UP.
@ $AAF3 label=Workspace_Store_1UP
  $AAF3,$0B Copy #N$1A bytes from #R$A5F1 to #R$AA00.
  $AAFE,$0B Copy #N$1A bytes from #R$A62B to #R$AA40.
  $AB09,$01 Return.

N $AB0A Fetch 1UP's computer settings.
@ $AB0A label=Workspace_Load_1UP_Settings
  $AB0A,$0B Copy #N$12 bytes from #R$AA8B to #R$A60B.
  $AB15,$01 Return.

N $AB16 Copy 1UP's computer settings back.
@ $AB16 label=Workspace_Store_1UP_Settings
  $AB16,$0B Copy #N$12 bytes from #R$A60B to #R$AA8B.
  $AB21,$01 Return.

N $AB22 Fetch both fighters, to work on 2UP.
@ $AB22 label=Workspace_Load_2UP
  $AB22,$0B Copy #N$1A bytes from #R$AA40 to #R$A5F1.
  $AB2D,$0B Copy #N$1A bytes from #R$AA00 to #R$A62B.
  $AB38,$01 Return.

N $AB39 Copy both fighters back after working on 2UP.
@ $AB39 label=Workspace_Store_2UP
  $AB39,$0B Copy #N$1A bytes from #R$A5F1 to #R$AA40.
  $AB44,$0B Copy #N$1A bytes from #R$A62B to #R$AA00.
  $AB4F,$01 Return.

N $AB50 Fetch 2UP's computer settings.
@ $AB50 label=Workspace_Load_2UP_Settings
  $AB50,$0B Copy #N$12 bytes from #R$AA77 to #R$A60B.
  $AB5B,$01 Return.

N $AB5C Copy 2UP's computer settings back.
@ $AB5C label=Workspace_Store_2UP_Settings
  $AB5C,$0B Copy #N$12 bytes from #R$A60B to #R$AA77.
  $AB67,$01 Return.

u $AB68
  $AB68,$08

c $AB70 Demo Mode
@ $AB70 label=Demo_Mode
D $AB70 Plays fights between two computer players until #R$B05F reaches #N$04.
  $AB70,$07 Write #N$00 to;
. #LIST
. { *#R$B05F }
. { *#R$9C2C }
. LIST#
N $AB77 Give 1UP a random skill level between #N$07 and #N$0A.
  $AB77,$03 Call #R$A3FF.
  $AB7A,$02,b$01 Keep only bits 0-1.
  $AB7C,$05 Add #N($07), and write the level to *#R$AA94.
N $AB81 Do the same for 2UP.
  $AB81,$03 Call #R$A3FF.
  $AB84,$02,b$01 Keep only bits 0-1.
  $AB86,$05 Add #N($07), and write the level to *#R$AA80.
  $AB8B,$08 Write #N$01 to;
. #LIST
. { *#R$AA46 }
. { *#R$AA06 }
. LIST#
N $AB93 The demo starts with background #N$02.
  $AB93,$04 Write #N$02 to *#R$AF34.
N $AB97 Each bout of the demo has a different background to the one before.
@ $AB97 label=Demo_Mode_Loop
  $AB97,$06 Call #R$9200 to draw the background in *#R$AF34.
N $AB9D Print "#STR$B039".
  $AB9D,$09 Point to #R$B039 and call #R$92E4.
N $ABA6 Print the high score.
  $ABA6,$06 Point to the last byte of #R$B033 and call #R$A685.
  $ABAC,$03 Call #R$909E.
  $ABAF,$03 Call #R$AEF8.
  $ABB2,$04 Write #N$00 to *#R$9C2B.
  $ABB6,$05 Call #R$ABC8 and return if a game was started.
  $ABBB,$03 Call #R$AF27.
  $ABBE,$04 Add one to *#R$B05F.
  $ABC2,$05 Jump to #R$AB97 unless it's now #N$04.
  $ABC7,$01 Return.

c $ABC8 Play Demo Bout
@ $ABC8 label=Play_Demo_Bout
D $ABC8 Plays rounds until a fighter has two full yin-yangs, or the time runs
. out.
R $ABC8 O:F Sign flag set if a game was started
  $ABC8,$05 Call #R$AE26 and return if a game was started.
  $ABCD,$05 Call #R$AF01 and jump to #R$ABF1 unless one fighter has been hit.
  $ABD2,$03 Call #R$900E.
  $ABD5,$03 Call #R$AF36.
  $ABD8,$06 Jump to #R$ABEA if *#R$AA03 shows that 1UP wasn't the one who was
. hit.
N $ABDE 2UP won the round, so check if they've won the bout.
  $ABDE,$07 Jump to #R$ABF1 if *#R$AA41 is less than #N$04.
  $ABE5,$03 Call #R$AE9D.
  $ABE8,$01 Set #REGa to #N$00.
  $ABE9,$01 Return.
N $ABEA Check if 1UP's yin-yang total has reached #N$04.
@ $ABEA label=Play_Demo_Bout_Test_1UP
  $ABEA,$07 Jump to #R$AC00 if *#R$AA01 is #N$04 or more.
N $ABF1 Nobody has won yet.
@ $ABF1 label=Play_Demo_Bout_Next_Round
  $ABF1,$07 Write #N$00 to *#R$AA08 and *#R$AA48.
  $ABF8,$06 Jump to #R$ABC8 if *#R$9C2B shows there's still time left.
  $ABFE,$01 Set #REGa to #N$00.
  $ABFF,$01 Return.
N $AC00 1UP has won the bout.
@ $AC00 label=Play_Demo_Bout_1UP_Won
  $AC00,$03 Call #R$AE7A.
  $AC03,$01 Set #REGa to #N$00.
  $AC04,$01 Return.

c $AC05 Main Game Loop
@ $AC05 label=Main_Game
D $AC05 Runs the demo until a game is started, then plays it.
  $AC05,$04 Write #N$00 to *#R$9C2C, as nobody is playing yet.
N $AC09 Nobody is playing, so clear the rank and the player count, and go back
. to the demo.
@ $AC09 label=Main_Game_Loop
  $AC09,$09 Point to #R$B060 and call #R$92E4.
  $AC12,$09 Point to #R$B060 and call #R$92E4.
  $AC1B,$09 Point to #R$B039 and call #R$92E4.
  $AC24,$03 Call #R$AB70.
  $AC27,$06 Jump to #R$AC09 if *#R$9C2C shows that nobody is playing.
  $AC2D,$04 Jump to #R$AC36 if *#R$9C2C is #N$01.
  $AC31,$03 Call #R$AD9C, as this is a two player game.
  $AC34,$02 Jump to #R$AC09.
N $AC36 A one player game was chosen.
@ $AC36 label=Main_Game_Start_1UP
  $AC36,$03 Call #R$AC3E.
  $AC39,$03 Call #R$A647.
  $AC3C,$02 Jump to #R$AC09.

c $AC3E Start 1UP Game
@ $AC3E label=Start_1UP_Game
D $AC3E Plays a one player game. Winning two bouts moves 1UP up to the next
. rank, against a better opponent. Losing one ends the game.
  $AC3E,$10 Write #N$00 to;
. #LIST
. { *#R$AA80 }
. { *#R$B05F }
. { *#R$AA06 }
. { *#R$AA08 }
. { *#R$AA48 }
. LIST#
  $AC4E,$07 Write #N$01 to;
. #LIST
. { *#R$AF35 }
. { *#R$AA46 }
. LIST#
  $AC55,$07 Write #N$02 to;
. #LIST
. { *#R$AA3C }
. { *#R$AF34 }
. LIST#
  $AC5C,$03 Call #R$AF0B.
N $AC5F The screen is only drawn again when the background changes.
@ $AC5F label=Start_1UP_Game_Loop
  $AC5F,$06 Jump to #R$AC9D if *#R$AF35 is zero.
  $AC65,$04 Take one off *#R$AF35.
N $AC69 Play the music before the first bout on a new background.
N $AC69 #HTML(#AUDIO0(intro-music.wav)(#INCLUDE(IntroMusic)))
  $AC69,$03 Call #R$90D1.
  $AC6C,$06 Call #R$9200 to draw the background in *#R$AF34.
  $AC72,$05 Call #R$AF52 to add nothing, which just prints 1UP's score.
  $AC77,$03 Call #R$98BF.
  $AC7A,$06 Point to the last byte of #R$B033 and call #R$A685.
N $AC80 Print the rank number. #R$AFF3 turns a leading zero into a space.
  $AC80,$03 Fetch *#R$B05F.
  $AC83,$02,b$01 Keep only bits 0-4.
  $AC85,$04 Write the rank to *#R$AF33.
  $AC89,$05 Call #R$AFDA to convert this one byte.
  $AC8E,$03 Call #R$AFF3.
  $AC91,$09 Point to #R$B024 and call #R$92E4.
  $AC9A,$03 Call #R$AEBF.
N $AC9D Play a bout.
@ $AC9D label=Start_1UP_Game_Bout
  $AC9D,$03 Call #R$909E.
  $ACA0,$03 Call #R$AEF8.
  $ACA3,$03 Call #R$AD18.
  $ACA6,$04 Jump to #R$ACCF if the game was stopped, or the bout was a draw.
  $ACAA,$02 Jump to #R$ACD9 if 1UP lost.
N $ACAC 1UP won. They need to win two bouts to move up.
  $ACAC,$06 Decrease *#R$AA3C by one, and jump to #R$AC5F until it reaches zero.
  $ACB2,$02 Write #N$02 to *#R$AA3C, ready for the next rank.
  $ACB4,$03 Call #R$AF27.
  $ACB7,$05 Write #N$01 to *#R$AF35, so the new background is drawn.
N $ACBC The rank is binary-coded decimal, so #N$10 is the 10th Dan.
  $ACBC,$08 Jump to #R$ACDB if *#R$B05F is #N($10), as that's the highest rank.
  $ACC4,$04 Add one to the rank.
  $ACC8,$04 Raise 2UP's skill level at *#R$AA80 by one.
  $ACCC,$03 Jump to #R$AC5F.
N $ACCF Nobody won. A draw is played again.
@ $ACCF label=Start_1UP_Game_Test_Draw
  $ACCF,$04 Jump to #R$ACD9 if the result isn't #N$81 (a draw).
  $ACD3,$03 Call #R$ACE8.
  $ACD6,$03 Jump to #R$AC5F.
N $ACD9 1UP lost, or the game was stopped.
@ $ACD9 label=Start_1UP_Game_Over
  $ACD9,$01 Set #REGa to #N$00.
  $ACDA,$01 Return.
N $ACDB There are no more ranks, so give 2UP a random skill level between #N$07
. and #N$0A.
@ $ACDB label=Start_1UP_Game_Highest_Rank
  $ACDB,$03 Call #R$A3FF.
  $ACDE,$02,b$01 Keep only bits 0-1.
  $ACE0,$02 Add #N$07.
  $ACE2,$03 Write the level to *#R$AA80.
  $ACE5,$03 Jump to #R$AC5F.

c $ACE8 Play Draw Animation
@ $ACE8 label=Play_Draw_Animation
D $ACE8 Shows both fighters facing the front.
  $ACE8,$08 Write #N$19 to;
. #LIST
. { *#R$AA0C }
. { *#R$AA4C }
. LIST#
N $ACF0 This part is also used by #R$AE26, with a different animation.
N $ACF0 *#R$AA0D is cleared twice here. One of them looks like it was meant to
. be *#R$AA4D, which is the same flag for 2UP. It doesn't cause any problems, as
. #R$95D4 clears the flag whenever it starts an animation.
@ $ACF0 label=Play_Animation
  $ACF0,$13 Write #N$00 to;
. #LIST
. { *#R$AA0D }
. { *#R$AA0B }
. { *#R$AA4B }
. { *#R$AA16 }
. { *#R$AA56 }
. { *#R$AA0D }
. LIST#
  $AD03,$08 Write #N$7A to;
. #LIST
. { *#R$AA18 }
. { *#R$AA58 }
. LIST#
N $AD0B Keep going until 1UP's animation has finished.
@ $AD0B label=Play_Animation_Loop
  $AD0B,$03 Call #R$95D4.
  $AD0E,$03 Call #R$BF13.
  $AD11,$06 Jump to #R$AD0B until *#R$AA0D is set.
  $AD17,$01 Return.

c $AD18 Play 1UP Bout
@ $AD18 label=Play_1UP_Bout
D $AD18 Plays rounds until a fighter has two full yin-yangs, or the time runs
. out.
R $AD18 O:A #N$01 if 1UP won, #N$00 if they lost, #N$81 for a draw, or #N$80 if the game was stopped
  $AD18,$05 Call #R$AE26 and return if the game was stopped.
  $AD1D,$05 Call #R$AF01 and jump to #R$AD37 unless one fighter has been hit.
  $AD22,$03 Call #R$900E.
  $AD25,$03 Call #R$AF36.
  $AD28,$03 Fetch *#R$AA01.
N $AD2B See #POKE(points_to_win_p1,Points to win (P1)).
  $AD2B,$04 Jump to #R$AD5F if 1UP has #N$04 or more.
  $AD2F,$03 Fetch *#R$AA41.
N $AD32 See #POKE(points_to_win_p2,Points to win (P2)).
  $AD32,$05 Jump to #R$AD94 if 2UP has #N$04 or more.
N $AD37 Nobody has won yet.
@ $AD37 label=Play_1UP_Bout_Next_Round
  $AD37,$07 Write #N$00 to *#R$AA08 and *#R$AA48.
  $AD3E,$06 Jump to #R$AD18 if *#R$9C2B shows there's still time left.
N $AD44 Time has run out, so the fighter with the most yin-yangs wins.
  $AD44,$07 Compare *#R$AA01 with *#R$AA41.
  $AD4B,$02 Jump to #R$AD94 if 2UP has more.
N $AD4D See #POKE(win_on_draw,Win on draw).
  $AD4D,$02 Jump to #R$AD51 if they have the same.
  $AD4F,$02 Jump to #R$AD5F, as 1UP has more.
N $AD51 The yin-yangs are level, so the fighter who scored the most points in
. this bout wins.
@ $AD51 label=Play_1UP_Bout_Compare_Points
  $AD51,$07 Compare *#R$AA02 with *#R$AA42.
  $AD58,$02 Jump to #R$AD91 if 2UP has more.
  $AD5A,$02 Jump to #R$AD99 if they have the same.
  $AD5C,$03 Call #R$AE78, which does nothing.
N $AD5F 1UP won the bout.
@ $AD5F label=Play_1UP_Bout_Won
  $AD5F,$03 Call #R$AE7A.
  $AD62,$06 Jump to #R$AD8B if there's no time left at *#R$9CA5.
  $AD68,$06 Call #R$AF1D for a short delay.
N $AD6E Give 1UP a bonus of 100 points for each second which is left.
@ $AD6E label=Play_1UP_Bout_Bonus_Loop
  $AD6E,$05 Call #R$AF52 with #REGb set to #N$01.
  $AD73,$03 Call #R$9CA0.
  $AD76,$03 Call #R$9C93.
  $AD79,$06 Call #R$AF1D for a short delay.
  $AD7F,$03 Fetch *#R$9CA5.
N $AD82 See #POKE(combat_without_time,Combat without time).
  $AD82,$03 Jump to #R$AD6E until there's no time left.
  $AD85,$03 Call #R$9C93.
  $AD88,$03 Call #R$AF1A.
N $AD8B The bonus is finished.
@ $AD8B label=Play_1UP_Bout_Bonus_Done
  $AD8B,$03 Call #R$AEF8.
  $AD8E,$02 Set #REGa to #N$01.
  $AD90,$01 Return.
N $AD91 2UP won the bout on points.
@ $AD91 label=Play_1UP_Bout_Lost_On_Points
  $AD91,$03 Call #R$AE9B, which does nothing.
N $AD94 2UP won the bout, so 1UP's game is over.
@ $AD94 label=Play_1UP_Bout_Lost
  $AD94,$03 Call #R$AE9D.
  $AD97,$01 Set #REGa to #N$00.
  $AD98,$01 Return.
N $AD99 The bout is a draw.
@ $AD99 label=Play_1UP_Bout_Draw
  $AD99,$02 Set #REGa to #N$81.
  $AD9B,$01 Return.

c $AD9C Start 2UP Game
@ $AD9C label=Start_2UP_Game
D $AD9C Plays a two player game. This is always four bouts, and the player with
. the highest score at the end wins.
  $AD9C,$10 Write #N$00 to;
. #LIST
. { *#R$B05F }
. { *#R$AA06 }
. { *#R$AA46 }
. { *#R$AA08 }
. { *#R$AA48 }
. LIST#
  $ADAC,$05 Write #N$02 to *#R$AF34.
N $ADB1 Play the music at the start of the game.
N $ADB1 #HTML(#AUDIO0(intro-music.wav)(#INCLUDE(IntroMusic)))
  $ADB1,$03 Call #R$90D1.
  $ADB4,$03 Call #R$909E.
  $ADB7,$03 Call #R$AF0B.
N $ADBA Each bout starts here, with a different background to the one before.
@ $ADBA label=Start_2UP_Game_Loop
  $ADBA,$06 Call #R$9200 to draw the background in *#R$AF34.
  $ADC0,$03 Call #R$98BF.
  $ADC3,$05 Call #R$AF52 to add nothing, which just prints 1UP's score.
  $ADC8,$05 Call #R$AF97 to do the same for 2UP.
  $ADCD,$03 Point #REGhl at the last byte of #R$B036.
  $ADD0,$03 Call #R$A685.
  $ADD3,$03 Call #R$98BF.
  $ADD6,$03 Call #R$AEF8.
  $ADD9,$04 Write #N$00 to *#R$9C2B.
  $ADDD,$05 Call #R$AE14 and return if the game was stopped.
  $ADE2,$03 Call #R$AF27.
N $ADE5 Play the music again after each bout.
N $ADE5 #HTML(#AUDIO0(intro-music.wav)(#INCLUDE(IntroMusic)))
  $ADE5,$03 Call #R$90D1.
N $ADE8 The rank isn't shown in a two player game, so it's used to count the
. bouts.
  $ADE8,$09 Add one to *#R$B05F, and jump to #R$ADF3 if it's now #N$04.
  $ADF1,$02 Jump to #R$ADBA.
N $ADF3 The game is over, so show who won.
@ $ADF3 label=Start_2UP_Game_Over
  $ADF3,$03 Call #R$A647.
  $ADF6,$06 Jump to #R$AE07 if *#R$A6B6 shows it's a draw.
  $ADFC,$03 Jump to #R$AE0C if 2UP won.
  $ADFF,$03 Call #R$AE78, which does nothing.
  $AE02,$03 Call #R$AE7A.
  $AE05,$02 Jump to #R$AE12.
N $AE07 It's a draw.
@ $AE07 label=Start_2UP_Game_Draw
  $AE07,$03 Call #R$ACE8.
  $AE0A,$02 Jump to #R$AE12.
N $AE0C 2UP won.
@ $AE0C label=Start_2UP_Game_2UP_Won
  $AE0C,$03 Call #R$AE9B, which does nothing.
  $AE0F,$03 Call #R$AE9D.
N $AE12 Finish the game.
@ $AE12 label=Start_2UP_Game_Finish
  $AE12,$01 Set #REGa to #N$00.
  $AE13,$01 Return.

c $AE14 Play 2UP Bout
@ $AE14 label=Play_2UP_Bout
D $AE14 Plays rounds until the time runs out. The yin-yangs don't end a bout in
. a two player game.
R $AE14 O:F Sign flag set if the game was stopped
  $AE14,$05 Call #R$AE26 and return if the game was stopped.
  $AE19,$03 Call #R$909E.
  $AE1C,$03 Call #R$AF36.
  $AE1F,$06 Jump to #R$AE14 if *#R$9C2B shows there's still time left.
  $AE25,$01 Return.

c $AE26 Play Round
@ $AE26 label=Play_Round
D $AE26 Runs the fight until either #R$9C28 or #R$9C2B is set.
R $AE26 O:F Sign flag set if a game was started or stopped
  $AE26,$03 Call #R$9CA8.
N $AE29 Each pass moves and draws both fighters once.
@ $AE29 label=Play_Round_Loop
  $AE29,$05 Call #R$9745 and return if a game was started or stopped.
N $AE2E Choose which fighter is drawn on top. It depends on who's attacking, but
. a turning kick is drawn behind.
  $AE2E,$07 Jump to #R$AE51 if *#R$AA44 is #N$11 (turning kick).
  $AE35,$07 Jump to #R$AE57 if *#R$AA04 is #N$11 (turning kick).
  $AE3C,$09 Jump to #R$AE51 if 1UP's move is an attack, according to #R$A90D.
  $AE45,$0C Jump to #R$AE57 if *#R$AA44 is an attack.
N $AE51 Draw 1UP on top.
@ $AE51 label=Play_Round_1UP_On_Top
  $AE51,$04 Write #N$00 to *#R$C427.
  $AE55,$02 Jump to #R$AE5C.
N $AE57 Draw 2UP on top.
@ $AE57 label=Play_Round_2UP_On_Top
  $AE57,$05 Write #N$01 to *#R$C427.
N $AE5C Check if the round is over.
@ $AE5C label=Play_Round_Test_End
  $AE5C,$05 Return if *#R$9C28 is not zero.
  $AE61,$06 Jump to #R$AE29 if *#R$9C2B is zero.
N $AE67 Time has run out. Both fighters face the front for a moment.
  $AE67,$08 Write #N$1C to;
. #LIST
. { *#R$AA0C }
. { *#R$AA4C }
. LIST#
  $AE6F,$03 Call #R$ACF0.
  $AE72,$03 Call #R$AF1A.
  $AE75,$03 Call #R$AF1A.
N $AE78 This is also called when 1UP wins, but there's nothing for it to do.
@ $AE78 label=Play_Round_Return
  $AE78,$01 Return.
N $AE79 This is never reached.
  $AE79,$01 Return.

c $AE7A Play Victory Animation
@ $AE7A label=Play_1UP_Victory
D $AE7A Shows the winner facing the front, drawn on top of their opponent.
N $AE7A 1UP won.
  $AE7A,$05 Write #N$19 to *#R$AA0C.
  $AE7F,$05 Write #N$7A to *#R$AA18.
  $AE84,$0A Write #N$00 to;
. #LIST
. { *#R$AA0B }
. { *#R$AA16 }
. { *#R$C427 }
. LIST#
N $AE8E Keep going until 1UP's animation has finished.
@ $AE8E label=Play_1UP_Victory_Loop
  $AE8E,$03 Call #R$95D4.
  $AE91,$03 Call #R$BF13.
  $AE94,$06 Jump to #R$AE8E until *#R$AA0D is set.
  $AE9A,$01 Return.
N $AE9B This is called when 2UP wins, but there's nothing for it to do.
@ $AE9B label=Play_2UP_Victory_Unused
  $AE9B,$01 Return.
N $AE9C This is never reached.
  $AE9C,$01 Return.
N $AE9D 2UP won.
@ $AE9D label=Play_2UP_Victory
  $AE9D,$05 Write #N$19 to *#R$AA4C.
  $AEA2,$05 Write #N$7A to *#R$AA58.
  $AEA7,$07 Write #N$00 to *#R$AA4B and *#R$AA56.
  $AEAE,$04 Write #N$01 to *#R$C427.
N $AEB2 Keep going until 2UP's animation has finished.
@ $AEB2 label=Play_2UP_Victory_Loop
  $AEB2,$03 Call #R$95D4.
  $AEB5,$03 Call #R$BF13.
  $AEB8,$06 Jump to #R$AEB2 until *#R$AA4D is set.
  $AEBE,$01 Return.

c $AEBF Print Rank
@ $AEBF label=Show_Rank
D $AEBF Prints the current Dan, or "NOVICE" when the rank is zero.
  $AEBF,$06 Set the screen position to #N($0122), and fetch *#R$B05F.
  $AEC5,$02,b$01 Keep only bits 0-4.
  $AEC7,$02 Jump to #R$AED0 if the rank is higher than zero.
  $AEC9,$06 Point to #R$B045 and call #R$92E4.
  $AECF,$01 Return.
N $AED0 The player is a Dan, so find the ending for the number.
@ $AED0 label=Rank_Is_Dan
  $AED0,$07 Use #R$B04D if this is the "1st" Dan.
  $AED7,$07 Use #R$B050 if this is the "2nd" Dan.
  $AEDE,$07 Use #R$B053 if this is the "3rd" Dan.
  $AEE5,$03 Use #R$B056 for all of the others.
N $AEE8 Print the ending, and then #R$B059.
@ $AEE8 label=Print_Rank
  $AEE8,$06 Call #R$92E4.
  $AEEE,$09 Point to #R$B059 and call #R$92E4.
  $AEF7,$01 Return.

c $AEF8 Initialise Time Counter
@ $AEF8 label=Initialise_Time
D $AEF8 Resets the time to #N$1E (30 seconds) and prints it.
N $AEF8 See #POKE(extra_time,Extra time).
  $AEF8,$05 Write #N$1E to *#R$9CA5.
  $AEFD,$03 Call #R$9C93.
  $AF00,$01 Return.

c $AF01 Check For Hit
@ $AF01 label=Check_For_Hit
D $AF01 Checks if one fighter has been hit. If both have been hit at the same
. time then it doesn't count.
R $AF01 O:A #N$10 if only one fighter has been hit, or #N$00 if not
M $AF01,$09 Compare *#R$AA03 with *#R$AA43. Every fall has bit 4 set.
  $AF01,$07 Merge the two values.
  $AF08,$02,b$01 Keep only bit 4.
  $AF0A,$01 Return.

c $AF0B Reset Score
@ $AF0B label=Reset_Score
D $AF0B Clears both players' scores.
  $AF0B,$0E Write #N$00 to all of #R$B02D and #R$B030.
  $AF19,$01 Return.

c $AF1A Count Delay
@ $AF1A label=Count_Delay
D $AF1A Counts a delay up to zero. A delay of zero waits for #N$10000 steps.
  $AF1A,$03 Start the delay from zero.
N $AF1D The delay in #REGbc is counted up from here, until it reaches zero.
@ $AF1D label=Count_Delay_Loop
  $AF1D,$03 Read one byte through #REGix and ignore it.
  $AF20,$03 Add one to the low byte, and jump back to #R$AF1D until it reaches
. zero.
  $AF23,$03 Add one to the high byte, and jump back to #R$AF1D until it reaches
. zero too.
  $AF26,$01 Return.

c $AF27 Advance Background
@ $AF27 label=Advance_Background
D $AF27 Moves #R$AF34 on by one, wrapping #N$04 back to #N$01.
  $AF27,$04 Advance #R$AF34.
  $AF2B,$04 Return if the background has not reached #N$04.
  $AF2F,$03 Write #N$01 to *#R$AF34.
  $AF32,$01 Return.

g $AF33 Rank To Print
@ $AF33 label=Rank_To_Print
D $AF33 Used by the routine at #R$AC3E.
B $AF33,$01

g $AF34 Current Background
@ $AF34 label=Current_Background
D $AF34 The background drawn by #R$9200. It is #N($01), #N($02) or #N($03), and
. #R$AF27 steps it on, wrapping #N$04 to #N$01.
B $AF34,$01

g $AF35 Redraw Background
@ $AF35 label=Redraw_Background
D $AF35 Used by the routine at #R$AC3E.
B $AF35,$01

c $AF36 Award Points
@ $AF36 label=Award_1UP_Points
D $AF36 Turns any points just awarded into score, and prints it.
  $AF36,$08 Jump to #R$AF7D if *#R$AA08 is zero.
  $AF3E,$0B Fetch the points for the move at *#R$AA3F from #R$B00B.
  $AF49,$07 Jump to #R$AF52 if this was a full yin-yang.
  $AF50,$02 Halve the points, as this was only half a yin-yang.
N $AF52 Add the value in #REGb to 1UP's score.
@ $AF52 label=Add_1UP_Score
  $AF52,$01 Copy the value into #REGa.
  $AF53,$05 Add the value to 1UP's points for this bout at *#R$AA02.
  $AF58,$03 Point #REGde at #R$B02D.
  $AF5B,$03 Call #R$AFC2.
  $AF5E,$04 Write #N$00 to *#R$AA08.
  $AF62,$06 Return if *#R$9C2C is zero.
N $AF68 Print 1UP's score.
  $AF68,$03 Point to the last byte of #R$B02D.
  $AF6B,$02 Set a counter for the #N$03 bytes of the score.
  $AF6D,$03 Call #R$AFDA.
  $AF70,$03 Call #R$AFED.
  $AF73,$09 Point to #R$B024 and call #R$92E4.
  $AF7C,$01 Return.
N $AF7D 1UP has no points to add, so check 2UP.
@ $AF7D label=Award_2UP_Points
  $AF7D,$06 Return if *#R$AA48 is zero.
  $AF83,$0B Fetch the points for the move at *#R$AA3F from #R$B00B.
  $AF8E,$07 Jump to #R$AF97 if this was a full yin-yang.
  $AF95,$02 Halve the points, as this was only half a yin-yang.
N $AF97 Add the value in #REGb to 2UP's score.
@ $AF97 label=Add_2UP_Score
  $AF97,$01 Copy the value into #REGa.
  $AF98,$05 Add the value to 2UP's points for this bout at *#R$AA42.
  $AF9D,$03 Point #REGde at #R$B030.
  $AFA0,$03 Call #R$AFC2.
  $AFA3,$04 Write #N$00 to *#R$AA48.
  $AFA7,$06 Return if *#R$9C2C isn't #N$02.
N $AFAD Print 2UP's score.
  $AFAD,$03 Point to the last byte of #R$B030.
  $AFB0,$02 Set a counter for the #N$03 bytes of the score.
  $AFB2,$03 Call #R$AFDA.
  $AFB5,$03 Call #R$AFED.
  $AFB8,$09 Point to #R$B024 and call #R$92E4.
  $AFC1,$01 Return.

N $AFC2 Add the value in #REGb to the score at #REGde. The score is binary-coded
. decimal with the lowest byte first, so #N$0A has to be changed to #N$10.
@ $AFC2 label=Add_Score
  $AFC2,$07 Jump to #R$AFC9 if the value isn't #N($0A), otherwise change it to
. #N$10.
N $AFC9 Work up from the lowest byte, carrying over to the next one when it
. goes past 99.
@ $AFC9 label=Add_Score_Bytes
  $AFC9,$05 Add the value to the first byte.
  $AFCE,$06 Add any carry to the second byte.
  $AFD4,$05 Add any carry to the third byte.
  $AFD9,$01 Return.

c $AFDA Populate Score Buffer
@ $AFDA label=Populate_Score_Buffer
D $AFDA Turns a binary-coded decimal number into text at #R$B024.
R $AFDA B Number of bytes
R $AFDA HL Last byte of the number
  $AFDA,$03 Point #REGde at #R$B024.
N $AFDD Each pass turns one byte into two digits.
@ $AFDD label=Score_Buffer_Loop
  $AFDD,$01 Fetch the next byte, which holds two digits.
  $AFDE,$04 Move the first digit into bits 0-3.
  $AFE2,$03 Call #R$B004.
  $AFE5,$04 Fetch the byte again, and call #R$B004 for the second digit.
  $AFE9,$01 Move on to the byte before it.
  $AFEA,$02 Repeat for all of the bytes.
  $AFEC,$01 Return.
N $AFED Scores are stored in hundreds, so add "00" to the end.
@ $AFED label=Score_Write_Zeroes
  $AFED,$06 Write "0" twice.
N $AFF3 The player count and the rank start from here, as they aren't in
. hundreds.
@ $AFF3 label=Score_Zero_To_Space
  $AFF3,$02 Write a terminator.
N $AFF5 Replace the leading zeroes with spaces.
  $AFF5,$03 Point #REGhl at #R$B024.
  $AFF8,$02 Set a counter for #N$07 characters.
N $AFFA Only #N$07 characters are tested, so a score of zero still shows its
. last "0".
@ $AFFA label=Score_Zero_To_Space_Loop
  $AFFA,$04 Return if this character isn't "0".
  $AFFE,$03 Replace it with a space, and move on to the next character.
@ $B001 label=Score_Zero_To_Space_Next
  $B001,$02 Repeat for all of the characters.
  $B003,$01 Return.
N $B004 Write one digit to the buffer.
@ $B004 label=Convert_ASCII
  $B004,$02,b$01 Keep only bits 0-3.
  $B006,$04 Add "0" to turn it into a character, write it to the buffer and move
. on to the next one.
  $B00A,$01 Return.

b $B00B Move Points
@ $B00B label=Move_Points
D $B00B The points for a full yin-yang with each move, in hundreds. Half a
. yin-yang is worth half as much.
  $B00B,$19

t $B024 Messaging: Score Buffer
@ $B024 label=Score_Buffer
  $B024,$08 Score text buffer.

B $B02C,$01 Terminator.
N $B02D Each score is three bytes of binary-coded decimal with the lowest byte
. first. The last two zeroes of a printed score aren't stored, as #R$AFED adds
. them.
@ $B02D label=1UP_Score
B $B02D,$03 1UP score.
@ $B030 label=2UP_Score
B $B030,$03 2UP score.
@ $B033 label=HighScore_One_Player
B $B033,$03 One player high score (defaults to 1000).
@ $B036 label=HighScore_Two_Player
B $B036,$03 Two player high score (defaults to 1000).

t $B039 Messaging: "Demo"
@ $B039 label=Text_Demo
  $B039,$05,$04:$01 "#STR(#PC)".

t $B03E Messaging: "Player"
@ $B03E label=Text_Player
  $B03E,$07,$06:$01 "#STR(#PC)".

t $B045 Messaging: "Novice"
@ $B045 label=Text_Novice
  $B045,$08,$07:$01 "#STR(#PC)".

t $B04D Messaging: Suffixes
@ $B04D label=Text_ST_Suffix
  $B04D,$03,$02:$01 "#STR(#PC)".
@ $B050 label=Text_ND_Suffix
  $B050,$03,$02:$01 "#STR(#PC)".
@ $B053 label=Text_RD_Suffix
  $B053,$03,$02:$01 "#STR(#PC)".
@ $B056 label=Text_TH_Suffix
  $B056,$03,$02:$01 "#STR(#PC)".

t $B059 Messaging: "Dan"
@ $B059 label=Text_Dan
  $B059,$05,$04:$01 "#STR(#PC)".

u $B05E
  $B05E,$01

g $B05F Current Rank
@ $B05F label=Current_Rank
D $B05F Zero is a novice, and anything higher is the Dan. The demo and two
. player games use this to count the bouts instead.
  $B05F,$01

t $B060 Messaging: "Whitespace"
@ $B060 label=Text_Blank
  $B060,$0A,$09:$01 Whitespace.

u $B06A
B $B06A,$3B A copy of the end of #R$ECBE.
B $B0A5,$93 A copy of the start of #R$ED71.

c $B138 Initialise Sound
@ $B138 label=Initialise_Sound
D $B138 Sets the starting values for the sound effects.
  $B138,$05 Write #N$01 to *#R$B153.
  $B13D,$06 Write #N$FFFF to *#R$B151.
  $B143,$01 Return.

b $B144 Sound Effects
@ $B144 label=Sound_Effects
D $B144 The six effect addresses, then the bytes the effects share.
W $B144,$02 Effect #N((#PC-$B144)/$02+$01): #R(#PEEK(#PC+$01)*$100+#PEEK(#PC)).
L $B144,$02,$06
N $B150 Cleared by #R$B15A once the effect has been played.
@ $B150 label=Sound_Effect
  $B150,$01 Effect number still to play. #N$00 means none.
N $B151 Pause length. A copy is counted down by #R$B2F0, and #R$B138 leaves
. #N$FFFF here.
@ $B151 label=Sound_Delay_Count
W $B151,$02
N $B153 This byte and the two after it make the crackle in #R$B19D. #R$B2D7
. scrambles them before each half of a pulse, and the result sets how long that
. half lasts. #R$B138 starts this one at #N$01.
@ $B153 label=Sound_Shift
  $B153,$01
N $B154 The second of the three scrambled bytes. This is combined with #R$B153
. to make the length.
@ $B154 label=Sound_Shift_Middle
  $B154,$01
N $B155 The last of the three scrambled bytes. This is only used for the
. scrambling.
@ $B155 label=Sound_Shift_High
  $B155,$01
N $B156 The address where #R$B25B and #R$B297 stop.
@ $B156 label=Sound_Tone_End
W $B156,$02
N $B158 The mask #R$B25B and #R$B297 apply to each byte, which limits how long
. the speaker is on or off for.
@ $B158 label=Sound_Tone_Mask
  $B158,$01
N $B159 Speaker and border bits, the same value as #R$90D0. Keeping bits 0-4
. turns the speaker on. Keeping bits 0-2 turns the speaker off. The border
. colour stays put.
@ $B159 label=Sound_Speaker
  $B159,$01

c $B15A Play Sound Effect
@ $B15A label=Play_Sound_Effect
D $B15A Plays a sound effect, unless the sound is turned off (see #R$B2FA). Once
. it has been played, #R$B150 is cleared so that it doesn't play again.
R $B15A A Effect number, or #N$00 to play nothing
  $B15A,$02 Return if the effect number is zero.
  $B15C,$07 Return if *#R$B2FA is off, keeping the effect number.
  $B163,$09 Point at this effect in #R$B144. Effect #N$01 is the first address.
  $B16C,$04 Read the effect address.
  $B170,$03 Call the effect.
  $B173,$04 Write #N$00 to *#R$B150.
  $B177,$01 Return.
N $B178 Called so the effect returns to the clear above.
@ $B178 label=Play_Sound_Effect_Jump
  $B178,$01 Jump to the effect.

c $B179 Play Quick Sweep
@ $B179 label=Play_Quick_Sweep
D $B179 Plays noise, by using the ROM bytes from #N($000A,$04,$04) up to #N$0400
. as the delays for #R$B25B. Nothing in the game uses this effect.
N $B179 #HTML(#AUDIO0(quick-sweep.wav)(#INCLUDE(QuickSweep)))
  $B179,$08 Set the mask to keep bits 0-6, and use the ROM bytes from
. #N($000A,$04,$04) up to #N$0400.
  $B181,$03 Call #R$B25B.
  $B184,$01 Return.

c $B185 Play Slow Sweep
@ $B185 label=Play_Slow_Sweep
D $B185 Plays noise, by using the ROM bytes from #N($000A,$04,$04) up to #N$0300
. as the delays for #R$B297.
N $B185 #HTML(#AUDIO0(slow-sweep.wav)(#INCLUDE(SlowSweep)))
  $B185,$08 Set the mask to keep bits 0-5, and use the ROM bytes from
. #N($000A,$04,$04) up to #N$0300.
  $B18D,$03 Call #R$B297.
  $B190,$01 Return.

c $B191 Play Short Burst
@ $B191 label=Play_Short_Burst
D $B191 Plays a short noise, by using the ROM bytes from #N($00C0,$04,$04) up to
. #N$0100 as the delays for #R$B297.
N $B191 #HTML(#AUDIO0(short-burst.wav)(#INCLUDE(ShortBurst)))
  $B191,$08 Set the mask to keep bits 0-5, and use the ROM bytes from
. #N($00C0,$04,$04) up to #N$0100.
  $B199,$03 Call #R$B297.
  $B19C,$01 Return.

c $B19D Play Pulse
@ $B19D label=Play_Pulse
D $B19D Plays a crackle, by using pulses of irregular lengths from #R$B22D and
. #R$B244. It's in three parts, and each part is slower than the one before.
N $B19D #HTML(#AUDIO0(pulse.wav)(#INCLUDE(Pulse)))
  $B19D,$03 Set the counters for #N$03 rounds of #N$08 pulses.
N $B1A0 Each round counts the pulses down to zero, so keep a copy of the
. counters.
@ $B1A0 label=Play_Pulse_Round
  $B1A0,$01 Stash the counters on the stack.
N $B1A1 Play one pulse, by turning the speaker on and then off again.
@ $B1A1 label=Play_Pulse_Click
  $B1A1,$03 Turn the speaker on, and fetch how long to leave it on for.
  $B1A4,$02 Clear the high byte, to keep the pulses in this part short.
N $B1A6 Leave the speaker on for this long.
@ $B1A6 label=Play_Pulse_On
  $B1A6,$01 Decrease the length by one.
  $B1A7,$04 Jump back to #R$B1A6 until it's zero.
  $B1AB,$03 Turn the speaker off, and fetch how long to leave it off for.
  $B1AE,$02 Clear the high byte of this length too.
N $B1B0 Leave the speaker off for this long.
@ $B1B0 label=Play_Pulse_Off
  $B1B0,$01 Decrease the length by one.
  $B1B1,$04 Jump back to #R$B1B0 until it's zero.
  $B1B5,$03 Repeat for all of the pulses in this round.
  $B1B8,$01 Restore the counters from the stack.
  $B1B9,$03 Repeat for all of the rounds.
N $B1BC The second part is slower. The lengths can also be up to #N$01FF here,
. as the high byte isn't cleared.
  $B1BC,$03 Set the counters for #N$02 rounds of #N$08 pulses.
N $B1BF Each round counts the pulses down to zero again, so keep a copy of the
. counters.
@ $B1BF label=Play_Pulse_Slow_Round
  $B1BF,$01 Stash the counters on the stack.
N $B1C0 Play one pulse, in the same way as #R$B1A1.
@ $B1C0 label=Play_Pulse_Slow_Click
  $B1C0,$03 Turn the speaker on, and fetch how long to leave it on for.
N $B1C3 This loop has an extra instruction, so it's slower than #R$B1A6.
@ $B1C3 label=Play_Pulse_Slow_On
  $B1C3,$02 Decrease the length by one.
  $B1C5,$04 Jump back to #R$B1C3 until it's zero.
  $B1C9,$03 Turn the speaker off, and fetch how long to leave it off for.
N $B1CC Leave the speaker off for this long. This is slowed down to match
. #R$B1C3.
@ $B1CC label=Play_Pulse_Slow_Off
  $B1CC,$02 Decrease the length by one.
  $B1CE,$04 Jump back to #R$B1CC until it's zero.
  $B1D2,$03 Repeat for all of the pulses in this round.
  $B1D5,$01 Restore the counters from the stack.
  $B1D6,$03 Repeat for all of the rounds.
N $B1D9 The last part is the slowest, as it waits for longer on each count.
  $B1D9,$03 Set the counters for another #N$02 rounds of #N$08 pulses.
N $B1DC Each round needs its own copy of the counters here too.
@ $B1DC label=Play_Pulse_Slowest_Round
  $B1DC,$01 Stash the counters on the stack.
N $B1DD Play one pulse, in the same way as #R$B1A1.
@ $B1DD label=Play_Pulse_Slowest_Click
  $B1DD,$03 Turn the speaker on, and fetch how long to leave it on for.
N $B1E0 This loop has #N$03 extra instructions, which makes it the slowest.
@ $B1E0 label=Play_Pulse_Slowest_On
  $B1E0,$01 Decrease the length by one.
  $B1E1,$03 Waste some time, to slow the loop down.
  $B1E4,$04 Jump back to #R$B1E0 until it's zero.
  $B1E8,$03 Turn the speaker off, and fetch how long to leave it off for.
N $B1EB Leave the speaker off for this long. This is slowed down to match
. #R$B1E0.
@ $B1EB label=Play_Pulse_Slowest_Off
  $B1EB,$01 Decrease the length by one.
  $B1EC,$03 Waste some time, to slow the loop down.
  $B1EF,$04 Jump back to #R$B1EB until it's zero.
  $B1F3,$03 Repeat for all of the pulses in this round.
  $B1F6,$01 Restore the counters from the stack.
  $B1F7,$03 Repeat for all of the rounds.
  $B1FA,$01 Return.

c $B1FB Play Two Tones
@ $B1FB label=Play_Two_Tones
D $B1FB Plays two short noises with a pause between them. Each one uses #N$40
. bytes of the ROM as the delays for #R$B297.
N $B1FB #HTML(#AUDIO0(two-tones.wav)(#INCLUDE(TwoTones)))
  $B1FB,$08 For the first noise, set the mask to keep every bit, and use the ROM
. bytes from #N($00E0,$04,$04) up to #N$0120.
  $B203,$03 Call #R$B297.
  $B206,$06 Write #N$2000 to *#R$B151.
  $B20C,$03 Wait out the pause.
  $B20F,$06 Write #N$FFFF to *#R$B151.
  $B215,$08 For the second noise, keep every bit again, and use the ROM bytes
. from #N$03C0 up to #N$0400.
  $B21D,$03 Call #R$B297 again.
  $B220,$01 Return.

c $B221 Play Long Burst
@ $B221 label=Play_Long_Burst
D $B221 Plays noise, by using the ROM bytes from #N($0080,$04,$04) up to #N$0100
. as the delays for #R$B297.
N $B221 #HTML(#AUDIO0(long-burst.wav)(#INCLUDE(LongBurst)))
  $B221,$08 Set the mask to keep bits 0-5, and use the ROM bytes from
. #N($0080,$04,$04) up to #N$0100.
  $B229,$03 Call #R$B297.
  $B22C,$01 Return.

c $B22D Turn Speaker On
@ $B22D label=Turn_Speaker_On
D $B22D Turns the speaker on, and returns how long to leave it on for. The
. length is different each time (see #R$B2D7).
R $B22D O:C Low byte of the length
R $B22D O:B High byte of the length, #N$00 or #N$01
  $B22D,$03 Fetch the speaker and border bits from *#R$B159.
  $B230,$02,b$01 Keep only bits 0-4.
  $B232,$02 Turn the speaker on. The border colour stays the same.
  $B234,$03 Scramble the bytes to get a new length.
  $B237,$04 Fetch *#R$B153.
  $B23B,$05 Combine it with *#R$B154, to make the low byte of the length.
  $B240,$02,b$01 Keep only bit 0.
  $B242,$01 Use this bit as the high byte of the length.
  $B243,$01 Return.

c $B244 Turn Speaker Off
@ $B244 label=Turn_Speaker_Off
D $B244 Turns the speaker off, and returns how long to leave it off for. The
. length is different each time (see #R$B2D7).
R $B244 O:C Low byte of the length
R $B244 O:B High byte of the length, #N$00 or #N$01
  $B244,$03 Fetch the speaker and border bits from *#R$B159.
  $B247,$02,b$01 Keep only bits 0-2.
  $B249,$02 Turn the speaker off. The border colour stays the same.
  $B24B,$03 Scramble the bytes to get a new length.
  $B24E,$04 Fetch *#R$B153.
  $B252,$05 Combine it with *#R$B154, to make the low byte of the length.
  $B257,$02,b$01 Keep only bit 0.
  $B259,$01 Use this bit as the high byte of the length.
  $B25A,$01 Return.

c $B25B Play Quick Tone
@ $B25B label=Play_Quick_Tone
D $B25B Makes a noise from a run of bytes, which are used in pairs. The first
. byte of each pair is how long the speaker is on for, and the second is how
. long it's off for. The mask limits how long these can be. #R$B297 does the
. same, but more slowly.
R $B25B A Mask for each byte
R $B25B DE Address of the first byte
R $B25B HL Address to stop at
  $B25B,$03 Write the address to stop at to *#R$B156.
  $B25E,$03 Write the mask to *#R$B158.
N $B261 Play one pair of bytes, by turning the speaker on and then off again.
@ $B261 label=Play_Quick_Tone_Pair
  $B261,$04 Fetch the mask from *#R$B158.
  $B265,$03 Fetch how long to leave the speaker on for, and apply the mask to
. it.
  $B268,$03 Use #N$01 instead if it's zero.
N $B26B The length is never zero here, as that would be counted as #N$0100
. instead.
@ $B26B label=Play_Quick_Tone_On
  $B26B,$01 Store the length in #REGb.
  $B26C,$03 Fetch the speaker and border bits from *#R$B159.
  $B26F,$02,b$01 Keep only bits 0-4.
  $B271,$02 Turn the speaker on.
N $B273 The speaker stays on while this counts down.
@ $B273 label=Play_Quick_Tone_On_Hold
  $B273,$04 Waste some time, to set the speed of the noise.
  $B277,$02 Repeat until the speaker has been on for long enough.
  $B279,$03 Fetch how long to leave the speaker off for, and apply the mask to
. it.
  $B27C,$03 Use #N$01 instead if it's zero.
N $B27F The length is never zero here either.
@ $B27F label=Play_Quick_Tone_Off
  $B27F,$01 Store the length in #REGb.
  $B280,$03 Fetch the speaker and border bits from *#R$B159.
  $B283,$02,b$01 Keep only bits 0-2.
  $B285,$02 Turn the speaker off.
N $B287 The speaker stays off while this counts down.
@ $B287 label=Play_Quick_Tone_Off_Hold
  $B287,$04 Waste some time, to set the speed of the noise.
  $B28B,$02 Repeat until the speaker has been off for long enough.
  $B28D,$03 Fetch the address to stop at from *#R$B156.
  $B290,$04 Return if this is the end of the bytes.
  $B294,$02 Jump back to #R$B261 if there are more to play.
  $B296,$01 Return.

c $B297 Play Slow Tone
@ $B297 label=Play_Slow_Tone
D $B297 Makes a noise from a run of bytes, in the same way as #R$B25B. The
. speaker stays on and off for longer here, so the noise is lower and lasts
. longer.
R $B297 A Mask for each byte
R $B297 DE Address of the first byte
R $B297 HL Address to stop at
  $B297,$03 Write the address to stop at to *#R$B156.
  $B29A,$03 Write the mask to *#R$B158.
N $B29D Play one pair of bytes, by turning the speaker on and then off again.
@ $B29D label=Play_Slow_Tone_Pair
  $B29D,$04 Fetch the mask from *#R$B158.
  $B2A1,$03 Fetch how long to leave the speaker on for, and apply the mask to
. it.
  $B2A4,$03 Use #N$01 instead if it's zero.
N $B2A7 The length is never zero here, as that would be counted as #N$0100
. instead.
@ $B2A7 label=Play_Slow_Tone_On
  $B2A7,$01 Store the length in #REGb.
  $B2A8,$03 Fetch the speaker and border bits from *#R$B159.
  $B2AB,$02,b$01 Keep only bits 0-4.
  $B2AD,$02 Turn the speaker on.
N $B2AF The speaker stays on while this counts down. It wastes more time than
. #R$B273, which makes the noise lower.
@ $B2AF label=Play_Slow_Tone_On_Hold
  $B2AF,$06 Waste some time, to set the speed of the noise.
  $B2B5,$02 Repeat until the speaker has been on for long enough.
  $B2B7,$03 Fetch how long to leave the speaker off for, and apply the mask to
. it.
  $B2BA,$03 Use #N$01 instead if it's zero.
N $B2BD The length is never zero here either.
@ $B2BD label=Play_Slow_Tone_Off
  $B2BD,$01 Store the length in #REGb.
  $B2BE,$03 Fetch the speaker and border bits from *#R$B159.
  $B2C1,$02,b$01 Keep only bits 0-2.
  $B2C3,$02 Turn the speaker off.
N $B2C5 The speaker stays off while this counts down. It's slowed down to
. match #R$B2AF.
@ $B2C5 label=Play_Slow_Tone_Off_Hold
  $B2C5,$06 Waste some time, to set the speed of the noise.
  $B2CB,$02 Repeat until the speaker has been off for long enough.
  $B2CD,$03 Fetch the address to stop at from *#R$B156.
  $B2D0,$04 Return if this is the end of the bytes.
  $B2D4,$02 Jump back to #R$B29D if there are more to play.
  $B2D6,$01 Return.

c $B2D7 Scramble Sound Bytes
@ $B2D7 label=Scramble_Sound_Bytes
D $B2D7 Scrambles the three bytes at #R$B153, so that each pulse in #R$B19D is a
. different length. All three are shifted right by one bit, and the new bit at
. the start is worked out from #R$B154 and #R$B155.
  $B2D7,$01 Stash #REGhl on the stack.
  $B2D8,$05 Fetch *#R$B154, and move its bits along by one to line them up with
. the next byte.
  $B2DD,$06 Combine this with *#R$B155, and move bit 6 of the result into the
. carry flag. This is the new bit.
  $B2E3,$05 Shift *#R$B153 right, with the new bit going in at the start.
  $B2E8,$03 Shift *#R$B154 right, taking in the bit which came out of the first
. byte.
  $B2EB,$03 Shift *#R$B155 right, taking in the bit which came out of the second
. byte.
  $B2EE,$01 Restore #REGhl from the stack.
  $B2EF,$01 Return.

c $B2F0 Sound Delay
@ $B2F0 label=Sound_Delay
D $B2F0 Waits out the pause length in #R$B151. The stored length is left
. unchanged.
  $B2F0,$04 Copy the pause length into the counter.
N $B2F4 This counts down a copy, so *#R$B151 stays the same.
@ $B2F4 label=Sound_Delay_Wait
  $B2F4,$01 Count down the pause.
  $B2F5,$04 Jump back to #R$B2F4 until the counter is zero.
  $B2F9,$01 Return.

g $B2FA Sound Flag
@ $B2FA label=Flag_Sound
D $B2FA Non-zero when sound is on. #R$8C54 writes #N$01 for on and #N$00 for
. off.
  $B2FA,$01

u $B2FB
  $B2FB,$05

b $B300 Lookup Tables
@ $B300 label=Lookup_Tables
D $B300 Read by #R$9920, #R$9D29, #R$9ED2, #R$A090 and #R$A402.
N $B300 The first two tables are moves for the computer player, in order of
. distance. This one is for when the fighters are facing in opposite directions.
  $B300,$52
N $B352 This one is for when both fighters are facing the same way.
@ $B352 label=Computer_Moves_Same_Direction
  $B352,$57
N $B3A9 Jump table for #R$A553, indexed by *#R$A618. The first entry is never
. used, as the index is never zero.
@ $B3A9 label=Plans_Jump_Table
W $B3A9,$02
W $B3AB,$12,$02 Plan #N((#PC-$B3A9)/$02): #R(#PEEK(#PC)+$100*#PEEK(#PC+$01)).
N $B3BD The plan for countering each of the opponent's moves. #N$00 means block
. it instead.
@ $B3BD label=Move_Counter_Plan
  $B3BD,$19
N $B3D6 The next eight tables are indexed by the skill level in *#R$A614.
. #R$A402 copies one byte from each of them into #R$A5EC.
@ $B3D6 label=Skill_Hold_Limit
  $B3D6,$16 For *#R$A60F.
@ $B3EC label=Skill_Attack_Variation
  $B3EC,$15 For *#R$A612.
@ $B401 label=Skill_Attack_Delay
  $B401,$0C For *#R$A617.
@ $B40D label=Skill_Walk_Limit
  $B40D,$0D For *#R$A619.
@ $B41A label=Skill_Stand_Limit
  $B41A,$0C For *#R$A61A.
@ $B426 label=Skill_Behind_Choice
  $B426,$0C For *#R$A615.
@ $B432 label=Skill_Response_Choice
  $B432,$0C For *#R$A646.
@ $B43E label=Skill_Response_Delay
  $B43E,$0B For *#R$A60B.
N $B449 The move to use instead when the opponent is close to the ground (see
. #R$A47C).
@ $B449 label=Move_Against_Low_Opponent
  $B449,$19
N $B462 The type of each move.
. #TABLE(default,centre,centre)
. { =h Type | =h Meaning }
. { #N$00 | Held on the last frame, then played backwards }
. { #N$01 | Played once }
. { #N$80 | Walking, which can be interrupted }
. TABLE#
@ $B462 label=Move_Type
  $B462,$1C
N $B47E #N$01 if the move strikes behind the fighter.
@ $B47E label=Move_Strikes_Behind
  $B47E,$1C
N $B49A An exact copy of #N$66 bytes from part of #R$F162. Nothing refers to it.
  $B49A,$66

b $B500 Left Mask
@ $B500 label=Left_Mask
D $B500 Stops a fighter's left edge from rubbing out the background beside it.
. There is one mask for each possible pixel byte. #R$8833 looks up the first
. byte of each scanline here, to find out which background pixels to the left of
. the fighter stay on the screen.
N $B500 The pixel right next to the fighter is always cleared, which gives them
. an outline. For example, where "1" is a pixel which is set:
. #TABLE(default,centre,centre)
. { =h Fighter | =h Background to keep }
. { 00011000 | 11000000 }
. { 00000001 | 11111100 }
. { 00000000 | 11111111 }
. TABLE#
  $B500,$0100

b $B600 Right Mask
@ $B600 label=Right_Mask
D $B600 Does the same job as #R$B500, but for the fighter's right edge. #R$8833
. looks up the last byte of each scanline here.
  $B600,$0100

b $B700 Bit Reverse
@ $B700 label=Bit_Reverse
D $B700 #R$88A5 reverses a pixel byte through this table when the fighter faces
. the other way.
  $B700,$0100

b $B800 First Shading
@ $B800 label=First_Shading
D $B800 Used by #R$8AD1 to shade the first scanline, and every second one after
. it. Solid areas become alternate pixels.
  $B800,$0100

b $B900 Second Shading
@ $B900 label=Second_Shading
D $B900 Used by #R$8AD1 to shade the scanlines between those which use #R$B800.
. The pixels are offset by one, for a chequered pattern.
  $B900,$0100

b $BA00 Attack Reaches
@ $BA00 label=Attack_Reaches
D $BA00 One table for each attack, pointed to by #R$A98A and #R$A9BC. Each has
. the distance where the attack lands, for every frame the opponent could be in.
. #N$80 means the opponent can't be hit in that frame.
N $BA00 The fighters are facing in opposite directions, so this is how far the
. opponent is in front of the attacker.
  $BA00,$3B,$08 Move #N$06.
@ $BA3B label=Reach_Opposite_Directions_Low_Punch
  $BA3B,$3B,$08 Move #N$07.
@ $BA76 label=Reach_Opposite_Directions_Low_Sweep
  $BA76,$3B,$08 Move #N$0A.
@ $BAB1 label=Reach_Opposite_Directions_Low_Kick
  $BAB1,$3B,$08 Move #N$0B.
@ $BAEC label=Reach_Opposite_Directions_Kick
  $BAEC,$3B,$08 Move #N$0C.
@ $BB27 label=Reach_Opposite_Directions_High_Kick
  $BB27,$3B,$08 Move #N$0D.
@ $BB62 label=Reach_Opposite_Directions_Flying_Kick
  $BB62,$3B,$08 Move #N$0E.
@ $BB9D label=Reach_Opposite_Directions_Kick_Behind
  $BB9D,$3B,$08 Move #N$0F.
@ $BBD8 label=Reach_Opposite_Directions_Low_Sweep_Behind
  $BBD8,$3B,$08 Move #N$10.
@ $BC13 label=Reach_Opposite_Directions_Turning_Kick
  $BC13,$3B,$08 Move #N$11.
@ $BC4E label=Reach_Opposite_Directions_Short_Punch
  $BC4E,$3B,$08 Move #N$18.
N $BC89 The fighters are facing the same way, so this is how far the attacker is
. ahead of the opponent. It's negative when the opponent is in front.
@ $BC89 label=Reach_Same_Direction_Punch
  $BC89,$3B,$08 Move #N$06.
@ $BCC4 label=Reach_Same_Direction_Low_Punch
  $BCC4,$3B,$08 Move #N$07.
@ $BCFF label=Reach_Same_Direction_Low_Sweep
  $BCFF,$3B,$08 Move #N$0A.
@ $BD3A label=Reach_Same_Direction_Low_Kick
  $BD3A,$3B,$08 Move #N$0B.
@ $BD75 label=Reach_Same_Direction_Kick
  $BD75,$3B,$08 Move #N$0C.
@ $BDB0 label=Reach_Same_Direction_High_Kick
  $BDB0,$3B,$08 Move #N$0D.
@ $BDEB label=Reach_Same_Direction_Flying_Kick
  $BDEB,$3B,$08 Move #N$0E.
@ $BE26 label=Reach_Same_Direction_Kick_Behind
  $BE26,$3B,$08 Move #N($0F), but nothing points here (see #R$A9BC).
@ $BE61 label=Reach_Same_Direction_Low_Sweep_Behind
  $BE61,$3B,$08 Move #N$10.
@ $BE9C label=Reach_Same_Direction_Turning_Kick
  $BE9C,$3B,$08 Move #N$11.
@ $BED7 label=Reach_Same_Direction_Short_Punch
  $BED7,$3B,$08 Move #N$18.
  $BF12,$01

c $BF13 Draw Sprites
@ $BF13 label=Draw_Sprites
D $BF13 Redraws both fighters. If they're close together then they're drawn
. together in the fighter buffer, so that one can be in front of the other.
. Otherwise #R$C101 draws them one at a time.
  $BF13,$09 Copy 2UP's frame number to *#R$C425.
  $BF1C,$06 Copy 2UP's horizontal position to *#R$C41D.
  $BF22,$06 Copy 2UP's vertical position to *#R$C41E.
  $BF28,$06 Copy *#R$AA57 to *#R$C420 for #R$C1CC.
  $BF2E,$09 Copy 1UP's frame number to *#R$C423.
  $BF37,$06 Copy 1UP's horizontal position to *#R$C41B.
  $BF3D,$06 Copy 1UP's vertical position to *#R$C41C.
  $BF43,$06 Copy *#R$AA17 to *#R$C41F for #R$C1A2.
N $BF49 Turn each frame number into the address of its graphics.
@ $BF49 label=Draw_Sprites_Frames
  $BF49,$0B Index 1UP's frame in #R$C440.
  $BF54,$0A Turn the word into the address of the frame, and write it to
. *#R$C428.
  $BF5E,$0B Index 2UP's frame in the same table.
  $BF69,$0A Turn the word into the address of the frame, and write it to
. *#R$C42A.
N $BF73 Build the box around each fighter now and where it stood last time. Each
. lower edge is #N$BE.
@ $BF73 label=Draw_Sprites_Boxes
  $BF73,$0B Compare 1UP's left edge with where it was last time.
  $BF7E,$04 Write whichever is further left to *#R$C434.
  $BF82,$04 Point #REGix at 1UP's frame.
  $BF86,$0F Add the width of the frame to get 1UP's right edge, and compare
. it with where it was last time.
  $BF95,$04 Write whichever is further right to *#R$C435.
  $BF99,$0B Compare 1UP's upper edge with where it was last time.
  $BFA4,$04 Write whichever is higher up to *#R$C436.
  $BFA8,$0F Add the height of the frame to get 1UP's lower edge, and
. compare it with where it was last time.
  $BFB7,$06 Ignore the result, and write #N$BE to *#R$C437.
  $BFBD,$0B Compare 2UP's left edge with where it was last time.
  $BFC8,$04 Write whichever is further left to *#R$C438.
  $BFCC,$04 Point #REGiy at 2UP's frame.
  $BFD0,$0F Add the width of the frame to get 2UP's right edge, and compare
. it with where it was last time.
  $BFDF,$04 Write whichever is further right to *#R$C439.
  $BFE3,$0B Compare 2UP's upper edge with where it was last time.
  $BFEE,$04 Write whichever is higher up to *#R$C43A.
  $BFF2,$0F Add the height of the frame to get 2UP's lower edge, and
. compare it with where it was last time.
  $C001,$06 Ignore the result, and write #N$BE to *#R$C43B.
N $C007 Remember where both fighters are for the next draw.
@ $C007 label=Draw_Sprites_Save_Edges
  $C007,$0D Save 1UP's left and right edges.
  $C014,$0D Save 1UP's upper and lower edges.
  $C021,$0D Save 2UP's left and right edges.
  $C02E,$0D Save 2UP's upper and lower edges.
N $C03B See if the fighters are close enough to be drawn together. Positions
. are in units of two pixels, so this is when the gap between their boxes is no
. more than #N$16 pixels.
@ $C03B label=Draw_Sprites_Shared_Box
  $C03B,$0D Jump to #R$C101 if 2UP's right edge plus #N$0B is still left of
. 1UP.
  $C048,$0D Jump to #R$C101 if 1UP's right edge plus #N$0B is still left of
. 2UP.
  $C055,$0B Compare the left edges of the two boxes.
  $C060,$04 Write whichever is further left to *#R$C434.
  $C064,$0B Compare the right edges.
  $C06F,$04 Write whichever is further right to *#R$C435.
  $C073,$0B Compare the upper edges.
  $C07E,$04 Write whichever is higher up to *#R$C436.
  $C082,$0B Compare the lower edges.
  $C08D,$04 Write whichever is lower down to *#R$C437.
  $C091,$0F Leave the fighter buffer width in #REGh. It is the shared width
. divided by #N($04), with #N$02 added.
  $C0A0,$06 Write that width to *#R$C40A and *#R$C40F.
  $C0A6,$0C Write the shared height to *#R$C409 for #R$C3E4, and leave it in
. #REGl.
  $C0B2,$03 Take the shared left edge.
  $C0B5,$02,b$01 Round it down to a multiple of #N$04.
  $C0B7,$01 Keep it as the horizontal start.
  $C0B8,$07 Remember the shared upper edge at *#R$C41A.
  $C0BF,$04 Subtract #N($48), as #R$8000 starts from this row.
  $C0C3,$03 Copy that rectangle of #R$8000 into the fighter buffer.
  $C0C6,$0C Draw both fighters relative to the shared left and upper edges.
  $C0D2,$07 Jump to #R$C0E2 if *#R$C427 is zero.
  $C0D9,$06 Draw 1UP and then 2UP, so 2UP is on top.
  $C0DF,$03 Jump to #R$C0E8.
N $C0E2 1UP is on top.
@ $C0E2 label=Draw_Sprites_1UP_On_Top
  $C0E2,$06 Draw 2UP and then 1UP.
N $C0E8 Copy the fighter buffer to the screen.
@ $C0E8 label=Draw_Sprites_Copy
  $C0E8,$06 Turn the shared upper edge into a screen address.
  $C0EE,$0C Move right by the shared left edge divided by #N$04.
  $C0FA,$06 Copy the fighter buffer at #R$F730 to that address.
  $C100,$01 Return.

c $C101 Draw Sprites Separately
@ $C101 label=Draw_Sprites_Separately
D $C101 Draws each fighter in the fighter buffer on their own, as they're too
. far apart to be drawn together.
N $C101 Draw 1UP.
  $C101,$0F Leave the fighter buffer width in #REGh. It's 1UP's width
. divided by #N($04), with #N$02 added.
  $C110,$06 Write the width to *#R$C40A and *#R$C40F.
  $C116,$0C Write 1UP's height to *#R$C409, and leave it in #REGl.
  $C122,$03 Fetch the left edge.
  $C125,$02,b$01 Round it down to a multiple of #N$04.
  $C127,$01 Store it in #REGb.
  $C128,$07 Write the upper edge to *#R$C41A.
  $C12F,$04 Subtract #N($48), as #R$8000 starts from this row.
  $C133,$03 Call #R$C234.
  $C136,$03 Call #R$C1A2.
  $C139,$06 Turn the upper edge into a screen address.
  $C13F,$0C Move right by the left edge divided by #N$04.
  $C14B,$06 Copy the fighter buffer at #R$F730 to that address.
N $C151 Now do the same for 2UP.
  $C151,$0F Leave the fighter buffer width in #REGh. It's 2UP's width
. divided by #N($04), with #N$02 added.
  $C160,$06 Write the width to *#R$C40A and *#R$C40F.
  $C166,$0C Write 2UP's height to *#R$C409, and leave it in #REGl.
  $C172,$03 Fetch the left edge.
  $C175,$02,b$01 Round it down to a multiple of #N$04.
  $C177,$01 Store it in #REGb.
  $C178,$07 Write the upper edge to *#R$C41A.
  $C17F,$04 Subtract #N($48), as #R$8000 starts from this row.
  $C183,$03 Call #R$C234.
  $C186,$03 Call #R$C1CC.
  $C189,$06 Turn the upper edge into a screen address.
  $C18F,$0C Move right by the left edge divided by #N$04.
  $C19B,$06 Copy the fighter buffer at #R$F730 to that address.
  $C1A1,$01 Return.

c $C1A2 Draw 1UP
@ $C1A2 label=Draw_1UP
D $C1A2 Draws 1UP into the fighter buffer, using their position within it.
  $C1A2,$06 Write *#R$C421 to *#R$C411.
  $C1A8,$06 Write *#R$C41F to *#R$C410.
  $C1AE,$03 Fetch *#R$C434.
  $C1B1,$02,b$01 Round it down to a multiple of #N$04.
  $C1B3,$06 Subtract this from *#R$C41B and store the result in #REGb.
  $C1B9,$09 Subtract *#R$C436 from *#R$C41C and store the result in #REGc.
  $C1C2,$09 Call #R$C34F to draw *#R$C428 into #R$F730.
  $C1CB,$01 Return.

c $C1CC Draw 2UP
@ $C1CC label=Draw_2UP
D $C1CC Draws 2UP into the fighter buffer, using their position within it.
  $C1CC,$06 Write *#R$C422 to *#R$C411.
  $C1D2,$06 Write *#R$C420 to *#R$C410.
  $C1D8,$03 Fetch *#R$C438.
  $C1DB,$02,b$01 Round it down to a multiple of #N$04.
  $C1DD,$06 Subtract this from *#R$C41D and store the result in #REGb.
  $C1E3,$09 Subtract *#R$C43A from *#R$C41E and store the result in #REGc.
  $C1EC,$09 Call #R$C34F to draw *#R$C42A into #R$F730.
  $C1F5,$01 Return.

c $C1F6 Order Pair
@ $C1F6 label=Order_Pair
D $C1F6 Puts the smaller of #REGd and #REGe into #REGd, and the larger into
. #REGe.
R $C1F6 DE The two bytes to order
R $C1F6 O:D The smaller byte
R $C1F6 O:E The larger byte
  $C1F6,$01 Stash the pair on the stack.
  $C1F7,$05 Jump to #R$C201 if #REGd is less than #REGe.
N $C1FC #REGd is the larger byte, so exchange the pair.
@ $C1FC label=Order_Pair_Swap
  $C1FC,$04 Restore the pair and exchange #REGd with #REGe.
  $C200,$01 Return.
N $C201 #REGd is already the smaller byte.
@ $C201 label=Order_Pair_Keep
  $C201,$01 Restore the pair from the stack.
  $C202,$01 Return.

c $C203 Calculate Screen Address
@ $C203 label=Screen_Calculation
D $C203 Turns a pixel row into the screen buffer address of its first byte.
R $C203 A Pixel row
R $C203 O:HL Screen buffer address
N $C203 Find which third of the screen the row is in.
  $C203,$01 Keep a copy of the row in #REGe.
  $C204,$02,b$01 Keep only bits 6-7.
  $C206,$03 Jump to #R$C21A if it's in the top third.
  $C209,$05 Jump to #R$C214 if it's in the middle third.
N $C20E The row is in the bottom third of the screen.
@ $C20E label=Screen_Bottom
  $C20E,$03 Start from #N$5000 (screen buffer), the bottom third.
  $C211,$03 Jump to #R$C21D.
N $C214 The row is in the middle third of the screen.
@ $C214 label=Screen_Middle
  $C214,$03 Start from #N$4800 (screen buffer), the middle third.
  $C217,$03 Jump to #R$C21D.
N $C21A The row is in the top third of the screen.
@ $C21A label=Screen_Top
  $C21A,$03 Start from #N$4000 (screen buffer), the top third.
N $C21D Add the pixel row within the character. Each one is #N$0100 bytes
. further on.
@ $C21D label=Screen_Calculation_Row
  $C21D,$01 Fetch the row again.
  $C21E,$02,b$01 Keep only bits 0-2.
  $C220,$04 Add this to the high byte of the address.
N $C224 Add the character row. Each one is #N$20 bytes further on.
  $C224,$01 Fetch the row again.
  $C225,$02,b$01 Keep only bits 3-5, which is the character row multiplied by
. #N$08.
  $C227,$0B Multiply it by #N($04), and store the result in #REGbc.
  $C232,$01 Add this to the address.
  $C233,$01 Return.

c $C234 Fill Fighter Buffer
@ $C234 label=Fill_FighterBuffer
D $C234 Fills the fighter buffer with a piece of the background from #R$8000.
. Any rows below the end of the shadow buffer are cleared instead.
R $C234 B Horizontal position
R $C234 C Row in the shadow buffer
R $C234 H Width in bytes
R $C234 L Height
  $C234,$03 Call #R$C305.
  $C237,$05 Write #N$00 to *#R$C2B4.
  $C23C,$08 Jump to #R$C257 if the last row is in the shadow buffer, which has
. #N$40 rows.
N $C244 The rectangle goes past the end of the shadow buffer.
  $C244,$0A Cut the height down to the rows which are in the shadow buffer, and
. write the number which aren't to *#R$C2B2.
  $C24E,$04 Write the width to *#R$C2B3.
  $C252,$05 Write #N$01 to *#R$C2B4.
N $C257 Copy the background.
@ $C257 label=Fill_FighterBuffer_Copy
  $C257,$02 Store the width in #REGc and the height in #REGb.
  $C259,$04 Point #REGhl at the right place in #R$8000.
  $C25D,$03 Point #REGde at #R$F730.
N $C260 Each pass copies one row of the background.
@ $C260 label=Fill_FighterBuffer_Copy_Loop
  $C260,$02 Stash the counters and the shadow buffer address on the stack.
  $C262,$04 Copy one row.
  $C266,$05 Restore the shadow buffer address from the stack, and move down one
. row.
  $C26B,$03 Restore the counters from the stack, and repeat for all of the rows.
  $C26E,$05 Return if *#R$C2B4 shows there's nothing to clear.
N $C273 Clear the rest of the fighter buffer.
  $C273,$01 Stash the fighter buffer address on the stack.
  $C274,$0B Multiply *#R$C2B2 by *#R$C2B3, to get the number of bytes to clear.
  $C27F,$03 Jump to #R$C282.
N $C282 The total may not divide by #N($08), so clear any odd bytes first.
@ $C282 label=Fill_FighterBuffer_Clear
  $C282,$02 Store the number of bytes in #REGde.
  $C284,$01 Restore the fighter buffer address from the stack.
  $C285,$01 Fetch the low byte of the number.
  $C286,$02,b$01 Keep only bits 0-2.
  $C288,$02 Jump to #R$C291 if it divides exactly.
  $C28A,$02 Store the number of odd bytes in #REGb, and set #REGa to #N$00.
N $C28C There are between #N$01 and #N$07 of these.
@ $C28C label=Fill_FighterBuffer_Clear_Odd_Loop
  $C28C,$05 Clear a byte, and repeat for all of the odd bytes.
N $C291 Clear the rest #N$08 bytes at a time, working backwards with the stack
. pointer.
@ $C291 label=Fill_FighterBuffer_Clear_Fast
  $C291,$01 Point #REGhl at the end of the fighter buffer.
  $C292,$0B Divide the number of bytes by #N$08.
  $C29D,$04 Write the stack pointer to *#R$C2B0.
  $C2A1,$01 Point the stack pointer at the end of the fighter buffer.
  $C2A2,$03 Set #REGhl to #N($0000,$04,$04).
N $C2A5 Each value put on the stack clears two bytes, so this is much faster
. than clearing them one at a time.
@ $C2A5 label=Fill_FighterBuffer_Clear_Fast_Loop
  $C2A5,$06 Clear #N$08 bytes, and repeat until the fighter buffer is clear.
  $C2AB,$04 Restore the stack pointer from *#R$C2B0.
  $C2AF,$01 Return.
N $C2B0 Variables for this routine.
@ $C2B0 label=Fill_FighterBuffer_Stack_Pointer
W $C2B0,$02 Keeps the stack pointer while it's used to clear the fighter buffer.
@ $C2B2 label=Fill_FighterBuffer_Clear_Rows
B $C2B2,$01 Number of rows to clear.
@ $C2B3 label=Fill_FighterBuffer_Clear_Width
B $C2B3,$01 Width of the rows to clear.
@ $C2B4 label=Fill_FighterBuffer_Clear_Flag
B $C2B4,$01 Set when there are rows to clear.

c $C2B5 Position Graphic
@ $C2B5 label=Position_Graphic
D $C2B5 Works out where a graphic goes in the fighter buffer, and draws it.
R $C2B5 B Horizontal position in the fighter buffer
R $C2B5 C Vertical position in the fighter buffer
R $C2B5 DE Fighter buffer
R $C2B5 HL Graphic
  $C2B5,$02 Stash the graphic and fighter buffer addresses on the stack.
  $C2B7,$08 Multiply the vertical position by *#R$C40D.
  $C2BF,$09 Add the horizontal position divided by #N($04), as there are four
. positions in each byte.
  $C2C8,$04 Restore the fighter buffer address from the stack, and add it to
. get the drawing address in #REGde.
  $C2CC,$01 Restore the graphic address from the stack.
N $C2CD The remainder is how far the graphic needs to be shifted.
  $C2CD,$01 Fetch the horizontal position.
  $C2CE,$02,b$01 Keep only bits 0-1.
  $C2D0,$03 Jump to #R$C2EC if it's zero.
  $C2D3,$05 Jump to #R$C2E7 if it's #N$01.
  $C2D8,$05 Jump to #R$C2E2 if it's #N$02.
  $C2DD,$02 Set bit 3 in #REGc, to shift by six pixels.
  $C2DF,$03 Jump to #R$C2EE.
N $C2E2 The remainder is #N$02.
@ $C2E2 label=Position_Graphic_Shift_Four
  $C2E2,$02 Set bit 2 in #REGc, to shift by four pixels.
  $C2E4,$03 Jump to #R$C2EE.
N $C2E7 The remainder is #N$01.
@ $C2E7 label=Position_Graphic_Shift_Two
  $C2E7,$02 Set bit 1 in #REGc, to shift by two pixels.
  $C2E9,$03 Jump to #R$C2EE.
N $C2EC There's no remainder.
@ $C2EC label=Position_Graphic_No_Shift
  $C2EC,$02 Set #REGc to #N($00), as no shift is needed.
N $C2EE #REGc now has the bit for the shift, if there is one.
@ $C2EE label=Position_Graphic_Draw
  $C2EE,$07 Combine this with *#R$C40C, and write the result to *#R$C40E.
  $C2F5,$06 Write *#R$C40B to *#R$C407.
  $C2FB,$06 Write *#R$C40D to *#R$C408.
  $C301,$03 Call #R$8803.
  $C304,$01 Return.

c $C305 Calculate Shadow Buffer Offset
@ $C305 label=Shadow_Buffer_Offset
D $C305 Turns a position into an offset from the start of #R$8000.
R $C305 B Horizontal position
R $C305 C Row
R $C305 O:DE Offset
  $C305,$01 Stash #REGhl on the stack.
  $C306,$06 Multiply the row by #N($20), the number of bytes in each row.
  $C30C,$09 Add the horizontal position divided by #N($04), as there are four
. positions in each byte.
  $C315,$02 Copy the result to #REGde.
  $C317,$01 Restore #REGhl from the stack.
  $C318,$01 Return.

c $C319 Multiply
@ $C319 label=Multiply
D $C319 Multiplies two bytes.
R $C319 D First number
R $C319 E Second number
R $C319 O:HL Result
  $C319,$01 Start with #N$00 as the high byte of the result.
  $C31A,$05 Add #REGd to the high byte if the first bit of #REGe is set.
N $C31F The next bits are all tested in the same way. Each shift moves the
. lowest bit of the result into #REGe, where it replaces the bit which was just
. used.
@ $C31F label=Multiply_Second_Bit
  $C31F,$06 Shift the result, and do the same for the second bit.
@ $C325 label=Multiply_Third_Bit
  $C325,$06 Shift the result, and do the same for the third bit.
@ $C32B label=Multiply_Fourth_Bit
  $C32B,$06 Shift the result, and do the same for the fourth bit.
@ $C331 label=Multiply_Fifth_Bit
  $C331,$06 Shift the result, and do the same for the fifth bit.
@ $C337 label=Multiply_Sixth_Bit
  $C337,$06 Shift the result, and do the same for the sixth bit.
@ $C33D label=Multiply_Seventh_Bit
  $C33D,$06 Shift the result, and do the same for the seventh bit.
@ $C343 label=Multiply_Eighth_Bit
  $C343,$06 Shift the result, and do the same for the eighth bit.
N $C349 All eight bits have been tested. After one more shift, the high byte
. of the result is in #REGa and the low byte is in #REGe.
@ $C349 label=Multiply_Finish
  $C349,$03 Shift the result one last time.
  $C34C,$02 Copy the result to #REGhl.
  $C34E,$01 Return.

c $C34F Draw Frame
@ $C34F label=Draw_Frame
D $C34F Draws every piece of a fighter's frame. See #R$C4CC for the format.
R $C34F B Horizontal position in the fighter buffer
R $C34F C Vertical position in the fighter buffer
R $C34F DE Fighter buffer
R $C34F HL Frame
  $C34F,$04 Write the horizontal position to *#R$C412.
  $C353,$04 Write the vertical position to *#R$C413.
  $C357,$03 Fetch the number of pieces into #REGb.
  $C35A,$05 Write the frame's width to *#R$C416.
  $C35F,$05 Write the frame's height to *#R$C417.
N $C364 Each pass draws one piece of the fighter.
@ $C364 label=Draw_Frame_Loop
  $C364,$02 Stash the fighter buffer address and the counter on the stack.
  $C366,$03 Call #R$C36E.
  $C369,$02 Restore the counter and the fighter buffer address from the stack.
  $C36B,$02 Repeat for all of the pieces.
  $C36D,$01 Return.

c $C36E Draw Frame Piece
@ $C36E label=Draw_Frame_Piece
D $C36E Draws one piece of a fighter's frame.
R $C36E DE Fighter buffer
R $C36E HL Piece
R $C36E O:HL Next piece
  $C36E,$05 Write the piece's horizontal offset to *#R$C414.
  $C373,$05 Write its vertical offset to *#R$C415.
  $C378,$08 Write the length of its graphic to *#R$C418.
  $C380,$01 Stash the graphic address on the stack.
  $C381,$06 Write *#R$C40F to *#R$C40D.
  $C387,$06 Write *#R$C410 to *#R$C40C.
  $C38D,$06 Write *#R$C411 to *#R$C40B.
N $C393 Work out the vertical position.
  $C393,$09 Add *#R$C415 to *#R$C413 and store the result in #REGc.
  $C39C,$08 Jump to #R$C3B0 if *#R$C415 isn't #N$FF.
N $C3A4 An offset of #N$FF means the piece stays on the ground. This is used for
. the shadow when a fighter jumps.
  $C3A4,$0C Set #REGc to #N$0C rows above the ground at #N($BE), taking away
. the top of the fighter buffer at *#R$C41A.
N $C3B0 Work out the horizontal position.
@ $C3B0 label=Draw_Frame_Piece_Horizontal
  $C3B0,$07 Jump to #R$C3C3 if *#R$C410 shows the fighter is facing left.
  $C3B7,$09 Add *#R$C414 to *#R$C412 and store the result in #REGb.
  $C3C0,$03 Jump to #R$C3DA.
N $C3C3 The fighter is facing left, so measure the offset from the other side of
. the frame.
@ $C3C3 label=Draw_Frame_Piece_Mirrored
  $C3C3,$05 Stash the position on the stack, and fetch *#R$C414 into #REGb.
  $C3C8,$02 Fetch the graphic's width in bytes into #REGc.
  $C3CA,$0B Subtract the offset and the graphic's width from *#R$C416.
  $C3D5,$05 Add *#R$C412 and store the result in #REGb.
N $C3DA #REGb and #REGc now hold the position of the piece, whichever way the
. fighter is facing.
@ $C3DA label=Draw_Frame_Piece_Draw
  $C3DA,$03 Call #R$C2B5.
  $C3DD,$06 Restore the graphic address from the stack, and add *#R$C418 to
. point to the next piece.
  $C3E3,$01 Return.

c $C3E4 Copy Fighter Buffer To Screen
@ $C3E4 label=Copy_FighterBuffer_ToScreen
D $C3E4 Copies the finished fighter buffer to the screen.
R $C3E4 DE Screen buffer address
R $C3E4 HL Fighter buffer
  $C3E4,$08 Fetch the height from *#R$C409 into #REGb, and the width from
. *#R$C40A into #REGc.
N $C3EC Each pass copies one pixel row.
@ $C3EC label=Copy_FighterBuffer_ToScreen_Loop
  $C3EC,$02 Stash the counters and the screen address on the stack.
  $C3EE,$04 Copy one row.
  $C3F2,$02 Restore the screen address and the counters from the stack.
N $C3F4 Move the screen address down by one row.
  $C3F4,$02 Move down by one pixel row.
  $C3F6,$02,b$01 Keep only bits 0-2.
  $C3F8,$02 Jump to #R$C404 if this is still the same character row.
  $C3FA,$06 Move to the next character row, and jump to #R$C404 if it's in the
. next third of the screen.
  $C400,$04 Stay in the same third of the screen.
N $C404 The screen address is ready for the next row.
@ $C404 label=Copy_FighterBuffer_ToScreen_Next_Row
  $C404,$02 Repeat for all of the rows.
  $C406,$01 Return.

g $C407 Graphic Settings
@ $C407 label=Graphic_Shading
D $C407 Used by the routines at #R$8833 and #R$C2B5.
  $C407,$01 Set when the graphic is shaded.
@ $C408 label=Graphic_FighterBuffer_Width
  $C408,$01 Width of the fighter buffer in bytes.

g $C409 Fighter Buffer Height
@ $C409 label=FighterBuffer_Height
D $C409 The number of rows #R$C3E4 copies from the fighter buffer.
  $C409,$01

g $C40A Fighter Buffer Width
@ $C40A label=FighterBuffer_Width
D $C40A The number of bytes #R$C3E4 copies on each row.
  $C40A,$01

g $C40B Piece Settings
@ $C40B label=Piece_Shading
D $C40B Used by the routines at #R$8803, #R$8833, #R$C2B5 and #R$C36E.
  $C40B,$01 Set when the piece is shaded.
@ $C40C label=Piece_Mirrored
  $C40C,$01 Set when the piece is mirrored.
@ $C40D label=Piece_FighterBuffer_Width
  $C40D,$01 Width of the fighter buffer in bytes.
N $C40E Bit 0 is set when the graphic is mirrored. Bits 1, 2 and 3 are set to
. shift it right by two, four or six pixels.
@ $C40E label=Graphic_Position
  $C40E,$01

g $C40F Drawing Fighter Buffer Width
@ $C40F label=Drawing_FighterBuffer_Width
D $C40F A copy of #R$C40A. #R$C36E uses this one when drawing the fighters
. into the fighter buffer.
  $C40F,$01

g $C410 Frame Direction
@ $C410 label=Frame_Direction
D $C410 The direction of the fighter being drawn (#N$00 is right, #N$01 is
. left).
  $C410,$01

g $C411 Frame Shading
@ $C411 label=Frame_Shading
D $C411 Set when the fighter being drawn is shaded.
  $C411,$01

g $C412 Frame Position
@ $C412 label=Frame_Position
D $C412 The position in the fighter buffer of the fighter being drawn.
  $C412,$01 Horizontal position.
@ $C413 label=Frame_Vertical_Position
  $C413,$01 Vertical position.

g $C414 Frame Piece
@ $C414 label=Frame_Piece
D $C414 Used by the routines at #R$C34F and #R$C36E.
  $C414,$01 Horizontal offset of the piece.
@ $C415 label=Piece_Vertical_Offset
  $C415,$01 Vertical offset of the piece.
@ $C416 label=Frame_Width
  $C416,$01 Width of the frame.
@ $C417 label=Frame_Height
  $C417,$01 Height of the frame, which nothing uses.
@ $C418 label=Piece_Length
W $C418,$02 Length of the piece's graphic.

g $C41A Fighter Buffer Top
@ $C41A label=FighterBuffer_Top
D $C41A The pixel row on the screen where the top of the fighter buffer goes.
  $C41A,$01

g $C41B 1UP Horizontal
@ $C41B label=1UP_Horizontal
D $C41B 1UP's horizontal position, copied from #R$AA19.
  $C41B,$01

g $C41C 1UP Vertical
@ $C41C label=1UP_Vertical
D $C41C 1UP's vertical position, copied from #R$AA18.
  $C41C,$01

g $C41D 2UP Horizontal
@ $C41D label=2UP_Horizontal
D $C41D 2UP's horizontal position, copied from #R$AA59.
  $C41D,$01

g $C41E 2UP Vertical
@ $C41E label=2UP_Vertical
D $C41E 2UP's vertical position, copied from #R$AA58.
  $C41E,$01

g $C41F 1UP Drawn Direction
@ $C41F label=1UP_Drawn_Direction
D $C41F Copied from *#R$AA17 (#N$00 is right, #N$01 is left).
  $C41F,$01

g $C420 2UP Drawn Direction
@ $C420 label=2UP_Drawn_Direction
D $C420 Copied from *#R$AA57 (#N$00 is right, #N$01 is left).
  $C420,$01

g $C421 Player Shading
@ $C421 label=Player_Shading
D $C421 2UP is always shaded and 1UP never is.
  $C421,$01 1UP.
@ $C422 label=2UP_Shading
  $C422,$01 2UP.

g $C423 1UP Frame
@ $C423 label=1UP_Frame
D $C423 1UP's frame number.
W $C423,$02

g $C425 2UP Frame
@ $C425 label=2UP_Frame
D $C425 2UP's frame number.
W $C425,$02

g $C427 Draw Order
@ $C427 label=Draw_Order
D $C427 Zero when #R$BF13 draws 1UP on top.
  $C427,$01

g $C428 1UP Frame Address
@ $C428 label=1UP_Frame_Address
D $C428 The graphics #R$C1A2 draws for 1UP.
W $C428,$02

g $C42A 2UP Frame Address
@ $C42A label=2UP_Frame_Address
D $C42A The graphics #R$C1CC draws for 2UP.
W $C42A,$02

g $C42C 1UP Saved Left
@ $C42C label=1UP_Saved_Left
D $C42C 1UP's horizontal position from the previous draw.
  $C42C,$01

g $C42D 1UP Saved Right
@ $C42D label=1UP_Saved_Right
D $C42D 1UP's right edge from the previous draw.
  $C42D,$01

g $C42E 1UP Saved Top
@ $C42E label=1UP_Saved_Top
D $C42E 1UP's vertical position from the previous draw.
  $C42E,$01

g $C42F 1UP Saved Bottom
@ $C42F label=1UP_Saved_Bottom
D $C42F 1UP's lower edge from the previous draw.
  $C42F,$01

g $C430 2UP Saved Left
@ $C430 label=2UP_Saved_Left
D $C430 2UP's horizontal position from the previous draw.
  $C430,$01

g $C431 2UP Saved Right
@ $C431 label=2UP_Saved_Right
D $C431 2UP's right edge from the previous draw.
  $C431,$01

g $C432 2UP Saved Top
@ $C432 label=2UP_Saved_Top
D $C432 2UP's vertical position from the previous draw.
  $C432,$01

g $C433 2UP Saved Bottom
@ $C433 label=2UP_Saved_Bottom
D $C433 2UP's lower edge from the previous draw.
  $C433,$01

g $C434 1UP Left
@ $C434 label=1UP_Edge_Left
D $C434 1UP's left edge, then the shared left edge.
  $C434,$01

g $C435 1UP Right
@ $C435 label=1UP_Edge_Right
D $C435 1UP's right edge, then the shared right edge.
  $C435,$01

g $C436 1UP Top
@ $C436 label=1UP_Top
D $C436 1UP's upper edge, then the shared upper edge.
  $C436,$01

g $C437 1UP Bottom
@ $C437 label=1UP_Bottom
D $C437 1UP's lower edge. #R$BF13 writes #N$BE.
  $C437,$01

g $C438 2UP Left
@ $C438 label=2UP_Edge_Left
D $C438 2UP's left edge. The shared left edge is copied here while drawing.
  $C438,$01

g $C439 2UP Right
@ $C439 label=2UP_Edge_Right
D $C439 2UP's right edge.
  $C439,$01

g $C43A 2UP Top
@ $C43A label=2UP_Top
D $C43A 2UP's upper edge. The shared upper edge is copied here while
. drawing.
  $C43A,$01

g $C43B 2UP Bottom
@ $C43B label=2UP_Bottom
D $C43B 2UP's lower edge. #R$BF13 writes #N$BE.
  $C43B,$01

u $C43C
  $C43C,$04

g $C440 Frame Table
@ $C440 label=Frame_Table
D $C440 Where to find the graphics for each of the #N$3B fighter frames. Each
. word is #N$8000 more than the distance from #R$C4CC to the frame, and #R$BF13
. turns it into an address.
W $C440,$02 #N((#PC-$C440)/$02): #R(#PEEK(#PC+$01)*$100+#PEEK(#PC)+$44CC).
L $C440,$02,$3B

u $C4B6
  $C4B6,$16

b $C4CC Graphics: Fighter Frames
@ $C4CC label=Graphics_FighterFrames
D $C4CC The graphics for the #N$3B fighter frames. #R$C440 is used to find each
. one. A frame starts with three bytes;
. #TABLE(default,centre,centre)
. { =h Byte | =h Meaning }
. { #N$01 | How many pieces the frame is made from }
. { #N$02 | Width, in units of two pixels }
. { #N$03 | Height in pixels }
. TABLE#
. There are up to three pieces. Each one starts with five bytes;
. #TABLE(default,centre,centre)
. { =h Byte | =h Meaning }
. { #N$01 | Horizontal offset, which is always #N$00 }
. { #N$02 | Vertical offset, or #N$FF to stay on the ground during a jump }
. { #N$03-#N$04 | Length of the rest of the piece }
. { #N$05 | Width in bytes }
. TABLE#
. Next are the scanlines. Each one is a control byte followed by its pixels, and
. a control byte of #N$00 ends the piece;
. #TABLE(default,centre,centre)
. { =h Control Bits | =h Meaning }
. { 0-2 | How many bytes of pixels follow }
. { 3-5 | How many bytes to leave empty on the left, if bit 6 is set }
. { 6 | Set if there's an empty space on the left }
. { 7 | Always set }
. TABLE#
. The eight bytes after each frame aren't used.
N $C4CC #FIGHTER$00,$02(fighter_00)
  $C4CC,$01 Piece count = #N(#PEEK(#PC)).
  $C4CD,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $C4CE,$01 Height = #N(#PEEK(#PC)) pixels.
  $C4CF,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C4D0,$01 Vertical offset = #N(#PEEK(#PC)).
W $C4D1,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C4D3,$01 Width = #N(#PEEK(#PC)) bytes.
  $C4D4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4D5,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC4D5)
  $C4D6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4D7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC4D7)
  $C4D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4DA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC4DA)
  $C4DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4DD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC4DD)
  $C4DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4E0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC4E0)
  $C4E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4E3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC4E3)
  $C4E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4E6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC4E6)
  $C4E8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4E9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC4E9)
  $C4EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4EC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC4EC)
  $C4EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4EF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC4EF)
  $C4F1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4F2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC4F2)
  $C4F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4F5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC4F5)
  $C4F7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4F8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC4F8)
  $C4FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4FB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC4FB)
  $C4FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4FE,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC4FE)
  $C501,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C502,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC502)
  $C505,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C506,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC506)
  $C509,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C50A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC50A)
  $C50E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C50F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC50F)
  $C513,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C514,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC514)
  $C518,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C519,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC519)
  $C51D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C51E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC51E)
  $C521,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C522,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC522)
  $C525,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C526,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC526)
  $C528,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C529,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC529)
  $C52B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C52C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC52C)
  $C52E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C52F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC52F)
  $C531,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C532,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC532)
  $C534,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C535,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC535)
  $C537,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C538,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC538)
  $C53B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C53C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC53C)
  $C53F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C540,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC540)
  $C543,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C544,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC544)
  $C547,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C548,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC548)
  $C54B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C54C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC54C)
  $C54F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C550,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC550)
  $C553,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C554,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC554)
  $C558,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C559,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC559)
  $C55D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C55E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC55E)
  $C560,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C561,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC561)
  $C563,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C564,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC564)
  $C566,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C567,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC567)
  $C569,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C56A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC56A)
  $C56C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C56D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC56D)
  $C56F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C570,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC570)
  $C573,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C574,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC574)
  $C577,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C578,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC578)
  $C57C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C57D,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sC57D)
  $C582,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C583,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sC583)
  $C588,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C589,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sC589)
  $C58E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C58F,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sC58F)
  $C594,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C595,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sC595)
  $C59A,$01 Terminator.
  $C59B,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C59C,$01 Vertical offset = #N(#PEEK(#PC)).
W $C59D,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C59F,$01 Width = #N(#PEEK(#PC)) bytes.
  $C5A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5A1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5A1)
  $C5A3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5A4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5A4)
  $C5A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5A7,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC5A7)
  $C5A8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5A9,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC5A9)
  $C5AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5AB,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC5AB)
  $C5AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5AD,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC5AD)
  $C5AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5AF,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC5AF)
  $C5B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5B1,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC5B1)
  $C5B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5B3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5B3)
  $C5B5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5B6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5B6)
  $C5B8,$01 Terminator.
  $C5B9,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C5BA,$01 Vertical offset = #N(#PEEK(#PC)).
W $C5BB,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C5BD,$01 Width = #N(#PEEK(#PC)) bytes.
  $C5BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5BF,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC5BF)
  $C5C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5C1,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC5C1)
  $C5C2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5C3,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC5C3)
  $C5C4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5C5,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC5C5)
  $C5C6,$01 Terminator.
  $C5C7,$08 Not used.
N $C5CF #FIGHTER$01,$02(fighter_01)
@ $C5CF label=Frame_1
  $C5CF,$01 Piece count = #N(#PEEK(#PC)).
  $C5D0,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $C5D1,$01 Height = #N(#PEEK(#PC)) pixels.
  $C5D2,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C5D3,$01 Vertical offset = #N(#PEEK(#PC)).
W $C5D4,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C5D6,$01 Width = #N(#PEEK(#PC)) bytes.
  $C5D7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5D8,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC5D8)
  $C5D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5DA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5DA)
  $C5DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5DD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5DD)
  $C5DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5E0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5E0)
  $C5E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5E3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5E3)
  $C5E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5E6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5E6)
  $C5E8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5E9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5E9)
  $C5EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5EC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5EC)
  $C5EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5EF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5EF)
  $C5F1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5F2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5F2)
  $C5F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5F5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5F5)
  $C5F7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5F8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5F8)
  $C5FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5FB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5FB)
  $C5FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5FE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC5FE)
  $C600,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C601,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC601)
  $C604,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C605,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC605)
  $C608,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C609,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC609)
  $C60D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C60E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC60E)
  $C612,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C613,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC613)
  $C617,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C618,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC618)
  $C61C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C61D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC61D)
  $C620,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C621,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC621)
  $C624,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C625,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC625)
  $C628,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C629,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC629)
  $C62B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C62C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC62C)
  $C62E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C62F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC62F)
  $C631,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C632,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC632)
  $C634,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C635,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC635)
  $C637,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C638,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC638)
  $C63A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C63B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC63B)
  $C63D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C63E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC63E)
  $C641,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C642,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC642)
  $C645,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C646,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC646)
  $C649,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C64A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC64A)
  $C64D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C64E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC64E)
  $C651,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C652,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC652)
  $C656,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C657,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC657)
  $C65B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C65C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC65C)
  $C65E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C65F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC65F)
  $C661,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C662,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC662)
  $C664,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C665,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC665)
  $C667,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C668,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC668)
  $C66A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C66B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC66B)
  $C66D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C66E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC66E)
  $C670,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C671,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC671)
  $C675,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C676,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC676)
  $C67A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C67B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC67B)
  $C67F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C680,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC680)
  $C684,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C685,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC685)
  $C689,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C68A,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sC68A)
  $C68F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C690,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sC690)
  $C695,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C696,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sC696)
  $C69B,$01 Terminator.
  $C69C,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C69D,$01 Vertical offset = #N(#PEEK(#PC)).
W $C69E,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C6A0,$01 Width = #N(#PEEK(#PC)) bytes.
  $C6A1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6A2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6A2)
  $C6A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6A5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6A5)
  $C6A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6A8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6A8)
  $C6AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6AB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6AB)
  $C6AD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6AE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6AE)
  $C6B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6B1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6B1)
  $C6B3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6B4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6B4)
  $C6B6,$01 Terminator.
  $C6B7,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C6B8,$01 Vertical offset = #N(#PEEK(#PC)).
W $C6B9,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C6BB,$01 Width = #N(#PEEK(#PC)) bytes.
  $C6BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6BD,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC6BD)
  $C6BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6BF,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC6BF)
  $C6C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6C1,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC6C1)
  $C6C2,$01 Terminator.
  $C6C3,$08 Not used.
N $C6CB #FIGHTER$02,$02(fighter_02)
@ $C6CB label=Frame_2
  $C6CB,$01 Piece count = #N(#PEEK(#PC)).
  $C6CC,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $C6CD,$01 Height = #N(#PEEK(#PC)) pixels.
  $C6CE,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C6CF,$01 Vertical offset = #N(#PEEK(#PC)).
W $C6D0,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C6D2,$01 Width = #N(#PEEK(#PC)) bytes.
  $C6D3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6D4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6D4)
  $C6D6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6D7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6D7)
  $C6D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6DA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6DA)
  $C6DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6DD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6DD)
  $C6DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6E0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6E0)
  $C6E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6E3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6E3)
  $C6E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6E6,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC6E6)
  $C6E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6EA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6EA)
  $C6EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6ED,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6ED)
  $C6EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6F0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6F0)
  $C6F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6F3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6F3)
  $C6F5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6F6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6F6)
  $C6F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6F9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6F9)
  $C6FB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6FC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC6FC)
  $C6FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6FF,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC6FF)
  $C702,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C703,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC703)
  $C706,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C707,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC707)
  $C70A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C70B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC70B)
  $C70F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C710,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC710)
  $C714,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C715,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC715)
  $C719,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C71A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC71A)
  $C71E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C71F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC71F)
  $C722,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C723,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC723)
  $C726,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C727,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC727)
  $C729,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C72A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC72A)
  $C72C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C72D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC72D)
  $C72F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C730,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC730)
  $C732,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C733,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC733)
  $C735,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C736,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC736)
  $C738,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C739,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC739)
  $C73C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C73D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC73D)
  $C740,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C741,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC741)
  $C744,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C745,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC745)
  $C748,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C749,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC749)
  $C74C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C74D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC74D)
  $C750,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C751,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC751)
  $C754,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C755,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC755)
  $C758,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C759,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC759)
  $C75B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C75C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC75C)
  $C75E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C75F,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC75F)
  $C760,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C761,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC761)
  $C762,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C763,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC763)
  $C764,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C765,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC765)
  $C766,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C767,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC767)
  $C768,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C769,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC769)
  $C76A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C76B,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC76B)
  $C76C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C76D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC76D)
  $C76F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C770,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC770)
  $C773,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C774,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC774)
  $C777,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C778,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC778)
  $C77B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C77C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC77C)
  $C780,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C781,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC781)
  $C784,$01 Terminator.
  $C785,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C786,$01 Vertical offset = #N(#PEEK(#PC)).
W $C787,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C789,$01 Width = #N(#PEEK(#PC)) bytes.
  $C78A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C78B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC78B)
  $C78D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C78E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC78E)
  $C790,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C791,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC791)
  $C793,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C794,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC794)
  $C796,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C797,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC797)
  $C799,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C79A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC79A)
  $C79C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C79D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC79D)
  $C79F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7A0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7A0)
  $C7A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7A3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7A3)
  $C7A5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7A6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7A6)
  $C7A8,$01 Terminator.
  $C7A9,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C7AA,$01 Vertical offset = #N(#PEEK(#PC)).
W $C7AB,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C7AD,$01 Width = #N(#PEEK(#PC)) bytes.
  $C7AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7AF,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC7AF)
  $C7B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7B1,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC7B1)
  $C7B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7B3,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC7B3)
  $C7B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7B5,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC7B5)
  $C7B6,$01 Terminator.
  $C7B7,$08 Not used.
N $C7BF #FIGHTER$03,$02(fighter_03)
@ $C7BF label=Frame_3
  $C7BF,$01 Piece count = #N(#PEEK(#PC)).
  $C7C0,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $C7C1,$01 Height = #N(#PEEK(#PC)) pixels.
  $C7C2,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C7C3,$01 Vertical offset = #N(#PEEK(#PC)).
W $C7C4,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C7C6,$01 Width = #N(#PEEK(#PC)) bytes.
  $C7C7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7C8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7C8)
  $C7CA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7CB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7CB)
  $C7CD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7CE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7CE)
  $C7D0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7D1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7D1)
  $C7D3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7D4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7D4)
  $C7D6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7D7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7D7)
  $C7D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7DA,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC7DA)
  $C7DD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7DE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7DE)
  $C7E0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7E1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7E1)
  $C7E3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7E4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7E4)
  $C7E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7E7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7E7)
  $C7E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7EA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7EA)
  $C7EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7ED,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7ED)
  $C7EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7F0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC7F0)
  $C7F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7F3,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC7F3)
  $C7F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7F7,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC7F7)
  $C7FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7FB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC7FB)
  $C7FF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C800,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC800)
  $C804,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C805,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC805)
  $C809,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C80A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC80A)
  $C80E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C80F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC80F)
  $C812,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C813,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC813)
  $C816,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C817,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC817)
  $C81A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C81B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC81B)
  $C81D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C81E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC81E)
  $C820,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C821,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC821)
  $C823,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C824,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC824)
  $C826,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C827,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC827)
  $C829,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C82A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC82A)
  $C82C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C82D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC82D)
  $C830,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C831,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC831)
  $C834,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C835,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC835)
  $C838,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C839,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC839)
  $C83C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C83D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC83D)
  $C840,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C841,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC841)
  $C844,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C845,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC845)
  $C848,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C849,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC849)
  $C84C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C84D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC84D)
  $C84F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C850,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC850)
  $C852,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C853,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC853)
  $C855,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C856,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC856)
  $C858,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C859,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC859)
  $C85B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C85C,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC85C)
  $C85D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C85E,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC85E)
  $C85F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C860,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC860)
  $C861,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C862,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC862)
  $C864,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C865,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC865)
  $C868,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C869,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC869)
  $C86C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C86D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC86D)
  $C871,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C872,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC872)
  $C876,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C877,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC877)
  $C87B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C87C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC87C)
  $C880,$01 Terminator.
  $C881,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C882,$01 Vertical offset = #N(#PEEK(#PC)).
W $C883,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C885,$01 Width = #N(#PEEK(#PC)) bytes.
  $C886,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C887,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC887)
  $C889,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C88A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC88A)
  $C88C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C88D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC88D)
  $C88F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C890,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC890)
  $C891,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C892,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC892)
  $C893,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C894,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC894)
  $C895,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C896,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC896)
  $C898,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C899,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC899)
  $C89B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C89C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC89C)
  $C89E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C89F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC89F)
  $C8A1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8A2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC8A2)
  $C8A4,$01 Terminator.
  $C8A5,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C8A6,$01 Vertical offset = #N(#PEEK(#PC)).
W $C8A7,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C8A9,$01 Width = #N(#PEEK(#PC)) bytes.
  $C8AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8AB,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC8AB)
  $C8AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8AD,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC8AD)
  $C8AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8AF,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sC8AF)
  $C8B0,$01 Terminator.
  $C8B1,$08 Not used.
N $C8B9 #FIGHTER$04,$02(fighter_04)
@ $C8B9 label=Frame_4
  $C8B9,$01 Piece count = #N(#PEEK(#PC)).
  $C8BA,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $C8BB,$01 Height = #N(#PEEK(#PC)) pixels.
  $C8BC,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C8BD,$01 Vertical offset = #N(#PEEK(#PC)).
W $C8BE,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C8C0,$01 Width = #N(#PEEK(#PC)) bytes.
  $C8C1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8C2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC8C2)
  $C8C4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8C5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC8C5)
  $C8C7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8C8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC8C8)
  $C8CA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8CB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC8CB)
  $C8CD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8CE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC8CE)
  $C8D0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8D1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC8D1)
  $C8D3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8D4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC8D4)
  $C8D6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8D7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC8D7)
  $C8D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8DA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC8DA)
  $C8DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8DD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC8DD)
  $C8DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8E0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC8E0)
  $C8E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8E3,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC8E3)
  $C8E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8E7,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC8E7)
  $C8EA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8EB,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC8EB)
  $C8EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8EF,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC8EF)
  $C8F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8F3,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC8F3)
  $C8F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8F7,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC8F7)
  $C8FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8FB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC8FB)
  $C8FF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C900,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC900)
  $C904,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C905,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC905)
  $C909,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C90A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC90A)
  $C90E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C90F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC90F)
  $C913,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C914,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC914)
  $C918,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C919,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC919)
  $C91C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C91D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC91D)
  $C91F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C920,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC920)
  $C922,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C923,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC923)
  $C926,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C927,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC927)
  $C92A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C92B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC92B)
  $C92E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C92F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC92F)
  $C932,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C933,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC933)
  $C936,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C937,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC937)
  $C93A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C93B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC93B)
  $C93E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C93F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC93F)
  $C942,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C943,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC943)
  $C946,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C947,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC947)
  $C94A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C94B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC94B)
  $C94E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C94F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC94F)
  $C952,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C953,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC953)
  $C956,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C957,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC957)
  $C95A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C95B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC95B)
  $C95E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C95F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC95F)
  $C961,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C962,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC962)
  $C964,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C965,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC965)
  $C967,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C968,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC968)
  $C96A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C96B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC96B)
  $C96D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C96E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC96E)
  $C971,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C972,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC972)
  $C976,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C977,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC977)
  $C97B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C97C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC97C)
  $C97F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C980,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC980)
  $C982,$01 Terminator.
  $C983,$08 Not used.
N $C98B #FIGHTER$05,$02(fighter_05)
@ $C98B label=Frame_5
  $C98B,$01 Piece count = #N(#PEEK(#PC)).
  $C98C,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $C98D,$01 Height = #N(#PEEK(#PC)) pixels.
  $C98E,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C98F,$01 Vertical offset = #N(#PEEK(#PC)).
W $C990,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C992,$01 Width = #N(#PEEK(#PC)) bytes.
  $C993,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C994,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC994)
  $C996,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C997,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sC997)
  $C999,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C99A,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sC99A)
  $C9A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9A1,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sC9A1)
  $C9A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9A8,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sC9A8)
  $C9AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9AF,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sC9AF)
  $C9B5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9B6,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sC9B6)
  $C9BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9BD,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC9BD)
  $C9C1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9C2,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC9C2)
  $C9C6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9C7,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC9C7)
  $C9CB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9CC,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sC9CC)
  $C9D0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9D1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sC9D1)
  $C9D4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9D5,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sC9D5)
  $C9DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9DD,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sC9DD)
  $C9E4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9E5,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sC9E5)
  $C9EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9EC,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sC9EC)
  $C9F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9F3,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sC9F3)
  $C9FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9FB,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sC9FB)
  $CA02,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA03,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sCA03)
  $CA09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA0A,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCA0A)
  $CA0F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA10,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCA10)
  $CA15,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA16,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCA16)
  $CA1A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA1B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCA1B)
  $CA1F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA20,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCA20)
  $CA24,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA25,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCA25)
  $CA29,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA2A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCA2A)
  $CA2E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA2F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCA2F)
  $CA33,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA34,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCA34)
  $CA37,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA38,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCA38)
  $CA3B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA3C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCA3C)
  $CA3F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA40,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCA40)
  $CA43,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA44,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCA44)
  $CA47,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA48,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCA48)
  $CA4B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA4C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCA4C)
  $CA4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA50,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCA50)
  $CA52,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA53,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCA53)
  $CA55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA56,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCA56)
  $CA58,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA59,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCA59)
  $CA5B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA5C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCA5C)
  $CA5E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA5F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCA5F)
  $CA61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA62,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCA62)
  $CA63,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA64,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCA64)
  $CA65,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA66,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCA66)
  $CA6A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA6B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCA6B)
  $CA6F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA70,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sCA70)
  $CA77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA78,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sCA78)
  $CA7E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA7F,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sCA7F)
  $CA85,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA86,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCA86)
  $CA8B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA8C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCA8C)
  $CA8E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA8F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCA8F)
  $CA91,$01 Terminator.
  $CA92,$08 Not used.
N $CA9A #FIGHTER$06,$02(fighter_06)
@ $CA9A label=Frame_6
  $CA9A,$01 Piece count = #N(#PEEK(#PC)).
  $CA9B,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $CA9C,$01 Height = #N(#PEEK(#PC)) pixels.
  $CA9D,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CA9E,$01 Vertical offset = #N(#PEEK(#PC)).
W $CA9F,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CAA1,$01 Width = #N(#PEEK(#PC)) bytes.
  $CAA2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAA3,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCAA3)
  $CAA4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAA5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCAA5)
  $CAA7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAA8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCAA8)
  $CAAA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAAB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCAAB)
  $CAAD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAAE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCAAE)
  $CAB0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAB1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCAB1)
  $CAB4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAB5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCAB5)
  $CAB7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAB8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCAB8)
  $CABA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CABB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCABB)
  $CABD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CABE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCABE)
  $CAC0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAC1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCAC1)
  $CAC3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAC4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCAC4)
  $CAC6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAC7,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCAC7)
  $CAC8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAC9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCAC9)
  $CACB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CACC,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCACC)
  $CACF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAD0,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCAD0)
  $CAD3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAD4,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCAD4)
  $CAD7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAD8,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCAD8)
  $CADB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CADC,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCADC)
  $CADF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAE0,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCAE0)
  $CAE3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAE4,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCAE4)
  $CAE7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAE8,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCAE8)
  $CAEB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAEC,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCAEC)
  $CAEF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAF0,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCAF0)
  $CAF3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAF4,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCAF4)
  $CAF7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAF8,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCAF8)
  $CAFB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAFC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCAFC)
  $CAFE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAFF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCAFF)
  $CB01,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB02,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCB02)
  $CB04,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB05,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCB05)
  $CB07,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB08,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCB08)
  $CB0A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB0B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCB0B)
  $CB0D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB0E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCB0E)
  $CB10,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB11,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCB11)
  $CB14,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB15,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCB15)
  $CB18,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB19,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB19)
  $CB1D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB1E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB1E)
  $CB22,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB23,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB23)
  $CB27,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB28,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB28)
  $CB2C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB2D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB2D)
  $CB31,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB32,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB32)
  $CB36,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB37,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB37)
  $CB3B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB3C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB3C)
  $CB40,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB41,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB41)
  $CB45,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB46,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB46)
  $CB4A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB4B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB4B)
  $CB4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB50,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB50)
  $CB54,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB55,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB55)
  $CB59,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB5A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB5A)
  $CB5E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB5F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB5F)
  $CB63,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB64,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCB64)
  $CB68,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB69,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCB69)
  $CB6A,$01 Terminator.
  $CB6B,$08 Not used.
N $CB73 #FIGHTER$07,$02(fighter_07)
@ $CB73 label=Frame_7
  $CB73,$01 Piece count = #N(#PEEK(#PC)).
  $CB74,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $CB75,$01 Height = #N(#PEEK(#PC)) pixels.
  $CB76,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CB77,$01 Vertical offset = #N(#PEEK(#PC)).
W $CB78,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CB7A,$01 Width = #N(#PEEK(#PC)) bytes.
  $CB7B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB7C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCB7C)
  $CB7E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB7F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCB7F)
  $CB81,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB82,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCB82)
  $CB85,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB86,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCB86)
  $CB88,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB89,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCB89)
  $CB8C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB8D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCB8D)
  $CB90,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB91,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCB91)
  $CB93,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB94,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCB94)
  $CB96,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB97,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCB97)
  $CB99,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB9A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCB9A)
  $CB9C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB9D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCB9D)
  $CB9F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBA0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCBA0)
  $CBA2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBA3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCBA3)
  $CBA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBA6,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCBA6)
  $CBA9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBAA,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCBAA)
  $CBAE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBAF,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCBAF)
  $CBB3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBB4,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCBB4)
  $CBB8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBB9,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCBB9)
  $CBBD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBBE,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCBBE)
  $CBC1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBC2,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCBC2)
  $CBC5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBC6,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCBC6)
  $CBC9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBCA,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCBCA)
  $CBCD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBCE,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCBCE)
  $CBD1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBD2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCBD2)
  $CBD4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBD5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCBD5)
  $CBD7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBD8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCBD8)
  $CBDA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBDB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCBDB)
  $CBDD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBDE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCBDE)
  $CBE0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBE1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCBE1)
  $CBE3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBE4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCBE4)
  $CBE6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBE7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCBE7)
  $CBE9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBEA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCBEA)
  $CBEC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBED,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCBED)
  $CBEF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBF0,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCBF0)
  $CBF3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBF4,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCBF4)
  $CBF7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBF8,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCBF8)
  $CBFB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBFC,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCBFC)
  $CBFF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC00,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCC00)
  $CC03,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC04,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC04)
  $CC06,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC07,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC07)
  $CC09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC0A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC0A)
  $CC0C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC0D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC0D)
  $CC0F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC10,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC10)
  $CC12,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC13,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC13)
  $CC15,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC16,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC16)
  $CC18,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC19,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC19)
  $CC1B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC1C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCC1C)
  $CC20,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC21,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCC21)
  $CC26,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC27,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCC27)
  $CC2C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC2D,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCC2D)
  $CC32,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC33,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCC33)
  $CC37,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC38,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCC38)
  $CC3C,$01 Terminator.
  $CC3D,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CC3E,$01 Vertical offset = #N(#PEEK(#PC)).
W $CC3F,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CC41,$01 Width = #N(#PEEK(#PC)) bytes.
  $CC42,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC43,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC43)
  $CC45,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC46,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC46)
  $CC48,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC49,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC49)
  $CC4B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC4C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC4C)
  $CC4E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC4F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC4F)
  $CC51,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC52,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC52)
  $CC54,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC55,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC55)
  $CC57,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC58,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC58)
  $CC5A,$01 Terminator.
  $CC5B,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CC5C,$01 Vertical offset = #N(#PEEK(#PC)).
W $CC5D,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CC5F,$01 Width = #N(#PEEK(#PC)) bytes.
  $CC60,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC61,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCC61)
  $CC62,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC63,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCC63)
  $CC64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC65,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC65)
  $CC67,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC68,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC68)
  $CC6A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC6B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC6B)
  $CC6D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC6E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC6E)
  $CC70,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC71,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC71)
  $CC73,$01 Terminator.
  $CC74,$08 Not used.
N $CC7C #FIGHTER$08,$02(fighter_08)
@ $CC7C label=Frame_8
  $CC7C,$01 Piece count = #N(#PEEK(#PC)).
  $CC7D,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $CC7E,$01 Height = #N(#PEEK(#PC)) pixels.
  $CC7F,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CC80,$01 Vertical offset = #N(#PEEK(#PC)).
W $CC81,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CC83,$01 Width = #N(#PEEK(#PC)) bytes.
  $CC84,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC85,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC85)
  $CC87,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC88,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC88)
  $CC8A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC8B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC8B)
  $CC8D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC8E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC8E)
  $CC90,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC91,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC91)
  $CC93,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC94,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC94)
  $CC96,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC97,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC97)
  $CC99,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC9A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC9A)
  $CC9C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC9D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCC9D)
  $CC9F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCA0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCCA0)
  $CCA2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCA3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCCA3)
  $CCA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCA6,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCCA6)
  $CCA9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCAA,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCCAA)
  $CCAD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCAE,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCCAE)
  $CCB1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCB2,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCCB2)
  $CCB5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCB6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCCB6)
  $CCBA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCBB,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCCBB)
  $CCC0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCC1,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCCC1)
  $CCC6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCC7,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCCC7)
  $CCCC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCCD,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCCCD)
  $CCD2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCD3,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCCD3)
  $CCD8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCD9,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCCD9)
  $CCDD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCDE,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCCDE)
  $CCE1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCE2,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCCE2)
  $CCE6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCE7,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCCE7)
  $CCEA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCEB,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCCEB)
  $CCEE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCEF,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCCEF)
  $CCF2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCF3,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCCF3)
  $CCF6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCF7,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCCF7)
  $CCFB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCFC,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCCFC)
  $CD00,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD01,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCD01)
  $CD05,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD06,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD06)
  $CD08,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD09,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD09)
  $CD0B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD0C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD0C)
  $CD0E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD0F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD0F)
  $CD11,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD12,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD12)
  $CD14,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD15,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD15)
  $CD17,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD18,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD18)
  $CD1A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD1B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD1B)
  $CD1D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD1E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD1E)
  $CD20,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD21,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD21)
  $CD23,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD24,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD24)
  $CD26,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD27,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCD27)
  $CD2A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD2B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCD2B)
  $CD2F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD30,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCD30)
  $CD34,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD35,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCD35)
  $CD3A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD3B,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCD3B)
  $CD40,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD41,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCD41)
  $CD45,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD46,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCD46)
  $CD4A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD4B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD4B)
  $CD4D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD4E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD4E)
  $CD50,$01 Terminator.
  $CD51,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CD52,$01 Vertical offset = #N(#PEEK(#PC)).
W $CD53,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CD55,$01 Width = #N(#PEEK(#PC)) bytes.
  $CD56,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD57,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD57)
  $CD59,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD5A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCD5A)
  $CD5D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD5E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCD5E)
  $CD61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD62,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCD62)
  $CD65,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD66,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD66)
  $CD68,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD69,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD69)
  $CD6B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD6C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD6C)
  $CD6E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD6F,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCD6F)
  $CD70,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD71,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCD71)
  $CD72,$01 Terminator.
  $CD73,$08 Not used.
N $CD7B #FIGHTER$09,$02(fighter_09)
@ $CD7B label=Frame_9
  $CD7B,$01 Piece count = #N(#PEEK(#PC)).
  $CD7C,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $CD7D,$01 Height = #N(#PEEK(#PC)) pixels.
  $CD7E,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CD7F,$01 Placed from the ground line.
W $CD80,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CD82,$01 Width = #N(#PEEK(#PC)) bytes.
  $CD83,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD84,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCD84)
  $CD86,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD87,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCD87)
  $CD8C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD8D,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCD8D)
  $CD92,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD93,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCD93)
  $CD98,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD99,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCD99)
  $CD9E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD9F,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCD9F)
  $CDA4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDA5,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCDA5)
  $CDA9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDAA,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCDAA)
  $CDAB,$01 Terminator.
  $CDAC,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CDAD,$01 Vertical offset = #N(#PEEK(#PC)).
W $CDAE,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CDB0,$01 Width = #N(#PEEK(#PC)) bytes.
  $CDB1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDB2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCDB2)
  $CDB4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDB5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCDB5)
  $CDB7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDB8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCDB8)
  $CDBA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDBB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCDBB)
  $CDBD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDBE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCDBE)
  $CDC0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDC1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCDC1)
  $CDC4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDC5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCDC5)
  $CDC7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDC8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCDC8)
  $CDCA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDCB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCDCB)
  $CDCD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDCE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCDCE)
  $CDD0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDD1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCDD1)
  $CDD3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDD4,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCDD4)
  $CDD7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDD8,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCDD8)
  $CDDB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDDC,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCDDC)
  $CDDF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDE0,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCDE0)
  $CDE4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDE5,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCDE5)
  $CDEA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDEB,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCDEB)
  $CDF0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDF1,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCDF1)
  $CDF6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDF7,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCDF7)
  $CDFC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDFD,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCDFD)
  $CE02,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE03,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCE03)
  $CE07,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE08,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCE08)
  $CE0C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE0D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCE0D)
  $CE11,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE12,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCE12)
  $CE16,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE17,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCE17)
  $CE1B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE1C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCE1C)
  $CE20,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE21,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCE21)
  $CE24,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE25,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCE25)
  $CE28,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE29,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCE29)
  $CE2C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE2D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE2D)
  $CE2F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE30,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE30)
  $CE32,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE33,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE33)
  $CE35,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE36,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE36)
  $CE38,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE39,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE39)
  $CE3B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE3C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE3C)
  $CE3E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE3F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE3F)
  $CE41,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE42,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE42)
  $CE44,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE45,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCE45)
  $CE46,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE47,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCE47)
  $CE48,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE49,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE49)
  $CE4B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE4C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE4C)
  $CE4E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE4F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE4F)
  $CE51,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE52,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE52)
  $CE54,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE55,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE55)
  $CE57,$01 Terminator.
  $CE58,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CE59,$01 Vertical offset = #N(#PEEK(#PC)).
W $CE5A,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CE5C,$01 Width = #N(#PEEK(#PC)) bytes.
  $CE5D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE5E,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCE5E)
  $CE5F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE60,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCE60)
  $CE61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE62,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE62)
  $CE64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE65,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE65)
  $CE67,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE68,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCE68)
  $CE69,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE6A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE6A)
  $CE6C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE6D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE6D)
  $CE6F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE70,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE70)
  $CE72,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE73,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE73)
  $CE75,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE76,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCE76)
  $CE78,$01 Terminator.
  $CE79,$08 Not used.
N $CE81 #FIGHTER$0A,$02(fighter_10)
@ $CE81 label=Frame_10
  $CE81,$01 Piece count = #N(#PEEK(#PC)).
  $CE82,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $CE83,$01 Height = #N(#PEEK(#PC)) pixels.
  $CE84,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CE85,$01 Placed from the ground line.
W $CE86,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CE88,$01 Width = #N(#PEEK(#PC)) bytes.
  $CE89,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE8A,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCE8A)
  $CE8B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE8C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCE8C)
  $CE8F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE90,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCE90)
  $CE95,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE96,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sCE96)
  $CE9D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE9E,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sCE9E)
  $CEA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEA6,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sCEA6)
  $CEAD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEAE,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sCEAE)
  $CEB5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEB6,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCEB6)
  $CEB9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEBA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCEBA)
  $CEBC,$01 Terminator.
  $CEBD,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CEBE,$01 Vertical offset = #N(#PEEK(#PC)).
W $CEBF,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CEC1,$01 Width = #N(#PEEK(#PC)) bytes.
  $CEC2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEC3,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCEC3)
  $CEC4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEC5,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCEC5)
  $CEC6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEC7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCEC7)
  $CEC9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CECA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCECA)
  $CECC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CECD,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCECD)
  $CED0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CED1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCED1)
  $CED4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CED5,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCED5)
  $CED8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CED9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCED9)
  $CEDB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEDC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCEDC)
  $CEDE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEDF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCEDF)
  $CEE1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEE2,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCEE2)
  $CEE5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEE6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCEE6)
  $CEE8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEE9,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCEE9)
  $CEEC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEED,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCEED)
  $CEF0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEF1,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCEF1)
  $CEF5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEF6,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCEF6)
  $CEFB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEFC,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sCEFC)
  $CF02,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF03,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sCF03)
  $CF09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF0A,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sCF0A)
  $CF10,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF11,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sCF11)
  $CF17,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF18,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCF18)
  $CF1D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF1E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCF1E)
  $CF21,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF22,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCF22)
  $CF26,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF27,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCF27)
  $CF2B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF2C,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCF2C)
  $CF31,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF32,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCF32)
  $CF37,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF38,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCF38)
  $CF3D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF3E,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sCF3E)
  $CF44,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF45,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sCF45)
  $CF4B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF4C,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sCF4C)
  $CF52,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF53,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sCF53)
  $CF5A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF5B,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sCF5B)
  $CF62,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF63,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sCF63)
  $CF69,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF6A,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sCF6A)
  $CF70,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF71,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sCF71)
  $CF77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF78,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCF78)
  $CF7B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF7C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCF7C)
  $CF7F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF80,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCF80)
  $CF81,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF82,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sCF82)
  $CF83,$01 Terminator.
  $CF84,$08 Not used.
N $CF8C #FIGHTER$0B,$02(fighter_11)
@ $CF8C label=Frame_11
  $CF8C,$01 Piece count = #N(#PEEK(#PC)).
  $CF8D,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $CF8E,$01 Height = #N(#PEEK(#PC)) pixels.
  $CF8F,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CF90,$01 Vertical offset = #N(#PEEK(#PC)).
W $CF91,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CF93,$01 Width = #N(#PEEK(#PC)) bytes.
  $CF94,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF95,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCF95)
  $CF97,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF98,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCF98)
  $CF9A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF9B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCF9B)
  $CF9D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF9E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCF9E)
  $CFA0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFA1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sCFA1)
  $CFA4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFA5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCFA5)
  $CFA7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFA8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCFA8)
  $CFAA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFAB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCFAB)
  $CFAD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFAE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCFAE)
  $CFB0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFB1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCFB1)
  $CFB3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFB4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCFB4)
  $CFB6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFB7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCFB7)
  $CFB9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFBA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCFBA)
  $CFBC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFBD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCFBD)
  $CFBF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFC0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sCFC0)
  $CFC2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFC3,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCFC3)
  $CFC8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFC9,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCFC9)
  $CFCE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFCF,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sCFCF)
  $CFD4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFD5,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCFD5)
  $CFD9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFDA,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCFDA)
  $CFDE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFDF,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCFDF)
  $CFE3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFE4,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCFE4)
  $CFE8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFE9,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCFE9)
  $CFED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFEE,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCFEE)
  $CFF2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFF3,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCFF3)
  $CFF7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFF8,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCFF8)
  $CFFC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFFD,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sCFFD)
  $D001,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D002,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD002)
  $D005,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D006,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD006)
  $D008,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D009,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD009)
  $D00B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D00C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD00C)
  $D00E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D00F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD00F)
  $D011,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D012,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD012)
  $D014,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D015,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD015)
  $D017,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D018,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD018)
  $D01A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D01B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD01B)
  $D01D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D01E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD01E)
  $D020,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D021,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD021)
  $D023,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D024,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD024)
  $D026,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D027,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD027)
  $D029,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D02A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD02A)
  $D02C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D02D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD02D)
  $D02F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D030,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD030)
  $D032,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D033,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD033)
  $D035,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D036,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD036)
  $D038,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D039,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD039)
  $D03C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D03D,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD03D)
  $D044,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D045,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD045)
  $D04C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D04D,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD04D)
  $D054,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D055,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD055)
  $D05C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D05D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD05D)
  $D061,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D062,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD062)
  $D066,$01 Terminator.
  $D067,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D068,$01 Vertical offset = #N(#PEEK(#PC)).
W $D069,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D06B,$01 Width = #N(#PEEK(#PC)) bytes.
  $D06C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D06D,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD06D)
  $D06E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D06F,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD06F)
  $D070,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D071,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD071)
  $D072,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D073,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD073)
  $D075,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D076,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD076)
  $D07A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D07B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD07B)
  $D07F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D080,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD080)
  $D084,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D085,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD085)
  $D088,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D089,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD089)
  $D08C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D08D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD08D)
  $D090,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D091,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD091)
  $D094,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D095,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD095)
  $D098,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D099,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD099)
  $D09C,$01 Terminator.
  $D09D,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D09E,$01 Vertical offset = #N(#PEEK(#PC)).
W $D09F,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D0A1,$01 Width = #N(#PEEK(#PC)) bytes.
  $D0A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0A3,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD0A3)
  $D0A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0A5,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD0A5)
  $D0A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0A7,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD0A7)
  $D0A8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0A9,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD0A9)
  $D0AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0AB,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD0AB)
  $D0AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0AD,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD0AD)
  $D0AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0AF,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD0AF)
  $D0B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0B1,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD0B1)
  $D0B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0B3,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD0B3)
  $D0B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0B5,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD0B5)
  $D0B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0B7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD0B7)
  $D0B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0BA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD0BA)
  $D0BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0BD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD0BD)
  $D0BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0C0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD0C0)
  $D0C2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0C3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD0C3)
  $D0C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0C6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD0C6)
  $D0C8,$01 Terminator.
  $D0C9,$08 Not used.
N $D0D1 #FIGHTER$0C,$02(fighter_12)
@ $D0D1 label=Frame_12
  $D0D1,$01 Piece count = #N(#PEEK(#PC)).
  $D0D2,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $D0D3,$01 Height = #N(#PEEK(#PC)) pixels.
  $D0D4,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D0D5,$01 Vertical offset = #N(#PEEK(#PC)).
W $D0D6,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D0D8,$01 Width = #N(#PEEK(#PC)) bytes.
  $D0D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0DA,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD0DA)
  $D0DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0DC,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD0DC)
  $D0DD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0DE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD0DE)
  $D0E0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0E1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD0E1)
  $D0E3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0E4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD0E4)
  $D0E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0E7,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD0E7)
  $D0EA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0EB,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD0EB)
  $D0EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0EF,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD0EF)
  $D0F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0F3,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD0F3)
  $D0F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0F7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD0F7)
  $D0F9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0FA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD0FA)
  $D0FC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0FD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD0FD)
  $D0FF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D100,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD100)
  $D102,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D103,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD103)
  $D106,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D107,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD107)
  $D10A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D10B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD10B)
  $D10E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D10F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD10F)
  $D112,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D113,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD113)
  $D116,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D117,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD117)
  $D11A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D11B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD11B)
  $D11E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D11F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD11F)
  $D122,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D123,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD123)
  $D126,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D127,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD127)
  $D12A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D12B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD12B)
  $D12E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D12F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD12F)
  $D133,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D134,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD134)
  $D138,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D139,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD139)
  $D13D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D13E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD13E)
  $D142,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D143,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD143)
  $D147,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D148,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD148)
  $D14C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D14D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD14D)
  $D151,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D152,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD152)
  $D156,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D157,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD157)
  $D15A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D15B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD15B)
  $D15E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D15F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD15F)
  $D162,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D163,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD163)
  $D167,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D168,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD168)
  $D16C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D16D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD16D)
  $D171,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D172,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD172)
  $D176,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D177,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD177)
  $D17B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D17C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD17C)
  $D180,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D181,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD181)
  $D185,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D186,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD186)
  $D18A,$01 Terminator.
  $D18B,$08 Not used.
N $D193 #FIGHTER$0D,$02(fighter_13)
@ $D193 label=Frame_13
  $D193,$01 Piece count = #N(#PEEK(#PC)).
  $D194,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $D195,$01 Height = #N(#PEEK(#PC)) pixels.
  $D196,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D197,$01 Vertical offset = #N(#PEEK(#PC)).
W $D198,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D19A,$01 Width = #N(#PEEK(#PC)) bytes.
  $D19B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D19C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD19C)
  $D19E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D19F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD19F)
  $D1A1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1A2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD1A2)
  $D1A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1A5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD1A5)
  $D1A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1A8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD1A8)
  $D1AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1AB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD1AB)
  $D1AD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1AE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD1AE)
  $D1B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1B1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD1B1)
  $D1B3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1B4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD1B4)
  $D1B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1B7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD1B7)
  $D1B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1BA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD1BA)
  $D1BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1BD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD1BD)
  $D1BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1C0,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD1C0)
  $D1C3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1C4,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD1C4)
  $D1C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1CA,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD1CA)
  $D1CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1D0,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD1D0)
  $D1D5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1D6,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD1D6)
  $D1DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1DC,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD1DC)
  $D1E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1E2,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD1E2)
  $D1E7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1E8,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD1E8)
  $D1ED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1EE,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD1EE)
  $D1F1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1F2,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD1F2)
  $D1F5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1F6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD1F6)
  $D1F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1F9,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD1F9)
  $D1FC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1FD,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD1FD)
  $D200,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D201,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD201)
  $D204,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D205,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD205)
  $D208,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D209,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD209)
  $D20C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D20D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD20D)
  $D210,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D211,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD211)
  $D214,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D215,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD215)
  $D218,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D219,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD219)
  $D21C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D21D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD21D)
  $D220,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D221,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD221)
  $D226,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D227,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD227)
  $D22C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D22D,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD22D)
  $D234,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D235,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD235)
  $D23C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D23D,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD23D)
  $D244,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D245,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD245)
  $D24C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D24D,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD24D)
  $D252,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D253,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD253)
  $D259,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D25A,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD25A)
  $D260,$01 Terminator.
  $D261,$08 Not used.
N $D269 #FIGHTER$0E,$02(fighter_14)
@ $D269 label=Frame_14
  $D269,$01 Piece count = #N(#PEEK(#PC)).
  $D26A,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $D26B,$01 Height = #N(#PEEK(#PC)) pixels.
  $D26C,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D26D,$01 Vertical offset = #N(#PEEK(#PC)).
W $D26E,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D270,$01 Width = #N(#PEEK(#PC)) bytes.
  $D271,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D272,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD272)
  $D273,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D274,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD274)
  $D276,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D277,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD277)
  $D27A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D27B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD27B)
  $D27E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D27F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD27F)
  $D282,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D283,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD283)
  $D286,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D287,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD287)
  $D28A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D28B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD28B)
  $D28E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D28F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD28F)
  $D292,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D293,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD293)
  $D296,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D297,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD297)
  $D29A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D29B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD29B)
  $D29E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D29F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD29F)
  $D2A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2A3,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2A3)
  $D2A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2A7,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2A7)
  $D2AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2AB,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2AB)
  $D2AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2AF,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2AF)
  $D2B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2B3,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2B3)
  $D2B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2B7,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2B7)
  $D2BA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2BB,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2BB)
  $D2BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2BF,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2BF)
  $D2C2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2C3,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2C3)
  $D2C6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2C7,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2C7)
  $D2CA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2CB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD2CB)
  $D2CD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2CE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD2CE)
  $D2D0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2D1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD2D1)
  $D2D3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2D4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD2D4)
  $D2D6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2D7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD2D7)
  $D2D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2DA,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2DA)
  $D2DD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2DE,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2DE)
  $D2E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2E2,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2E2)
  $D2E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2E6,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2E6)
  $D2E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2EA,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2EA)
  $D2ED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2EE,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2EE)
  $D2F1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2F2,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD2F2)
  $D2F5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2F6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD2F6)
  $D2FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2FB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD2FB)
  $D2FF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D300,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD300)
  $D304,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D305,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD305)
  $D309,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D30A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD30A)
  $D30E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D30F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD30F)
  $D313,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D314,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD314)
  $D318,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D319,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD319)
  $D31D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D31E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD31E)
  $D322,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D323,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD323)
  $D327,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D328,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD328)
  $D32C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D32D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD32D)
  $D331,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D332,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD332)
  $D336,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D337,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD337)
  $D33B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D33C,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD33C)
  $D341,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D342,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD342)
  $D347,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D348,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD348)
  $D34D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D34E,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD34E)
  $D353,$01 Terminator.
  $D354,$08 Not used.
N $D35C #FIGHTER$0F,$02(fighter_15)
@ $D35C label=Frame_15
  $D35C,$01 Piece count = #N(#PEEK(#PC)).
  $D35D,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $D35E,$01 Height = #N(#PEEK(#PC)) pixels.
  $D35F,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D360,$01 Vertical offset = #N(#PEEK(#PC)).
W $D361,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D363,$01 Width = #N(#PEEK(#PC)) bytes.
  $D364,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D365,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD365)
  $D366,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D367,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD367)
  $D369,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D36A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD36A)
  $D36C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D36D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD36D)
  $D36F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D370,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD370)
  $D372,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D373,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD373)
  $D375,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D376,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD376)
  $D378,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D379,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD379)
  $D37B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D37C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD37C)
  $D37E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D37F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD37F)
  $D381,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D382,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD382)
  $D384,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D385,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD385)
  $D387,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D388,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD388)
  $D38B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D38C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD38C)
  $D38F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D390,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD390)
  $D393,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D394,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD394)
  $D397,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D398,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD398)
  $D39B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D39C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD39C)
  $D3A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3A1,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD3A1)
  $D3A5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3A6,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD3A6)
  $D3AB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3AC,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD3AC)
  $D3B1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3B2,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD3B2)
  $D3B7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3B8,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD3B8)
  $D3BD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3BE,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD3BE)
  $D3C3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3C4,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD3C4)
  $D3C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3CA,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD3CA)
  $D3CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3D0,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD3D0)
  $D3D5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3D6,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD3D6)
  $D3DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3DC,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD3DC)
  $D3E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3E2,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD3E2)
  $D3E7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3E8,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD3E8)
  $D3ED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3EE,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD3EE)
  $D3F3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3F4,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD3F4)
  $D3F9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3FA,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD3FA)
  $D3FF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D400,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD400)
  $D405,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D406,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD406)
  $D40B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D40C,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD40C)
  $D411,$01 Terminator.
  $D412,$08 Not used.
N $D41A #FIGHTER$10,$02(fighter_16)
@ $D41A label=Frame_16
  $D41A,$01 Piece count = #N(#PEEK(#PC)).
  $D41B,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $D41C,$01 Height = #N(#PEEK(#PC)) pixels.
  $D41D,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D41E,$01 Vertical offset = #N(#PEEK(#PC)).
W $D41F,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D421,$01 Width = #N(#PEEK(#PC)) bytes.
  $D422,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D423,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD423)
  $D425,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D426,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD426)
  $D428,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D429,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD429)
  $D42B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D42C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD42C)
  $D42E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D42F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD42F)
  $D431,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D432,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD432)
  $D434,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D435,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD435)
  $D437,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D438,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD438)
  $D43A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D43B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD43B)
  $D43D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D43E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD43E)
  $D441,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D442,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD442)
  $D445,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D446,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD446)
  $D449,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D44A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD44A)
  $D44D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D44E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD44E)
  $D452,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D453,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD453)
  $D457,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D458,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD458)
  $D45C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D45D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD45D)
  $D461,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D462,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD462)
  $D466,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D467,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD467)
  $D46C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D46D,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD46D)
  $D472,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D473,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD473)
  $D478,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D479,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD479)
  $D47F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D480,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD480)
  $D486,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D487,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD487)
  $D48D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D48E,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD48E)
  $D494,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D495,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD495)
  $D49C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D49D,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD49D)
  $D4A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4A5,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD4A5)
  $D4AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4AD,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD4AD)
  $D4B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4B5,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD4B5)
  $D4BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4BD,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD4BD)
  $D4C4,$01 Terminator.
  $D4C5,$08 Not used.
N $D4CD #FIGHTER$11,$02(fighter_17)
@ $D4CD label=Frame_17
  $D4CD,$01 Piece count = #N(#PEEK(#PC)).
  $D4CE,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $D4CF,$01 Height = #N(#PEEK(#PC)) pixels.
  $D4D0,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D4D1,$01 Vertical offset = #N(#PEEK(#PC)).
W $D4D2,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D4D4,$01 Width = #N(#PEEK(#PC)) bytes.
  $D4D5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4D6,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD4D6)
  $D4D7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4D8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD4D8)
  $D4DA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4DB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD4DB)
  $D4DD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4DE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD4DE)
  $D4E0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4E1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD4E1)
  $D4E3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4E4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD4E4)
  $D4E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4E7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD4E7)
  $D4E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4EA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD4EA)
  $D4EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4ED,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD4ED)
  $D4EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4F0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD4F0)
  $D4F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4F3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD4F3)
  $D4F5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4F6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD4F6)
  $D4F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4F9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD4F9)
  $D4FB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4FC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD4FC)
  $D4FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4FF,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD4FF)
  $D502,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D503,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD503)
  $D506,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D507,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD507)
  $D50C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D50D,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD50D)
  $D512,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D513,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD513)
  $D518,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D519,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD519)
  $D51E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D51F,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD51F)
  $D524,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D525,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD525)
  $D529,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D52A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD52A)
  $D52D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D52E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD52E)
  $D532,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D533,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD533)
  $D537,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D538,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD538)
  $D53B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D53C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD53C)
  $D53F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D540,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD540)
  $D543,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D544,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD544)
  $D547,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D548,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD548)
  $D54B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D54C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD54C)
  $D54F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D550,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD550)
  $D553,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D554,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD554)
  $D556,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D557,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD557)
  $D55A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D55B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD55B)
  $D55E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D55F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD55F)
  $D562,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D563,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD563)
  $D566,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D567,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD567)
  $D569,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D56A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD56A)
  $D56C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D56D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD56D)
  $D56F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D570,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD570)
  $D572,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D573,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD573)
  $D575,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D576,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD576)
  $D578,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D579,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD579)
  $D57B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D57C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD57C)
  $D57E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D57F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD57F)
  $D581,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D582,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD582)
  $D587,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D588,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD588)
  $D58D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D58E,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD58E)
  $D593,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D594,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD594)
  $D598,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D599,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD599)
  $D59C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D59D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD59D)
  $D59F,$01 Terminator.
  $D5A0,$08 Not used.
N $D5A8 #FIGHTER$12,$02(fighter_18)
@ $D5A8 label=Frame_18
  $D5A8,$01 Piece count = #N(#PEEK(#PC)).
  $D5A9,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $D5AA,$01 Height = #N(#PEEK(#PC)) pixels.
  $D5AB,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D5AC,$01 Vertical offset = #N(#PEEK(#PC)).
W $D5AD,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D5AF,$01 Width = #N(#PEEK(#PC)) bytes.
  $D5B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5B1,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD5B1)
  $D5B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5B3,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD5B3)
  $D5B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5B5,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD5B5)
  $D5B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5B7,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD5B7)
  $D5B8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5B9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD5B9)
  $D5BB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5BC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD5BC)
  $D5BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5BF,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD5BF)
  $D5C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5C6,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD5C6)
  $D5CC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5CD,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD5CD)
  $D5D4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5D5,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD5D5)
  $D5DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5DC,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD5DC)
  $D5E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5E3,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD5E3)
  $D5E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5EA,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD5EA)
  $D5F0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5F1,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD5F1)
  $D5F7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5F8,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD5F8)
  $D5FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5FF,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD5FF)
  $D605,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D606,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD606)
  $D60B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D60C,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD60C)
  $D611,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D612,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD612)
  $D617,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D618,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD618)
  $D61C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D61D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD61D)
  $D621,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D622,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD622)
  $D627,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D628,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD628)
  $D62D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D62E,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD62E)
  $D633,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D634,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD634)
  $D639,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D63A,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD63A)
  $D63F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D640,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD640)
  $D645,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D646,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD646)
  $D64B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D64C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD64C)
  $D650,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D651,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD651)
  $D655,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D656,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD656)
  $D65B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D65C,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD65C)
  $D661,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D662,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD662)
  $D667,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D668,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD668)
  $D66D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D66E,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD66E)
  $D673,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D674,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD674)
  $D678,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D679,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD679)
  $D67D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D67E,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD67E)
  $D67F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D680,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD680)
  $D681,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D682,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD682)
  $D683,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D684,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD684)
  $D688,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D689,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD689)
  $D68F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D690,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sD690)
  $D697,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D698,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD698)
  $D69E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D69F,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sD69F)
  $D6A5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6A6,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD6A6)
  $D6AB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6AC,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD6AC)
  $D6B1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6B2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD6B2)
  $D6B4,$01 Terminator.
  $D6B5,$08 Not used.
N $D6BD #FIGHTER$13,$02(fighter_19)
@ $D6BD label=Frame_19
  $D6BD,$01 Piece count = #N(#PEEK(#PC)).
  $D6BE,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $D6BF,$01 Height = #N(#PEEK(#PC)) pixels.
  $D6C0,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D6C1,$01 Vertical offset = #N(#PEEK(#PC)).
W $D6C2,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D6C4,$01 Width = #N(#PEEK(#PC)) bytes.
  $D6C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6C6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD6C6)
  $D6C8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6C9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD6C9)
  $D6CB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6CC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD6CC)
  $D6CE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6CF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD6CF)
  $D6D1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6D2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD6D2)
  $D6D4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6D5,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD6D5)
  $D6D8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6D9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD6D9)
  $D6DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6DC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD6DC)
  $D6DE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6DF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD6DF)
  $D6E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6E2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD6E2)
  $D6E4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6E5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD6E5)
  $D6E7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6E8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD6E8)
  $D6EA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6EB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD6EB)
  $D6ED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6EE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD6EE)
  $D6F0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6F1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD6F1)
  $D6F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6F5,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD6F5)
  $D6F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6F9,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD6F9)
  $D6FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6FE,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD6FE)
  $D703,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D704,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD704)
  $D709,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D70A,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD70A)
  $D70F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D710,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD710)
  $D714,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D715,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD715)
  $D719,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D71A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD71A)
  $D71E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D71F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD71F)
  $D721,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D722,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD722)
  $D724,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D725,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD725)
  $D727,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D728,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD728)
  $D72A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D72B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD72B)
  $D72D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D72E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD72E)
  $D730,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D731,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD731)
  $D733,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D734,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD734)
  $D736,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D737,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD737)
  $D739,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D73A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD73A)
  $D73C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D73D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD73D)
  $D740,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D741,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD741)
  $D744,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D745,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD745)
  $D748,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D749,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD749)
  $D74C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D74D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD74D)
  $D750,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D751,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD751)
  $D755,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D756,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD756)
  $D75A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D75B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD75B)
  $D75F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D760,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD760)
  $D764,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D765,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD765)
  $D769,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D76A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD76A)
  $D76E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D76F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD76F)
  $D773,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D774,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD774)
  $D778,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D779,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD779)
  $D77D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D77E,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD77E)
  $D783,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D784,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD784)
  $D789,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D78A,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD78A)
  $D78F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D790,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD790)
  $D795,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D796,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD796)
  $D79A,$01 Terminator.
  $D79B,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D79C,$01 Vertical offset = #N(#PEEK(#PC)).
W $D79D,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D79F,$01 Width = #N(#PEEK(#PC)) bytes.
  $D7A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7A1,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD7A1)
  $D7A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7A3,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD7A3)
  $D7A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7A5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD7A5)
  $D7A7,$01 Terminator.
  $D7A8,$08 Not used.
N $D7B0 #FIGHTER$14,$02(fighter_20)
@ $D7B0 label=Frame_20
  $D7B0,$01 Piece count = #N(#PEEK(#PC)).
  $D7B1,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $D7B2,$01 Height = #N(#PEEK(#PC)) pixels.
  $D7B3,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D7B4,$01 Placed from the ground line.
W $D7B5,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D7B7,$01 Width = #N(#PEEK(#PC)) bytes.
  $D7B8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7B9,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD7B9)
  $D7BA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7BB,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD7BB)
  $D7BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7BF,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD7BF)
  $D7C3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7C4,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD7C4)
  $D7C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7CA,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD7CA)
  $D7CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7D0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD7D0)
  $D7D2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7D3,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD7D3)
  $D7D4,$01 Terminator.
  $D7D5,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D7D6,$01 Vertical offset = #N(#PEEK(#PC)).
W $D7D7,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D7D9,$01 Width = #N(#PEEK(#PC)) bytes.
  $D7DA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7DB,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD7DB)
  $D7DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7DD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD7DD)
  $D7DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7E0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD7E0)
  $D7E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7E3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD7E3)
  $D7E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7E6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD7E6)
  $D7E8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7E9,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD7E9)
  $D7EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7ED,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD7ED)
  $D7F0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7F1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD7F1)
  $D7F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7F5,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD7F5)
  $D7F9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7FA,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD7FA)
  $D7FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7FF,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD7FF)
  $D803,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D804,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD804)
  $D807,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D808,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD808)
  $D80C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D80D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD80D)
  $D811,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D812,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD812)
  $D816,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D817,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD817)
  $D81B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D81C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD81C)
  $D820,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D821,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD821)
  $D825,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D826,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD826)
  $D82A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D82B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD82B)
  $D82F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D830,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD830)
  $D834,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D835,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD835)
  $D839,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D83A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD83A)
  $D83E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D83F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD83F)
  $D843,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D844,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD844)
  $D848,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D849,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD849)
  $D84C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D84D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD84D)
  $D851,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D852,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD852)
  $D856,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D857,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD857)
  $D85B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D85C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD85C)
  $D860,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D861,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD861)
  $D865,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D866,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD866)
  $D869,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D86A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD86A)
  $D86C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D86D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD86D)
  $D86F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D870,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD870)
  $D872,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D873,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD873)
  $D875,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D876,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD876)
  $D878,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D879,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD879)
  $D87B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D87C,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD87C)
  $D87D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D87E,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD87E)
  $D87F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D880,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD880)
  $D881,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D882,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD882)
  $D883,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D884,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD884)
  $D885,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D886,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD886)
  $D888,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D889,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD889)
  $D88B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D88C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD88C)
  $D88E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D88F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD88F)
  $D891,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D892,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD892)
  $D893,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D894,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD894)
  $D895,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D896,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD896)
  $D897,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D898,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD898)
  $D899,$01 Terminator.
  $D89A,$08 Not used.
N $D8A2 #FIGHTER$15,$02(fighter_21)
@ $D8A2 label=Frame_21
  $D8A2,$01 Piece count = #N(#PEEK(#PC)).
  $D8A3,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $D8A4,$01 Height = #N(#PEEK(#PC)) pixels.
  $D8A5,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D8A6,$01 Placed from the ground line.
W $D8A7,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D8A9,$01 Width = #N(#PEEK(#PC)) bytes.
  $D8AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8AB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD8AB)
  $D8AD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8AE,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD8AE)
  $D8B3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8B4,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD8B4)
  $D8B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8BA,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD8BA)
  $D8BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8C0,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD8C0)
  $D8C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8C6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD8C6)
  $D8C8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8C9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD8C9)
  $D8CB,$01 Terminator.
  $D8CC,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D8CD,$01 Vertical offset = #N(#PEEK(#PC)).
W $D8CE,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D8D0,$01 Width = #N(#PEEK(#PC)) bytes.
  $D8D1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8D2,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD8D2)
  $D8D5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8D6,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD8D6)
  $D8D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8DA,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD8DA)
  $D8DD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8DE,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD8DE)
  $D8E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8E2,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD8E2)
  $D8E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8E7,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD8E7)
  $D8EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8EC,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD8EC)
  $D8F0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8F1,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD8F1)
  $D8F5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8F6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD8F6)
  $D8FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8FB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD8FB)
  $D8FF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D900,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD900)
  $D904,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D905,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD905)
  $D909,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D90A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD90A)
  $D90E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D90F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD90F)
  $D913,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D914,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD914)
  $D918,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D919,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD919)
  $D91D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D91E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD91E)
  $D921,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D922,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD922)
  $D926,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D927,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD927)
  $D92B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D92C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD92C)
  $D930,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D931,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD931)
  $D935,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D936,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD936)
  $D93A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D93B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD93B)
  $D93F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D940,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD940)
  $D944,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D945,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD945)
  $D946,$01 Terminator.
  $D947,$08 Not used.
N $D94F #FIGHTER$16,$02(fighter_22)
@ $D94F label=Frame_22
  $D94F,$01 Piece count = #N(#PEEK(#PC)).
  $D950,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $D951,$01 Height = #N(#PEEK(#PC)) pixels.
  $D952,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D953,$01 Placed from the ground line.
W $D954,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D956,$01 Width = #N(#PEEK(#PC)) bytes.
  $D957,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D958,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD958)
  $D95A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D95B,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD95B)
  $D960,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D961,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD961)
  $D966,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D967,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD967)
  $D96C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D96D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD96D)
  $D970,$01 Terminator.
  $D971,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D972,$01 Vertical offset = #N(#PEEK(#PC)).
W $D973,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D975,$01 Width = #N(#PEEK(#PC)) bytes.
  $D976,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D977,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sD977)
  $D978,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D979,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD979)
  $D97B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D97C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD97C)
  $D97E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D97F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD97F)
  $D981,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D982,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD982)
  $D984,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D985,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD985)
  $D987,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D988,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD988)
  $D98A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D98B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD98B)
  $D98D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D98E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD98E)
  $D990,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D991,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD991)
  $D993,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D994,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sD994)
  $D997,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D998,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD998)
  $D99A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D99B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD99B)
  $D99D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D99E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD99E)
  $D9A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9A1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD9A1)
  $D9A3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9A4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD9A4)
  $D9A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9A7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD9A7)
  $D9A9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9AA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD9AA)
  $D9AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9AD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD9AD)
  $D9AF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9B0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sD9B0)
  $D9B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9B3,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD9B3)
  $D9B7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9B8,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD9B8)
  $D9BD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9BE,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD9BE)
  $D9C3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9C4,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD9C4)
  $D9C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9CA,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD9CA)
  $D9CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9D0,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD9D0)
  $D9D5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9D6,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD9D6)
  $D9DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9DC,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD9DC)
  $D9E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9E2,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD9E2)
  $D9E7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9E8,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD9E8)
  $D9ED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9EE,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sD9EE)
  $D9F3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9F4,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD9F4)
  $D9F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9F9,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD9F9)
  $D9FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9FE,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sD9FE)
  $DA02,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA03,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDA03)
  $DA07,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA08,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDA08)
  $DA0B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA0C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDA0C)
  $DA0E,$01 Terminator.
  $DA0F,$08 Not used.
N $DA17 #FIGHTER$17,$02(fighter_23)
@ $DA17 label=Frame_23
  $DA17,$01 Piece count = #N(#PEEK(#PC)).
  $DA18,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $DA19,$01 Height = #N(#PEEK(#PC)) pixels.
  $DA1A,$01 Horizontal offset = #N(#PEEK(#PC)).
  $DA1B,$01 Placed from the ground line.
W $DA1C,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $DA1E,$01 Width = #N(#PEEK(#PC)) bytes.
  $DA1F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA20,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDA20)
  $DA24,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA25,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDA25)
  $DA29,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA2A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDA2A)
  $DA2E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA2F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDA2F)
  $DA33,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA34,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDA34)
  $DA38,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA39,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDA39)
  $DA3D,$01 Terminator.
  $DA3E,$01 Horizontal offset = #N(#PEEK(#PC)).
  $DA3F,$01 Vertical offset = #N(#PEEK(#PC)).
W $DA40,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $DA42,$01 Width = #N(#PEEK(#PC)) bytes.
  $DA43,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA44,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDA44)
  $DA46,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA47,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDA47)
  $DA49,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA4A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDA4A)
  $DA4C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA4D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDA4D)
  $DA4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA50,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDA50)
  $DA52,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA53,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDA53)
  $DA55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA56,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDA56)
  $DA58,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA59,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDA59)
  $DA5B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA5C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDA5C)
  $DA5E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA5F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDA5F)
  $DA61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA62,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDA62)
  $DA64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA65,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDA65)
  $DA67,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA68,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDA68)
  $DA6B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA6C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDA6C)
  $DA6F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA70,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDA70)
  $DA73,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA74,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDA74)
  $DA77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA78,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDA78)
  $DA7B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA7C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDA7C)
  $DA80,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA81,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDA81)
  $DA85,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA86,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDA86)
  $DA8A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA8B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDA8B)
  $DA8F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA90,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDA90)
  $DA94,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA95,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDA95)
  $DA99,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA9A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDA9A)
  $DA9E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA9F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDA9F)
  $DAA3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAA4,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDAA4)
  $DAA8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAA9,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDAA9)
  $DAAD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAAE,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDAAE)
  $DAB2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAB3,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDAB3)
  $DAB7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAB8,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDAB8)
  $DABC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DABD,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDABD)
  $DAC1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAC2,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDAC2)
  $DAC6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAC7,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDAC7)
  $DACB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DACC,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDACC)
  $DACF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAD0,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDAD0)
  $DAD1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAD2,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDAD2)
  $DAD3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAD4,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDAD4)
  $DAD5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAD6,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDAD6)
  $DAD7,$01 Terminator.
  $DAD8,$08 Not used.
N $DAE0 #FIGHTER$18,$02(fighter_24)
@ $DAE0 label=Frame_24
  $DAE0,$01 Piece count = #N(#PEEK(#PC)).
  $DAE1,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $DAE2,$01 Height = #N(#PEEK(#PC)) pixels.
  $DAE3,$01 Horizontal offset = #N(#PEEK(#PC)).
  $DAE4,$01 Vertical offset = #N(#PEEK(#PC)).
W $DAE5,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $DAE7,$01 Width = #N(#PEEK(#PC)) bytes.
  $DAE8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAE9,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDAE9)
  $DAEA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAEB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDAEB)
  $DAED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAEE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDAEE)
  $DAF0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAF1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDAF1)
  $DAF3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAF4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDAF4)
  $DAF6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAF7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDAF7)
  $DAF9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAFA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDAFA)
  $DAFC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAFD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDAFD)
  $DAFF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB00,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDB00)
  $DB03,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB04,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sDB04)
  $DB09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB0A,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDB0A)
  $DB10,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB11,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDB11)
  $DB17,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB18,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDB18)
  $DB1E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB1F,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDB1F)
  $DB25,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB26,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDB26)
  $DB2C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB2D,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sDB2D)
  $DB32,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB33,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDB33)
  $DB39,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB3A,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDB3A)
  $DB40,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB41,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDB41)
  $DB47,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB48,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDB48)
  $DB4E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB4F,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDB4F)
  $DB55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB56,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDB56)
  $DB5C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB5D,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDB5D)
  $DB63,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB64,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDB64)
  $DB6A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB6B,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDB6B)
  $DB71,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB72,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sDB72)
  $DB77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB78,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDB78)
  $DB7C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB7D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDB7D)
  $DB81,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB82,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDB82)
  $DB85,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB86,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDB86)
  $DB89,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB8A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDB8A)
  $DB8D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB8E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDB8E)
  $DB90,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB91,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDB91)
  $DB93,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB94,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDB94)
  $DB96,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB97,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDB97)
  $DB99,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB9A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDB9A)
  $DB9C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB9D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDB9D)
  $DB9F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBA0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDBA0)
  $DBA2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBA3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDBA3)
  $DBA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBA6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDBA6)
  $DBA8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBA9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDBA9)
  $DBAB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBAC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDBAC)
  $DBAE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBAF,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDBAF)
  $DBB0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBB1,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDBB1)
  $DBB5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBB6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDBB6)
  $DBBA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBBB,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDBBB)
  $DBC1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBC2,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDBC2)
  $DBC8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBC9,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDBC9)
  $DBCF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBD0,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sDBD0)
  $DBD5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBD6,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDBD6)
  $DBD9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBDA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDBDA)
  $DBDC,$01 Terminator.
  $DBDD,$08 Not used.
N $DBE5 #FIGHTER$19,$02(fighter_25)
@ $DBE5 label=Frame_25
  $DBE5,$01 Piece count = #N(#PEEK(#PC)).
  $DBE6,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $DBE7,$01 Height = #N(#PEEK(#PC)) pixels.
  $DBE8,$01 Horizontal offset = #N(#PEEK(#PC)).
  $DBE9,$01 Vertical offset = #N(#PEEK(#PC)).
W $DBEA,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $DBEC,$01 Width = #N(#PEEK(#PC)) bytes.
  $DBED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBEE,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDBEE)
  $DBEF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBF0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDBF0)
  $DBF2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBF3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDBF3)
  $DBF5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBF6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDBF6)
  $DBF8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBF9,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDBF9)
  $DBFC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBFD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDBFD)
  $DBFF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC00,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDC00)
  $DC02,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC03,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDC03)
  $DC05,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC06,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDC06)
  $DC08,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC09,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC09)
  $DC0C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC0D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC0D)
  $DC10,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC11,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC11)
  $DC14,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC15,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDC15)
  $DC17,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC18,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC18)
  $DC1B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC1C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC1C)
  $DC1F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC20,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC20)
  $DC23,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC24,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC24)
  $DC27,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC28,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC28)
  $DC2B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC2C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC2C)
  $DC2F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC30,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC30)
  $DC33,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC34,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC34)
  $DC37,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC38,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC38)
  $DC3B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC3C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC3C)
  $DC3F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC40,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC40)
  $DC43,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC44,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC44)
  $DC47,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC48,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDC48)
  $DC4C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC4D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDC4D)
  $DC51,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC52,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDC52)
  $DC56,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC57,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDC57)
  $DC5B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC5C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDC5C)
  $DC60,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC61,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC61)
  $DC64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC65,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC65)
  $DC68,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC69,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC69)
  $DC6C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC6D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC6D)
  $DC70,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC71,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC71)
  $DC74,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC75,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDC75)
  $DC77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC78,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC78)
  $DC7B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC7C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC7C)
  $DC7F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC80,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC80)
  $DC83,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC84,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC84)
  $DC87,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC88,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDC88)
  $DC8C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC8D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC8D)
  $DC90,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC91,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC91)
  $DC94,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC95,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC95)
  $DC98,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC99,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC99)
  $DC9C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC9D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDC9D)
  $DCA0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCA1,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDCA1)
  $DCA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCA6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDCA6)
  $DCAA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCAB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDCAB)
  $DCAF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCB0,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDCB0)
  $DCB4,$01 Terminator.
  $DCB5,$08 Not used.
N $DCBD #FIGHTER$1A,$02(fighter_26)
@ $DCBD label=Frame_26
  $DCBD,$01 Piece count = #N(#PEEK(#PC)).
  $DCBE,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $DCBF,$01 Height = #N(#PEEK(#PC)) pixels.
  $DCC0,$01 Horizontal offset = #N(#PEEK(#PC)).
  $DCC1,$01 Vertical offset = #N(#PEEK(#PC)).
W $DCC2,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $DCC4,$01 Width = #N(#PEEK(#PC)) bytes.
  $DCC5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCC6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCC6)
  $DCC8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCC9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCC9)
  $DCCB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCCC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCCC)
  $DCCE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCCF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCCF)
  $DCD1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCD2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCD2)
  $DCD4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCD5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCD5)
  $DCD7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCD8,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDCD8)
  $DCDB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCDC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCDC)
  $DCDE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCDF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCDF)
  $DCE1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCE2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCE2)
  $DCE4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCE5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCE5)
  $DCE7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCE8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCE8)
  $DCEA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCEB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCEB)
  $DCED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCEE,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDCEE)
  $DCEF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCF0,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDCF0)
  $DCF1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCF2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCF2)
  $DCF4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCF5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCF5)
  $DCF7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCF8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCF8)
  $DCFA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCFB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCFB)
  $DCFD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCFE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDCFE)
  $DD00,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD01,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD01)
  $DD03,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD04,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD04)
  $DD06,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD07,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD07)
  $DD09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD0A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD0A)
  $DD0C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD0D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD0D)
  $DD0F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD10,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD10)
  $DD12,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD13,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD13)
  $DD15,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD16,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD16)
  $DD18,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD19,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD19)
  $DD1B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD1C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD1C)
  $DD1E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD1F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD1F)
  $DD21,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD22,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD22)
  $DD24,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD25,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD25)
  $DD27,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD28,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD28)
  $DD2A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD2B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD2B)
  $DD2D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD2E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD2E)
  $DD30,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD31,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD31)
  $DD33,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD34,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD34)
  $DD36,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD37,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD37)
  $DD39,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD3A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD3A)
  $DD3C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD3D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD3D)
  $DD3F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD40,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDD40)
  $DD41,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD42,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDD42)
  $DD43,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD44,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDD44)
  $DD45,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD46,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDD46)
  $DD47,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD48,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDD48)
  $DD49,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD4A,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDD4A)
  $DD4B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD4C,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDD4C)
  $DD4D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD4E,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDD4E)
  $DD4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD50,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD50)
  $DD52,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD53,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD53)
  $DD55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD56,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD56)
  $DD58,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD59,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD59)
  $DD5B,$01 Terminator.
  $DD5C,$08 Not used.
N $DD64 #FIGHTER$1B,$02(fighter_27)
@ $DD64 label=Frame_27
  $DD64,$01 Piece count = #N(#PEEK(#PC)).
  $DD65,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $DD66,$01 Height = #N(#PEEK(#PC)) pixels.
  $DD67,$01 Horizontal offset = #N(#PEEK(#PC)).
  $DD68,$01 Vertical offset = #N(#PEEK(#PC)).
W $DD69,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $DD6B,$01 Width = #N(#PEEK(#PC)) bytes.
  $DD6C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD6D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD6D)
  $DD6F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD70,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD70)
  $DD72,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD73,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD73)
  $DD75,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD76,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD76)
  $DD78,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD79,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD79)
  $DD7B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD7C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD7C)
  $DD7E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD7F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD7F)
  $DD81,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD82,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD82)
  $DD84,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD85,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD85)
  $DD87,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD88,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD88)
  $DD8A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD8B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD8B)
  $DD8D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD8E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD8E)
  $DD90,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD91,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDD91)
  $DD93,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD94,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDD94)
  $DD97,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD98,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDD98)
  $DD9B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD9C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDD9C)
  $DDA0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDA1,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDDA1)
  $DDA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDA6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDDA6)
  $DDAA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDAB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDDAB)
  $DDAF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDB0,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDDB0)
  $DDB4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDB5,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDDB5)
  $DDB9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDBA,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDDBA)
  $DDBE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDBF,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDDBF)
  $DDC3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDC4,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDDC4)
  $DDC7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDC8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDDC8)
  $DDCA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDCB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDDCB)
  $DDCD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDCE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDDCE)
  $DDD0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDD1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDDD1)
  $DDD3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDD4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDDD4)
  $DDD6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDD7,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDDD7)
  $DDDA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDDB,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDDDB)
  $DDDE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDDF,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDDDF)
  $DDE2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDE3,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDDE3)
  $DDE6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDE7,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDDE7)
  $DDEA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDEB,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDDEB)
  $DDEE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDEF,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDDEF)
  $DDF2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDF3,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDDF3)
  $DDF6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDF7,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDDF7)
  $DDFA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDFB,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDDFB)
  $DDFE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDFF,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDDFF)
  $DE02,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE03,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE03)
  $DE06,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE07,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE07)
  $DE0A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE0B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE0B)
  $DE0E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE0F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE0F)
  $DE12,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE13,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE13)
  $DE16,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE17,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE17)
  $DE1A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE1B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE1B)
  $DE1E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE1F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDE1F)
  $DE23,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE24,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDE24)
  $DE28,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE29,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDE29)
  $DE2D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE2E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDE2E)
  $DE32,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE33,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE33)
  $DE36,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE37,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE37)
  $DE3A,$01 Terminator.
  $DE3B,$08 Not used.
N $DE43 #FIGHTER$1C,$02(fighter_28)
@ $DE43 label=Frame_28
  $DE43,$01 Piece count = #N(#PEEK(#PC)).
  $DE44,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $DE45,$01 Height = #N(#PEEK(#PC)) pixels.
  $DE46,$01 Horizontal offset = #N(#PEEK(#PC)).
  $DE47,$01 Vertical offset = #N(#PEEK(#PC)).
W $DE48,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $DE4A,$01 Width = #N(#PEEK(#PC)) bytes.
  $DE4B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE4C,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDE4C)
  $DE4D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE4E,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDE4E)
  $DE4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE50,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDE50)
  $DE52,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE53,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDE53)
  $DE55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE56,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE56)
  $DE59,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE5A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE5A)
  $DE5D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE5E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE5E)
  $DE61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE62,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDE62)
  $DE64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE65,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDE65)
  $DE67,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE68,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDE68)
  $DE6A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE6B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDE6B)
  $DE6D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE6E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDE6E)
  $DE70,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE71,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE71)
  $DE74,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE75,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE75)
  $DE78,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE79,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE79)
  $DE7C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE7D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE7D)
  $DE80,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE81,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE81)
  $DE84,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE85,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDE85)
  $DE88,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE89,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDE89)
  $DE8D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE8E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDE8E)
  $DE92,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE93,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDE93)
  $DE97,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE98,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDE98)
  $DE9C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE9D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDE9D)
  $DEA1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEA2,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDEA2)
  $DEA6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEA7,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDEA7)
  $DEAB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEAC,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDEAC)
  $DEB0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEB1,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDEB1)
  $DEB5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEB6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDEB6)
  $DEBA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEBB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDEBB)
  $DEBF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEC0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDEC0)
  $DEC2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEC3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDEC3)
  $DEC5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEC6,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDEC6)
  $DEC7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEC8,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDEC8)
  $DEC9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DECA,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDECA)
  $DECB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DECC,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDECC)
  $DECD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DECE,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDECE)
  $DECF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DED0,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDED0)
  $DED1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DED2,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDED2)
  $DED3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DED4,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDED4)
  $DED5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DED6,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDED6)
  $DED7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DED8,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDED8)
  $DED9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEDA,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDEDA)
  $DEDB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEDC,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDEDC)
  $DEDD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEDE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDEDE)
  $DEE0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEE1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDEE1)
  $DEE4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEE5,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDEE5)
  $DEE9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEEA,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDEEA)
  $DEEE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEEF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDEEF)
  $DEF1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEF2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDEF2)
  $DEF4,$01 Terminator.
  $DEF5,$08 Not used.
N $DEFD #FIGHTER$1D,$02(fighter_29)
@ $DEFD label=Frame_29
  $DEFD,$01 Piece count = #N(#PEEK(#PC)).
  $DEFE,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $DEFF,$01 Height = #N(#PEEK(#PC)) pixels.
  $DF00,$01 Horizontal offset = #N(#PEEK(#PC)).
  $DF01,$01 Vertical offset = #N(#PEEK(#PC)).
W $DF02,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $DF04,$01 Width = #N(#PEEK(#PC)) bytes.
  $DF05,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF06,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDF06)
  $DF07,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF08,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDF08)
  $DF09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF0A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF0A)
  $DF0C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF0D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF0D)
  $DF0F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF10,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF10)
  $DF12,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF13,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF13)
  $DF15,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF16,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF16)
  $DF18,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF19,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF19)
  $DF1B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF1C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sDF1C)
  $DF1F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF20,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sDF20)
  $DF25,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF26,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDF26)
  $DF2C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF2D,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDF2D)
  $DF33,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF34,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDF34)
  $DF3A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF3B,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDF3B)
  $DF41,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF42,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDF42)
  $DF48,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF49,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDF49)
  $DF4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF50,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sDF50)
  $DF55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF56,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sDF56)
  $DF5B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF5C,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sDF5C)
  $DF61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF62,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sDF62)
  $DF67,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF68,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDF68)
  $DF6C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF6D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDF6D)
  $DF71,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF72,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF72)
  $DF74,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF75,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF75)
  $DF77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF78,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF78)
  $DF7A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF7B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF7B)
  $DF7D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF7E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF7E)
  $DF80,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF81,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF81)
  $DF83,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF84,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF84)
  $DF86,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF87,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF87)
  $DF89,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF8A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF8A)
  $DF8C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF8D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF8D)
  $DF8F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF90,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF90)
  $DF92,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF93,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF93)
  $DF95,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF96,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF96)
  $DF98,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF99,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF99)
  $DF9B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF9C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF9C)
  $DF9E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF9F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDF9F)
  $DFA1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFA2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFA2)
  $DFA4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFA5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFA5)
  $DFA7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFA8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFA8)
  $DFAA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFAB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sDFAB)
  $DFAF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFB0,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sDFB0)
  $DFB6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFB7,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sDFB7)
  $DFBC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFBD,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sDFBD)
  $DFC2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFC3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFC3)
  $DFC5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFC6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFC6)
  $DFC8,$01 Terminator.
  $DFC9,$01 Horizontal offset = #N(#PEEK(#PC)).
  $DFCA,$01 Vertical offset = #N(#PEEK(#PC)).
W $DFCB,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $DFCD,$01 Width = #N(#PEEK(#PC)) bytes.
  $DFCE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFCF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFCF)
  $DFD1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFD2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFD2)
  $DFD4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFD5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFD5)
  $DFD7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFD8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFD8)
  $DFDA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFDB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFDB)
  $DFDD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFDE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFDE)
  $DFE0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFE1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFE1)
  $DFE3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFE4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFE4)
  $DFE6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFE7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFE7)
  $DFE9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFEA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFEA)
  $DFEC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFED,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sDFED)
  $DFEF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFF0,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDFF0)
  $DFF1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFF2,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDFF2)
  $DFF3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFF4,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sDFF4)
  $DFF5,$01 Terminator.
  $DFF6,$08 Not used.
N $DFFE #FIGHTER$1E,$02(fighter_30)
@ $DFFE label=Frame_30
  $DFFE,$01 Piece count = #N(#PEEK(#PC)).
  $DFFF,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $E000,$01 Height = #N(#PEEK(#PC)) pixels.
  $E001,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E002,$01 Vertical offset = #N(#PEEK(#PC)).
W $E003,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E005,$01 Width = #N(#PEEK(#PC)) bytes.
  $E006,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E007,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE007)
  $E009,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E00A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE00A)
  $E00C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E00D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE00D)
  $E00F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E010,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE010)
  $E012,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E013,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE013)
  $E017,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E018,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE018)
  $E01C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E01D,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE01D)
  $E022,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E023,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE023)
  $E028,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E029,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE029)
  $E02E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E02F,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE02F)
  $E034,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E035,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE035)
  $E03A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E03B,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE03B)
  $E041,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E042,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE042)
  $E048,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E049,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE049)
  $E04F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E050,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE050)
  $E056,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E057,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE057)
  $E05D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E05E,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE05E)
  $E064,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E065,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE065)
  $E069,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E06A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE06A)
  $E06E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E06F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE06F)
  $E073,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E074,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE074)
  $E078,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E079,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE079)
  $E07D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E07E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE07E)
  $E082,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E083,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE083)
  $E087,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E088,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE088)
  $E08C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E08D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE08D)
  $E091,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E092,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE092)
  $E096,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E097,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE097)
  $E09A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E09B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE09B)
  $E09E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E09F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE09F)
  $E0A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0A3,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE0A3)
  $E0A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0A7,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE0A7)
  $E0AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0AB,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE0AB)
  $E0AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0AF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE0AF)
  $E0B1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0B2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE0B2)
  $E0B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0B5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE0B5)
  $E0B7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0B8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE0B8)
  $E0BA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0BB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE0BB)
  $E0BD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0BE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE0BE)
  $E0C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0C1,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE0C1)
  $E0C6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0C7,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE0C7)
  $E0CD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0CE,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE0CE)
  $E0D4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0D5,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE0D5)
  $E0DA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0DB,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE0DB)
  $E0E0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0E1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE0E1)
  $E0E3,$01 Terminator.
  $E0E4,$08 Not used.
N $E0EC #FIGHTER$1F,$02(fighter_31)
@ $E0EC label=Frame_31
  $E0EC,$01 Piece count = #N(#PEEK(#PC)).
  $E0ED,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $E0EE,$01 Height = #N(#PEEK(#PC)) pixels.
  $E0EF,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E0F0,$01 Vertical offset = #N(#PEEK(#PC)).
W $E0F1,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E0F3,$01 Width = #N(#PEEK(#PC)) bytes.
  $E0F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0F5,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE0F5)
  $E0F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0F7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE0F7)
  $E0F9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0FA,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE0FA)
  $E0FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0FE,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE0FE)
  $E101,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E102,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE102)
  $E104,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E105,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE105)
  $E107,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E108,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE108)
  $E10B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E10C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE10C)
  $E10F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E110,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE110)
  $E113,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E114,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE114)
  $E117,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E118,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE118)
  $E11B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E11C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE11C)
  $E11E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E11F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE11F)
  $E121,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E122,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE122)
  $E124,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E125,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE125)
  $E129,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E12A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE12A)
  $E12E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E12F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE12F)
  $E133,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E134,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE134)
  $E138,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E139,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE139)
  $E13D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E13E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE13E)
  $E142,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E143,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE143)
  $E146,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E147,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE147)
  $E14A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E14B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE14B)
  $E14E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E14F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE14F)
  $E152,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E153,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE153)
  $E156,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E157,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE157)
  $E159,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E15A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE15A)
  $E15C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E15D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE15D)
  $E15F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E160,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE160)
  $E162,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E163,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE163)
  $E165,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E166,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE166)
  $E168,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E169,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE169)
  $E16B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E16C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE16C)
  $E16E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E16F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE16F)
  $E171,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E172,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE172)
  $E174,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E175,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE175)
  $E176,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E177,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE177)
  $E178,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E179,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE179)
  $E17A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E17B,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE17B)
  $E17C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E17D,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE17D)
  $E17E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E17F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE17F)
  $E182,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E183,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE183)
  $E187,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E188,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE188)
  $E18C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E18D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE18D)
  $E191,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E192,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE192)
  $E196,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E197,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE197)
  $E19B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E19C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE19C)
  $E19E,$01 Terminator.
  $E19F,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E1A0,$01 Vertical offset = #N(#PEEK(#PC)).
W $E1A1,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E1A3,$01 Width = #N(#PEEK(#PC)) bytes.
  $E1A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1A5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE1A5)
  $E1A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1A8,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE1A8)
  $E1A9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1AA,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE1AA)
  $E1AB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1AC,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE1AC)
  $E1AD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1AE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE1AE)
  $E1B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1B1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE1B1)
  $E1B3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1B4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE1B4)
  $E1B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1B7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE1B7)
  $E1B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1BA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE1BA)
  $E1BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1BD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE1BD)
  $E1BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1C0,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE1C0)
  $E1C1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1C2,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE1C2)
  $E1C3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1C4,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE1C4)
  $E1C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1C6,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE1C6)
  $E1C7,$01 Terminator.
  $E1C8,$08 Not used.
N $E1D0 #FIGHTER$20,$02(fighter_32)
@ $E1D0 label=Frame_32
  $E1D0,$01 Piece count = #N(#PEEK(#PC)).
  $E1D1,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $E1D2,$01 Height = #N(#PEEK(#PC)) pixels.
  $E1D3,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E1D4,$01 Placed from the ground line.
W $E1D5,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E1D7,$01 Width = #N(#PEEK(#PC)) bytes.
  $E1D8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1D9,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE1D9)
  $E1DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1DD,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE1DD)
  $E1E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1E2,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE1E2)
  $E1E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1E7,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE1E7)
  $E1EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1EC,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE1EC)
  $E1F0,$01 Terminator.
  $E1F1,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E1F2,$01 Vertical offset = #N(#PEEK(#PC)).
W $E1F3,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E1F5,$01 Width = #N(#PEEK(#PC)) bytes.
  $E1F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1F7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE1F7)
  $E1F9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1FA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE1FA)
  $E1FC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1FD,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE1FD)
  $E201,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E202,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE202)
  $E206,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E207,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE207)
  $E20A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E20B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE20B)
  $E20E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E20F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE20F)
  $E212,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E213,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE213)
  $E216,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E217,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE217)
  $E21A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E21B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE21B)
  $E21E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E21F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE21F)
  $E222,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E223,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE223)
  $E226,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E227,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE227)
  $E22A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E22B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE22B)
  $E22E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E22F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE22F)
  $E232,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E233,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE233)
  $E236,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E237,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE237)
  $E23A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E23B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE23B)
  $E23E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E23F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE23F)
  $E242,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E243,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE243)
  $E246,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E247,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE247)
  $E24A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E24B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE24B)
  $E24E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E24F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE24F)
  $E252,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E253,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE253)
  $E255,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E256,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE256)
  $E258,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E259,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE259)
  $E25B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E25C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE25C)
  $E25E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E25F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE25F)
  $E261,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E262,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE262)
  $E264,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E265,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE265)
  $E267,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E268,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE268)
  $E26A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E26B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE26B)
  $E26D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E26E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE26E)
  $E270,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E271,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE271)
  $E273,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E274,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE274)
  $E276,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E277,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE277)
  $E279,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E27A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE27A)
  $E27C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E27D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE27D)
  $E27F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E280,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE280)
  $E282,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E283,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE283)
  $E285,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E286,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE286)
  $E288,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E289,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE289)
  $E28A,$01 Terminator.
  $E28B,$08 Not used.
N $E293 #FIGHTER$21,$02(fighter_33)
@ $E293 label=Frame_33
  $E293,$01 Piece count = #N(#PEEK(#PC)).
  $E294,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $E295,$01 Height = #N(#PEEK(#PC)) pixels.
  $E296,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E297,$01 Vertical offset = #N(#PEEK(#PC)).
W $E298,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E29A,$01 Width = #N(#PEEK(#PC)) bytes.
  $E29B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E29C,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE29C)
  $E29D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E29E,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE29E)
  $E29F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2A0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2A0)
  $E2A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2A3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2A3)
  $E2A5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2A6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2A6)
  $E2A8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2A9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2A9)
  $E2AB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2AC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2AC)
  $E2AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2AF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2AF)
  $E2B1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2B2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2B2)
  $E2B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2B5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2B5)
  $E2B7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2B8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2B8)
  $E2BA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2BB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2BB)
  $E2BD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2BE,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE2BE)
  $E2C1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2C2,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE2C2)
  $E2C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2C6,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE2C6)
  $E2C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2CA,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE2CA)
  $E2CD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2CE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2CE)
  $E2D0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2D1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2D1)
  $E2D3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2D4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2D4)
  $E2D6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2D7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2D7)
  $E2D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2DA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2DA)
  $E2DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2DD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2DD)
  $E2DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2E0,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE2E0)
  $E2E3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2E4,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE2E4)
  $E2E7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2E8,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE2E8)
  $E2EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2EC,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE2EC)
  $E2EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2F0,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE2F0)
  $E2F3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2F4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2F4)
  $E2F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2F7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE2F7)
  $E2F9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2FA,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE2FA)
  $E2FB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2FC,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE2FC)
  $E2FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2FE,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE2FE)
  $E2FF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E300,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE300)
  $E301,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E302,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE302)
  $E303,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E304,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE304)
  $E305,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E306,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE306)
  $E307,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E308,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE308)
  $E309,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E30A,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE30A)
  $E30B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E30C,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE30C)
  $E30D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E30E,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE30E)
  $E30F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E310,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE310)
  $E311,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E312,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE312)
  $E313,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E314,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE314)
  $E315,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E316,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE316)
  $E319,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E31A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE31A)
  $E31E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E31F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE31F)
  $E323,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E324,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE324)
  $E329,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E32A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE32A)
  $E32D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E32E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE32E)
  $E330,$01 Terminator.
  $E331,$08 Not used.
N $E339 #FIGHTER$22,$02(fighter_34)
@ $E339 label=Frame_34
  $E339,$01 Piece count = #N(#PEEK(#PC)).
  $E33A,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $E33B,$01 Height = #N(#PEEK(#PC)) pixels.
  $E33C,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E33D,$01 Vertical offset = #N(#PEEK(#PC)).
W $E33E,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E340,$01 Width = #N(#PEEK(#PC)) bytes.
  $E341,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E342,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE342)
  $E344,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E345,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE345)
  $E347,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E348,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE348)
  $E34A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E34B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE34B)
  $E34D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E34E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE34E)
  $E350,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E351,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE351)
  $E353,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E354,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE354)
  $E356,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E357,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE357)
  $E359,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E35A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE35A)
  $E35D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E35E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE35E)
  $E361,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E362,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE362)
  $E365,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E366,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE366)
  $E369,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E36A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE36A)
  $E36E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E36F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE36F)
  $E372,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E373,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE373)
  $E376,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E377,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE377)
  $E37A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E37B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE37B)
  $E37E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E37F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE37F)
  $E382,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E383,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE383)
  $E388,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E389,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE389)
  $E38E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E38F,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE38F)
  $E395,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E396,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE396)
  $E39C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E39D,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE39D)
  $E3A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3A3,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE3A3)
  $E3A8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3A9,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE3A9)
  $E3AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3AF,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE3AF)
  $E3B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3B5,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE3B5)
  $E3B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3BA,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE3BA)
  $E3BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3BF,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE3BF)
  $E3C3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3C4,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE3C4)
  $E3C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3CA,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE3CA)
  $E3CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3D0,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE3D0)
  $E3D5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3D6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE3D6)
  $E3DA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3DB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE3DB)
  $E3DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3E0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE3E0)
  $E3E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3E3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE3E3)
  $E3E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3E6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE3E6)
  $E3E8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3E9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE3E9)
  $E3EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3EC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE3EC)
  $E3EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3EF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE3EF)
  $E3F1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3F2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE3F2)
  $E3F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3F5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE3F5)
  $E3F7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3F8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE3F8)
  $E3FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3FB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE3FB)
  $E3FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3FE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE3FE)
  $E400,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E401,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE401)
  $E403,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E404,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE404)
  $E407,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E408,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE408)
  $E40D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E40E,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE40E)
  $E415,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E416,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE416)
  $E41D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E41E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE41E)
  $E421,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E422,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE422)
  $E425,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E426,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE426)
  $E427,$01 Terminator.
  $E428,$08 Not used.
N $E430 #FIGHTER$23,$02(fighter_35)
@ $E430 label=Frame_35
  $E430,$01 Piece count = #N(#PEEK(#PC)).
  $E431,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $E432,$01 Height = #N(#PEEK(#PC)) pixels.
  $E433,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E434,$01 Vertical offset = #N(#PEEK(#PC)).
W $E435,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E437,$01 Width = #N(#PEEK(#PC)) bytes.
  $E438,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E439,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE439)
  $E43B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E43C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE43C)
  $E43E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E43F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE43F)
  $E441,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E442,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE442)
  $E444,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E445,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE445)
  $E447,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E448,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE448)
  $E44A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E44B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE44B)
  $E44D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E44E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE44E)
  $E450,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E451,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE451)
  $E453,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E454,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE454)
  $E456,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E457,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE457)
  $E459,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E45A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE45A)
  $E45C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E45D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE45D)
  $E45F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E460,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE460)
  $E462,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E463,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE463)
  $E465,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E466,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE466)
  $E468,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E469,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE469)
  $E46C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E46D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE46D)
  $E470,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E471,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE471)
  $E474,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E475,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE475)
  $E478,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E479,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE479)
  $E47C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E47D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE47D)
  $E480,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E481,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE481)
  $E484,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E485,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE485)
  $E488,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E489,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE489)
  $E48C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E48D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE48D)
  $E490,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E491,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE491)
  $E494,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E495,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE495)
  $E498,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E499,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE499)
  $E49C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E49D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE49D)
  $E4A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4A1,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE4A1)
  $E4A5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4A6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE4A6)
  $E4AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4AB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE4AB)
  $E4AF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4B0,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE4B0)
  $E4B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4B5,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE4B5)
  $E4BA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4BB,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE4BB)
  $E4C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4C1,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE4C1)
  $E4C6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4C7,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE4C7)
  $E4CC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4CD,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE4CD)
  $E4D2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4D3,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE4D3)
  $E4D7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4D8,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE4D8)
  $E4DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4DD,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE4DD)
  $E4E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4E2,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE4E2)
  $E4E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4E7,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE4E7)
  $E4EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4EC,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE4EC)
  $E4F0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4F1,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE4F1)
  $E4F5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4F6,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE4F6)
  $E4FB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4FC,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE4FC)
  $E501,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E502,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE502)
  $E507,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E508,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE508)
  $E50D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E50E,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE50E)
  $E513,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E514,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE514)
  $E519,$01 Terminator.
  $E51A,$08 Not used.
N $E522 #FIGHTER$24,$02(fighter_36)
@ $E522 label=Frame_36
  $E522,$01 Piece count = #N(#PEEK(#PC)).
  $E523,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $E524,$01 Height = #N(#PEEK(#PC)) pixels.
  $E525,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E526,$01 Vertical offset = #N(#PEEK(#PC)).
W $E527,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E529,$01 Width = #N(#PEEK(#PC)) bytes.
  $E52A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E52B,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE52B)
  $E52C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E52D,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE52D)
  $E52E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E52F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE52F)
  $E531,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E532,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE532)
  $E536,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E537,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE537)
  $E53C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E53D,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE53D)
  $E542,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E543,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE543)
  $E549,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E54A,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE54A)
  $E550,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E551,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE551)
  $E557,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E558,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE558)
  $E55E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E55F,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE55F)
  $E564,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E565,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE565)
  $E56A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E56B,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE56B)
  $E570,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E571,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE571)
  $E575,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E576,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE576)
  $E57A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E57B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE57B)
  $E57F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E580,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE580)
  $E584,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E585,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE585)
  $E589,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E58A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE58A)
  $E58E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E58F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE58F)
  $E593,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E594,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE594)
  $E598,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E599,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE599)
  $E59D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E59E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE59E)
  $E5A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5A3,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE5A3)
  $E5A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5A8,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE5A8)
  $E5AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5AD,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE5AD)
  $E5B1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5B2,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE5B2)
  $E5B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5B7,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE5B7)
  $E5BB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5BC,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE5BC)
  $E5C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5C1,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE5C1)
  $E5C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5C6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE5C6)
  $E5CA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5CB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE5CB)
  $E5CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5D0,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE5D0)
  $E5D4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5D5,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE5D5)
  $E5D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5DA,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE5DA)
  $E5DE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5DF,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE5DF)
  $E5E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5E3,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE5E3)
  $E5E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5E7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE5E7)
  $E5E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5EA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE5EA)
  $E5EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5ED,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE5ED)
  $E5F3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5F4,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE5F4)
  $E5FB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5FC,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE5FC)
  $E603,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E604,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE604)
  $E60B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E60C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE60C)
  $E60F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E610,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE610)
  $E612,$01 Terminator.
  $E613,$08 Not used.
N $E61B #FIGHTER$25,$02(fighter_37)
@ $E61B label=Frame_37
  $E61B,$01 Piece count = #N(#PEEK(#PC)).
  $E61C,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $E61D,$01 Height = #N(#PEEK(#PC)) pixels.
  $E61E,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E61F,$01 Vertical offset = #N(#PEEK(#PC)).
W $E620,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E622,$01 Width = #N(#PEEK(#PC)) bytes.
  $E623,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E624,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE624)
  $E626,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E627,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE627)
  $E629,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E62A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE62A)
  $E62C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E62D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE62D)
  $E62F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E630,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE630)
  $E632,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E633,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE633)
  $E635,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E636,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE636)
  $E638,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E639,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE639)
  $E63B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E63C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE63C)
  $E63E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E63F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE63F)
  $E641,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E642,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE642)
  $E644,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E645,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE645)
  $E648,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E649,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE649)
  $E64D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E64E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE64E)
  $E652,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E653,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE653)
  $E657,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E658,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE658)
  $E65C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E65D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE65D)
  $E661,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E662,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE662)
  $E666,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E667,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE667)
  $E66B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E66C,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE66C)
  $E671,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E672,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE672)
  $E677,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E678,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE678)
  $E67D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E67E,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE67E)
  $E683,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E684,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE684)
  $E689,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E68A,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE68A)
  $E68F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E690,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE690)
  $E693,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E694,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE694)
  $E697,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E698,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE698)
  $E69C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E69D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE69D)
  $E6A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6A1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE6A1)
  $E6A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6A5,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE6A5)
  $E6A8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6A9,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE6A9)
  $E6AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6AD,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE6AD)
  $E6B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6B1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE6B1)
  $E6B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6B5,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE6B5)
  $E6B8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6B9,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE6B9)
  $E6BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6BD,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE6BD)
  $E6C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6C1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE6C1)
  $E6C4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6C5,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE6C5)
  $E6C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6CA,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE6CA)
  $E6CE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6CF,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE6CF)
  $E6D3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6D4,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE6D4)
  $E6D8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6D9,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE6D9)
  $E6DD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6DE,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE6DE)
  $E6E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6E3,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE6E3)
  $E6E7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6E8,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE6E8)
  $E6EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6ED,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE6ED)
  $E6F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6F3,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE6F3)
  $E6F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6F9,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE6F9)
  $E6FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6FF,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE6FF)
  $E704,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E705,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE705)
  $E709,$01 Terminator.
  $E70A,$08 Not used.
N $E712 #FIGHTER$26,$02(fighter_38)
@ $E712 label=Frame_38
  $E712,$01 Piece count = #N(#PEEK(#PC)).
  $E713,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $E714,$01 Height = #N(#PEEK(#PC)) pixels.
  $E715,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E716,$01 Vertical offset = #N(#PEEK(#PC)).
W $E717,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E719,$01 Width = #N(#PEEK(#PC)) bytes.
  $E71A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E71B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE71B)
  $E71D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E71E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE71E)
  $E720,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E721,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE721)
  $E723,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E724,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE724)
  $E726,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E727,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE727)
  $E729,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E72A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE72A)
  $E72C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E72D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE72D)
  $E72F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E730,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE730)
  $E732,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E733,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE733)
  $E735,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E736,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE736)
  $E738,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E739,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE739)
  $E73B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E73C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE73C)
  $E73F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E740,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE740)
  $E743,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E744,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE744)
  $E747,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E748,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE748)
  $E74B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E74C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE74C)
  $E74F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E750,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE750)
  $E754,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E755,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE755)
  $E759,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E75A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE75A)
  $E75E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E75F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE75F)
  $E763,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E764,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE764)
  $E768,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E769,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE769)
  $E76E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E76F,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE76F)
  $E774,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E775,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE775)
  $E77A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E77B,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE77B)
  $E780,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E781,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE781)
  $E784,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E785,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE785)
  $E788,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E789,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE789)
  $E78C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E78D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE78D)
  $E790,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E791,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE791)
  $E794,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E795,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE795)
  $E798,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E799,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE799)
  $E79C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E79D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE79D)
  $E7A1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7A2,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE7A2)
  $E7A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7A7,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE7A7)
  $E7AB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7AC,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE7AC)
  $E7B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7B1,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE7B1)
  $E7B5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7B6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE7B6)
  $E7BA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7BB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE7BB)
  $E7BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7C0,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE7C0)
  $E7C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7C6,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE7C6)
  $E7CB,$01 Terminator.
  $E7CC,$08 Not used.
N $E7D4 #FIGHTER$27,$02(fighter_39)
@ $E7D4 label=Frame_39
  $E7D4,$01 Piece count = #N(#PEEK(#PC)).
  $E7D5,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $E7D6,$01 Height = #N(#PEEK(#PC)) pixels.
  $E7D7,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E7D8,$01 Vertical offset = #N(#PEEK(#PC)).
W $E7D9,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E7DB,$01 Width = #N(#PEEK(#PC)) bytes.
  $E7DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7DD,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE7DD)
  $E7DE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7DF,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE7DF)
  $E7E0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7E1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE7E1)
  $E7E4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7E5,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE7E5)
  $E7E8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7E9,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE7E9)
  $E7EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7ED,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE7ED)
  $E7EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7F0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE7F0)
  $E7F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7F3,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE7F3)
  $E7F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7F7,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE7F7)
  $E7FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7FB,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE7FB)
  $E7FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7FF,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE7FF)
  $E802,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E803,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE803)
  $E807,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E808,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE808)
  $E80C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E80D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE80D)
  $E811,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E812,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE812)
  $E816,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E817,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE817)
  $E81B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E81C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE81C)
  $E820,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E821,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE821)
  $E825,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E826,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE826)
  $E82A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E82B,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE82B)
  $E830,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E831,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE831)
  $E836,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E837,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE837)
  $E83D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E83E,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE83E)
  $E844,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E845,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE845)
  $E84B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E84C,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE84C)
  $E852,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E853,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE853)
  $E859,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E85A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE85A)
  $E85E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E85F,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE85F)
  $E864,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E865,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE865)
  $E86A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E86B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE86B)
  $E86F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E870,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE870)
  $E877,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E878,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE878)
  $E87F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E880,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE880)
  $E887,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E888,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE888)
  $E88D,$01 Terminator.
  $E88E,$08 Not used.
N $E896 #FIGHTER$28,$02(fighter_40)
@ $E896 label=Frame_40
  $E896,$01 Piece count = #N(#PEEK(#PC)).
  $E897,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $E898,$01 Height = #N(#PEEK(#PC)) pixels.
  $E899,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E89A,$01 Vertical offset = #N(#PEEK(#PC)).
W $E89B,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E89D,$01 Width = #N(#PEEK(#PC)) bytes.
  $E89E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E89F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE89F)
  $E8A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8A3,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE8A3)
  $E8A8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8A9,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE8A9)
  $E8AF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8B0,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE8B0)
  $E8B7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8B8,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE8B8)
  $E8BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8C0,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE8C0)
  $E8C7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8C8,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE8C8)
  $E8CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8D0,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE8D0)
  $E8D7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8D8,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE8D8)
  $E8DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8E0,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE8E0)
  $E8E7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8E8,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sE8E8)
  $E8EF,$01 Terminator.
  $E8F0,$08 Not used.
N $E8F8 #FIGHTER$29,$02(fighter_41)
@ $E8F8 label=Frame_41
  $E8F8,$01 Piece count = #N(#PEEK(#PC)).
  $E8F9,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $E8FA,$01 Height = #N(#PEEK(#PC)) pixels.
  $E8FB,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E8FC,$01 Vertical offset = #N(#PEEK(#PC)).
W $E8FD,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E8FF,$01 Width = #N(#PEEK(#PC)) bytes.
  $E900,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E901,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE901)
  $E903,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E904,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE904)
  $E906,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E907,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE907)
  $E909,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E90A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE90A)
  $E90C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E90D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE90D)
  $E90F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E910,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE910)
  $E912,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E913,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE913)
  $E915,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E916,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE916)
  $E918,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E919,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE919)
  $E91B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E91C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE91C)
  $E91E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E91F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE91F)
  $E922,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E923,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE923)
  $E926,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E927,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE927)
  $E92A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E92B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE92B)
  $E92F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E930,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE930)
  $E934,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E935,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE935)
  $E939,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E93A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE93A)
  $E93E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E93F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE93F)
  $E943,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E944,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE944)
  $E947,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E948,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE948)
  $E94B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E94C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE94C)
  $E94E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E94F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE94F)
  $E951,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E952,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE952)
  $E954,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E955,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE955)
  $E957,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E958,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE958)
  $E95A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E95B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE95B)
  $E95D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E95E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE95E)
  $E961,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E962,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE962)
  $E965,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E966,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE966)
  $E969,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E96A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE96A)
  $E96D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E96E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE96E)
  $E971,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E972,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE972)
  $E975,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E976,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE976)
  $E979,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E97A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE97A)
  $E97C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E97D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE97D)
  $E97F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E980,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE980)
  $E982,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E983,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE983)
  $E985,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E986,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE986)
  $E987,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E988,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE988)
  $E98A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E98B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE98B)
  $E98D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E98E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE98E)
  $E990,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E991,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE991)
  $E993,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E994,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE994)
  $E996,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E997,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE997)
  $E999,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E99A,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE99A)
  $E99B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E99C,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE99C)
  $E99D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E99E,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE99E)
  $E99F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9A0,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE9A0)
  $E9A1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9A2,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE9A2)
  $E9A3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9A4,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE9A4)
  $E9A5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9A6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE9A6)
  $E9AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9AB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE9AB)
  $E9AF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9B0,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE9B0)
  $E9B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9B5,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE9B5)
  $E9B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9BA,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE9BA)
  $E9BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9BF,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE9BF)
  $E9C2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9C3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE9C3)
  $E9C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9C6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sE9C6)
  $E9C8,$01 Terminator.
  $E9C9,$08 Not used.
N $E9D1 #FIGHTER$2A,$02(fighter_42)
@ $E9D1 label=Frame_42
  $E9D1,$01 Piece count = #N(#PEEK(#PC)).
  $E9D2,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $E9D3,$01 Height = #N(#PEEK(#PC)) pixels.
  $E9D4,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E9D5,$01 Vertical offset = #N(#PEEK(#PC)).
W $E9D6,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E9D8,$01 Width = #N(#PEEK(#PC)) bytes.
  $E9D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9DA,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sE9DA)
  $E9DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9DC,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sE9DC)
  $E9DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9E0,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE9E0)
  $E9E4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9E5,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sE9E5)
  $E9E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9EA,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sE9EA)
  $E9EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9F0,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE9F0)
  $E9F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9F7,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE9F7)
  $E9FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9FE,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sE9FE)
  $EA04,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA05,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sEA05)
  $EA0B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA0C,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sEA0C)
  $EA12,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA13,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEA13)
  $EA18,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA19,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEA19)
  $EA1E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA1F,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEA1F)
  $EA24,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA25,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEA25)
  $EA2A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA2B,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEA2B)
  $EA30,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA31,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEA31)
  $EA36,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA37,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEA37)
  $EA3C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA3D,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEA3D)
  $EA42,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA43,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEA43)
  $EA47,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA48,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEA48)
  $EA4B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA4C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEA4C)
  $EA4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA50,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEA50)
  $EA53,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA54,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEA54)
  $EA57,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA58,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEA58)
  $EA5B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA5C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEA5C)
  $EA5E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA5F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEA5F)
  $EA61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA62,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEA62)
  $EA64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA65,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEA65)
  $EA67,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA68,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEA68)
  $EA6B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA6C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEA6C)
  $EA6F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA70,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEA70)
  $EA73,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA74,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEA74)
  $EA77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA78,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEA78)
  $EA7B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA7C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEA7C)
  $EA7E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA7F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEA7F)
  $EA82,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA83,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEA83)
  $EA87,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA88,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEA88)
  $EA8C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA8D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEA8D)
  $EA91,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA92,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEA92)
  $EA96,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA97,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEA97)
  $EA9B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA9C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEA9C)
  $EA9F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAA0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEAA0)
  $EAA2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAA3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEAA3)
  $EAA5,$01 Terminator.
  $EAA6,$08 Not used.
N $EAAE #FIGHTER$2B,$02(fighter_43)
@ $EAAE label=Frame_43
  $EAAE,$01 Piece count = #N(#PEEK(#PC)).
  $EAAF,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $EAB0,$01 Height = #N(#PEEK(#PC)) pixels.
  $EAB1,$01 Horizontal offset = #N(#PEEK(#PC)).
  $EAB2,$01 Vertical offset = #N(#PEEK(#PC)).
W $EAB3,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $EAB5,$01 Width = #N(#PEEK(#PC)) bytes.
  $EAB6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAB7,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sEAB7)
  $EAB8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAB9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEAB9)
  $EABB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EABC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEABC)
  $EABE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EABF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEABF)
  $EAC1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAC2,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEAC2)
  $EAC7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAC8,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEAC8)
  $EACC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EACD,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEACD)
  $EAD2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAD3,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sEAD3)
  $EAD9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EADA,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sEADA)
  $EAE0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAE1,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sEAE1)
  $EAE7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAE8,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sEAE8)
  $EAEF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAF0,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sEAF0)
  $EAF7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAF8,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sEAF8)
  $EAFF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB00,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sEB00)
  $EB07,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB08,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sEB08)
  $EB0E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB0F,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sEB0F)
  $EB15,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB16,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sEB16)
  $EB1D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB1E,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sEB1E)
  $EB25,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB26,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEB26)
  $EB2B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB2C,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEB2C)
  $EB31,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB32,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEB32)
  $EB36,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB37,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEB37)
  $EB3B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB3C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEB3C)
  $EB3F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB40,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEB40)
  $EB43,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB44,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEB44)
  $EB46,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB47,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sEB47)
  $EB4D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB4E,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sEB4E)
  $EB55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB56,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sEB56)
  $EB5C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB5D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEB5D)
  $EB61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB62,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sEB62)
  $EB63,$01 Terminator.
  $EB64,$08 Not used.
N $EB6C #FIGHTER$2C,$02(fighter_44)
@ $EB6C label=Frame_44
  $EB6C,$01 Piece count = #N(#PEEK(#PC)).
  $EB6D,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $EB6E,$01 Height = #N(#PEEK(#PC)) pixels.
  $EB6F,$01 Horizontal offset = #N(#PEEK(#PC)).
  $EB70,$01 Vertical offset = #N(#PEEK(#PC)).
W $EB71,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $EB73,$01 Width = #N(#PEEK(#PC)) bytes.
  $EB74,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB75,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEB75)
  $EB77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB78,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEB78)
  $EB7A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB7B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEB7B)
  $EB7D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB7E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEB7E)
  $EB82,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB83,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sEB83)
  $EB8A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB8B,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sEB8B)
  $EB92,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB93,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sEB93)
  $EB9A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB9B,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sEB9B)
  $EBA2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBA3,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sEBA3)
  $EBAA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBAB,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sEBAB)
  $EBB1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBB2,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sEBB2)
  $EBB8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBB9,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sEBB9)
  $EBBF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBC0,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sEBC0)
  $EBC6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBC7,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sEBC7)
  $EBCD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBCE,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sEBCE)
  $EBD4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBD5,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEBD5)
  $EBDA,$01 Terminator.
  $EBDB,$08 Not used.
N $EBE3 #FIGHTER$2D,$02(fighter_45)
@ $EBE3 label=Frame_45
  $EBE3,$01 Piece count = #N(#PEEK(#PC)).
  $EBE4,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $EBE5,$01 Height = #N(#PEEK(#PC)) pixels.
  $EBE6,$01 Horizontal offset = #N(#PEEK(#PC)).
  $EBE7,$01 Vertical offset = #N(#PEEK(#PC)).
W $EBE8,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $EBEA,$01 Width = #N(#PEEK(#PC)) bytes.
  $EBEB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBEC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEBEC)
  $EBEE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBEF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEBEF)
  $EBF1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBF2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEBF2)
  $EBF4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBF5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEBF5)
  $EBF7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBF8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEBF8)
  $EBFA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBFB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEBFB)
  $EBFD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBFE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEBFE)
  $EC00,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC01,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEC01)
  $EC03,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC04,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEC04)
  $EC06,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC07,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEC07)
  $EC09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC0A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC0A)
  $EC0D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC0E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC0E)
  $EC11,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC12,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC12)
  $EC15,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC16,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC16)
  $EC19,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC1A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC1A)
  $EC1D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC1E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC1E)
  $EC21,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC22,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC22)
  $EC25,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC26,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC26)
  $EC29,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC2A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC2A)
  $EC2D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC2E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC2E)
  $EC31,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC32,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC32)
  $EC35,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC36,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC36)
  $EC39,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC3A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEC3A)
  $EC3E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC3F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEC3F)
  $EC43,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC44,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEC44)
  $EC48,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC49,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEC49)
  $EC4E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC4F,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEC4F)
  $EC54,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC55,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEC55)
  $EC5A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC5B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC5B)
  $EC5E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC5F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC5F)
  $EC62,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC63,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC63)
  $EC66,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC67,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEC67)
  $EC69,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC6A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC6A)
  $EC6D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC6E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC6E)
  $EC71,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC72,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC72)
  $EC75,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC76,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC76)
  $EC79,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC7A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC7A)
  $EC7D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC7E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEC7E)
  $EC81,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC82,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEC82)
  $EC86,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC87,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEC87)
  $EC8B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC8C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEC8C)
  $EC90,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC91,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEC91)
  $EC95,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC96,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEC96)
  $EC9A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC9B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEC9B)
  $EC9F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECA0,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sECA0)
  $ECA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECA6,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sECA6)
  $ECAB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECAC,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sECAC)
  $ECB0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECB1,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sECB1)
  $ECB5,$01 Terminator.
  $ECB6,$08 Not used.
N $ECBE #FIGHTER$2E,$02(fighter_46)
@ $ECBE label=Frame_46
  $ECBE,$01 Piece count = #N(#PEEK(#PC)).
  $ECBF,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $ECC0,$01 Height = #N(#PEEK(#PC)) pixels.
  $ECC1,$01 Horizontal offset = #N(#PEEK(#PC)).
  $ECC2,$01 Vertical offset = #N(#PEEK(#PC)).
W $ECC3,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $ECC5,$01 Width = #N(#PEEK(#PC)) bytes.
  $ECC6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECC7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sECC7)
  $ECC9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECCA,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sECCA)
  $ECCD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECCE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sECCE)
  $ECD0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECD1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sECD1)
  $ECD3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECD4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sECD4)
  $ECD6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECD7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sECD7)
  $ECD9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECDA,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sECDA)
  $ECDD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECDE,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sECDE)
  $ECE1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECE2,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sECE2)
  $ECE5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECE6,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sECE6)
  $ECE9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECEA,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sECEA)
  $ECED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECEE,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sECEE)
  $ECF1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECF2,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sECF2)
  $ECF5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECF6,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sECF6)
  $ECF9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECFA,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sECFA)
  $ECFD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECFE,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sECFE)
  $ED01,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED02,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED02)
  $ED05,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED06,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED06)
  $ED09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED0A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED0A)
  $ED0D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED0E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED0E)
  $ED11,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED12,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED12)
  $ED15,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED16,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED16)
  $ED19,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED1A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sED1A)
  $ED1C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED1D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED1D)
  $ED20,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED21,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED21)
  $ED24,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED25,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED25)
  $ED28,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED29,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED29)
  $ED2C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED2D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED2D)
  $ED30,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED31,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED31)
  $ED34,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED35,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED35)
  $ED38,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED39,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED39)
  $ED3C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED3D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED3D)
  $ED40,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED41,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED41)
  $ED44,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED45,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED45)
  $ED48,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED49,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED49)
  $ED4C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED4D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED4D)
  $ED50,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED51,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED51)
  $ED54,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED55,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED55)
  $ED58,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED59,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED59)
  $ED5C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED5D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED5D)
  $ED60,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED61,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED61)
  $ED64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED65,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED65)
  $ED68,$01 Terminator.
  $ED69,$08 Not used.
N $ED71 #FIGHTER$2F,$02(fighter_47)
@ $ED71 label=Frame_47
  $ED71,$01 Piece count = #N(#PEEK(#PC)).
  $ED72,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $ED73,$01 Height = #N(#PEEK(#PC)) pixels.
  $ED74,$01 Horizontal offset = #N(#PEEK(#PC)).
  $ED75,$01 Vertical offset = #N(#PEEK(#PC)).
W $ED76,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $ED78,$01 Width = #N(#PEEK(#PC)) bytes.
  $ED79,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED7A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sED7A)
  $ED7C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED7D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sED7D)
  $ED7F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED80,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sED80)
  $ED82,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED83,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sED83)
  $ED85,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED86,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sED86)
  $ED88,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED89,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sED89)
  $ED8B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED8C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sED8C)
  $ED8E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED8F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sED8F)
  $ED91,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED92,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sED92)
  $ED94,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED95,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED95)
  $ED98,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED99,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED99)
  $ED9C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED9D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sED9D)
  $EDA0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDA1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDA1)
  $EDA4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDA5,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDA5)
  $EDA8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDA9,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDA9)
  $EDAC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDAD,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDAD)
  $EDB0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDB1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDB1)
  $EDB4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDB5,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDB5)
  $EDB8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDB9,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDB9)
  $EDBC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDBD,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDBD)
  $EDC0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDC1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDC1)
  $EDC4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDC5,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDC5)
  $EDC8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDC9,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDC9)
  $EDCC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDCD,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDCD)
  $EDD0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDD1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDD1)
  $EDD4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDD5,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDD5)
  $EDD8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDD9,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDD9)
  $EDDC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDDD,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDDD)
  $EDE0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDE1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDE1)
  $EDE4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDE5,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDE5)
  $EDE8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDE9,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDE9)
  $EDEC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDED,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDED)
  $EDF0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDF1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDF1)
  $EDF4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDF5,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDF5)
  $EDF8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDF9,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDF9)
  $EDFC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDFD,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEDFD)
  $EE00,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE01,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEE01)
  $EE05,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE06,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEE06)
  $EE0A,$01 Terminator.
  $EE0B,$08 Not used.
N $EE13 #FIGHTER$30,$02(fighter_48)
@ $EE13 label=Frame_48
  $EE13,$01 Piece count = #N(#PEEK(#PC)).
  $EE14,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $EE15,$01 Height = #N(#PEEK(#PC)) pixels.
  $EE16,$01 Horizontal offset = #N(#PEEK(#PC)).
  $EE17,$01 Vertical offset = #N(#PEEK(#PC)).
W $EE18,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $EE1A,$01 Width = #N(#PEEK(#PC)) bytes.
  $EE1B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE1C,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sEE1C)
  $EE1D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE1E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE1E)
  $EE20,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE21,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE21)
  $EE23,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE24,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE24)
  $EE26,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE27,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE27)
  $EE29,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE2A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE2A)
  $EE2C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE2D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE2D)
  $EE2F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE30,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE30)
  $EE32,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE33,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE33)
  $EE35,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE36,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE36)
  $EE38,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE39,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE39)
  $EE3B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE3C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE3C)
  $EE3E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE3F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE3F)
  $EE41,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE42,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE42)
  $EE44,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE45,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEE45)
  $EE48,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE49,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEE49)
  $EE4C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE4D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEE4D)
  $EE50,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE51,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEE51)
  $EE55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE56,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEE56)
  $EE5A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE5B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEE5B)
  $EE5F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE60,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEE60)
  $EE64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE65,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEE65)
  $EE68,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE69,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEE69)
  $EE6C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE6D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE6D)
  $EE6F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE70,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE70)
  $EE72,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE73,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE73)
  $EE75,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE76,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE76)
  $EE78,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE79,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE79)
  $EE7B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE7C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE7C)
  $EE7E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE7F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE7F)
  $EE81,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE82,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE82)
  $EE84,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE85,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE85)
  $EE87,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE88,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE88)
  $EE8A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE8B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE8B)
  $EE8D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE8E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE8E)
  $EE90,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE91,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE91)
  $EE93,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE94,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE94)
  $EE96,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE97,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE97)
  $EE99,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE9A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE9A)
  $EE9C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE9D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEE9D)
  $EE9F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEA0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEEA0)
  $EEA2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEA3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEEA3)
  $EEA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEA6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEEA6)
  $EEA8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEA9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEEA9)
  $EEAB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEAC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEEAC)
  $EEAE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEAF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEEAF)
  $EEB1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEB2,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEEB2)
  $EEB5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEB6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEEB6)
  $EEBA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEBB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEEBB)
  $EEBF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEC0,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEEC0)
  $EEC4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEC5,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEEC5)
  $EEC9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EECA,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEECA)
  $EECD,$01 Terminator.
  $EECE,$01 Horizontal offset = #N(#PEEK(#PC)).
  $EECF,$01 Vertical offset = #N(#PEEK(#PC)).
W $EED0,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $EED2,$01 Width = #N(#PEEK(#PC)) bytes.
  $EED3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EED4,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sEED4)
  $EED5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EED6,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sEED6)
  $EED7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EED8,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sEED8)
  $EED9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEDA,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sEEDA)
  $EEDB,$01 Terminator.
  $EEDC,$08 Not used.
N $EEE4 #FIGHTER$31,$02(fighter_49)
@ $EEE4 label=Frame_49
  $EEE4,$01 Piece count = #N(#PEEK(#PC)).
  $EEE5,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $EEE6,$01 Height = #N(#PEEK(#PC)) pixels.
  $EEE7,$01 Horizontal offset = #N(#PEEK(#PC)).
  $EEE8,$01 Vertical offset = #N(#PEEK(#PC)).
W $EEE9,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $EEEB,$01 Width = #N(#PEEK(#PC)) bytes.
  $EEEC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEED,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEEED)
  $EEEF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEF0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEEF0)
  $EEF2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEF3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEEF3)
  $EEF5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEF6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEEF6)
  $EEF8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEF9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEEF9)
  $EEFB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEFC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEEFC)
  $EEFE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEFF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEEFF)
  $EF01,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF02,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF02)
  $EF04,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF05,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF05)
  $EF07,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF08,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF08)
  $EF0A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF0B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF0B)
  $EF0D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF0E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF0E)
  $EF10,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF11,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF11)
  $EF13,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF14,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF14)
  $EF16,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF17,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEF17)
  $EF1A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF1B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEF1B)
  $EF1E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF1F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEF1F)
  $EF23,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF24,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEF24)
  $EF28,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF29,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEF29)
  $EF2D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF2E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEF2E)
  $EF31,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF32,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEF32)
  $EF35,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF36,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEF36)
  $EF39,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF3A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEF3A)
  $EF3D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF3E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF3E)
  $EF40,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF41,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF41)
  $EF43,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF44,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF44)
  $EF46,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF47,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF47)
  $EF49,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF4A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF4A)
  $EF4C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF4D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF4D)
  $EF4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF50,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF50)
  $EF52,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF53,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF53)
  $EF55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF56,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF56)
  $EF58,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF59,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF59)
  $EF5B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF5C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF5C)
  $EF5E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF5F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF5F)
  $EF61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF62,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF62)
  $EF64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF65,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF65)
  $EF67,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF68,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF68)
  $EF6A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF6B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF6B)
  $EF6D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF6E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF6E)
  $EF70,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF71,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF71)
  $EF73,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF74,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF74)
  $EF76,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF77,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF77)
  $EF79,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF7A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF7A)
  $EF7C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF7D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF7D)
  $EF7F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF80,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEF80)
  $EF82,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF83,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEF83)
  $EF87,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF88,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEF88)
  $EF8C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF8D,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEF8D)
  $EF92,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF93,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sEF93)
  $EF98,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF99,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEF99)
  $EF9D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF9E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEF9E)
  $EFA1,$01 Terminator.
  $EFA2,$01 Horizontal offset = #N(#PEEK(#PC)).
  $EFA3,$01 Vertical offset = #N(#PEEK(#PC)).
W $EFA4,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $EFA6,$01 Width = #N(#PEEK(#PC)) bytes.
  $EFA7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFA8,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sEFA8)
  $EFA9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFAA,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sEFAA)
  $EFAB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFAC,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sEFAC)
  $EFAD,$01 Terminator.
  $EFAE,$08 Not used.
N $EFB6 #FIGHTER$32,$02(fighter_50)
@ $EFB6 label=Frame_50
  $EFB6,$01 Piece count = #N(#PEEK(#PC)).
  $EFB7,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $EFB8,$01 Height = #N(#PEEK(#PC)) pixels.
  $EFB9,$01 Horizontal offset = #N(#PEEK(#PC)).
  $EFBA,$01 Vertical offset = #N(#PEEK(#PC)).
W $EFBB,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $EFBD,$01 Width = #N(#PEEK(#PC)) bytes.
  $EFBE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFBF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEFBF)
  $EFC1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFC2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEFC2)
  $EFC4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFC5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEFC5)
  $EFC7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFC8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEFC8)
  $EFCA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFCB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEFCB)
  $EFCD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFCE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEFCE)
  $EFD0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFD1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEFD1)
  $EFD4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFD5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEFD5)
  $EFD7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFD8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEFD8)
  $EFDA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFDB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEFDB)
  $EFDD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFDE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEFDE)
  $EFE0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFE1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEFE1)
  $EFE3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFE4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEFE4)
  $EFE6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFE7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sEFE7)
  $EFE9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFEA,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEFEA)
  $EFED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFEE,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEFEE)
  $EFF1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFF2,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sEFF2)
  $EFF5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFF6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEFF6)
  $EFFA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFFB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sEFFB)
  $EFFF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F000,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF000)
  $F004,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F005,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF005)
  $F009,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F00A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF00A)
  $F00D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F00E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF00E)
  $F011,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F012,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF012)
  $F014,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F015,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF015)
  $F017,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F018,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF018)
  $F01A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F01B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF01B)
  $F01D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F01E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF01E)
  $F020,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F021,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF021)
  $F023,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F024,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF024)
  $F027,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F028,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF028)
  $F02B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F02C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF02C)
  $F02F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F030,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF030)
  $F033,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F034,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF034)
  $F037,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F038,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF038)
  $F03B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F03C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF03C)
  $F03F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F040,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF040)
  $F043,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F044,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF044)
  $F047,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F048,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF048)
  $F04B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F04C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF04C)
  $F04F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F050,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF050)
  $F053,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F054,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF054)
  $F057,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F058,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF058)
  $F05B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F05C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF05C)
  $F05F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F060,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF060)
  $F063,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F064,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF064)
  $F067,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F068,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF068)
  $F06C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F06D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF06D)
  $F071,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F072,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF072)
  $F076,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F077,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF077)
  $F07B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F07C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF07C)
  $F07F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F080,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF080)
  $F083,$01 Terminator.
  $F084,$01 Horizontal offset = #N(#PEEK(#PC)).
  $F085,$01 Vertical offset = #N(#PEEK(#PC)).
W $F086,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $F088,$01 Width = #N(#PEEK(#PC)) bytes.
  $F089,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F08A,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sF08A)
  $F08B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F08C,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sF08C)
  $F08D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F08E,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sF08E)
  $F08F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F090,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sF090)
  $F091,$01 Terminator.
  $F092,$08 Not used.
N $F09A #FIGHTER$33,$02(fighter_51)
@ $F09A label=Frame_51
  $F09A,$01 Piece count = #N(#PEEK(#PC)).
  $F09B,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $F09C,$01 Height = #N(#PEEK(#PC)) pixels.
  $F09D,$01 Horizontal offset = #N(#PEEK(#PC)).
  $F09E,$01 Vertical offset = #N(#PEEK(#PC)).
W $F09F,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $F0A1,$01 Width = #N(#PEEK(#PC)) bytes.
  $F0A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0A3,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sF0A3)
  $F0A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0A5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0A5)
  $F0A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0A8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0A8)
  $F0AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0AB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0AB)
  $F0AD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0AE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0AE)
  $F0B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0B1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0B1)
  $F0B3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0B4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0B4)
  $F0B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0B7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0B7)
  $F0B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0BA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0BA)
  $F0BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0BD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0BD)
  $F0BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0C0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0C0)
  $F0C2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0C3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0C3)
  $F0C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0C6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0C6)
  $F0C8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0C9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0C9)
  $F0CB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0CC,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF0CC)
  $F0CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0D0,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF0D0)
  $F0D3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0D4,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF0D4)
  $F0D8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0D9,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF0D9)
  $F0DD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0DE,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF0DE)
  $F0E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0E3,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF0E3)
  $F0E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0E7,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF0E7)
  $F0EA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0EB,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF0EB)
  $F0EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0EF,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF0EF)
  $F0F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0F3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0F3)
  $F0F5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0F6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0F6)
  $F0F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0F9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0F9)
  $F0FB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0FC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0FC)
  $F0FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0FF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF0FF)
  $F101,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F102,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF102)
  $F104,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F105,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF105)
  $F107,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F108,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF108)
  $F10A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F10B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF10B)
  $F10D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F10E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF10E)
  $F110,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F111,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF111)
  $F113,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F114,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF114)
  $F116,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F117,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF117)
  $F119,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F11A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF11A)
  $F11C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F11D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF11D)
  $F11F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F120,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF120)
  $F122,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F123,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF123)
  $F125,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F126,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF126)
  $F128,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F129,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF129)
  $F12B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F12C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF12C)
  $F12E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F12F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF12F)
  $F131,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F132,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF132)
  $F134,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F135,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF135)
  $F137,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F138,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF138)
  $F13A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F13B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF13B)
  $F13F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F140,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF140)
  $F144,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F145,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF145)
  $F149,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F14A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF14A)
  $F14D,$01 Terminator.
  $F14E,$01 Horizontal offset = #N(#PEEK(#PC)).
  $F14F,$01 Vertical offset = #N(#PEEK(#PC)).
W $F150,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $F152,$01 Width = #N(#PEEK(#PC)) bytes.
  $F153,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F154,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sF154)
  $F155,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F156,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sF156)
  $F157,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F158,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sF158)
  $F159,$01 Terminator.
  $F15A,$08 Not used.
N $F162 #FIGHTER$34,$02(fighter_52)
@ $F162 label=Frame_52
  $F162,$01 Piece count = #N(#PEEK(#PC)).
  $F163,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $F164,$01 Height = #N(#PEEK(#PC)) pixels.
  $F165,$01 Horizontal offset = #N(#PEEK(#PC)).
  $F166,$01 Vertical offset = #N(#PEEK(#PC)).
W $F167,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $F169,$01 Width = #N(#PEEK(#PC)) bytes.
  $F16A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F16B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF16B)
  $F16D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F16E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF16E)
  $F170,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F171,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF171)
  $F173,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F174,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF174)
  $F176,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F177,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF177)
  $F179,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F17A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF17A)
  $F17C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F17D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF17D)
  $F17F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F180,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF180)
  $F182,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F183,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF183)
  $F186,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F187,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF187)
  $F18A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F18B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF18B)
  $F18E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F18F,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF18F)
  $F192,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F193,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF193)
  $F197,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F198,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF198)
  $F19C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F19D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF19D)
  $F1A1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1A2,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF1A2)
  $F1A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1A8,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF1A8)
  $F1AD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1AE,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF1AE)
  $F1B3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1B4,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF1B4)
  $F1B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1BA,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF1BA)
  $F1BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1C0,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF1C0)
  $F1C4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1C5,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF1C5)
  $F1C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1CA,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF1CA)
  $F1CE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1CF,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF1CF)
  $F1D4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1D5,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF1D5)
  $F1DA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1DB,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF1DB)
  $F1E0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1E1,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF1E1)
  $F1E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1E7,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF1E7)
  $F1EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1ED,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF1ED)
  $F1F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1F3,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF1F3)
  $F1F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1F9,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF1F9)
  $F1FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1FF,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF1FF)
  $F204,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F205,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF205)
  $F20A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F20B,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF20B)
  $F210,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F211,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF211)
  $F216,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F217,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF217)
  $F21C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F21D,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF21D)
  $F222,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F223,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF223)
  $F228,$01 Terminator.
  $F229,$08 Not used.
N $F231 #FIGHTER$35,$02(fighter_53)
@ $F231 label=Frame_53
  $F231,$01 Piece count = #N(#PEEK(#PC)).
  $F232,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $F233,$01 Height = #N(#PEEK(#PC)) pixels.
  $F234,$01 Horizontal offset = #N(#PEEK(#PC)).
  $F235,$01 Vertical offset = #N(#PEEK(#PC)).
W $F236,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $F238,$01 Width = #N(#PEEK(#PC)) bytes.
  $F239,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F23A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF23A)
  $F23C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F23D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF23D)
  $F23F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F240,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF240)
  $F242,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F243,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF243)
  $F245,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F246,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF246)
  $F248,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F249,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF249)
  $F24B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F24C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF24C)
  $F24E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F24F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF24F)
  $F251,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F252,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF252)
  $F254,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F255,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF255)
  $F257,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F258,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF258)
  $F25A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F25B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF25B)
  $F25D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F25E,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF25E)
  $F261,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F262,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF262)
  $F265,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F266,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF266)
  $F269,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F26A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF26A)
  $F26D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F26E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF26E)
  $F272,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F273,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF273)
  $F277,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F278,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF278)
  $F27C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F27D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF27D)
  $F281,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F282,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF282)
  $F286,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F287,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF287)
  $F28B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F28C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF28C)
  $F290,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F291,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF291)
  $F295,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F296,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF296)
  $F29A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F29B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF29B)
  $F29F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2A0,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF2A0)
  $F2A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2A5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2A5)
  $F2A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2A8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2A8)
  $F2AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2AB,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF2AB)
  $F2AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2AF,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF2AF)
  $F2B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2B3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2B3)
  $F2B5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2B6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2B6)
  $F2B8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2B9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2B9)
  $F2BB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2BC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2BC)
  $F2BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2BF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2BF)
  $F2C1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2C2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2C2)
  $F2C4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2C5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2C5)
  $F2C7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2C8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2C8)
  $F2CA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2CB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2CB)
  $F2CD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2CE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2CE)
  $F2D0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2D1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2D1)
  $F2D3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2D4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2D4)
  $F2D6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2D7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2D7)
  $F2D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2DA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2DA)
  $F2DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2DD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2DD)
  $F2DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2E0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2E0)
  $F2E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2E3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2E3)
  $F2E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2E6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF2E6)
  $F2EA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2EB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF2EB)
  $F2EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2F0,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF2F0)
  $F2F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2F5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2F5)
  $F2F7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2F8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF2F8)
  $F2FA,$01 Terminator.
  $F2FB,$08 Not used.
N $F303 #FIGHTER$36,$02(fighter_54)
@ $F303 label=Frame_54
  $F303,$01 Piece count = #N(#PEEK(#PC)).
  $F304,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $F305,$01 Height = #N(#PEEK(#PC)) pixels.
  $F306,$01 Horizontal offset = #N(#PEEK(#PC)).
  $F307,$01 Vertical offset = #N(#PEEK(#PC)).
W $F308,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $F30A,$01 Width = #N(#PEEK(#PC)) bytes.
  $F30B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F30C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF30C)
  $F30E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F30F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF30F)
  $F311,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F312,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF312)
  $F314,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F315,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF315)
  $F317,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F318,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF318)
  $F31A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F31B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF31B)
  $F31D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F31E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF31E)
  $F320,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F321,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF321)
  $F323,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F324,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF324)
  $F326,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F327,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF327)
  $F329,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F32A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF32A)
  $F32C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F32D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF32D)
  $F32F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F330,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF330)
  $F333,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F334,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF334)
  $F337,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F338,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF338)
  $F33B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F33C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF33C)
  $F340,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F341,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF341)
  $F345,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F346,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF346)
  $F34A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F34B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF34B)
  $F34F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F350,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF350)
  $F354,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F355,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF355)
  $F359,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F35A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF35A)
  $F35E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F35F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF35F)
  $F363,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F364,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF364)
  $F368,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F369,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF369)
  $F36D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F36E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF36E)
  $F372,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F373,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF373)
  $F377,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F378,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF378)
  $F37B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F37C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF37C)
  $F37E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F37F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF37F)
  $F381,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F382,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF382)
  $F384,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F385,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF385)
  $F387,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F388,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF388)
  $F38B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F38C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF38C)
  $F38E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F38F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF38F)
  $F391,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F392,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF392)
  $F394,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F395,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF395)
  $F397,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F398,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF398)
  $F39A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F39B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF39B)
  $F39D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F39E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF39E)
  $F3A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3A1,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3A1)
  $F3A3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3A4,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3A4)
  $F3A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3A7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3A7)
  $F3A9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3AA,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3AA)
  $F3AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3AD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3AD)
  $F3AF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3B0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3B0)
  $F3B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3B3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3B3)
  $F3B5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3B6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3B6)
  $F3B8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3B9,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF3B9)
  $F3BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3BD,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF3BD)
  $F3C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3C1,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF3C1)
  $F3C4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3C5,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF3C5)
  $F3C8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3C9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3C9)
  $F3CB,$01 Terminator.
  $F3CC,$08 Not used.
N $F3D4 #FIGHTER$37,$02(fighter_55)
@ $F3D4 label=Frame_55
  $F3D4,$01 Piece count = #N(#PEEK(#PC)).
  $F3D5,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $F3D6,$01 Height = #N(#PEEK(#PC)) pixels.
  $F3D7,$01 Horizontal offset = #N(#PEEK(#PC)).
  $F3D8,$01 Vertical offset = #N(#PEEK(#PC)).
W $F3D9,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $F3DB,$01 Width = #N(#PEEK(#PC)) bytes.
  $F3DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3DD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3DD)
  $F3DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3E0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3E0)
  $F3E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3E3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3E3)
  $F3E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3E6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3E6)
  $F3E8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3E9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3E9)
  $F3EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3EC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3EC)
  $F3EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3EF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3EF)
  $F3F1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3F2,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3F2)
  $F3F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3F5,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3F5)
  $F3F7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3F8,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3F8)
  $F3FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3FB,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3FB)
  $F3FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3FE,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF3FE)
  $F400,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F401,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF401)
  $F403,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F404,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF404)
  $F407,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F408,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF408)
  $F40B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F40C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF40C)
  $F410,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F411,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF411)
  $F415,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F416,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF416)
  $F41A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F41B,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF41B)
  $F41F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F420,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF420)
  $F424,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F425,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF425)
  $F429,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F42A,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF42A)
  $F42E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F42F,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF42F)
  $F433,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F434,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF434)
  $F438,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F439,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF439)
  $F43D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F43E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF43E)
  $F442,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F443,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF443)
  $F447,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F448,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF448)
  $F44C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F44D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF44D)
  $F451,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F452,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF452)
  $F456,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F457,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF457)
  $F45B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F45C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF45C)
  $F460,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F461,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF461)
  $F465,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F466,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF466)
  $F469,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F46A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF46A)
  $F46C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F46D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF46D)
  $F46F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F470,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF470)
  $F472,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F473,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF473)
  $F475,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F476,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF476)
  $F478,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F479,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF479)
  $F47B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F47C,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF47C)
  $F47E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F47F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF47F)
  $F481,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F482,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF482)
  $F484,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F485,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF485)
  $F487,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F488,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF488)
  $F48A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F48B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF48B)
  $F48D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F48E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF48E)
  $F490,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F491,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF491)
  $F493,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F494,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF494)
  $F497,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F498,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF498)
  $F49C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F49D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF49D)
  $F4A1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4A2,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF4A2)
  $F4A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4A7,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF4A7)
  $F4A9,$01 Terminator.
  $F4AA,$08 Not used.
N $F4B2 #FIGHTER$38,$02(fighter_56)
@ $F4B2 label=Frame_56
  $F4B2,$01 Piece count = #N(#PEEK(#PC)).
  $F4B3,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $F4B4,$01 Height = #N(#PEEK(#PC)) pixels.
  $F4B5,$01 Horizontal offset = #N(#PEEK(#PC)).
  $F4B6,$01 Vertical offset = #N(#PEEK(#PC)).
W $F4B7,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $F4B9,$01 Width = #N(#PEEK(#PC)) bytes.
  $F4BA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4BB,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sF4BB)
  $F4BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4BD,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF4BD)
  $F4BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4C0,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF4C0)
  $F4C2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4C3,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF4C3)
  $F4C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4C6,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF4C6)
  $F4C8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4C9,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF4C9)
  $F4CB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4CC,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF4CC)
  $F4CE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4CF,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF4CF)
  $F4D1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4D2,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF4D2)
  $F4D5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4D6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF4D6)
  $F4DA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4DB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF4DB)
  $F4DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4E0,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF4E0)
  $F4E4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4E5,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF4E5)
  $F4E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4EA,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF4EA)
  $F4EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4EF,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF4EF)
  $F4F3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4F4,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF4F4)
  $F4F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4F9,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF4F9)
  $F4FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4FE,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF4FE)
  $F502,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F503,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF503)
  $F507,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F508,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF508)
  $F50C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F50D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF50D)
  $F511,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F512,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF512)
  $F516,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F517,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF517)
  $F51B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F51C,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF51C)
  $F520,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F521,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF521)
  $F525,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F526,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF526)
  $F52A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F52B,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF52B)
  $F52E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F52F,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF52F)
  $F531,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F532,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF532)
  $F534,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F535,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF535)
  $F537,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F538,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF538)
  $F53A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F53B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF53B)
  $F53D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F53E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF53E)
  $F540,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F541,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF541)
  $F543,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F544,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF544)
  $F546,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F547,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF547)
  $F549,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F54A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF54A)
  $F54C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F54D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF54D)
  $F54F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F550,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF550)
  $F552,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F553,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF553)
  $F555,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F556,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF556)
  $F558,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F559,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF559)
  $F55C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F55D,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF55D)
  $F561,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F562,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF562)
  $F566,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F567,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF567)
  $F569,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F56A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF56A)
  $F56C,$01 Terminator.
  $F56D,$08 Not used.
N $F575 #FIGHTER$39,$02(fighter_57)
@ $F575 label=Frame_57
  $F575,$01 Piece count = #N(#PEEK(#PC)).
  $F576,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $F577,$01 Height = #N(#PEEK(#PC)) pixels.
  $F578,$01 Horizontal offset = #N(#PEEK(#PC)).
  $F579,$01 Vertical offset = #N(#PEEK(#PC)).
W $F57A,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $F57C,$01 Width = #N(#PEEK(#PC)) bytes.
  $F57D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F57E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF57E)
  $F580,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F581,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF581)
  $F583,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F584,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF584)
  $F586,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F587,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF587)
  $F589,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F58A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF58A)
  $F58C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F58D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF58D)
  $F58F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F590,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF590)
  $F592,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F593,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF593)
  $F595,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F596,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF596)
  $F598,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F599,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF599)
  $F59D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F59E,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF59E)
  $F5A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5A3,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF5A3)
  $F5A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5A8,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF5A8)
  $F5AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5AD,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF5AD)
  $F5B1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5B2,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF5B2)
  $F5B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5B7,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF5B7)
  $F5BB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5BC,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF5BC)
  $F5C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5C1,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF5C1)
  $F5C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5C6,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF5C6)
  $F5CB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5CC,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF5CC)
  $F5D1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5D2,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF5D2)
  $F5D7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5D8,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sF5D8)
  $F5DE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5DF,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sF5DF)
  $F5E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5E6,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sF5E6)
  $F5EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5ED,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sF5ED)
  $F5F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5F5,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sF5F5)
  $F5FC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5FD,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sF5FD)
  $F604,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F605,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sF605)
  $F60C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F60D,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sF60D)
  $F614,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F615,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sF615)
  $F61C,$01 Terminator.
  $F61D,$08 Not used.
N $F625 #FIGHTER$3A,$02(fighter_58)
@ $F625 label=Frame_58
  $F625,$01 Piece count = #N(#PEEK(#PC)).
  $F626,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $F627,$01 Height = #N(#PEEK(#PC)) pixels.
  $F628,$01 Horizontal offset = #N(#PEEK(#PC)).
  $F629,$01 Placed from the ground line.
W $F62A,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $F62C,$01 Width = #N(#PEEK(#PC)) bytes.
  $F62D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F62E,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sF62E)
  $F62F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F630,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF630)
  $F633,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F634,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF634)
  $F639,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F63A,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sF63A)
  $F641,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F642,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sF642)
  $F649,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F64A,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sF64A)
  $F651,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F652,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sF652)
  $F659,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F65A,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF65A)
  $F65D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F65E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF65E)
  $F660,$01 Terminator.
  $F661,$01 Horizontal offset = #N(#PEEK(#PC)).
  $F662,$01 Vertical offset = #N(#PEEK(#PC)).
W $F663,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $F665,$01 Width = #N(#PEEK(#PC)) bytes.
  $F666,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F667,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sF667)
  $F668,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F669,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sF669)
  $F66A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F66B,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF66B)
  $F66D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F66E,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF66E)
  $F670,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F671,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF671)
  $F674,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F675,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF675)
  $F678,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F679,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF679)
  $F67C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F67D,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF67D)
  $F67F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F680,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF680)
  $F682,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F683,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF683)
  $F685,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F686,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF686)
  $F689,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F68A,$02,$02 #UDGARRAY$02,scale=$04((#PC)-(#PC+$01)){$00,$00,$40,$04}(sF68A)
  $F68C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F68D,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF68D)
  $F690,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F691,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF691)
  $F694,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F695,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF695)
  $F699,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F69A,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF69A)
  $F69F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6A0,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sF6A0)
  $F6A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6A7,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sF6A7)
  $F6AD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6AE,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sF6AE)
  $F6B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6B5,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sF6B5)
  $F6BB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6BC,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF6BC)
  $F6C1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6C2,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF6C2)
  $F6C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6C6,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF6C6)
  $F6CA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6CB,$04,$04 #UDGARRAY$04,scale=$04((#PC)-(#PC+$03)){$00,$00,$80,$04}(sF6CB)
  $F6CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6D0,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF6D0)
  $F6D5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6D6,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF6D6)
  $F6DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6DC,$05,$05 #UDGARRAY$05,scale=$04((#PC)-(#PC+$04)){$00,$00,$A0,$04}(sF6DC)
  $F6E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6E2,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sF6E2)
  $F6E8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6E9,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sF6E9)
  $F6EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6F0,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sF6F0)
  $F6F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6F7,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sF6F7)
  $F6FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6FF,$07,$07 #UDGARRAY$07,scale=$04((#PC)-(#PC+$06)){$00,$00,$E0,$04}(sF6FF)
  $F706,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F707,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sF707)
  $F70D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F70E,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sF70E)
  $F714,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F715,$06,$06 #UDGARRAY$06,scale=$04((#PC)-(#PC+$05)){$00,$00,$C0,$04}(sF715)
  $F71B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F71C,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF71C)
  $F71F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F720,$03,$03 #UDGARRAY$03,scale=$04((#PC)-(#PC+$02)){$00,$00,$60,$04}(sF720)
  $F723,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F724,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sF724)
  $F725,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F726,$01,$01 #UDGARRAY$01,scale=$04((#PC)){$00,$00,$20,$04}(sF726)
  $F727,$01 Terminator.

u $F728
  $F728,$08

b $F730 Fighter Buffer
@ $F730 label=Fighter_Buffer
D $F730 Holds a rectangle of the play area while it's being drawn: a piece of
. the background from #R$8000, with one or both fighters on top. #R$BF13 builds
. it here and then #R$C3E4 copies it to the screen in one go, so the fighters
. don't flicker.
  $F730,$08D0
