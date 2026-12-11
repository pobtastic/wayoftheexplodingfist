; Copyright Melbourne House 1985, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $4000 @start
> $4000 @expand=#DEF(#BUG()(anchor,text) #LINK(Bugs#$anchor)($text))
> $4000 @expand=#DEF(#FACT()(anchor,text) #LINK(Facts#$anchor)($text))
> $4000 @expand=#DEF(#POKE()(anchor,text) #LINK(Pokes#$anchor)($text))
> $4000 @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK:#MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER:#MAP({paper})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#INK(id)#LET(bright=$id&$40)#LET(flash=$id&$80)#LET(ink=$id&$07)#IF({ink}>=$00)(#MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#IF({bright}>$00)( (BRIGHT))#IF({flash}>$00)( (FLASH: ON)))
> $4000 @set-handle-unsupported-macros=1
b $4000 Loading screen
D $4000 #UDGTABLE { #SCR$02(loading) | The Way Of The Exploding Fist Loading Screen. } UDGTABLE#
@ $4000 org=$4000
@ $4000 label=Loading
  $4000,$1800,$20 Pixels
  $5800,$0300,$20 Attributes

s $5B00

g $5F00 Background Reference
@ $5F00 label=Background_Reference
D $5F00 Used by the routine at #R$5F3C. Can be either; #LIST { #N$01 } { #N$02 } { #N$03 } LIST#
. This represents which background is shown.

g $5F01 Unused
S $5F01

g $5F02 Background screen buffer
W $5F02 Holds current screen location
@ $5F02 label=Background_Screen_Address
W $5F04 Background UDG reference buffer.
@ $5F04 label=Background_Current_UDG
W $5F08 Holds currently processed UDG data block.
@ $5F08 label=Background_UDG_Data
N $5F0A Used with the indirect jump at #R$5F46/ #R$5F52.
W $5F0A,$02 Location of code to copy background 1 reference data.
@ $5F0A label=Copy_Background_1
W $5F0C,$02 Location of code to copy background 2 reference data.
@ $5F0C label=Copy_Background_2
W $5F0E,$02 Location of code to copy background 3 reference data.
@ $5F0E label=Copy_Background_3

g $5F10 Background address buffer
@ $5F10 label=Background_Data_Buffer
D $5F10 Buffer that holds the currently processed background data depending on the background reference value.
. #TABLE(default,centre,centre)
. { =h #R$5F00 | =h Background Data }
. { #N$01 | #R$602B }
. { #N$02 | #R$603D }
. { #N$03 | #R$604F }
. TABLE#
. Populated from one of #R$5F53, #R$5F62 or #R$5F71.
W $5F10,$04 Block 1.
W $5F14,$04 Block 2.
W $5F18,$04 Block 3.
W $5F1C,$04 Block 4.
W $5F20 Attribute data.

c $5F22 Change Background
@ $5F22 label=Change_Background
D $5F22 #HTML(Takes the background reference from #R$5F00 and executes the appropriate routine to copy the background data
.       addresses to the buffer at #R$5F10.
.       <div>Used by the routine at #R$9200.</div>)
N $5F22 Blanks the screen.
  $5F22,$0D Writes #N$3F to all #N$300 locations of the attributes buffer.
. #TABLE(default,centre,centre,centre,centre)
. { =h Value | =h Ink | =h Paper | =h Bright }
. { #N$3F | #N$07 | #N$07 | #N$00 }
. TABLE#
. This is white ink on white paper.
  $5F2F,$0D Writes #N$00 to all #N$1800 locations of the screen buffer.
N $5F3C Fetch the background reference from #R$5F00 and use it to calculate the address for the copy-to-buffer routine.
  $5F3C,$04 Loads #REGa with the contents of #R$5F00.
  $5F40,$02 Decrease it by one, then double it.
  $5F42,$03 Store it as the LSB of #REGbc (MSB is #N$00).
  $5F45,$01 Write #N$00 to #R$5F00.
  $5F46,$03 #REGhl=The beginning of three address references for the copy routines which populate #R$5F10 at
.           #R$5F0A($5F0A).
  $5F49,$01 Add #REGbc to #REGhl.
  $5F4A,$03 #REGde=One of the three background address references;
. #TABLE(default,centre,centre)
. { =h #R$5F00 | =h Address Reference }
. { #N$01 | #R$5F0A($5F0A) }
. { #N$02 | #R$5F0C($5F0C) }
. { #N$03 | #R$5F0E($5F0E) }
. TABLE#
  $5F4D,$01 Swap the #REGde and #REGhl registers.
  $5F4E,$03 Call #R$5F52.
  $5F51,$01 Return.
N $5F52 Indirect jump to copy-to-buffer routine.
@ $5F52 label=Indirect_Jump
  $5F52,$01 Indirect jump to address held by #REGhl.
. #TABLE(default,centre,centre)
. { =h #R$5F00 | =h Jumps To... }
. { #N$01 | #R$5F53 }
. { #N$02 | #R$5F62 }
. { #N$03 | #R$5F71 }
. TABLE#

N $5F53 Set up background 1.
  $5F53,$0B Copies #N$12 bytes of data from #R$602B to #R$5F10.
  $5F5E,$03 Call #R$5F80.
  $5F61,$01 Return.

N $5F62 Set up background 2.
  $5F62,$0B Copies #N$12 bytes of data from #R$603D to #R$5F10.
  $5F6D,$03 Call #R$5F80.
  $5F70,$01 Return.

N $5F71 Set up background 3.
  $5F71,$0B Copies #N$12 bytes of data from #R$604F to #R$5F10.
  $5F7C,$03 Call #R$5F80.
  $5F7F,$01 Return.

c $5F80 Creates Background Image
N $5F80 Each background uses 4 sets of data "pairs" and a single reference for attribute data (handled separately at
. #R$6010). For example, #R$602B(background 1) uses;
. #TABLE(default,centre,centre,centre)
. { =h Block | =h UDGs | =h Data }
. { #N$01 | #R$626A | #R$6102 }
. { #N$02 | #R$648A | #R$6157 }
. { #N$03 | #R$685A | #R$61D9 }
. { #N$04 | #R$6AE2 | #R$624D }
. { =h,c2 Attribute Data | #R$6061 }
. TABLE#
@ $5F80 label=Create_Background
  $5F80,$06 The first screen address is #N$4080 which allows space for the "header". This is the top of character block 4.
.           This is then stored in the buffer at #R$5F02.
  $5F86,$03 #REGhl=#R$5F10(Background address data buffer).
N $5F89 Each background has 4 "sets" of data, so set a counter of 4.
  $5F89,$02 #REGb=Initialise block counter.
N $5F8B The block processing loop.
  $5F8B,$01 Push the counter onto the stack.
@ $5F8B label=Create_Background_Loop
N $5F8C Each block contains two address references, one is for UDG data, and one is for positioning data.
  $5F8C,$08 Pick up the next background UDG data block and store it at #R$5F08.
  $5F94,$04 Fetch the address of the next positioning data block and store it in #REGde.
  $5F98,$01 Push the position of the address data buffer (pointing to the start of the next block) onto the stack.
N $5F99 Set up the current screen position, the positioning data and the UDG data block.
  $5F99,$03 #REGhl=The current screen address from #R$5F02.
  $5F9C,$01 Switch #REGde and #REGhl so #REGde now holds the screen address and #REGhl holds the start of the
.           positioning data block.
  $5F9D,$03 Call #R$5FBE.
  $5FB2,$02 Restores #REGhl and the counter from the stack.
  $5FB4,$02 Decrease counter by one and loop back to #R$5F8B until counter is zero.
N $5FB6 Finally, now write the attributes and return.
  $5FB6,$07 Fetch the last address from the #R$5F10(Background address data buffer) which is the attributes data and
.           call #R$6010 to process and display in the attributes buffer.
  $5FBD,$01 Return.
N $5FA0 fgg
  $5FA0,$03 #REGhl=The current screen address from #R$5F02.
  $5FA3,$04 Add #N$0080 to #REGhl.
  $5FA7,$04 Set the zero flag if we're at a screen section boundary. Skip forward to #R$5FAF if not.
  $5FAB,$04 Add #N$07 to the MSB of #REGhl to handle moving between screen sections.
@ $5FAF label=Background_No_Boundary
  $5FAF,$03 Stash #REGhl at #R$5F02.
N $5FBE Fetch the next positioning data and check for the terminator.
@ $5FBE label=Background_Fetch_Next
  $5FBE,$01 Fetch the next positioning data byte.
  $5FBF,$01 Increase #REGhl by one to point to the next byte.
  $5FC0,$01 Check if this byte is the same as the previous positioning data byte value.
  $5FC1,$02 Jump to #R$5FC6 if the values are different.
  $5FC3,$03 Double zero is the terminator, so jump to #R$5FF3 to return if this is detected.
N $5FC6 Process the UDG data.
@ $5FC6 label=Background_Process
  $5FC6,$04 Check if d7 is set, reset it regardless.
  $5FCA,$01 Push the new positioning data value onto the stack.
  $5FCB,$01 Exchange the registers.
N $5FCC Point #REGhl to the base address of the currently referenced UDG.
  $5FCC,$03 Set the LSB of #REGbc to #REGa, and the MSB to #N$00.
  $5FCF,$02 Copy the same value into #REGhl.
  $5FD1,$03 * 8.
  $5FD4,$04 #REGbc=Fetch the address of the start of the UDG data block from #R$5F08.
  $5FD8,$04 Choose the referenced UDG and store this at #R$5F04.
  $5FDC,$01 Restore the registers.
  $5FDD,$03 Call #R$5FF4.
  $5FE0,$03 Call #R$6007.
N $5FE3 Check if the flag for repetition is set, if so - action it. If not, jump and work on the next position.
  $5FE3,$01 Fetch the position data off the stack, as this is #REGaf this also restores the d7 check flag.
  $5FE4,$02 Jump back to #R$5FBE unless the bit was set.
N $5FE6 Using the following position data byte as a counter, copy the current byte this number of times.
  $5FE6,$01 Pick up the position data from #REGhl and store it in #REGb to use as a counter.
  $5FE7,$01 Increment #REGhl to point to the next item of position data.
  $5FE8,$01 Decrease the counter by one.
@ $5FE9 label=Background_Repeat_Copy
  $5FE9,$03 Call #R$5FF4.
  $5FEC,$03 Call #R$6007.
  $5FEF,$02 Decrease counter by one and loop back to #R$5FE9 until the counter is zero.
  $5FF1,$02 Jump back round to #R$5FBE.
N $5FF3 Used to "just return" after flag checking operations.
@ $5FF3 label=Background_Return
  $5FF3,$01 Return.
@ $5FF4 label=Copy_UDG
N $5FF4 Copy a single UDG 8x8 block to the screen.
  $5FF4,$02 Push #REGde (current screen location) and #REGhl (next position data location) onto the stack.
  $5FF6,$02 Set a counter of #N$08 for the number of lines in a character block.
  $5FF8,$03 #REGhl=#R$5F04(the currently targeted UDG address).
@ $5FFB label=Copy_UDG_Loop
  $5FFB,$01 Stash the counter for later.
  $5FFC,$02 Copy the UDG data held by #REGhl into the screen buffer currently pointed to by #REGde.
  $5FFE,$01 Increment #REGhl by one to point to the next line of the UDG data.
  $5FFF,$01 Increment the MSB of #REGde by one to point to the line directly below in the screen buffer.
  $6000,$01 Restore the counter.
  $6001,$01 Decrease the counter by one.
  $6002,$02 Loop back to #R$5FFB until the counter is zero.
  $6004,$02 Restore the original #REGhl and #REGde values for screen location and position data from the stack.
  $6006,$01 Return.
N $6007 Handles moving from one screen location block to the next.
@ $6007 label=Background_Next_Screen_Block
  $6007,$01 Increase #REGde by 1.
  $6008,$03 Return if d0 is not set on the MSB of #REGde. This checks to see if we're at a screen boundary.
  $600B,$04 Add #N$07 to #REGd, so that #REGde points to the next block down.
  $600F,$01 Return.

c $6010 Unpack Background Attribute Data
@ $6010 label=Background_Attributes
N $6010 Unpacks the attribute data into the buffer. On entry #REGhl will contain one of the following background
. reference memory locations;
. #TABLE(default,centre,centre)
. { =h Background reference | =h Background data }
. { #N$01 | #R$6061 }
. { #N$02 | #R$6B83 }
. { #N$03 | #R$7766 }
. TABLE#
. The idea here is to use bit 7 (flash) as a flag to signify to copy the attrbute byte a specified number of times. For
. example;
. #TABLE(default,centre,centre,centre,centre)
. { =h Address | =h Value | =h Binary | =h Value After Reset }
. { #N$6061 | #N(#PEEK($6061)) | #EVAL(#PEEK($6061),$02,$08) | #N(#EVAL(#PEEK$6061-128)) }
. { #N$6062 | #N(#PEEK($6062)) |  |  }
. TABLE#
. So, in #N$6061 bit 7 is set - after a reset we take #N$6062 as a counter and hence copy #N(#EVAL(#PEEK$6061-128)) into
. the following #PEEK($6062) memory locations.
  $6010,$03 Begin at the start of the #R$5800.
  $6013,$01 Pick up the attribute data from #REGhl.
@ $6013 label=Background_Attributes_Loop
  $6014,$01 Increase #REGhl by one.
  $6015,$03 If the following byte is different to the current attribute byte jump to #R$601A.
  $6018,$02 The data terminates with double zeroes, so if this occurs then return.
  $601A,$04 Test if d7 is set in current attribute data. Reset bit to zero.
N $601A Copy and loop back round to #R$6013 until bit 7 in the current attribute data is set.
@ $601A label=Background_Attributes_Repeat_Copy
  $601E,$01 Write the attribute data to #REGde.
  $601F,$01 Increment #REGde by one.
  $6020,$02 Jump back to #R$6013 unless the bit was set.
N $6022 Using the following attribute data byte as a counter, copy the current byte this number of times.
  $6022,$01 Pick up the attribute data from HL into #REGb to use as a counter.
  $6023,$01 Increase #REGhl by one.
  $6024,$01 Decrease the counter by one.
@ $6025 label=Background_Copy_Attribute_Repeat
  $6025,$01 Write the same attribute data to #REGde.
  $6026,$01 Increment #REGde by one.
  $6027,$02 Decrease counter by one and loop back to #R$6025 until counter is zero.
  $6029,$02 Jump back to #R$6013.

w $602B Background 1 Address References
D $602B The data blocks containing UDG, positioning and attribute data.
N $602B #BACKGROUND1,$01(background_1)
@ $602B label=Background_1_Addresses
  $602B,$04 Block #N$01.
  $602F,$04 Block #N$02.
  $6033,$04 Block #N$03.
  $6037,$04 Block #N$04.
@ $603B label=Background_1_Attribute_Data
  $603B Attribute data.

w $603D Background 2 Address References
D $603D The data blocks containing UDG, positioning and attribute data.
N $603D #BACKGROUND2,$01(background_2)
@ $603D label=Background_2_Addresses
  $603D,$04 Block #N$01.
  $6041,$04 Block #N$02.
  $6045,$04 Block #N$03.
  $6049,$04 Block #N$04.
@ $604D label=Background_2_Attribute_Data
  $604D Attribute data.

w $604F Background 3 Address References
D $604F The data blocks containing UDG, positioning and attribute data.
N $604F #BACKGROUND3,$01(background_3)
@ $604F label=Background_3_Addresses
  $604F,$04 Block #N$01.
  $6053,$04 Block #N$02.
  $6057,$04 Block #N$03.
  $605B,$04 Block #N$04.
@ $605F label=Background_3_Attribute_Data
  $605F Attribute data.

b $6061 Background 1 Attribute Data
D $6061 See #R$6010 for usage.
  $6100,$02 Terminator.

b $6102 Background 1 Positioning Data
D $6102 See #R$5F80 for usage.
  $6102 #CALL(position_data(#PC, $626A, position_1_1, 1))
  $6155,$02 Terminator.

b $6157 Background 1 Positioning Data
D $6157 See #R$5F80 for usage.
  $6157 #CALL(position_data(#PC, $648A, position_1_2, 1))
  $61D7,$02 Terminator.

b $61D9 Background 1 Positioning Data
D $61D9 See #R$5F80 for usage.
  $61D9 #CALL(position_data(#PC, $685A, position_1_3, 1))
  $624B,$02 Terminator.

b $624D Background 1 Positioning Data
D $624D See #R$5F80 for usage.
  $624D #CALL(position_data(#PC, $6AE2, position_1_4, 1))
  $6268,$02 Terminator.

b $626A Background 1 Tile Data
  $626A,$08 #UDG(#PC,attr=56)
L $626A,$08,$44

b $648A Background 1 Tile Data
  $648A,$08 #UDG(#PC,attr=56)
L $648A,$08,$7A

b $685A Background 1 Tile Data
  $685A,$08 #UDG(#PC,attr=56)
L $685A,$08,$51

b $6AE2 Background 1 Tile Data
  $6AE2,$08 #UDG(#PC,attr=56)
L $6AE2,$08,$14

u $6B82

b $6B83 Background 2 Attribute Data
D $6B83 See #R$6010 for usage.
  $6C49,$02 Terminator.

b $6C4B Background 2 Positioning Data
D $6C4B See #R$5F80 for usage.
  $6C4B #CALL(position_data(#PC, $6DAE, position_2_1, 1))
  $6C77,$02 Terminator.

b $6C79 Background 2 Positioning Data
D $6C79 See #R$5F80 for usage.
  $6C79 #CALL(position_data(#PC, $6E96, position_2_2, 1))
  $6CF5,$02 Terminator.

b $6CF7 Background 2 Positioning Data
D $6CF7 See #R$5F80 for usage.
  $6CF7 #CALL(position_data(#PC, $720E, position_2_3, 1))
  $6D77,$02 Terminator.

b $6D79 Background 2 Positioning Data
D $6D79 See #R$5F80 for usage.
  $6D79 #CALL(position_data(#PC, $7606, position_2_4, 1))
  $6DAC,$02 Terminator.

b $6DAE Background 2 Tile Data
  $6DAE,$08 #UDG(#PC,attr=56)
L $6DAE,$08,$1D

b $6E96 Background 2 Tile Data
  $6E96,$08 #UDG(#PC,attr=56)
L $6E96,$08,$6F

b $720E Background 2 Tile Data
  $720E,$08 #UDG(#PC,attr=56)
L $720E,$08,$7F

b $7606 Background 2 Tile Data
  $7606,$08 #UDG(#PC,attr=56)
L $7606,$08,$2C

b $7766 Background 3 Attribute Data
D $7766 See #R$6010 for usage.
  $784D,$02 Terminator.

b $784F Background 3 Positioning Data
D $784F See #R$5F80 for usage.
  $784F #CALL(position_data(#PC, $79B1, position_3_1, 1))
  $7891,$02 Terminator.

b $7893 Background 3 Positioning Data
D $7893 See #R$5F80 for usage.
  $7893 #CALL(position_data(#PC, $7BB1, position_3_2, 1))
  $790E,$02 Terminator.

b $7910 Background 3 Positioning Data
D $7910 See #R$5F80 for usage.
  $7910 #CALL(position_data(#PC, $7D09, position_3_3, 1))
  $798F,$02 Terminator.

b $7991 Background 3 Positioning Data
D $7991 See #R$5F80 for usage.
  $7991 #CALL(position_data(#PC, $7F39, position_3_4, 1))
  $79AF,$02 Terminator.

b $79B1 Background 3 Tile Data
  $79B1,$08 #UDG(#PC,attr=56)
L $79B1,$08,$40

b $7BB1 Background 3 Tile Data
  $7BB1,$08 #UDG(#PC,attr=56)
L $7BB1,$08,$2B

b $7D09 Background 3 Tile Data
  $7D09,$08 #UDG(#PC,attr=56)
L $7D09,$08,$46

b $7F39 Background 3 Tile Data
  $7F39,$08 #UDG(#PC,attr=56)
L $7F39,$08,$0E

b $8000 Shadow Buffer
@ $8000 label=Shadow_Buffer
D $8000 Once a background is unpacked and displayed, #N$4820-#N$5020 are copied to this shadow buffer to
.       allow the background layer to be drawn quickly (without rerunning the unpacking routines at #R$5F80).
D $8000 #UDGTABLE
. { #SHADOWBUFF1,$02{y=$50}(shadow-screen-1) }
. { #SHADOWBUFF2,$02{y=$50}(shadow-screen-2) }
. { #SHADOWBUFF3,$02{y=$50}(shadow-screen-3) }
. UDGTABLE#
D $8000 Used by the routine at #R$9200.
  $8000,$800,$20 Pixels

c $8800 Game Entry Point
  $8800,$03 Jump to #R$9C2E.

c $8803
  $8803,$03 #REGa=#N$C40E.
  $8806,$02,b$01 Keep only bits 1-7.

c $8833

c $8898
  $889C

c $8A30
  $8AA2,$03 Jump to #R$8833.

c $8AD1
  $8AE8,$01 Return.

g $8BD2 Player 1 Controls
D $8BD2 Points to the address containing the player 1 control address mappings.
W $8BD2 Player 2 control address mappings.
@ $8BD2 label=Player_1_Controls

g $8BD4 Player 1 Redefined Keys
D $8BD4 When player 1 is using the keyboard, these byte pairs will be populated with the corresponding keys.
N $8BD4 #TABLE(default,centre,centre) { =h MSB | =h LSB } { Port | Bits } TABLE#
.       See #R$8E3A.
B $8BD4,$02 Player 1 - "up" key.
@ $8BD4 label=Player_1_Up
B $8BD6,$02 Player 1 - "up/ right" key.
@ $8BD6 label=Player_1_Up_Right
B $8BD8,$02 Player 1 - "right" key.
@ $8BD8 label=Player_1_Right
B $8BDA,$02 Player 1 - "down/ right" key.
@ $8BDA label=Player_1_Down_Right
B $8BDC,$02 Player 1 - "down" key.
@ $8BDC label=Player_1_Down
B $8BDE,$02 Player 1 - "down/ left" key.
@ $8BDE label=Player_1_Down_Left
B $8BE0,$02 Player 1 - "left" key.
@ $8BE0 label=Player_1_Left
B $8BE2,$02 Player 1 - "up/ left" key.
@ $8BE2 label=Player_1_Up_Left
B $8BE4,$02 Player 1 - "fire" key.
@ $8BE4 label=Player_1_Fire

g $8BE6 Player 2 Controls
D $8BE6 Points to the address containing the player 2 control address mappings.
W $8BE6 Player 2 control address mappings.
@ $8BE6 label=Player_2_Controls

g $8BE8 Player 2 Redefined Keys
D $8BE8 When player 2 is using the keyboard, these byte pairs will be populated with the corresponding keys.
N $8BE8 #TABLE(default,centre,centre) { =h MSB | =h LSB } { Port | Bits } TABLE#
.       See #R$8E3A.
B $8BE8,$02 Player 2 - "up" key.
@ $8BE8 label=Player_2_Up
B $8BEA,$02 Player 2 - "up/ right" key.
@ $8BEA label=Player_2_Up_Right
B $8BEC,$02 Player 2 - "right" key.
@ $8BEC label=Player_2_Right
B $8BEE,$02 Player 2 - "down/ right" key.
@ $8BEE label=Player_2_Down_Right
B $8BF0,$02 Player 2 - "down" key.
@ $8BF0 label=Player_2_Down
B $8BF2,$02 Player 2 - "down/ left" key.
@ $8BF2 label=Player_2_Down_Left
B $8BF4,$02 Player 2 - "left" key.
@ $8BF4 label=Player_2_Left
B $8BF6,$02 Player 2 - "up/ left" key.
@ $8BF6 label=Player_2_Up_Left
B $8BF8,$02 Player 2 - "fire" key.
@ $8BF8 label=Player_2_Fire

g $8BFA Player 1 Default Keys
D $8BFA See #R$8E3A for key mappings.
B $8BFA,$12,$02 #TABLE(default,centre,centre,centre,centre)
. { =h Port Number | =h Bit | =h Action | =h Key }
. { #N(#PEEK($8BFB)) | #EVAL(#PEEK($8BFA),$02,$08) | Up | "#CALL(get_key(#PEEK($8BFB), #PEEK($8BFA)))" }
. { #N(#PEEK($8BFD)) | #EVAL(#PEEK($8BFC),$02,$08) | Up-Right | "#CALL(get_key(#PEEK($8BFD), #PEEK($8BFC)))" }
. { #N(#PEEK($8BFF)) | #EVAL(#PEEK($8BFE),$02,$08) | Right | "#CALL(get_key(#PEEK($8BFF), #PEEK($8BFE)))" }
. { #N(#PEEK($8C01)) | #EVAL(#PEEK($8C00),$02,$08) | Down-Right | "#CALL(get_key(#PEEK($8C01), #PEEK($8C00)))" }
. { #N(#PEEK($8C03)) | #EVAL(#PEEK($8C02),$02,$08) | Down | "#CALL(get_key(#PEEK($8C03), #PEEK($8C02)))" }
. { #N(#PEEK($8C05)) | #EVAL(#PEEK($8C04),$02,$08) | Down-Left | "#CALL(get_key(#PEEK($8C05), #PEEK($8C04)))" }
. { #N(#PEEK($8C07)) | #EVAL(#PEEK($8C06),$02,$08) | Left | "#CALL(get_key(#PEEK($8C07), #PEEK($8C06)))" }
. { #N(#PEEK($8C09)) | #EVAL(#PEEK($8C08),$02,$08) | Up-Left | "#CALL(get_key(#PEEK($8C09), #PEEK($8C08)))" }
. { #N(#PEEK($8C0B)) | #EVAL(#PEEK($8C0A),$02,$08) | Fire | "#CALL(get_key(#PEEK($8C0B), #PEEK($8C0A)))" }
. TABLE#
@ $8BFA label=P1_Default_Keys

g $8C0C Player 2 Default Keys
D $8C0C See #R$8E3A for key mappings.
B $8C0C,$12,$02 #TABLE(default,centre,centre,centre,centre)
. { =h Port Number | =h Bit | =h Action | =h Key }
. { #N(#PEEK($8C0D)) | #EVAL(#PEEK($8C0C),$02,$08) | Up | "#CALL(get_key(#PEEK($8C0D), #PEEK($8C0C)))" }
. { #N(#PEEK($8C0F)) | #EVAL(#PEEK($8C0E),$02,$08) | Up-Right | "#CALL(get_key(#PEEK($8C0F), #PEEK($8C0E)))" }
. { #N(#PEEK($8C11)) | #EVAL(#PEEK($8C10),$02,$08) | Right | "#CALL(get_key(#PEEK($8C11), #PEEK($8C10)))" }
. { #N(#PEEK($8C13)) | #EVAL(#PEEK($8C12),$02,$08) | Down-Right | "#CALL(get_key(#PEEK($8C13), #PEEK($8C12)))" }
. { #N(#PEEK($8C15)) | #EVAL(#PEEK($8C14),$02,$08) | Down | "#CALL(get_key(#PEEK($8C15), #PEEK($8C14)))" }
. { #N(#PEEK($8C17)) | #EVAL(#PEEK($8C16),$02,$08) | Down-Left | "#CALL(get_key(#PEEK($8C17), #PEEK($8C16)))" }
. { #N(#PEEK($8C19)) | #EVAL(#PEEK($8C18),$02,$08) | Left | "#CALL(get_key(#PEEK($8C19), #PEEK($8C18)))" }
. { #N(#PEEK($8C1B)) | #EVAL(#PEEK($8C1A),$02,$08) | Up-Left | "#CALL(get_key(#PEEK($8C1B), #PEEK($8C1A)))" }
. { #N(#PEEK($8C1D)) | #EVAL(#PEEK($8C1C),$02,$08) | Fire | "#CALL(get_key(#PEEK($8C1D), #PEEK($8C1C)))" }
. TABLE#
@ $8C0C label=P2_Default_Keys

g $8C1E Sinclair Joystick #2
D $8C1E See #R$8E3A for key mappings.
N $8C1E Note the Sinclair joystick maps directional movements and fire to keys.
B $8C1E,$12,$02  #TABLE(default,centre,centre,centre,centre)
. { =h Port Number | =h Bit | =h Action | =h Key }
. { #N(#PEEK($8C1F)) | #EVAL(#PEEK($8C1E),$02,$08) | Up | "#CALL(get_key(#PEEK($8C1F), #PEEK($8C1E)))" }
. { #N(#PEEK($8C21)) | #EVAL(#PEEK($8C20),$02,$08) | Up-Right | - }
. { #N(#PEEK($8C23)) | #EVAL(#PEEK($8C22),$02,$08) | Right | "#CALL(get_key(#PEEK($8C23), #PEEK($8C22)))" }
. { #N(#PEEK($8C25)) | #EVAL(#PEEK($8C24),$02,$08) | Down-Right | - }
. { #N(#PEEK($8C27)) | #EVAL(#PEEK($8C26),$02,$08) | Down | "#CALL(get_key(#PEEK($8C27), #PEEK($8C26)))" }
. { #N(#PEEK($8C29)) | #EVAL(#PEEK($8C28),$02,$08) | Down-Left | - }
. { #N(#PEEK($8C2B)) | #EVAL(#PEEK($8C2A),$02,$08) | Left | "#CALL(get_key(#PEEK($8C2B), #PEEK($8C2A)))" }
. { #N(#PEEK($8C2D)) | #EVAL(#PEEK($8C2C),$02,$08) | Up-Left | - }
. { #N(#PEEK($8C2F)) | #EVAL(#PEEK($8C2E),$02,$08) | Fire | "#CALL(get_key(#PEEK($8C2F), #PEEK($8C2E)))" }
. TABLE#
@ $8C1E label=Sinclair_2

g $8C30 Sinclair Joystick #1
D $8C30 See #R$8E3A for key mappings.
N $8C30 Note the Sinclair joystick maps directional movements and fire to keys.
B $8C30,$12,$02  #TABLE(default,centre,centre,centre,centre)
. { =h Port Number | =h Bit | =h Action | =h Key }
. { #N(#PEEK($8C31)) | #EVAL(#PEEK($8C30),$02,$08) | Up | "#CALL(get_key(#PEEK($8C31), #PEEK($8C30)))" }
. { #N(#PEEK($8C33)) | #EVAL(#PEEK($8C32),$02,$08) | Up-Right | - }
. { #N(#PEEK($8C35)) | #EVAL(#PEEK($8C34),$02,$08) | Right | "#CALL(get_key(#PEEK($8C35), #PEEK($8C34)))" }
. { #N(#PEEK($8C37)) | #EVAL(#PEEK($8C36),$02,$08) | Down-Right | - }
. { #N(#PEEK($8C39)) | #EVAL(#PEEK($8C38),$02,$08) | Down | "#CALL(get_key(#PEEK($8C39), #PEEK($8C38)))" }
. { #N(#PEEK($8C3B)) | #EVAL(#PEEK($8C3A),$02,$08) | Down-Left | - }
. { #N(#PEEK($8C3D)) | #EVAL(#PEEK($8C3C),$02,$08) | Left | "#CALL(get_key(#PEEK($8C3D), #PEEK($8C3C)))" }
. { #N(#PEEK($8C3F)) | #EVAL(#PEEK($8C3E),$02,$08) | Up-Left | - }
. { #N(#PEEK($8C41)) | #EVAL(#PEEK($8C40),$02,$08) | Fire | "#CALL(get_key(#PEEK($8C41), #PEEK($8C40)))" }
. TABLE#
@ $8C30 label=Sinclair_1

g $8C42 Kempston Joystick
B $8C42,$12,$02  #TABLE(default,centre,centre,centre,centre)
. { =h Port Number | =h Bit | =h Action | =h Joystick }
. { #N(#PEEK($8C43)) | #EVAL(#PEEK($8C42),$02,$08) | Up | "#CALL(get_kempston(#PEEK($8C43), #PEEK($8C42)))" }
. { #N(#PEEK($8C45)) | #EVAL(#PEEK($8C44),$02,$08) | Up-Right | - }
. { #N(#PEEK($8C47)) | #EVAL(#PEEK($8C46),$02,$08) | Right | "#CALL(get_kempston(#PEEK($8C47), #PEEK($8C46)))" }
. { #N(#PEEK($8C49)) | #EVAL(#PEEK($8C48),$02,$08) | Down-Right | - }
. { #N(#PEEK($8C4B)) | #EVAL(#PEEK($8C4A),$02,$08) | Down | "#CALL(get_kempston(#PEEK($8C4B), #PEEK($8C4A)))" }
. { #N(#PEEK($8C4D)) | #EVAL(#PEEK($8C4C),$02,$08) | Down-Left | - }
. { #N(#PEEK($8C4F)) | #EVAL(#PEEK($8C4E),$02,$08) | Left | "#CALL(get_kempston(#PEEK($8C4F), #PEEK($8C4E)))" }
. { #N(#PEEK($8C51)) | #EVAL(#PEEK($8C50),$02,$08) | Up-Left | - }
. { #N(#PEEK($8C53)) | #EVAL(#PEEK($8C52),$02,$08) | Fire | "#CALL(get_kempston(#PEEK($8C53), #PEEK($8C52)))" }
. TABLE#
@ $8C42 label=Kempston

c $8C54 Game Settings
N $8C54 The main settings page, used for directing to the controls for P1/ P2 and turning the sound on or off.
@ $8C54 label=Game_Configs_Main
  $8C54,$03 Call #R$8E4C.
  $8C57,$09 Point to #R$8E6B and call #R$92E4.
  $8C60,$09 Point to #R$8E8C and call #R$92E4.
  $8C69,$09 Point to #R$8E99 and call #R$92E4.
  $8C72,$09 Point to #R$8EA6 and call #R$92E4.
  $8C7B,$09 Point to #R$8EB3 and call #R$92E4.
  $8C84,$09 Point to #R$8EC6 and call #R$92E4.
N $8C8D Does the user want to change Player 1 input method?
  $8C8D,$05 Check if "1" key is pressed.
@ $8C8D label=Game_Configs_P1
  $8C92,$03 No keys were pressed, continue on to #R$8C9E.
  $8C95,$06 Write #R$8BD2 to #R$8E69.
  $8C9B,$03 Jump to #R$8CDB.
N $8C9E Does the user want to change Player 2 input method?
  $8C9E,$05 Check if "2" key is pressed.
@ $8C9E label=Game_Configs_P2
  $8CA3,$03 No keys were pressed, continue on to #R$8CAF.
  $8CA6,$06 Write #R$8BE6 to #R$8E69.
  $8CAC,$03 Jump to #R$8CDB.
N $8CAF Does the user want to exit this config screen and go back to the demo mode?
  $8CAF,$05 Check if "E" key is pressed.
@ $8CAF label=Game_Configs_Exit
  $8CB4,$03 Jump to #R$8CDA (just returns).
N $8CB7 Does the user want to toggle the sound flag to be "ON".
  $8CB7,$05 Check if "3" key is pressed.
@ $8CB7 label=Game_Configs_Sound_On
  $8CBC,$03 No keys were pressed, continue on to #R$8CC7.
  $8CBF,$05 Write #N$01 to #R$B2FA.
  $8CC4,$03 Jump to #R$8CDA (just returns).
N $8CC7 Does the user want to toggle the sound flag to be "OFF".
  $8CC7,$05 Check if "4" key is pressed.
@ $8CC7 label=Game_Configs_Sound_Off
  $8CCC,$03 No keys were pressed, continue on to #R$8CD7.
  $8CCF,$05 Write #N$00 to #R$B2FA.
  $8CD7,$03 Loop back round to #R$8C8D.
@ $8CD7 label=Game_Configs_End
  $8CD4,$03 Jump to #R$8CDA (just returns).
  $8CDA,$01 Return.
@ $8CDA label=Game_Configs_Return

c $8CDB Game Control Settings
N $8CDB The player controls menu.  Used for either player, references the currently targetted player at #R$8E69.
@ $8CDB label=Game_Configs_Controls
  $8CDB,$03 Call #R$8E4C.
  $8CDE,$09 Point to #R$8ED6 and call #R$92E4.
  $8CE7,$09 Point to #R$8EF4 and call #R$92E4.
  $8CF0,$09 Point to #R$8F0F and call #R$92E4.
  $8CF9,$09 Point to #R$8F2A and call #R$92E4.
  $8D02,$09 Point to #R$8F41 and call #R$92E4.
  $8D0B,$09 Point to #R$8F59 and call #R$92E4.
  $8D14,$06 Adds a delay for keyboard debounce.
N $8D1A Does the user want to revert to the default control method?
  $8D1A,$05 Check if "1" key is pressed.
@ $8D1A label=Game_Controls_Defaults
  $8D1F,$03 No keys were pressed, continue on to #R$8D25.
  $8D22,$03 Jump to #R$8D57.
N $8D25 Change player to use "Sinclair Joystick #1"?
  $8D25,$05 Check if "2" key is pressed.
@ $8D25 label=Game_Controls_Sinclair_1
  $8D2A,$03 No keys were pressed, continue on to #R$8D30.
  $8D2D,$03 Jump to #R$8D75.
N $8D30 Change player to use "Sinclair Joystick #2"?
  $8D30,$05 Check if "3" key is pressed.
@ $8D30 label=Game_Controls_Sinclair_2
  $8D35,$03 No keys were pressed, continue on to #R$8D3B.
  $8D38,$03 Jump to #R$8D81.
N $8D3B Change player to use "Kempston" joystick?
  $8D3B,$05 Check if "5" key is pressed.
@ $8D3B label=Game_Controls_Kempston
  $8D40,$03 No keys were pressed, continue on to #R$8D46.
  $8D43,$03 Jump to #R$8D8D.
N $8D46 Redefine keys for player.
  $8D46,$05 Check if "4" key is pressed.
@ $8D46 label=Game_Controls_Keyboard
  $8D4B,$03 No keys were pressed, loop back round to #R$8D1A.
  $8D4E,$06 Adds a delay for keyboard debounce.
  $8D54,$03 Jump to #R$8D99.
N $8D57 Actions setting keyboard controls for player back to defaults.
  $8D57,$09 Check if #R$8E69 is equal to #R$8BD2.
@ $8D57 label=Game_Controls_Set_Default
  $8D60,$03 Jump to #R$8D6C if we are working with player 2.
  $8D63,$06 Store #R$8BFA at #R$8BD2.
  $8D69,$03 Jump to #R$8CDA (just returns).
  $8D6C,$06 Store #R$8C0C at #R$8BE6.
@ $8D6C label=Game_Controls_Set_Default_P2
  $8D72,$03 Jump to #R$8CDA (just returns).

N $8D75 Actions setting player to use Sinclair Joystick #1.
  $8D75,$03 Fetch the current player from #R$8E69.
@ $8D75 label=Game_Controls_Set_Sinclair_1
  $8D78,$06 Pushes #R$8C30 for the current player.
  $8D7E,$03 Jump to #R$8CDA (just returns).

N $8D81 Actions setting player to use Sinclair Joystick #2.
  $8D81,$03 Fetch the current player from #R$8E69.
@ $8D81 label=Game_Controls_Set_Sinclair_2
  $8D84,$06 Pushes #R$8C1E for the current player.
  $8D8A,$03 Jump to #R$8CDA (just returns).

N $8D8D Actions setting player to use Kempston Joystick.
  $8D8D,$03 Fetch the current player from #R$8E69.
@ $8D8D label=Game_Controls_Set_Kempston
  $8D90,$06 Pushes #R$8C42 for the current player.
  $8D96,$03 Jump to #R$8CDA (just returns).

c $8D99 Game Settings - Redefine Keys
@ $8D99 label=Game_Configs_Keys
  $8D99,$03 Call #R$8E4C.
N $8D9C Displays the "for each direction ... press key" banner.
  $8D9C,$09 Point to #R$8F6B and call #R$92E4.
  $8DA5,$09 Point to #R$8F89 and call #R$92E4.
  $8DAE,$09 Point to #R$8FA7 and call #R$92E4.
N $8DB7 Set that this player should use the "redefined keys" for their input.
  $8DB7,$07 Fetch the current player from #R$8E69, and set it in both #REGde and #REGhl.
  $8DBE,$02 Increase #REGde by two to point to the beginning of that players redefined keys map.
  $8DC0,$03 Stores either #R$8BD4 or #R$8BE8 at the address for the player control method.
N $8DC3 Go through each key and process.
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
N $8DFC Print the message, get the key and write it to the mapping buffer for this player.
  $8DFC,$01 Stash the current key mapping address on the stack.
C $8DFD,$07 Use #R$92E4 to show the message for which key to press.
  $8E04,$01 Fetch the current key mapping address from the stack.
  $8E05,$01 Stash it again for later.
  $8E06,$03 Call #R$8E22.
  $8E09,$01 Fetch the current key mapping address from the stack.
  $8E0A,$06 Writes the port number and key byte to the current key mapping address.
  $8E10,$01 Stash the next key mapping address on the stack.
@ $8DFC label=Print_Key_Loop
  $8E11,$09 Blank out the "press key" message with whitespace.
  $8E1A,$06 Delay (for debounce) twice #R$8E42.
  $8E20,$01 Restores the current key location off the stack.
  $8E21,$01 Return.
N $8E22 Detect the key press.
@ $8E22 label=Get_Key
  $8E22,$03 #REGde=#R$8E3A.
  $8E25,$02 Set a counter #REGb=#N$08.
  $8E27,$03 Using the current port, read the keyboard.
@ $8E27 label=Get_Key_Loop
  $8E2A,$03 Is a key being pressed?
  $8E2D,$03 Yes - jump to #R$8E36.
  $8E30,$01 Increase #REGde by one.
  $8E31,$02 Decrease counter by one and loop back to #R$8E27 until counter is zero.
  $8E33,$03 Jump to #R$8E22.
N $8E36 Stores the port number as the MSB of #REGhl, and the key byte as the LSB.
@ $8E36 label=Store_Key
  $8E36,$01 Store the key byte as the LSB of #REGhl.
  $8E37,$02 Store the port number from #REGde as the MSB of #REGhl.
  $8E39,$01 Return.

N $8E3A The keyboard is split into 8 sections - 4 'half rows' on each side, and each with a unique port number.
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { v$FE | SHIFT | Z | X | C | V }
. { #N$FD | A | S | D | F | G }
. { #N$FB | Q | W | E | R | T }
. { #N$F7 | 1 | 2 | 3 | 4 | 5 }
. { #N$EF | 0 | 9 | 8 | 7 | 6 }
. { #N$DF | P | O | I | U | Y }
. { #N$BF | ENTER | L | K | J | H }
. { #N$7F | SPACE | FULL-STOP | M | N | B }
. TABLE#
B $8E3A,$08 Key Data
@ $8E3A label=Key_Data

c $8E42 Short Delay
@ $8E42 label=Configs_Delay
  $8E42,$03 Set #REGbc=#N$EA60
@ $8E45 label=Configs_Delay_Loop
  $8E45,$06 Countdown #REGbc until #0000.
  $8E4B,$01 Return.

c $8E4C Clear Screen Buffer
@ $8E4C label=Clear_Screen
  $8E4C,$0E Clears the screen buffer by writing #N$00 to 6143 memory locations.
  $8E5A,$0E Clears the attribute buffer by writing #N$0D to 767 memory locations.
  $8E68,$01 Return.

w $8E69 Current Player Being Altered
D $8E69 Will hold either;
. #TABLE(default,centre,centre)
. { =h #R$8BD2 | #N$8BD2 }
. { =h #R$8BE6 | #N$8BE6 }
. TABLE#
@ $8E69 label=Temp_Player

t $8E6B Messaging: "Player 1 Controls"
@ $8E6B label=Text_P1_Controls
  $8E6B,$21,$20:$01 "#STR(#PC)" text.

t $8E8C Messaging: "Player 2 Controls"
@ $8E8C label=Text_P2_Controls
  $8E8C,$0D,$0C:$01 "#STR(#PC)" text.

t $8E99 Messaging: "Sound On"
@ $8E99 label=Text_Sound_On
  $8E99,$0D,$0C:$01 "#STR(#PC)" text.

t $8EA6 Messaging: "Sound Off"
@ $8EA6 label=Text_Sound_Off
  $8EA6,$0D,$0C:$01 "#STR(#PC)" text.

t $8EB3 Messaging: "Options Type"
@ $8EB3 label=Text_Type_1
  $8EB3,$13,$12:$01 "#STR(#PC)" text.

t $8EC6 Messaging: "Exit"
@ $8EC6 label=Text_Exit
  $8EC6,$10,$0F:$01 "#STR(#PC)" text.

t $8ED6 Messaging: "Default Keyboard"
@ $8ED6 label=Text_Default_Layout
  $8ED6,$1E,$1D:$01 "#STR(#PC)" text.

t $8EF4 Messaging: "Port 1 Sinclair"
@ $8EF4 label=Text_Sinclair_P1
  $8EF4,$1B,$1A:$01 "#STR(#PC)" text.

t $8F0F Messaging: "Port 2 Sinclair"
@ $8F0F label=Text_Sinclair_P2
  $8F0F,$1B,$1A:$01 "#STR(#PC)" text.

t $8F2A Messaging: "Reconfigure Keyboard"
@ $8F2A label=Text_Keyboard_Reconfig
  $8F2A,$17,$16:$01 "#STR(#PC)" text.

t $8F41 Messaging: "Kempston"
@ $8F41 label=Text_Kempston
  $8F41,$18,$17:$01 "#STR(#PC)" text.

t $8F59 Messaging: "Choose Control Type"
@ $8F59 label=Text_Type_2
  $8F59,$12,$11:$01 "#STR(#PC)" text.

t $8F6B Messaging: "Change Keys" Line 1
@ $8F6B label=Text_Change_1
  $8F6B,$1E,$1D:$01 "#STR(#PC)" text.

t $8F89 Messaging: "Change Keys" Line 2
@ $8F89 label=Text_Change_2
  $8F89,$1E,$1D:$01 "#STR(#PC)" text.

t $8FA7 Messaging: "Change Keys" Line 3
@ $8FA7 label=Text_Change_3
  $8FA7,$14,$13:$01 "#STR(#PC)" text.

t $8FBB Messaging: "Up"
@ $8FBB label=Text_Up
  $8FBB,$03,$02:$01 "#STR(#PC)" text.

t $8FBE Messaging: "Up-Right"
@ $8FBE label=Text_Up_Right
  $8FBE,$09,$08:$01 "#STR(#PC)" text.

t $8FC7 Messaging: "Right
@ $8FC7 label=Text_Right
  $8FC7,$06,$05:$01 "#STR(#PC)" text.

t $8FCD Messaging: "Down-Right"
@ $8FCD label=Text_Down_Right
  $8FCD,$0B,$0A:$01 "#STR(#PC)" text.

t $8FD8 Messaging: "Down"
@ $8FD8 label=Text_Down
  $8FD8,$05,$04:$01 "#STR(#PC)" text.

t $8FDD Messaging: "Down-Left"
@ $8FDD label=Text_Down_Left
  $8FDD,$0A,$09:$01 "#STR(#PC)" text.

t $8FE7 Messaging: "Left"
@ $8FE7 label=Text_Left
  $8FE7,$05,$04:$01 "#STR(#PC)" text.

t $8FEC Messaging: "Up-Left"
@ $8FEC label=Text_Up_Left
  $8FEC,$08,$07:$01 "#STR(#PC)" text.

t $8FF4 Messaging: "Fire"
@ $8FF4 label=Text_Fire
  $8FF4,$0C,$0B:$01 "#STR(#PC)" text.

t $9000 Messaging: "Blank" Text
@ $9000 label=Text_Whitespace_12
  $9000,$0D,$0C:$01 "#STR(#PC)" text.

i $900D

c $900E Yin-yang Controller
N $900E Player 1 yin-yang functionality.
@ $900E label=Yin_Yang_1UP
  $900E,$07 If #R$AA08 is #N$00 then no point was awarded for 1UP. Jump forward to #R$9057.
N $9015 Update 1UP yin-yang total.
  $9015,$05 Add #R$AA08 to #R$AA01 and update the new total at #R$AA01.
N $901A Check if 1UP yin-yang total is now #N$01.
  $901A,$04 #HTML(If the total is not <strong>#N$01</strong> then skip forward to #R$9028.)
  $901E,$09 Call #R$9255 using #R$92AA.
  $9027,$01 Return.
N $9028 Check if 1UP yin-yang total is now #N$02.
@ $9028 label=Yin_Yang_1UP_2
  $9028,$04 #HTML(If the total is not <strong>#N$02</strong> then skip forward to #R$9036.)
  $902C,$09 Call #R$9255 using #R$928A.
  $9035,$01 Return.
N $9036 Check if 1UP yin-yang total is now #N$03.
@ $9036 label=Yin_Yang_1UP_3
  $9036,$04 #HTML(If the total is not <strong>#N$03</strong> then skip forward to #R$904D.)
  $903A,$09 Call #R$9255 using #R$928A.
  $9043,$09 Call #R$9255 using #R$92AA.
  $904C,$01 Return.
N $904D 1UP yin-yang total is #N$04.
@ $904D label=Yin_Yang_1UP_4
  $904D,$09 Call #R$9255 using #R$928A.
  $9056,$01 Return.
N $9057 Player 2 yin-yang functionality.
@ $9057 label=Yin_Yang_2UP
  $9057,$05 #HTML(If #R$AA48 is <strong>#N$00</strong> then no point was awarded for 2UP, if so then return.)
N $905C Update 2UP yin-yang total.
  $905C,$05 Add #R$AA48 to #R$AA41 and update the new total at #R$AA41.
N $9061 Check if 2UP yin-yang total is now #N$01.
  $9061,$04 #HTML(If the total is not <strong>#N$01</strong> then skip forward to #R$906F.)
  $9065,$09 Call #R$9255 using #R$92AA.
  $906E,$01 Return.
N $906F Check if 2UP yin-yang total is now #N$02.
@ $906F label=Yin_Yang_2UP_2
  $906F,$04 #HTML(If the total is not <strong>#N$02</strong> then skip forward to #R$907D.)
  $9073,$09 Call #R$9255 using #R$928A.
  $907C,$01 Return.
N $907D Check if 2UP yin-yang total is now #N$03.
@ $907D label=Yin_Yang_2UP_3
  $907D,$04 #HTML(If the total is not <strong>#N$03</strong> then skip forward to #R$9094.)
  $9081,$09 Call #R$9255 using #R$928A.
  $908A,$09 Call #R$9255 using #R$92AA.
  $9093,$01 Return.
N $9094 2UP yin-yang total is #N$04.
@ $9094 label=Yin_Yang_2UP_4
  $9094,$09 Call #R$9255 using #R$928A.
  $909D,$01 Return.

c $909E New Round
@ $909E label=New_Round
  $909E,$0D Write #N$00 to; #LIST { #R$AA01 } { #R$AA41 } { #R$AA02 } { #R$AA42 } LIST#
  $90AB,$09 Point to #R$B060($B064) and call #R$92E4.
  $90B4,$09 Point to #R$B060($B064) and call #R$92E4.
  $90BD,$09 Point to #R$B060($B064) and call #R$92E4.
  $90C6,$09 Point to #R$B060($B064) and call #R$92E4.
  $90CF,$01 Return.

c $90D0 Intro Music
B $90D0,b$01
@ $90D1 label=Intro_Music
  $90D1,$01 Disable interrupts.
  $90D2,$05 If #R$B2FA is zero then return.
  $90D7,$03 #REGa=#R$90D0.
  $90DA,$02,b$01 Keep only bits 0-4.
  $90DC,$01 #REGh=#REGa.
  $90DD,$02,b$01 Keep only bits 0-2.
  $90DF,$01 #REGl=#REGa.
  $90E0,$04 #REGix=#R$9128
N $90E4 The
@ $90E4 label=Intro_Music_Loop
  $90E4,$03 #REGc=the next note byte from #REGix+#N$00.
  $90E7,$03 If the current note is #N$00 then return.
  $90EA,$02 Move the index onto the next note.
  $90EC,$03 #REGb=the next note byte from #REGix+#N$00.
  $90EF,$02 Move the index onto the next note.
  $90F1,$03 #REGe=the next note byte from #REGix+#N$00.
  $90F4,$02 Move the index onto the next note.
  $90F6,$03 #REGd=the next note byte from #REGix+#N$00.
  $90F9,$02 Move the index onto the next note.
  $90FB
N $9103 Introduce a small delay.
  $9103,$03 #REGbc=#N$0AF4.
@ $9106 label=Intro_Music_Delay
  $9106,$01 Decrease #REGbc by one.
  $9107,$04 Jump back to #R$9106 until #REGbc is zero.
N $910B Jump back to continue playing the music.
  $910B,$02 Jump to #R$90E4.
N $910D Process the note data and create the sounds.
@ $910D label=Intro_Music_Play
  $910D,$01 Stash #REGbc on the stack.
  $910E
@ $9111 label=Intro_Music_Delay_1
  $9111,$01 Decrease #REGbc by one.
  $9112,$04 Jump back to #R$9111 until #REGbc is zero.
  $9119,$01 Restore #REGbc from the stack.
  $911A,$01 But stash a copy of it back on the stack for the next loop.
@ $911B label=Intro_Music_Delay_2
  $911B,$01 Decrease #REGbc by one.
  $911C,$04 Jump back to #R$911B until #REGbc is zero.
  $9120,$01 Restore #REGbc from the stack again.
  $9121,$01 Decrease #REGde by one.
  $9122,$04 Jump back to #R$910D until #REGde is zero.
  $9126,$02 Jump to #R$90E4.
B $9128,$D8,$04
@ $9128 label=Intro_Music_Data

c $9200 Draw Background
@ $9200 label=DrawBackground
R $9200 A Background to display
  $9200,$03 Write #REGa to #R$5F00.
  $9203,$03 Call #R$5F22.
  $9206,$05 Call #R$C203 using #N$48. On return #REGhl=#N$4820.
  $920B,$02 Set a counter of #N$40.
  $920D,$03 #REGde=#R$8000.
@ $9210 label=DrawBackground_Loop
  $9210,$01 Push #REGhl onto the stack.
  $9211,$01 Push #REGde onto the stack.
  $9212,$01 Push #REGbc onto the stack.
  $9213,$05 Copy #N$20 bytes of data from #REGhl to #REGde.
  $9218,$03 Restore #REGbc, #REGde and #REGhl from the stack.
  $921B,$03 Call #R$9229.
  $921E,$01 Stash the counter on the stack.
  $921F,$03 #REGbc=#N($0020,$04,$04).
  $9222,$03 #REGde+=#REGbc.
  $9225,$01 Restore the counter from the stack.
  $9226,$02 Decrease counter by one and loop back to #R$9210 until counter is zero.
  $9228,$01 Return.

c $9229 Screen Address One Pixel Below
@ $9229 label=ScreenPos1PixelBelow
R $9229 HL Current position
R $9229 O:HL Address for new position
N $9229 Calculates the new address for writing a sprite pixel, in a downward direction, taking into consideration the screen memory layout.
  $9229,$01 Increment #REGh by one to move down one pixel on screen.
  $922A,$01 Stash #REGh in #REGa temporarily.
  $922B,$02,b$01 Keep only bits 0-2.
  $922D,$02 If a character line has not been crossed then jump to #R$9239 to return.
  $922F,$04 #REGl+=#N$20.
  $9233,$02 If a new section of the screen has not been crossed, jump to #R$9239 to return.
  $9235,$04 #REGh-=#N$08.
@ $9239 label=ScreenPos1PixelBelow_Return
  $9239,$01 Return.

c $923A
  $9254,$01 Return.

c $9255 Print Yin-Yang To Screen
N $9255 On entry #REGde points to a yin-yang UDG and #REGhl to screen coordinates;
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
@ $9255 label=Yin_Yang_Copy
  $9255,$02 Stash yin-yang UDG and screen coordinates on the stack.
  $9257,$03 Call #R$92CA.
  $925A,$02 Restore yin-yang UDG and screen coordinates from the stack.
  $925C,$01 Keep a reference to #REGhl on the stack as we'll need to refer to it again later.
  $925D,$01 Increase the LSB of #REGhl by one.
  $925E,$07 Add #N($0008,$04,$04) to #REGde and stash it on the stack.
  $9265,$03 Call #R$92CA.
  $926F,$07 Add #N($0008,$04,$04) to #REGde and stash it on the stack.
  $9276,$03 Call #R$92CA.
  $9280,$06 Add #N($0008,$04,$04) to #REGde.
  $9286,$03 Call #R$92CA.
  $9289,$01 Return.
N $928A Full yin-yang UDG.
@ $928A label=Yin_Yang_UDG_Full
B $928A,$20,$08 #UDGARRAY2,scale=4((#PC)-(#PC+28)-8)(full-yin-yang)
N $92AA Half yin-yang UDG.
@ $92AA label=Yin_Yang_UDG_Half
B $92AA,$20,$08 #UDGARRAY2,scale=4((#PC)-(#PC+28)-8)(half-yin-yang)
N $92CA fff
@ $92CA label=Yin_Yang_Copy_Line
  $92CA,$02 Stash #REGde and #REGhl on the stack.
  $92CD,$03 Call #R$C203.
  $92D0,$01 Restore #REGde from the stack.
  $92D7,$02 Set a counter of #N$08.
@ $92D9 label=Yin_Yang_Copy_Loop
  $92D9,$02 Copy a byte from #REGhl to #REGde.
  $92DB,$01 Increase #REGhl by one.
  $92DC,$05 Call #R$9229.
  $92E1,$02 Decrease counter by one and loop back to #R$92D9 until counter is zero.
  $92E3,$01 Return.

c $92E4 Print String
@ $92E4 label=Print_String
N $92E4 #TABLE(default,centre,centre)
.       { =h REGde | =h REGhl }
.       { Memory location of string | X/Y position on screen }
.       TABLE#
@ $92F0 label=Print_String_Loop

c $92FF Expand Time Byte To ASCII
@ $92FF label=Time_Counter
B $92FF,$08,$02 Guessing at the length.
B $9307,$02 Terminator.
N $9309 On entry #REGhl contains the time as the LSB, e.g. for 30s #REGhl will be #N($001E,$04,$04).
@ $9309 label=Process_Time
  $9309,$03 Pushes #REGhl, #REGde and #REGbc onto the stack.
  $930C,$03 Point to #R$92FF.
@ $930F label=Process_Time_Loop
  $930F,$05 Load the next byte pair from the address pointer into #REGbc.
  $9314,$02 Increase the address pointer by one and stash it on the stack for later.
  $9316,$02 Store #N$2F in #REGa.
N $9318 Count "up" from ASCII "0" until the correct representation is reached.
@ $9318 label=Process_Time_Char
  $9318,$01 Increment #REGa by one (so on the first pass #REGa will now contain ASCII "0").
  $9319,$02 Copy the remaining time into #REGde.
  $931B,$01 Adds the remaining time to the 16-bit number held in #REGbc.
  $931C,$02 If the carry flag is set loop back to #R$9318.
  $931E,$01 Swap the #REGde and #REGhl registers.
  $931F,$03 Write the processed ASCII number character to the time print buffer.
  $9322,$02 Increment #REGix by one to process the next character in the time buffer once looped around.
  $9324,$01 Restore the byte pair address pointer from the stack.
  $9325,$03 Loop back to #R$930F until the terminator is reached (#N$FF+#N$01 will set the zero flag).
  $9328,$03 Restores #REGbc, #REGde and #REGhl from the stack.
  $932B,$01 Return.

c $932C Processes The Remaining Time String
N $932C Buffer for processing text output.
@ $932C label=Time_Buffer
T $932C,$06,$05:$01 Guessing at the length.
S $9332,$04 Maybe unused?
  $9336,$01 Push #REGde containing the screen position for printing onto the stack for later.
@ $9336 label=Process_Print_Time
  $9337,$04 Point #REGix at the first character of the time display buffer at #R$932C.
  $933B,$03 Call #R$9309.
  $933E,$06 #REGix points to one byte off the end of the time buffer, write #N$00 as a terminator for the print routine.
  $9344,$01 Fetch the screen position off the stack and store it in #REGhl.
N $9345 The time isn't printed as "00005" so this routine replaces the zeroes with spaces in the time print buffer.
  $9345,$03 Store #R$932C in #REGde.
@ $9348 label=Time_Zero_To_Spaces
  $9348,$01 Grab the next character from the time buffer.
  $9349,$05 If it is not ASCII "0" then jump to #R$9355.
  $934E,$03 Write ASCII "space" (#N$20) to the time buffer location.
  $9351,$01 Move onto the next character.
  $9352,$03 Jump back to #R$9348.
N $9355 If time has run out, show at least an ASCII "0".
@ $9355 label=Time_Check_Last
  $9355,$03 Point to the last digit of the time buffer #R$932C(#N$9330).
  $9358,$06 If it is not an ASCII "space" (#N$20) then jump to #R$9361.
  $935E,$03 Time has run out, so write ASCII "0" to this last character.
N $9361 Send the time buffer to #R$92E4.
@ $9361 label=Print_Time_Screen
  $9361,$06 Point to #R$932C and call #R$92E4.
  $9367,$01 Return.

b $9368
  $9413

c $95D4
  $95D4,$06 Call #R$95E1 using #R$AA16.
  $95DA,$06 Call #R$95E1 using #R$AA56.
  $95E0,$01 Return.
N $95E1 fffff
  $95E1,$01
B $9743,$01
B $9744,$01

c $9745
@ $9745 label=Game_Over
  $9745,$03 Call #R$9C6F.
  $9748,$03 Call #R$9ED2.
  $974B,$03 Call #R$9D29.

  $975C,$05 Write #N$40 to #R$9C29.

  $9768,$04 Write #N$00 to #R$9C29.

  $977C,$0A Clear the yin-yang images by writing #N$00 to #R$AA08 and #R$AA48 and calling #R$900E.
  $9786,$0A Clear the yin-yang images by writing #N$00 to #R$AA01 and #R$AA41 and calling #R$95D4, #R$BF13.

  $9795,$05 Write #N$40 to #R$9C29.

  $97BA,$01 Return.

  $97CA,$01 Return.
  $97CB,$07 If #R$9C2C is not #N$00 then jump to #R$9827.
  $97D4,$08 Write #N$01 to; #LIST { #R$AA46 } { #R$AA06 } LIST#

N $97DC Should we start a 1 player game?
  $97DC,$05 Check if "1" key is pressed.
  $97E1,$02 If it is, jump to #R$97EF.
  $97E3,$02 Take a reading from the kempston joystick port.
  $97E5,$05 If the fire button is not being pressed, jump to #R$9801.
  $97EA,$05 Keep only bit 4 (fire), if it's not being pressed, jump to #R$9801.
N $97EF Starts a 1 player game.
@ $97EF label=Start_1UP
  $97EF,$08 Write #N$01 to; #LIST { #R$9C2C } { #R$AA46 } LIST#
  $97F7,$04 Write #N$00 to; #LIST { #R$AA06 } LIST#
  $97FB,$03 Call #R$909E.
  $97FE,$02 #REGa=#N$80.
  $9800,$01 Return.

N $9801 Should we start a 2 player game?
  $9801,$05 Check if "2" key is pressed.
  $9806,$02 No keys were pressed, continue on to #R$981A.
N $9808 Starts a 2 player game.
@ $9808 label=Start_2UP
  $9808,$05 Write #N$02 to; #LIST { #R$9C2C } LIST#
  $980D,$07 Write #N$00 to; #LIST { #R$AA06 } { #R$AA46 } LIST#
  $9814,$03 Call #R$909E.
  $9817,$02 #REGa=#N$80.
  $9819,$01 Return.

N $981A Should we go to the config page?
@ $981A label=Demo_Configs_Main
  $981A,$05 Check if "0" key is pressed.
  $981F,$02 No keys were pressed, continue on to #R$983D.
  $9821,$03 Call #R$8C54.
  $9824,$02 #REGa=#N$80.
  $9826,$01 Return.

N $9827 Checks if "G" and "H" are being held to quit a game.
@ $9827 label=Check_Quit_Game
  $9827,$05 Check if "H" key is pressed.
  $982C,$02 No keys were pressed, continue on to #R$983D.
  $982E,$05 Check if "G" key is pressed.
  $9833,$02 No keys were pressed, continue on to #R$983D.
  $9835,$04 Write #N$00 to; #LIST { #R$9C2C } LIST#
  $9839,$02 #REGa=#N$80.
  $983C,$01 Return.

c $98BF Print Player Count
@ $98BF label=Print_Player_Count
D $98BF Prints the player count from #R$9C2C, then the text
. at #R$B03E.
  $98BF,$08 Format one byte of the player count into the score buffer.
  $98C7,$03 Terminate the digit and turn a leading zero into a space.
  $98CA,$09 Print that digit at #N($0019,$04,$04).
  $98D3,$09 Print #R$B03E at #N$0319.
  $98DC,$01 Return.

b $98DD
D $98DD Read by #R$98A0. The index runs from #N$00 to #N($1F),
. and the same index is also used #N$21 bytes further on.
  $98DD,$43

c $9920
  $9920,$01

g $9C28

g $9C29

g $9C2A

g $9C2B

g $9C2C Number of players.
@ $9C2C label=Num_Players

g $9C2D

c $9C2E Game Entry Point
@ $9C2E label=Game_Start
  $9C2E,$01 Disable interrupts.
  $9C2F,$04 Set border colour to #COLOUR$05.
. #TABLE(default,centre,centre,centre,centre)
. { =h Value | =h Ink | =h Paper | =h Bright }
. { #N$05 | #N$05 | #N$00 | #N$00 }
. TABLE#
  $9C33,$04 Set the stack pointer to #N$5BFF.
  $9C37,$03 Call #R$B138.

  $9C3A,$0B Copies a large chunk of code from #N$6000 to #N$5F00. See the .t2s file.
  $9C45,$0B Write #N($0000,$04,$04) to; #LIST { #R$C423 } { #R$C425 } LIST#
  $9C50,$03 Jump to #R$AC05.

c $9C53 Read Key Input
N $9C53 Annotated by Stephen Jones; Spectrum Discovery Club.
@ $9C53 label=Keyboard_Test
  $9C53,$01 Key to test in #REGc.
  $9C54,$02 Mask bits d0-d2 for row.
  $9C56,$01 In range 1-8.
  $9C57,$01 Place in #REGb.
  $9C58,$06 Divide #REGc by #N$08 to find position within row.
  $9C5E,$02 Only #N$05 keys per row.
  $9C60,$01 Subtract position.
  $9C61,$01 Put into #REGc.
  $9C62,$02 High byte of port to read.
  $9C64,$01 Rotate into position.
@ $9C64 label=Keyboard_Find_Row
  $9C65,$02 Repeat until we've found the relevant row.
  $9C67,$02 Read port (#REGa=high, 254=low).
  $9C69,$01 Rotate bit out of result.
@ $9C69 label=Keyboard_Rotate_Loop
  $9C6A,$01 Loop counter.
  $9C6B,$02 Repeat until bit for position in carry flag.
  $9C6D,$01 Return.

u $9C6E

c $9C6F
  $9C6F,$05 Return if #R$9C2B is not zero.
  $9C74,$08 Return if #R$AA03 or #R$AA43 is not zero.
  $9C7C,$06 Return if #R$AA04 is #N$17.
  $9C82,$05 Decrease #R$9CA6 by one, return if it is not zero.
  $9C87,$02 Write #N$0D to; #LIST { #R$9CA6 } LIST#
  $9C89,$05 Call #R$9CA0 and jump to #R$9C93 if it is not zero.
  $9C8E,$05 Write #N$01 to; #LIST { #R$9C2B } LIST#

c $9C93 Print Remaining Time
@ $9C93 label=Print_Time
  $9C93,$06 Stores #R$9CA5 as the LSB in #REGhl.
  $9C99,$03 Store #N$0B00 in #REGde for the screen position.
  $9C9C,$03 Call #R$9336.
  $9C9F,$01 Return.

c $9CA0 Countdown Time
@ $9CA0 label=Time_Tick
  $9CA0,$05 Decrease #R$9CA5 by 1 and return.

g $9CA5 Time
@ $9CA5 label=Time

c $9CA6
  $9CAD,$2B Write #N$00 to; #LIST
. { #R$9C2B }
. { #R$9CA7 }
. { #R$AA4D }
. { #R$AA0D }
. { #R$AA03 }
. { #R$AA43 }
. { #R$AA16 }
. { #R$AA56 }
. { #R$AA17 }
. { #R$AA0B }
. { #R$AA4B }
. { #R$AA09 }
. { #R$AA49 }
. { #R$9C28 }
. LIST#
  $9CD8,$05 Write #N$20 to; #LIST { #R$AA19 } LIST#
  $9CDD,$05 Write #N$3C to; #LIST { #R$AA59 } LIST#
  $9CE2,$08 Write #N$7A to; #LIST { #R$AA18 } { #R$AA58 } LIST#
  $9CEA,$14 Write #N$17 to; #LIST
. { #R$AA0C }
. { #R$AA4C }
. { #R$AA05 }
. { #R$AA45 }
. { #R$AA04 }
. { #R$AA44 }
. LIST#
  $9CFE,$08 Write #N$01 to; #LIST { #R$AA0A } { #R$AA4A } LIST#
  $9D06,$05 Write #N$01 to #R$AA57.
  $9D0B,$03 Call #R$AADC.
  $9D0E,$03 Call #R$AB0A.
  $9D11,$03 Call #R$A402.
  $9D14,$03 Call #R$AAF3.
  $9D17,$03 Call #R$AB16.
  $9D1A,$03 Call #R$AB22.
  $9D1D,$03 Call #R$AB50.
  $9D20,$03 Call #R$A402.
  $9D23,$03 Call #R$AB39.
  $9D26,$03 Call #R$AB5C.

c $9ED2

c $A3FF Random Number
D $A3FF Semi-random number generator using the refresh register.
@ $A3FF label=Random_Number
  $A3FF #REGa=0-127 (the contents of the refresh register).
  $A401,$01 Return.

c $A402

c $A647 New High Score?
N $A647 Check if either player has broken the high score.
@ $A647 label=Check_HighScore
  $A647,$03 #REGhl=#R$B035(high score).
  $A64A,$03 #REGde=#R$B02F(1UP score)
N $A64D If this is not a two player game then we skip forward to #R$A679 to only test for the 1UP score.
  $A64D,$05 Check #R$9C2C; is this a 2 player game?
  $A652,$02 If not, jump to #R$A679.
N $A654 #R$A6B6 mirrors #R$9C2C here. todo: why?
  $A654,$03 Store #N$02 at #R$A6B6.
N $A657 Check 2UP score.
  $A657,$06 #REGhl=#R$B032 and call #R$A697.
  $A65D,$02 Jump to #R$A669 if this is not a new high score.
N $A65F Overwrite the high score with the 2UP score.
  $A65F,$05 Copy the 2UP score over the current #R$B035.
  $A664,$03 #REGde=#R$B02F(2UP score)
  $A667,$02 Jump to #R$A676.
N $A669 Checks if all three digits changed. todo: why?
@ $A669 label=Check_HighScore_Changes
  $A669,$05 Check #R$A6B7; are there three digit changes?
  $A66E,$02 Store #N$01 at #R$A6B6 (skips forward to #R$A673).
N $A672 Else reset #R$A6B6.
  $A672,$04 Write #N$00 to #R$A6B6.
@ $A673 label=HighScore_Write_A6B6
N $A676 Resets #REGhl with #R$B038 so the 1UP score can also be tested.
@ $A676 label=Check_HighScore_Restore
  $A676,$03 #REGhl=#R$B038.
@ $A679 label=Check_HighScore_1UP
  $A679,$03 Call #R$A697.
  $A67C,$01 Return if this is not a new high score.
N $A67D Overwrite the high score with the 1UP score.
  $A67D,$01 Stash the high score memory address temporarily.
  $A67E,$06 Overwrite the high score.
  $A684,$01 Restore the high score memory address to #REGhl.

c $A685 Print Hi-Score
@ $A685 label=Print_HighScore
  $A685,$02 Set a counter = #N$03 digits.
  $A687,$03 Call #R$AFDA.
  $A68A,$03 Call #R$AFED.
  $A68D,$09 Point to #R$B024 and call #R$92E4.
  $A696,$01 Return.

c $A697 Check Player Score Against High Score
@ $A697 label=Is_HighScore
  $A697,$05 Write #N$00 to #R$A6B7.
  $A69C,$02 Stash the high score and player score positions on the stack.
  $A69E,$02 Set the counter to #N$03 for the three score digits.
@ $A6A0 label=Is_HighScore_Loop
  $A6A0,$01 Fetch the score digit.
  $A6A1,$01 Compare the score digit against the high score.
  $A6A2,$02 If the the high score is higher, jump to #R$A6B3.
  $A6A4,$02 If the high score is lower skip ahead to #R$A6AD.
  $A6A6,$07 Increase #R$A6B7 by one.
@ $A6AD label=Is_HighScore_Skip
  $A6AD,$02 Move onto the next digits for both the player score and high score.
  $A6AF,$02 Decrease counter by one and loop back to #R$A6A0 until counter is zero.
  $A6B1,$02 Sets then clears the carry flag.
@ $A6B3 label=Is_HighScore_Return
  $A6B3,$02 Restore high score and player score positions from the stack.
  $A6B5,$01 Return.

g $A6B6
g $A6B7

g $AA00

g $AA01 1UP Yin-yang count.
@ $AA01 label=P1_Yin_Yang
B $AA01,$01
B $AA02,$01

B $AA04,$01

g $AA06 Demo Mode
B $AA06,$01
@ $AA06 label=Is_Demo_Mode

B $AA08,$01
@ $AA08 label=P1_Points_Awarded
B $AA0A,$01
B $AA0B,$01
B $AA0D,$01
B $AA16,$01
B $AA18,$01
B $AA3C,$01

g $AA40

g $AA41
@ $AA41 label=P2_Yin_Yang
B $AA41,$01

B $AA42,$01
B $AA44,$01
B $AA45,$01
B $AA46,$01
B $AA48,$01
@ $AA48 label=P2_Points_Awarded
B $AA4A,$01
B $AA4B,$01
B $AA4D,$01
B $AA56,$01
B $AA58,$01
B $AA77,$01
B $AA80,$01
@ $AA80 label=Also_Rank
B $AA8B,$01

t $AA9C Messaging: Display Text
  $AA9D,$04 "DEMO" text.
  $AAA1,$06 "PLAYER" text.
  $AAA7,$06 "NOVICE" text.
  $AAAE,$08,$02 numeric suffixes.
  $AAB7,$03 "DAN" text.
  $AABA,$08 "JOYSTICK" text.
  $AAC2,$08 "KEYBOARD" text.
  $AACC,$0C Whitespace?

c $AADC
  $AADC,$0B Copies #N$1A bytes of data from #R$AA00 to #R$A5F1.
  $AAE7,$0B Copies #N$1A bytes of data from #R$AA40 to #R$A62B.
  $AAF2,$01 Return.

  $AAF3,$0B Copies #N$1A bytes of data from #R$A5F1 to #R$AA00.
  $AAFE,$0B Copies #N$1A bytes of data from #R$A62B to #R$AA40.
  $AB09,$01 Return.

  $AB0A,$0B Copies #N$12 bytes of data from #R$AA8B to #R$A60B.
  $AB15,$01 Return.

  $AB16,$0B Copies #N$12 bytes of data from #R$A60B to #R$AA8B.
  $AB21,$01 Return.

  $AB22,$0B Copies #N$1A bytes of data from #R$AA40 to #R$A5F1.
  $AB2D,$0B Copies #N$1A bytes of data from #R$AA00 to #R$A62B.
  $AB38,$01 Return.

  $AB39,$0B Copies #N$1A bytes of data from #R$A5F1 to #R$AA40.
  $AB44,$0B Copies #N$1A bytes of data from #R$A62B to #R$AA00.
  $AB4F,$01 Return.

  $AB50,$0B Copies #N$12 bytes of data from #R$AA77 to #R$A60B.
  $AB5B,$01 Return.

  $AB5C,$0B Copies #N$12 bytes of data from #R$A60B to #R$AA77.
  $AB67,$01 Return.

c $AB70 Demo Mode
@ $AB70 label=Demo_Mode
  $AB70,$01 #REGa=#N$00
  $AB71,$06 Write #N$00 to; #LIST { #R$B05F } { #R$9C2C } LIST#
N $AB77 Get a random number #REGa between #N$07 and #N$0A.
  $AB77,$03 Call #R$A3FF.
  $AB7A,$02,b$01 Keep only bits 0-1.
  $AB7C,$02 #REGa+=#N$07.
  $AB7E,$03 Write #REGa to #R$AA94.
N $AB81 Get another random number #REGa between #N$07 and #N$0A.
  $AB81,$03 Call #R$A3FF.
  $AB84,$02,b$01 Keep only bits 0-1.
  $AB86,$02 #REGa+=#N$07.
  $AB88,$03 Write #REGa to #R$AA80.
  $AB8B,$08 Write #N$01 to; #LIST { #R$AA46 } { #R$AA06 } LIST#
N $AB93 Demo mode always uses background #2.
  $AB93,$04 Write #N$02 to; #LIST { #R$AF34 } LIST#
  $AB97,$03 #REGa=#R$AF34.
  $AB9A,$03 Call #R$9200.
N $AB9D Print "#STR$B039" to the screen.
  $AB9D,$09 Point to #R$B039 and call #R$92E4.
N $ABA6 Print the current high score to the screen.
  $ABA6,$06 Point to #R$B035 and call #R$A685.
  $ABAC,$03 Call #R$909E.
  $ABAF,$03 Call #R$AEF8.

  $ABB2,$04 Write #N$00 to #R$9C2B.
  $ABB6,$03 Call #R$ABC8.

  $ABBB,$03 Call #R$AF27.
  $ABBE,$04 Point to #R$B05F and increment it by 1.
  $ABC2,$05 If this value is not #N$04 then jump to #R$AB97.
  $ABC7,$01 Return.

c $ABC8
  $ABC8,$03 Call #R$AE26.
  $ABCB,$01
  $ABCC,$01
  $ABCD,$03 Call #R$AF01.

  $ABE9,$01 Return.

c $AC05 Main Game Loop
@ $AC05 label=Main_Game
  $AC05,$04 Writes #N$00 to #R$9C2C - this signifies we're in "demo mode".
@ $AC09 label=Main_Game_Loop
  $AC09,$09 Point to #R$B060 and call #R$92E4.
  $AC12,$09 Point to #R$B060 and call #R$92E4.
  $AC1B,$09 Point to #R$B039 and call #R$92E4.
  $AC24,$03 Call #R$AB70.
  $AC27,$06 If #R$9C2C is still zero, loop back round to #R$AC09.
  $AC2D,$04 If #R$9C2C is #N$01, then jump to #R$AC3E.
  $AC31,$03 Else, call #R$AD9C.
  $AC34,$02 Loop back round to #R$AC09.
@ $AC36 label=Main_Game_Start_1UP
  $AC36,$03 Call #R$AC3E.
  $AC39,$03 Call #R$A647.
  $AC3C,$02 Loop back round to #R$AC09.

c $AC3E Start 1UP Game
@ $AC3E label=Start_1UP_Game
  $AC3E,$10 Write #N$00 to; #LIST { #R$AA80 } { #R$B05F } { #R$AA06 } { #R$AA08 } { #R$AA48 } LIST#
  $AC4E,$07 Write #N$01 to; #LIST { #R$AF35 } { #R$AA46 } LIST#
  $AC55,$07 Write #N$02 to; #LIST { #R$AA3C } { #R$AF34 } LIST#
  $AC5C,$03 Call #R$AF0B.
  $AC5F,$06 If #R$AF35 is zero, jump to #R$AC9D.
  $AC65,$01 Decrease #REGa by one.
  $AC66,$03 Write #REGa to #R$AF35.
  $AC69,$03 Call #R$90D1.
  $AC6C,$03 #REGa=#R$AF34.
  $AC6F,$03 Call #R$9200.
  $AC72,$02 #REGb=#N$00.
  $AC74,$03 Call #R$AF52.
  $AC77,$03 Call #R$98BF.
  $AC7A,$06 Point to #R$B035 and call #R$A685.

  $AC91,$09 Point to #R$B024 and call #R$92E4.
  $AC9A,$03 Call #R$AEBF.

  $ACE8,$08 Write #N$19 to; #LIST { #R$AA0C } { #R$AA4C } LIST#
  $ACF0,$13 Write #N$00 to; #LIST { #R$AA0D } { #R$AA0B } { #R$AA4B } { #R$AA16 } { #R$AA56 } { #R$AA0D } LIST#
  $AD03,$08 Write #N$7A to; #LIST { #R$AA18 } { #R$AA58 } LIST#

  $AD0B,$03 Call #R$95D4.
  $AD0E,$03 Call #R$BF13.

  $AD2B,$02 Check if player 1 has 4 points.

  $AD32,$02 Check if player 2 has 4 points.

c $AD9C Start 2UP Game
@ $AD9C label=Start_2UP_Game
  $AD9C,$10 Write #N$00 to; #LIST { #R$B05F } { #R$AA06 } { #R$AA46 } { #R$AA08 } { #R$AA48 } LIST#
  $ADAC,$05 Write #N$02 to #R$AF34.
  $ADB1,$03 Call #R$90D1.
  $ADB4,$03 Call #R$909E.
  $ADB7,$03 Call #R$AF0B.
  $ADBA,$03 #REGa=#R$AF34.
  $ADBD,$03 Call #R$9200.
  $ADC0,$03 Call #R$98BF.
  $ADC3,$02 #REGb=#N$00.
  $ADC5,$03 Call #R$AF52.
  $ADC8,$02 #REGb=#N$00.
  $ADCA,$03 Call #R$AF97.
  $ADCD,$03 #REGhl=#R$B038.
  $ADD0,$03 Call #R$A685.
  $ADD3,$03 Call #R$98BF.
  $ADD6,$03 Call #R$AEF8.
  $ADD9,$04 Write #N$00 to #R$9C2B.
  $ADDD,$03 Call #R$AE14.

  $AE25,$01 Return.

c $AE26
  $AE26,$03 Call #R$9CA8.
  $AE29,$03 Call #R$9745.

  $AE2E,$03 #REGa=#R$AA44.

  $AE35,$03 #REGa=#R$AA04.

  $AE51,$04 Write #N$00 to #R$C427.
  $AE55,$02 Jump to #R$AE5C.
  $AE57,$05 Write #N$01 to #R$C427.
  $AE5C,$05 Return if #R$9C28 is not zero.
  $AE61,$06 Jump to #R$AE29 if #R$9C2B is not zero.
  $AE67,$08 Write #N$1C to; #LIST { #R$AA0C } { #R$AA4C } LIST#
  $AE6F,$03 Call #R$ACF0.
  $AE72,$03 Call #R$AF1A.
  $AE75,$03 Call #R$AF1A.
  $AE78,$01 Return.

c $AEBF Print The Current Dan (or "NOVICE") Message
@ $AEBF label=Show_Rank
N $AEBF Should this be a Dan, or just "novice"?
  $AEBF,$06 Grab #R$B05F.
  $AEC5,$02 Mask bits d0-d4.
  $AEC7,$02 If the rank is higher than zero jump to #R$AED0.
  $AEC9,$06 Point to #R$B045 and call #R$92E4.
  $AECF,$01 Return.
@ $AED0 label=Rank_Is_Dan
N $AED0 Handle "ST" suffix.
  $AED0,$07 Use #R$B04D if this is the "1st" Dan.
N $AED7 Handle "ND" suffix.
  $AED7,$07 Use #R$B050 if this is the "2nd" Dan.
N $AEDE Handle "RD" suffix.
  $AEDE,$07 Use #R$B053 if this is the "3rd" Dan.
N $AEE5 Handle "TH" suffix.
  $AEE5,$03 Else use #R$B056 for every"th"ing else.
@ $AEE8 label=Print_Rank
N $AEE8 Print the result to screen.
  $AEE8,$06 Call #R$92E4.
  $AEEE,$09 Point to #R$B059 and call #R$92E4.
  $AEF7,$01 Return.

c $AEF8 Initialise Time Counter
@ $AEF8 label=Init_Time
  $AEF8,$05 Write #N$1E (30 seconds) to #R$9CA5.
  $AEFD,$03 Call #R$9C93.
  $AF00,$01 Return.

c $AF01
  $AF0A,$01 Return.

c $AF0B Reset Score
@ $AF0B label=Reset_Score
  $AF0B,$0E Writes #N$00 to the memory locations between #R$B02C(#N$B02D)-#N$B032.
  $AF19,$01 Return.

c $AF1A Count Delay
@ $AF1A label=Count_Delay
D $AF1A Counts a delay up to zero. A delay of zero waits
. for #N$10000 steps.
  $AF1A,$03 Start the delay from zero.
N $AF1D The supplied delay is counted up from here.
@ $AF1D label=Count_Delay_Loop
R $AF1D BC Delay, counted up until it reaches zero
  $AF1D,$03 Read one byte through #REGix and ignore it.
  $AF20,$03 Count the low byte up and repeat until it wraps.
  $AF23,$03 Count the high byte up and repeat until it wraps.
  $AF26,$01 Return.

c $AF27 Advance Background
@ $AF27 label=Advance_Background
D $AF27 Moves #R$AF34 on by one, wrapping #N$04 back to #N$01.
  $AF27,$04 Advance #R$AF34.
  $AF2B,$04 Return if the background has not reached #N$04.
  $AF2F,$03 Write #N$01 to #R$AF34.
  $AF32,$01 Return.

g $AF33
B $AF33

g $AF34 Current Background
@ $AF34 label=Current_Background
D $AF34 The background drawn by #R$9200. It is #N($01), #N($02)
. or #N($03), and #R$AF27 steps it on, wrapping #N$04 to #N$01.
B $AF34,$01

g $AF35
B $AF35

c $AF36
  $AF36,$08 Jump to #R$AF7D if #R$AA08 is zero.
  $AF3E,$03 #REGhl=#R$B00B
  $AF41,$06 #REGbc=#N$AA3F.

  $AF52,$01 fff
  $AF53,$03 #REGhl=#R$AA02
  $AF56,$01
  $AF58,$03 #R$B02C($B02D).
  $AF5B,$03 Call #R$AFC2.
  $AF5E,$04 Write #N$00 to; #LIST { #R$AA08 } LIST#
  $AF62,$06 Return if #R$9C2C is zero.

N $AF68 Player 1 display score.
  $AF68,$03 Point to #R$B02F.
  $AF6B,$02 Set a counter of #N$03.
  $AF6D,$03 Call #R$AFDA.
  $AF70,$03 Call #R$AFED.
  $AF73,$09 Point to #R$B024 and call #R$92E4.
  $AF7C,$01 Return.

N $AFAD Player 2 display score.
  $AFAD,$03 Point to #R$B032.
  $AFB0,$02 Set a counter of #N$03.
  $AFB2,$03 Call #R$AFDA.
  $AFB5,$03 Call #R$AFED.
  $AFB8,$09 Point to #R$B024 and call #R$92E4.
  $AFC1,$01 Return.

N $AFC2 Calculate score.
  $AFD9,$01 Return.

c $AFDA
@ $AFDA label=Populate_Score_Buffer
  $AFDA,$03 Point to #R$B024.
  $AFDD,$01 Stores the contents of #REGhl in the accumulator.
@ $AFDD label=Score_Buffer_Loop
  $AFDE,$04 Move bits 4 and 5 into bits 0 and 1.
  $AFE2,$03 Call #R$B004.
  $AFE5,$01 Stores the contents of #REGhl in the accumulator.
  $AFE6,$03 Call #R$B004.
  $AFE9,$01 Decrease #REGhl by one.
  $AFEA,$02 Decrease counter by one and loop back to #R$AFDD until counter is zero.
  $AFEC,$01 Return.

N $AFED Writes "00" to the end of the score.
@ $AFED label=Write_00
  $AFED,$02 #REGa="0" (ASCII zero for display).
  $AFEF,$04 Write "0" to #REGde, increment #REGde by 1, write "0" to #REGde, increment #REGde by 1.
  $AFF3,$02 Writes #N$00 to #REGde (used as a terminator).
@ $AFF3 label=Zero_To_Space
  $AFF5,$03 Point to #R$B024.
  $AFF8,$02 Set a counter of #N$07.
@ $AFFA label=Zero
  $AFFA,$01 Fetch the score character.
  $AFFB,$03 If it is not ASCII "0" then return.
  $AFFE,$02 Overwrite the character with #N$20 (ASCII space for display).
  $B000,$01 Move onto next character.
  $B001,$02 Decrease counter by one and loop back to #R$AFFA until counter is zero.
@ $B001 label=Zero_Loop
  $B003,$01 Return.
N $B004 Convert a single number into ASCII ready for printing to the screen.
@ $B004 label=Convert_ASCII
  $B004,$05 Store the ASCII representation of the number at #REGde
.           (it adds ASCII "0") so for example 1 ends up being
.           1 + #N$30 = #N$31 (e.g. "1" in ASCII).
  $B009,$01 Then increase #REGde by one for the next digit.
  $B00A,$01 Return.

b $B00B

t $B024 Messaging: Score Buffer
  $B024,$08 Score text buffer.
@ $B024 label=Score_Buffer

B $B02C,$03 XXXXX
@ $B02C label=XXXXX
B $B02F,$03 Score Player 1
@ $B02F label=Score_P1
B $B032,$03 Score Player 2
@ $B032 label=Score_P2
B $B035,$03 Hi-Score (defaults to 1000).
@ $B035 label=Hi_Score

t $B039 Messaging: "Demo"
@ $B039 label=Text_Demo
  $B039,$05,$04:$01 "#STR(#PC)" text.

t $B03E Messaging: "Player"
@ $B03E label=Text_Player
  $B03E,$07,$06:$01 "#STR(#PC)" text.

t $B045 Messaging: "Novice"
@ $B045 label=Text_Novice
  $B045,$08,$07:$01 "#STR(#PC)" text.

t $B04D Messaging: Suffixes
@ $B04D label=Text_ST_Suffix
  $B04D,$03,$02:$01 "#STR(#PC)" numeric suffix.
@ $B050 label=Text_ND_Suffix
  $B050,$03,$02:$01 "#STR(#PC)" numeric suffix.
@ $B053 label=Text_RD_Suffix
  $B053,$03,$02:$01 "#STR(#PC)" numeric suffix.
@ $B056 label=Text_TH_Suffix
  $B056,$03,$02:$01 "#STR(#PC)" numeric suffix.

t $B059 Messaging: "Dan"
@ $B059 label=Text_Dan
  $B059,$05,$04:$01 "#STR(#PC)" text.

g $B05E Current Rank
@ $B05F label=Current_Rank
B $B05F,$01 Current rank (0=novice, 1 or more=Dan rank).

t $B060 Messaging: "Whitespace"
@ $B060 label=Text_Whitespace_9
  $B060,$0A,$09:$01 Whitespace?

b $B06A

c $B138 Game Initialisation
@ $B138 label=Game_Initialisation
  $B138,$05 Write #N$01 to #R$B153.
  $B13D,$06 Write #N$FFFF to #R$B151.
  $B143,$01 Return.

b $B144 Sound Effects
@ $B144 label=Sound_Effects
D $B144 The six effect addresses, then the bytes the effects share.
W $B144,$0C One address per effect. The first effect is first.
N $B150 Cleared by #R$B15A once the effect has been played.
@ $B150 label=Sound_Effect
  $B150,$01 Effect number still to play. #N$00 means none.
N $B151 Pause length. A copy is counted down by #R$B2F0,
. and #R$B138 leaves #N$FFFF here.
@ $B151 label=Sound_Delay_Count
W $B151,$02
N $B153 Low byte of the pulse delay. #R$B2D7 shifts it right.
@ $B153 label=Sound_Shift
  $B153,$01
N $B154 Combined into that low byte. It is rotated with
. #R$B155 to build the bit shifted into #R$B153.
@ $B154 label=Sound_Shift_Middle
  $B154,$01
N $B155 Mixed with #R$B154 when that bit is built.
@ $B155 label=Sound_Shift_High
  $B155,$01
N $B156 Where a tone stops reading delay bytes.
@ $B156 label=Sound_Tone_End
W $B156,$02
N $B158 Applied to each delay byte before it is used.
@ $B158 label=Sound_Tone_Mask
  $B158,$01
N $B159 Speaker and border bits, the same value as #R$90D0.
. Keeping bits 0-4 turns the speaker on. Keeping bits 0-2
. turns the speaker off. The border colour stays put.
@ $B159 label=Sound_Speaker
  $B159,$01

c $B15A Dispatch Sound
@ $B15A label=Dispatch_Sound
D $B15A Plays the effect for the effect number when #R$B2FA is
. on, then clears #R$B150. #N$00 plays nothing.
R $B15A A Effect number, or #N$00 to play nothing
  $B15A,$02 Return if the effect number is zero.
  $B15C,$07 Return if #R$B2FA is off, keeping the effect number.
  $B163,$09 Point at this effect in #R$B144. Effect #N$01 is
. the first address.
  $B16C,$04 Read the effect address.
  $B170,$03 Call the effect.
  $B173,$04 Write #N$00 to #R$B150.
  $B177,$01 Return.
N $B178 Called so the effect returns to the clear above.
@ $B178 label=Dispatch_Sound_Jump
  $B178,$01 Jump to the effect.

c $B179 Play Quick Sweep
@ $B179 label=Play_Quick_Sweep
D $B179 A long run of delay bytes through #R$B25B, from
. #N($000A,$04,$04) up to #N$0400. Bits 0-6 of each byte
. are kept.
  $B179,$08 Mask bits 0-6, from #N($000A,$04,$04) to #N$0400.
  $B181,$03 Call #R$B25B.
  $B184,$01 Return.

c $B185 Play Slow Sweep
@ $B185 label=Play_Slow_Sweep
D $B185 A long run of delay bytes through #R$B297, from
. #N($000A,$04,$04) up to #N$0300. Only bits 0-5 of each
. byte are kept.
  $B185,$08 Mask bits 0-5, from #N($000A,$04,$04) to #N$0300.
  $B18D,$03 Call #R$B297.
  $B190,$01 Return.

c $B191 Play Short Burst
@ $B191 label=Play_Short_Burst
D $B191 #N$40 delay bytes through #R$B297, from
. #N($00C0,$04,$04) up to #N$0100. Only bits 0-5 of each
. byte are kept.
  $B191,$08 Mask bits 0-5, from #N($00C0,$04,$04) to #N$0100.
  $B199,$03 Call #R$B297.
  $B19C,$01 Return.

c $B19D Play Pulse
@ $B19D label=Play_Pulse
D $B19D Three bursts of pulses. The first burst is the
. quickest. Later bursts wait longer, and their delay can
. run for an extra #N$0100 counts.
  $B19D,$03 #N$03 rounds of #N$08 pulses at the quickest gap.
N $B1A0 The round count and the pulse count survive the clicks.
@ $B1A0 label=Play_Pulse_Round
  $B1A0,$01 Stash the round count and the pulse count on the stack.
N $B1A1 Speaker on, wait, speaker off, wait.
@ $B1A1 label=Play_Pulse_Click
  $B1A1,$03 Speaker on, and collect a delay.
  $B1A4,$02 Drop the high byte, so only the low byte is waited.
N $B1A6 Wait out the speaker-on time.
@ $B1A6 label=Play_Pulse_On
  $B1A6,$01 Decrease that time by one.
  $B1A7,$04 Jump back to #R$B1A6 until the speaker-on time has run out.
  $B1AB,$03 Speaker off, and collect another delay.
  $B1AE,$02 Drop the high byte of the speaker-off time too.
N $B1B0 Wait out the speaker-off time.
@ $B1B0 label=Play_Pulse_Off
  $B1B0,$01 Decrease the speaker-off time by one.
  $B1B1,$04 Jump back to #R$B1B0 until the speaker-off time has run out.
  $B1B5,$03 Decrease the pulse count and repeat until none remain.
  $B1B8,$01 Restore the quickest burst's counts from the stack.
  $B1B9,$03 Decrease the round count and repeat until none remain.
N $B1BC Same shape of burst, with a longer gap. The high byte of
. each delay is kept, so it may add #N$0100 counts.
  $B1BC,$03 #N$02 rounds of #N$08 pulses.
@ $B1BF label=Play_Pulse_Slow_Round
  $B1BF,$01 Stash the middle burst's counts on the stack.
@ $B1C0 label=Play_Pulse_Slow_Click
  $B1C0,$03 Speaker on for the longer gap, and collect a delay.
N $B1C3 One idle instruction makes this gap longer than #R$B1A6.
@ $B1C3 label=Play_Pulse_Slow_On
  $B1C3,$02 Decrease the speaker-on time, then idle once.
  $B1C5,$04 Jump back to #R$B1C3 until this longer on-time has run out.
  $B1C9,$03 Speaker off for the longer gap, and collect a delay.
@ $B1CC label=Play_Pulse_Slow_Off
  $B1CC,$02 Decrease the speaker-off time, then idle once.
  $B1CE,$04 Jump back to #R$B1CC until this longer off-time has run out.
  $B1D2,$03 Decrease the pulse count and repeat the longer click.
  $B1D5,$01 Restore the middle burst's counts from the stack.
  $B1D6,$03 Decrease the round count and repeat the longer round.
N $B1D9 The last burst. Each wait idles for #N$03 instructions,
. the longest gap of the three.
  $B1D9,$03 Another #N$02 rounds of #N$08 pulses.
@ $B1DC label=Play_Pulse_Slowest_Round
  $B1DC,$01 Stash the slowest burst's counts on the stack.
@ $B1DD label=Play_Pulse_Slowest_Click
  $B1DD,$03 Speaker on for the longest gap, and collect a delay.
N $B1E0 #N$03 idle instructions make this the longest on-time.
@ $B1E0 label=Play_Pulse_Slowest_On
  $B1E0,$01 Decrease the longest speaker-on time by one.
  $B1E1,$03 Idle for #N$03 instructions while the speaker is on.
  $B1E4,$04 Jump back to #R$B1E0 until the longest on-time has run out.
  $B1E8,$03 Speaker off for the longest gap, and collect a delay.
@ $B1EB label=Play_Pulse_Slowest_Off
  $B1EB,$01 Decrease the longest speaker-off time by one.
  $B1EC,$03 Idle for #N$03 instructions while the speaker is off.
  $B1EF,$04 Jump back to #R$B1EB until the longest off-time has run out.
  $B1F3,$03 Decrease the pulse count and repeat the longest click.
  $B1F6,$01 Restore the slowest burst's counts from the stack.
  $B1F7,$03 Decrease the round count and repeat the slowest round.
  $B1FA,$01 Return.

c $B1FB Play Two Tones
@ $B1FB label=Play_Two_Tones
D $B1FB Two short runs through #R$B297, each #N$40 bytes long,
. with every bit of the delay byte kept. A pause separates
. the runs.
  $B1FB,$08 First run, every bit kept, from #N($00E0,$04,$04) to #N$0120.
  $B203,$03 Call #R$B297.
  $B206,$06 Write #N$2000 to #R$B151.
  $B20C,$03 Wait out the pause.
  $B20F,$06 Write #N$FFFF to #R$B151.
  $B215,$08 Second run, every bit kept, from #N$03C0 to #N$0400.
  $B21D,$03 Call #R$B297 again.
  $B220,$01 Return.

c $B221 Play Long Burst
@ $B221 label=Play_Long_Burst
D $B221 #N$80 delay bytes through #R$B297, from #N($0080,$04,$04)
. up to #N$0100. Only bits 0-5 of each byte are kept.
  $B221,$08 Mask bits 0-5, from #N($0080,$04,$04) to #N$0100.
  $B229,$03 Call #R$B297.
  $B22C,$01 Return.

c $B22D Output Speaker
@ $B22D label=Output_Speaker
D $B22D Turns the speaker on from #R$B159 and builds a delay
. from #R$B153 and #R$B154.
R $B22D O:C Low byte of the delay
R $B22D O:B High byte of the delay, #N$00 or #N$01
  $B22D,$03 Read #R$B159.
  $B230,$02,b$01 Keep only bits 0-4.
  $B232,$02 Speaker on. The border colour is left as it is.
  $B234,$03 Shift the delay bytes for the next pulse.
  $B237,$04 Start the delay from #R$B153.
  $B23B,$05 Combine #R$B154 into the low byte.
  $B240,$02,b$01 Keep only bit 0.
  $B242,$01 That bit is the high byte of the delay.
  $B243,$01 Return.

c $B244 Mute Speaker
@ $B244 label=Mute_Speaker
D $B244 Turns the speaker off from #R$B159 and builds a delay
. from #R$B153 and #R$B154.
R $B244 O:C Low byte of the delay
R $B244 O:B High byte of the delay, #N$00 or #N$01
  $B244,$03 Read #R$B159.
  $B247,$02,b$01 Keep only bits 0-2.
  $B249,$02 Speaker off. The border colour is left as it is.
  $B24B,$03 Shift the delay bytes for the next pulse.
  $B24E,$04 Start the delay from #R$B153.
  $B252,$05 Combine #R$B154 into the low byte.
  $B257,$02,b$01 Keep only bit 0.
  $B259,$01 That bit is the high byte of the delay.
  $B25A,$01 Return.

c $B25B Play Quick Tone
@ $B25B label=Play_Quick_Tone
D $B25B Turns the speaker on and off for each pair of delay
. bytes, from the first byte up to the end address. The
. mask cuts each byte down. Each hold is shorter than
. #R$B297.
R $B25B A Mask for each delay byte
R $B25B DE Address of the first delay byte
R $B25B HL Address of the first byte not played
  $B25B,$03 Remember the end address in #R$B156.
  $B25E,$03 Remember the mask in #R$B158.
N $B261 One pair of delay bytes: speaker on, then speaker off.
@ $B261 label=Play_Quick_Tone_Pair
  $B261,$04 Fetch the mask for this pair.
  $B265,$03 Read the on-time, mask it, and advance to the off-time.
  $B268,$03 Use #N$01 when the masked on-time is zero.
  $B26B,$01 That on-time is the hold count.
  $B26C,$03 Read #R$B159 for the speaker-on state.
  $B26F,$02,b$01 Keep only bits 0-4.
  $B271,$02 Speaker on for this half of the pair.
  $B273,$04 Idle for #N$04 instructions while the speaker is on.
  $B277,$02 Count that on-hold down to zero.
  $B279,$03 Read the off-time, mask it, and advance past the pair.
  $B27C,$03 Use #N$01 when the masked off-time is zero.
  $B27F,$01 That off-time is the next hold count.
  $B280,$03 Read #R$B159 for the speaker-off state.
  $B283,$02,b$01 Keep only bits 0-2.
  $B285,$02 Speaker off for this half of the pair.
  $B287,$04 Idle for #N$04 instructions while the speaker is off.
  $B28B,$02 Count that off-hold down to zero.
  $B28D,$03 Fetch the end address.
  $B290,$04 Return if the delay bytes have reached it.
  $B294,$02 Play another pair while the end address is still ahead.
  $B296,$01 Return.

c $B297 Play Slow Tone
@ $B297 label=Play_Slow_Tone
D $B297 Turns the speaker on and off for each pair of delay
. bytes, from the first byte up to the end address. The
. mask cuts each byte down. Each hold is longer than
. #R$B25B.
R $B297 A Mask for each delay byte
R $B297 DE Address of the first delay byte
R $B297 HL Address of the first byte not played
  $B297,$03 Remember the end address in #R$B156.
  $B29A,$03 Remember the mask in #R$B158.
N $B29D One pair of delay bytes, held for longer than #R$B25B.
@ $B29D label=Play_Slow_Tone_Pair
  $B29D,$04 Fetch the mask for this pair.
  $B2A1,$03 Read the on-time, mask it, and advance to the off-time.
  $B2A4,$03 Use #N$01 when the masked on-time is zero.
  $B2A7,$01 That on-time is the hold count.
  $B2A8,$03 Read #R$B159 for the speaker-on state.
  $B2AB,$02,b$01 Keep only bits 0-4.
  $B2AD,$02 Speaker on for this half of the pair.
  $B2AF,$06 Idle for #N$06 instructions while the speaker is on.
  $B2B5,$02 Count that on-hold down to zero.
  $B2B7,$03 Read the off-time, mask it, and advance past the pair.
  $B2BA,$03 Use #N$01 when the masked off-time is zero.
  $B2BD,$01 That off-time is the next hold count.
  $B2BE,$03 Read #R$B159 for the speaker-off state.
  $B2C1,$02,b$01 Keep only bits 0-2.
  $B2C3,$02 Speaker off for this half of the pair.
  $B2C5,$06 Idle for #N$06 instructions while the speaker is off.
  $B2CB,$02 Count that off-hold down to zero.
  $B2CD,$03 Fetch the end address.
  $B2D0,$04 Return if the delay bytes have reached it.
  $B2D4,$02 Play another pair while the end address is still ahead.
  $B2D6,$01 Return.

c $B2D7 Shift Sound Bytes
@ $B2D7 label=Shift_Sound_Bytes
D $B2D7 Shifts #R$B153, #R$B154 and #R$B155 one bit right.
. The bit shifted into #R$B153 comes from rotating #R$B154
. and mixing it with #R$B155.
  $B2D7,$01 Stash #REGhl on the stack.
  $B2D8,$05 Rotate #R$B154 left through the carry, and hold it.
  $B2DD,$06 Mix in #R$B155 and rotate left twice more.
  $B2E3,$05 Point at #R$B153 and shift it right, bringing that bit in.
  $B2E8,$03 Shift #R$B154 right.
  $B2EB,$03 Shift #R$B155 right.
  $B2EE,$01 Restore #REGhl from the stack.
  $B2EF,$01 Return.

c $B2F0 Sound Delay
@ $B2F0 label=Sound_Delay
D $B2F0 Waits out the pause length in #R$B151.
. The stored length is left unchanged.
  $B2F0,$04 Copy the pause length into the counter.
N $B2F4 Count that copy down. #R$B151 itself is left alone.
@ $B2F4 label=Sound_Delay_Wait
  $B2F4,$01 Decrease the counter by one.
  $B2F5,$04 Jump back to #R$B2F4 until the counter is zero.
  $B2F9,$01 Return.

g $B2FA Sound Flag
@ $B2FA label=Flag_Sound
D $B2FA Non-zero when sound is on. #R$8C54 writes #N$01
. for on and #N$00 for off.
  $B2FA,$01

c $B2FB
  $B2FB,$205

b $B500 Left Mask
@ $B500 label=Left_Mask
D $B500 The mask #R$8A30 applies to the destination before
. combining it with the first pixel byte of a run. A sprite
. byte of #N$00 leaves the destination unchanged.
  $B500,$100

b $B600 Right Mask
@ $B600 label=Right_Mask
D $B600 The mask #R$8A30 applies to the destination before
. combining it with the last pixel byte of a run.
  $B600,$100

b $B700 Bit Reverse
@ $B700 label=Bit_Reverse
D $B700 #R$88A5 reverses a pixel byte through this table
. when the fighter faces the other way.
  $B700,$100

b $B800 First Transform
@ $B800 label=First_Transform
D $B800 The table #R$8AD1 reads on the first scanline and on
. every second scanline after it.
  $B800,$100

b $B900 Second Transform
@ $B900 label=Second_Transform
D $B900 The table #R$8AD1 reads on the scanlines between
. those read from #R$B800.
  $B900,$100

b $BA00
  $BA00,$513

c $BF13 Draw Sprites
@ $BF13 label=Draw_Sprites
D $BF13 Redraws both fighters. Within #N$0B horizontally, one
. patch is filled from #R$8000, both frames are stamped on
. it, and #R$C3E4 copies it to the screen. #R$C101 draws
. each fighter alone when they are further apart.
  $BF13,$09 Copy player 2's frame number to #R$C425.
  $BF1C,$06 Copy player 2's horizontal position to #R$C41D.
  $BF22,$06 Copy player 2's vertical position to #R$C41E.
  $BF28,$06 Copy #R$AA57 to #R$C420 for #R$C1CC.
  $BF2E,$09 Copy player 1's frame number to #R$C423.
  $BF37,$06 Copy player 1's horizontal position to #R$C41B.
  $BF3D,$06 Copy player 1's vertical position to #R$C41C.
  $BF43,$06 Copy #R$AA17 to #R$C41F for #R$C1A2.
N $BF49 Turn each frame number into the address of its graphics.
@ $BF49 label=Draw_Sprites_Frames
  $BF49,$0B Index player 1's frame in #R$C440.
  $BF54,$0A Add the word to a fixed base and store the frame at #R$C428.
  $BF5E,$0B Index player 2's frame in the same table.
  $BF69,$0A Add the word to the same base and store the frame at #R$C42A.
N $BF73 Build the box around each fighter now and where it
. stood last time. Each lower edge is #N$BE.
@ $BF73 label=Draw_Sprites_Boxes
  $BF73,$0B Order player 1's horizontal position with its saved left edge.
  $BF7E,$04 Keep the smaller one at #R$C434.
  $BF82,$04 Point #REGix at player 1's frame.
  $BF86,$0F Add player 1's frame byte at offset #N$01 and order
. the sum with its saved right edge.
  $BF95,$04 Keep the larger one at #R$C435.
  $BF99,$0B Order player 1's vertical position with its saved upper edge.
  $BFA4,$04 Keep the smaller one at #R$C436.
  $BFA8,$0F Add player 1's frame byte at offset #N$02 and order
. the sum with its saved lower edge.
  $BFB7,$06 Ignore player 1's sum and write #N$BE to #R$C437.
  $BFBD,$0B Order player 2's horizontal position with its saved left edge.
  $BFC8,$04 Keep the smaller one at #R$C438.
  $BFCC,$04 Point #REGiy at player 2's frame.
  $BFD0,$0F Add player 2's frame byte at offset #N$01 and order
. the sum with its saved right edge.
  $BFDF,$04 Keep the larger one at #R$C439.
  $BFE3,$0B Order player 2's vertical position with its saved upper edge.
  $BFEE,$04 Keep the smaller one at #R$C43A.
  $BFF2,$0F Add player 2's frame byte at offset #N$02 and order
. the sum with its saved lower edge.
  $C001,$06 Ignore player 2's sum and write #N$BE to #R$C43B.
N $C007 Remember those positions and sums for the next draw.
@ $C007 label=Draw_Sprites_Save_Edges
  $C007,$0D Save player 1's horizontal position and that position
. plus offset #N$01.
  $C014,$0D Save player 1's vertical position and that position
. plus offset #N$02.
  $C021,$0D Save player 2's horizontal position and that position
. plus offset #N$01.
  $C02E,$0D Save player 2's vertical position and that position
. plus offset #N$02.
N $C03B Join the two boxes when the fighters are close.
@ $C03B label=Draw_Sprites_Shared_Box
  $C03B,$0D Jump to #R$C101 if player 2's right edge plus #N$0B
. is still left of player 1.
  $C048,$0D Jump to #R$C101 if player 1's right edge plus #N$0B
. is still left of player 2.
  $C055,$0B Order the two left edges.
  $C060,$04 Keep the smaller one as the shared left edge.
  $C064,$0B Order the two right edges.
  $C06F,$04 Keep the larger one as the shared right edge.
  $C073,$0B Order the two upper edges.
  $C07E,$04 Keep the smaller one as the shared upper edge.
  $C082,$0B Order the two lower edges.
  $C08D,$04 Keep the larger one as the shared lower edge.
  $C091,$0F Leave the patch width in #REGh. It is the shared width
. divided by #N($04), with #N$02 added.
  $C0A0,$06 Store that width at #R$C40A and #R$C40F.
  $C0A6,$0C Store the shared height at #R$C409 for #R$C3E4, and
. leave it in #REGl.
  $C0B2,$03 Take the shared left edge.
  $C0B5,$02,b$01 Round it down to a multiple of #N$04.
  $C0B7,$01 Keep it as the horizontal start.
  $C0B8,$07 Remember the shared upper edge at #R$C41A.
  $C0BF,$04 Subtract #N($48), the value #R$9200 passes to #R$C203.
  $C0C3,$03 Copy that rectangle of #R$8000 into the patch.
  $C0C6,$0C Point both stamps at the shared left and upper edges.
  $C0D2,$07 Jump to #R$C0E2 if #R$C427 is zero.
  $C0D9,$06 Stamp player 1 and then player 2, so player 2 is on top.
  $C0DF,$03 Jump to the screen copy.
N $C0E2 Player 1 is on top.
@ $C0E2 label=Draw_Sprites_Player_One_On_Top
  $C0E2,$06 Stamp player 2 and then player 1.
N $C0E8 Copy the patch to the screen.
@ $C0E8 label=Draw_Sprites_Copy
  $C0E8,$06 Turn the shared upper edge into a screen address.
  $C0EE,$0C Move right by the shared left edge divided by #N$04.
  $C0FA,$06 Copy the patch at #R$F730 to that address.
  $C100,$01 Return.

c $C101

c $C1A2

c $C1CC

c $C1F6 Order Pair
@ $C1F6 label=Order_Pair
D $C1F6 Puts the smaller of #REGd and #REGe into #REGd, and the
. larger into #REGe.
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

c $C203 Screen Calculation
N $C203 This routine works out which area of the screen we are in.
.       Here are a few examples of usage;
.       #REGa=#N$22
.       #REGhl=#N$4000
.       #REGa=#N$22 (restored from #REGe)
.       AND #N$07 == #REGa=#N$02
.       #REGbc=#N$0200
.       #REGhl=#N$4200
.       #REGa=#N$22 (restored from #REGe)
.       AND #N$38 == #REGa=#N$20
.       #REGbc=#N$0020
.       #REGbc=#N$0080
.       #REGhl=#N$4280
@ $C203 label=Screen_Calc
  $C203 Stash the accumulator in #REGe for later.
  $C204,$02 Mask off low bits d6-d7.
  $C206,$03 If the result is now zero, jump to #R$C21A.
  $C209,$05 If #REGa is #N$40 then jump to #R$C214.
  $C20E,$03 Sets #REGhl to #N$5000 (the bottom of the screen buffer).
  $C211,$03 Jump to #R$C21D.
@ $C20E label=Screen_Bottom
  $C214,$03 Sets #REGhl to #N$4800 (the middle of the screen buffer).
@ $C214 label=Screen_Middle
  $C217,$03 Jump to #R$C21D.
  $C21A,$03 Sets #REGhl to #N$4000 (the top of the screen buffer) and continue on...
@ $C21A label=Screen_Top
N $C21D Now we have the base screen address; work out the exact address to return.
  $C21D,$01 Restore the accumulator from #REGe.
@ $C21D label=Screen_Calc_Minor
  $C21E,$02 Mask bits d0-d2.
  $C220,$03 Push the accumulator into #REGbc as the high-order byte (low is #N$00).
  $C223,$01 Adds #REGbc to #REGhl.
  $C224,$01 Again, restore the accumulator from #REGe.
  $C225,$02 Mask bits d3-d5.
  $C227,$03 Push the accumulator into #REGbc as the low-order byte (high is #N$00).
  $C22A,$08 * 2 * 2.
  $C232,$01 Adds #REGbc to #REGhl.
  $C233,$01 Return.

c $C234
  $C2AF,$01 Return.
B $C2B0

c $C2B5
  $C304,$01 Return.

c $C305
  $C318,$01 Return.

c $C319
  $C34E,$01 Return.

c $C34F
  $C36D,$01 Return.

c $C36E
  $C3E3,$01 Return.

c $C3E4
  $C406,$01 Return.

b $C407

g $C409 Patch Height
@ $C409 label=Patch_Height
D $C409 The row count #R$C3E4 copies from the patch.
  $C409,$01

g $C40A Patch Width
@ $C40A label=Patch_Width
D $C40A The number of bytes #R$C3E4 copies on each row.
  $C40A,$01

g $C40B
  $C40B,$04

g $C40F Stamp Width
@ $C40F label=Stamp_Width
D $C40F The same byte count as #R$C40A. The frame stamp reads
. this copy.
  $C40F,$01

g $C410

g $C411

g $C412
W $C412

g $C414
  $C414,$06

g $C41A Patch Top
@ $C41A label=Patch_Top
D $C41A The upper edge of the rectangle being drawn.
  $C41A,$01

g $C41B Player 1 Horizontal
@ $C41B label=Player_1_Horizontal
D $C41B Player 1's horizontal position, copied from #R$AA19.
  $C41B,$01

g $C41C Player 1 Vertical
@ $C41C label=Player_1_Vertical
D $C41C Player 1's vertical position, copied from #R$AA18.
  $C41C,$01

g $C41D Player 2 Horizontal
@ $C41D label=Player_2_Horizontal
D $C41D Player 2's horizontal position, copied from #R$AA59.
  $C41D,$01

g $C41E Player 2 Vertical
@ $C41E label=Player_2_Vertical
D $C41E Player 2's vertical position, copied from #R$AA58.
  $C41E,$01

g $C41F Player 1 Stamp Byte
@ $C41F label=Player_1_Stamp_Byte
D $C41F Copied from #R$AA17. #R$C1A2 passes it to the stamp.
  $C41F,$01

g $C420 Player 2 Stamp Byte
@ $C420 label=Player_2_Stamp_Byte
D $C420 Copied from #R$AA57. #R$C1CC passes it to the stamp.
  $C420,$01

g $C421

g $C423 Player 1 Frame
@ $C423 label=Player_1_Frame
D $C423 Player 1's frame number.
W $C423

g $C425 Player 2 Frame
@ $C425 label=Player_2_Frame
D $C425 Player 2's frame number.
W $C425

g $C427 Draw Order
@ $C427 label=Draw_Order
D $C427 Zero when #R$BF13 draws player 1 on top.
  $C427,$01

g $C428 Player 1 Frame Address
@ $C428 label=Player_1_Frame_Address
D $C428 The graphics #R$C1A2 stamps for player 1.
W $C428

g $C42A Player 2 Frame Address
@ $C42A label=Player_2_Frame_Address
D $C42A The graphics #R$C1CC stamps for player 2.
W $C42A

g $C42C Player 1 Saved Left
@ $C42C label=Player_1_Saved_Left
D $C42C Player 1's horizontal position from the previous draw.
  $C42C,$01

g $C42D Player 1 Saved Right
@ $C42D label=Player_1_Saved_Right
D $C42D Player 1's previous horizontal position plus offset #N$01.
  $C42D,$01

g $C42E Player 1 Saved Top
@ $C42E label=Player_1_Saved_Top
D $C42E Player 1's vertical position from the previous draw.
  $C42E,$01

g $C42F Player 1 Saved Bottom
@ $C42F label=Player_1_Saved_Bottom
D $C42F Player 1's previous vertical position plus offset #N$02.
  $C42F,$01

g $C430 Player 2 Saved Left
@ $C430 label=Player_2_Saved_Left
D $C430 Player 2's horizontal position from the previous draw.
  $C430,$01

g $C431 Player 2 Saved Right
@ $C431 label=Player_2_Saved_Right
D $C431 Player 2's previous horizontal position plus offset #N$01.
  $C431,$01

g $C432 Player 2 Saved Top
@ $C432 label=Player_2_Saved_Top
D $C432 Player 2's vertical position from the previous draw.
  $C432,$01

g $C433 Player 2 Saved Bottom
@ $C433 label=Player_2_Saved_Bottom
D $C433 Player 2's previous vertical position plus offset #N$02.
  $C433,$01

g $C434 Player 1 Left
@ $C434 label=Player_1_Edge_Left
D $C434 Player 1's left edge, then the shared left edge.
  $C434,$01

g $C435 Player 1 Right
@ $C435 label=Player_1_Edge_Right
D $C435 Player 1's right edge, then the shared right edge.
  $C435,$01

g $C436 Player 1 Top
@ $C436 label=Player_1_Top
D $C436 Player 1's upper edge, then the shared upper edge.
  $C436,$01

g $C437 Player 1 Bottom
@ $C437 label=Player_1_Bottom
D $C437 Player 1's lower edge. #R$BF13 writes #N$BE.
  $C437,$01

g $C438 Player 2 Left
@ $C438 label=Player_2_Edge_Left
D $C438 Player 2's left edge. The shared left edge is copied
. here for the stamp.
  $C438,$01

g $C439 Player 2 Right
@ $C439 label=Player_2_Edge_Right
D $C439 Player 2's right edge.
  $C439,$01

g $C43A Player 2 Top
@ $C43A label=Player_2_Top
D $C43A Player 2's upper edge. The shared upper edge is copied
. here for the stamp.
  $C43A,$01

g $C43B Player 2 Bottom
@ $C43B label=Player_2_Bottom
D $C43B Player 2's lower edge. #R$BF13 writes #N$BE.
  $C43B,$01

b $C43C
  $C43C,$04

g $C440 Frame Table
@ $C440 label=Frame_Table
D $C440 #N$3B words, one for each fighter frame. #R$BF13
. adds the word to a fixed base.
W $C440,$02 #N((#PC-$C440)/$02): #R(#PEEK(#PC+$01)*$100+#PEEK(#PC)+$44CC).
L $C440,$02,$3B

b $C4B6
  $C4B6,$16

b $C4CC Fighter Frames
N $C4CC #FIGHTER0,2(fighter_00)
@ $C4CC label=Frame_0
D $C4CC The graphics for the #N$3B frames in #R$C440. Each
. frame is #N$38 pixels wide and #N$46 pixels tall. The
. first byte is the piece count, the second is that width
. in two-pixel units (#N$1C) and the third is the height
. #N$46. #N$25 frames are one piece, #N$0F are two pieces
. and #N$07 are three. The extra pieces are smaller
. strips drawn over the body. A piece gives its horizontal
. offset, its vertical offset and the length of the graphic
. that follows. Every horizontal offset here is #N$00. A
. vertical offset of #N$FF is placed from the ground line.
. The graphic begins with the width byte #N($07), then a
. control byte for each scanline, and ends with #N$00.
. Bit 7 of the control byte is set. Bits 0-2 count the
. pixel bytes that follow. When bit 6 is set, bits 5-3 are
. a left indent in bytes. Most scanlines carry #N($02),
. #N($03) or #N$04 pixel bytes. One that uses the full width
. is #N$08 bytes. The first pixel byte is masked with
. #R$B500 and the last with #R$B600. The bytes between them
. replace the background. The first frame is an upright
. figure with one arm out and striped trousers.
  $C4CC,$01 Piece count = #N(#PEEK(#PC)).
  $C4CD,$01 Width = #N(#PEEK(#PC)) two-pixel units.
  $C4CE,$01 Height = #N(#PEEK(#PC)) pixels.
  $C4CF,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C4D0,$01 Vertical offset = #N(#PEEK(#PC)).
W $C4D1,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C4D3,$01 Width = #N(#PEEK(#PC)) bytes.
  $C4D4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4D5,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC4D5)
  $C4D6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4D7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC4D7)
  $C4D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4DA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC4DA)
  $C4DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4DD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC4DD)
  $C4DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4E0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC4E0)
  $C4E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4E3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC4E3)
  $C4E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4E6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC4E6)
  $C4E8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4E9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC4E9)
  $C4EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4EC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC4EC)
  $C4EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4EF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC4EF)
  $C4F1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4F2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC4F2)
  $C4F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4F5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC4F5)
  $C4F7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4F8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC4F8)
  $C4FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4FB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC4FB)
  $C4FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C4FE,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC4FE)
  $C501,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C502,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC502)
  $C505,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C506,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC506)
  $C509,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C50A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC50A)
  $C50E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C50F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC50F)
  $C513,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C514,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC514)
  $C518,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C519,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC519)
  $C51D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C51E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC51E)
  $C521,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C522,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC522)
  $C525,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C526,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC526)
  $C528,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C529,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC529)
  $C52B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C52C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC52C)
  $C52E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C52F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC52F)
  $C531,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C532,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC532)
  $C534,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C535,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC535)
  $C537,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C538,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC538)
  $C53B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C53C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC53C)
  $C53F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C540,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC540)
  $C543,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C544,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC544)
  $C547,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C548,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC548)
  $C54B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C54C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC54C)
  $C54F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C550,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC550)
  $C553,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C554,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC554)
  $C558,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C559,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC559)
  $C55D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C55E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC55E)
  $C560,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C561,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC561)
  $C563,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C564,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC564)
  $C566,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C567,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC567)
  $C569,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C56A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC56A)
  $C56C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C56D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC56D)
  $C56F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C570,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC570)
  $C573,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C574,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC574)
  $C577,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C578,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC578)
  $C57C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C57D,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sC57D)
  $C582,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C583,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sC583)
  $C588,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C589,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sC589)
  $C58E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C58F,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sC58F)
  $C594,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C595,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sC595)
  $C59A,$01 End of the graphic.
  $C59B,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C59C,$01 Vertical offset = #N(#PEEK(#PC)).
W $C59D,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C59F,$01 Width = #N(#PEEK(#PC)) bytes.
  $C5A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5A1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5A1)
  $C5A3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5A4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5A4)
  $C5A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5A7,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC5A7)
  $C5A8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5A9,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC5A9)
  $C5AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5AB,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC5AB)
  $C5AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5AD,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC5AD)
  $C5AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5AF,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC5AF)
  $C5B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5B1,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC5B1)
  $C5B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5B3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5B3)
  $C5B5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5B6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5B6)
  $C5B8,$01 End of the graphic.
  $C5B9,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C5BA,$01 Vertical offset = #N(#PEEK(#PC)).
W $C5BB,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C5BD,$01 Width = #N(#PEEK(#PC)) bytes.
  $C5BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5BF,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC5BF)
  $C5C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5C1,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC5C1)
  $C5C2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5C3,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC5C3)
  $C5C4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5C5,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC5C5)
  $C5C6,$01 End of the graphic.
  $C5C7,$08
N $C5CF #FIGHTER1,2(fighter_01)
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
  $C5D8,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC5D8)
  $C5D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5DA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5DA)
  $C5DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5DD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5DD)
  $C5DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5E0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5E0)
  $C5E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5E3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5E3)
  $C5E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5E6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5E6)
  $C5E8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5E9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5E9)
  $C5EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5EC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5EC)
  $C5EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5EF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5EF)
  $C5F1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5F2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5F2)
  $C5F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5F5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5F5)
  $C5F7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5F8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5F8)
  $C5FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5FB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5FB)
  $C5FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C5FE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC5FE)
  $C600,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C601,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC601)
  $C604,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C605,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC605)
  $C608,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C609,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC609)
  $C60D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C60E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC60E)
  $C612,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C613,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC613)
  $C617,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C618,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC618)
  $C61C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C61D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC61D)
  $C620,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C621,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC621)
  $C624,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C625,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC625)
  $C628,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C629,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC629)
  $C62B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C62C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC62C)
  $C62E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C62F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC62F)
  $C631,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C632,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC632)
  $C634,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C635,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC635)
  $C637,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C638,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC638)
  $C63A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C63B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC63B)
  $C63D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C63E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC63E)
  $C641,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C642,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC642)
  $C645,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C646,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC646)
  $C649,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C64A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC64A)
  $C64D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C64E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC64E)
  $C651,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C652,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC652)
  $C656,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C657,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC657)
  $C65B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C65C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC65C)
  $C65E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C65F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC65F)
  $C661,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C662,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC662)
  $C664,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C665,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC665)
  $C667,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C668,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC668)
  $C66A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C66B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC66B)
  $C66D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C66E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC66E)
  $C670,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C671,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC671)
  $C675,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C676,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC676)
  $C67A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C67B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC67B)
  $C67F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C680,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC680)
  $C684,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C685,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC685)
  $C689,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C68A,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sC68A)
  $C68F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C690,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sC690)
  $C695,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C696,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sC696)
  $C69B,$01 End of the graphic.
  $C69C,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C69D,$01 Vertical offset = #N(#PEEK(#PC)).
W $C69E,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C6A0,$01 Width = #N(#PEEK(#PC)) bytes.
  $C6A1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6A2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6A2)
  $C6A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6A5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6A5)
  $C6A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6A8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6A8)
  $C6AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6AB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6AB)
  $C6AD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6AE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6AE)
  $C6B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6B1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6B1)
  $C6B3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6B4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6B4)
  $C6B6,$01 End of the graphic.
  $C6B7,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C6B8,$01 Vertical offset = #N(#PEEK(#PC)).
W $C6B9,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C6BB,$01 Width = #N(#PEEK(#PC)) bytes.
  $C6BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6BD,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC6BD)
  $C6BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6BF,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC6BF)
  $C6C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6C1,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC6C1)
  $C6C2,$01 End of the graphic.
  $C6C3,$08
N $C6CB #FIGHTER2,2(fighter_02)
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
  $C6D4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6D4)
  $C6D6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6D7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6D7)
  $C6D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6DA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6DA)
  $C6DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6DD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6DD)
  $C6DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6E0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6E0)
  $C6E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6E3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6E3)
  $C6E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6E6,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC6E6)
  $C6E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6EA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6EA)
  $C6EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6ED,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6ED)
  $C6EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6F0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6F0)
  $C6F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6F3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6F3)
  $C6F5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6F6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6F6)
  $C6F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6F9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6F9)
  $C6FB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6FC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC6FC)
  $C6FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C6FF,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC6FF)
  $C702,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C703,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC703)
  $C706,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C707,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC707)
  $C70A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C70B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC70B)
  $C70F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C710,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC710)
  $C714,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C715,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC715)
  $C719,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C71A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC71A)
  $C71E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C71F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC71F)
  $C722,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C723,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC723)
  $C726,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C727,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC727)
  $C729,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C72A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC72A)
  $C72C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C72D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC72D)
  $C72F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C730,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC730)
  $C732,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C733,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC733)
  $C735,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C736,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC736)
  $C738,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C739,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC739)
  $C73C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C73D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC73D)
  $C740,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C741,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC741)
  $C744,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C745,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC745)
  $C748,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C749,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC749)
  $C74C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C74D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC74D)
  $C750,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C751,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC751)
  $C754,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C755,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC755)
  $C758,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C759,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC759)
  $C75B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C75C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC75C)
  $C75E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C75F,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC75F)
  $C760,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C761,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC761)
  $C762,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C763,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC763)
  $C764,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C765,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC765)
  $C766,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C767,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC767)
  $C768,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C769,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC769)
  $C76A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C76B,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC76B)
  $C76C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C76D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC76D)
  $C76F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C770,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC770)
  $C773,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C774,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC774)
  $C777,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C778,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC778)
  $C77B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C77C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC77C)
  $C780,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C781,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC781)
  $C784,$01 End of the graphic.
  $C785,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C786,$01 Vertical offset = #N(#PEEK(#PC)).
W $C787,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C789,$01 Width = #N(#PEEK(#PC)) bytes.
  $C78A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C78B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC78B)
  $C78D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C78E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC78E)
  $C790,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C791,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC791)
  $C793,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C794,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC794)
  $C796,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C797,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC797)
  $C799,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C79A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC79A)
  $C79C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C79D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC79D)
  $C79F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7A0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7A0)
  $C7A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7A3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7A3)
  $C7A5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7A6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7A6)
  $C7A8,$01 End of the graphic.
  $C7A9,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C7AA,$01 Vertical offset = #N(#PEEK(#PC)).
W $C7AB,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C7AD,$01 Width = #N(#PEEK(#PC)) bytes.
  $C7AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7AF,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC7AF)
  $C7B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7B1,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC7B1)
  $C7B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7B3,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC7B3)
  $C7B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7B5,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC7B5)
  $C7B6,$01 End of the graphic.
  $C7B7,$08
N $C7BF #FIGHTER3,2(fighter_03)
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
  $C7C8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7C8)
  $C7CA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7CB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7CB)
  $C7CD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7CE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7CE)
  $C7D0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7D1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7D1)
  $C7D3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7D4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7D4)
  $C7D6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7D7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7D7)
  $C7D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7DA,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC7DA)
  $C7DD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7DE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7DE)
  $C7E0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7E1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7E1)
  $C7E3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7E4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7E4)
  $C7E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7E7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7E7)
  $C7E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7EA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7EA)
  $C7EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7ED,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7ED)
  $C7EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7F0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC7F0)
  $C7F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7F3,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC7F3)
  $C7F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7F7,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC7F7)
  $C7FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C7FB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC7FB)
  $C7FF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C800,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC800)
  $C804,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C805,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC805)
  $C809,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C80A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC80A)
  $C80E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C80F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC80F)
  $C812,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C813,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC813)
  $C816,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C817,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC817)
  $C81A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C81B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC81B)
  $C81D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C81E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC81E)
  $C820,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C821,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC821)
  $C823,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C824,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC824)
  $C826,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C827,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC827)
  $C829,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C82A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC82A)
  $C82C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C82D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC82D)
  $C830,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C831,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC831)
  $C834,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C835,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC835)
  $C838,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C839,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC839)
  $C83C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C83D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC83D)
  $C840,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C841,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC841)
  $C844,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C845,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC845)
  $C848,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C849,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC849)
  $C84C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C84D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC84D)
  $C84F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C850,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC850)
  $C852,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C853,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC853)
  $C855,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C856,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC856)
  $C858,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C859,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC859)
  $C85B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C85C,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC85C)
  $C85D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C85E,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC85E)
  $C85F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C860,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC860)
  $C861,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C862,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC862)
  $C864,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C865,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC865)
  $C868,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C869,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC869)
  $C86C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C86D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC86D)
  $C871,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C872,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC872)
  $C876,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C877,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC877)
  $C87B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C87C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC87C)
  $C880,$01 End of the graphic.
  $C881,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C882,$01 Vertical offset = #N(#PEEK(#PC)).
W $C883,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C885,$01 Width = #N(#PEEK(#PC)) bytes.
  $C886,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C887,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC887)
  $C889,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C88A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC88A)
  $C88C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C88D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC88D)
  $C88F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C890,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC890)
  $C891,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C892,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC892)
  $C893,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C894,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC894)
  $C895,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C896,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC896)
  $C898,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C899,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC899)
  $C89B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C89C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC89C)
  $C89E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C89F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC89F)
  $C8A1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8A2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC8A2)
  $C8A4,$01 End of the graphic.
  $C8A5,$01 Horizontal offset = #N(#PEEK(#PC)).
  $C8A6,$01 Vertical offset = #N(#PEEK(#PC)).
W $C8A7,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $C8A9,$01 Width = #N(#PEEK(#PC)) bytes.
  $C8AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8AB,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC8AB)
  $C8AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8AD,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC8AD)
  $C8AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8AF,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sC8AF)
  $C8B0,$01 End of the graphic.
  $C8B1,$08
N $C8B9 #FIGHTER4,2(fighter_04)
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
  $C8C2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC8C2)
  $C8C4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8C5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC8C5)
  $C8C7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8C8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC8C8)
  $C8CA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8CB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC8CB)
  $C8CD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8CE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC8CE)
  $C8D0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8D1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC8D1)
  $C8D3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8D4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC8D4)
  $C8D6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8D7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC8D7)
  $C8D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8DA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC8DA)
  $C8DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8DD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC8DD)
  $C8DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8E0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC8E0)
  $C8E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8E3,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC8E3)
  $C8E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8E7,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC8E7)
  $C8EA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8EB,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC8EB)
  $C8EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8EF,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC8EF)
  $C8F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8F3,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC8F3)
  $C8F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8F7,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC8F7)
  $C8FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C8FB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC8FB)
  $C8FF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C900,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC900)
  $C904,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C905,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC905)
  $C909,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C90A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC90A)
  $C90E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C90F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC90F)
  $C913,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C914,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC914)
  $C918,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C919,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC919)
  $C91C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C91D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC91D)
  $C91F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C920,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC920)
  $C922,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C923,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC923)
  $C926,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C927,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC927)
  $C92A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C92B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC92B)
  $C92E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C92F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC92F)
  $C932,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C933,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC933)
  $C936,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C937,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC937)
  $C93A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C93B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC93B)
  $C93E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C93F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC93F)
  $C942,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C943,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC943)
  $C946,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C947,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC947)
  $C94A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C94B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC94B)
  $C94E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C94F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC94F)
  $C952,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C953,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC953)
  $C956,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C957,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC957)
  $C95A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C95B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC95B)
  $C95E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C95F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC95F)
  $C961,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C962,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC962)
  $C964,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C965,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC965)
  $C967,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C968,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC968)
  $C96A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C96B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC96B)
  $C96D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C96E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC96E)
  $C971,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C972,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC972)
  $C976,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C977,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC977)
  $C97B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C97C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC97C)
  $C97F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C980,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC980)
  $C982,$01 End of the graphic.
  $C983,$08
N $C98B #FIGHTER5,2(fighter_05)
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
  $C994,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC994)
  $C996,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C997,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sC997)
  $C999,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C99A,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sC99A)
  $C9A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9A1,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sC9A1)
  $C9A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9A8,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sC9A8)
  $C9AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9AF,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sC9AF)
  $C9B5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9B6,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sC9B6)
  $C9BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9BD,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC9BD)
  $C9C1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9C2,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC9C2)
  $C9C6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9C7,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC9C7)
  $C9CB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9CC,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sC9CC)
  $C9D0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9D1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sC9D1)
  $C9D4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9D5,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sC9D5)
  $C9DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9DD,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sC9DD)
  $C9E4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9E5,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sC9E5)
  $C9EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9EC,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sC9EC)
  $C9F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9F3,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sC9F3)
  $C9FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $C9FB,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sC9FB)
  $CA02,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA03,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sCA03)
  $CA09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA0A,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCA0A)
  $CA0F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA10,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCA10)
  $CA15,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA16,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCA16)
  $CA1A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA1B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCA1B)
  $CA1F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA20,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCA20)
  $CA24,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA25,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCA25)
  $CA29,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA2A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCA2A)
  $CA2E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA2F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCA2F)
  $CA33,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA34,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCA34)
  $CA37,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA38,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCA38)
  $CA3B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA3C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCA3C)
  $CA3F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA40,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCA40)
  $CA43,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA44,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCA44)
  $CA47,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA48,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCA48)
  $CA4B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA4C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCA4C)
  $CA4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA50,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCA50)
  $CA52,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA53,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCA53)
  $CA55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA56,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCA56)
  $CA58,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA59,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCA59)
  $CA5B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA5C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCA5C)
  $CA5E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA5F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCA5F)
  $CA61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA62,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCA62)
  $CA63,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA64,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCA64)
  $CA65,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA66,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCA66)
  $CA6A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA6B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCA6B)
  $CA6F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA70,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sCA70)
  $CA77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA78,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sCA78)
  $CA7E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA7F,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sCA7F)
  $CA85,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA86,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCA86)
  $CA8B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA8C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCA8C)
  $CA8E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CA8F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCA8F)
  $CA91,$01 End of the graphic.
  $CA92,$08
N $CA9A #FIGHTER6,2(fighter_06)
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
  $CAA3,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCAA3)
  $CAA4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAA5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCAA5)
  $CAA7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAA8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCAA8)
  $CAAA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAAB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCAAB)
  $CAAD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAAE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCAAE)
  $CAB0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAB1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCAB1)
  $CAB4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAB5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCAB5)
  $CAB7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAB8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCAB8)
  $CABA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CABB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCABB)
  $CABD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CABE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCABE)
  $CAC0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAC1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCAC1)
  $CAC3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAC4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCAC4)
  $CAC6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAC7,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCAC7)
  $CAC8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAC9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCAC9)
  $CACB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CACC,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCACC)
  $CACF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAD0,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCAD0)
  $CAD3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAD4,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCAD4)
  $CAD7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAD8,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCAD8)
  $CADB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CADC,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCADC)
  $CADF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAE0,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCAE0)
  $CAE3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAE4,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCAE4)
  $CAE7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAE8,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCAE8)
  $CAEB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAEC,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCAEC)
  $CAEF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAF0,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCAF0)
  $CAF3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAF4,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCAF4)
  $CAF7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAF8,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCAF8)
  $CAFB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAFC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCAFC)
  $CAFE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CAFF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCAFF)
  $CB01,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB02,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCB02)
  $CB04,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB05,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCB05)
  $CB07,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB08,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCB08)
  $CB0A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB0B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCB0B)
  $CB0D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB0E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCB0E)
  $CB10,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB11,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCB11)
  $CB14,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB15,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCB15)
  $CB18,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB19,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB19)
  $CB1D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB1E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB1E)
  $CB22,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB23,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB23)
  $CB27,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB28,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB28)
  $CB2C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB2D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB2D)
  $CB31,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB32,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB32)
  $CB36,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB37,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB37)
  $CB3B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB3C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB3C)
  $CB40,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB41,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB41)
  $CB45,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB46,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB46)
  $CB4A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB4B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB4B)
  $CB4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB50,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB50)
  $CB54,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB55,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB55)
  $CB59,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB5A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB5A)
  $CB5E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB5F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB5F)
  $CB63,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB64,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCB64)
  $CB68,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB69,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCB69)
  $CB6A,$01 End of the graphic.
  $CB6B,$08
N $CB73 #FIGHTER7,2(fighter_07)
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
  $CB7C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCB7C)
  $CB7E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB7F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCB7F)
  $CB81,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB82,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCB82)
  $CB85,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB86,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCB86)
  $CB88,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB89,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCB89)
  $CB8C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB8D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCB8D)
  $CB90,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB91,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCB91)
  $CB93,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB94,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCB94)
  $CB96,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB97,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCB97)
  $CB99,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB9A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCB9A)
  $CB9C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CB9D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCB9D)
  $CB9F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBA0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCBA0)
  $CBA2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBA3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCBA3)
  $CBA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBA6,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCBA6)
  $CBA9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBAA,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCBAA)
  $CBAE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBAF,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCBAF)
  $CBB3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBB4,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCBB4)
  $CBB8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBB9,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCBB9)
  $CBBD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBBE,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCBBE)
  $CBC1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBC2,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCBC2)
  $CBC5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBC6,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCBC6)
  $CBC9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBCA,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCBCA)
  $CBCD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBCE,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCBCE)
  $CBD1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBD2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCBD2)
  $CBD4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBD5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCBD5)
  $CBD7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBD8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCBD8)
  $CBDA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBDB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCBDB)
  $CBDD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBDE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCBDE)
  $CBE0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBE1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCBE1)
  $CBE3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBE4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCBE4)
  $CBE6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBE7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCBE7)
  $CBE9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBEA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCBEA)
  $CBEC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBED,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCBED)
  $CBEF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBF0,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCBF0)
  $CBF3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBF4,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCBF4)
  $CBF7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBF8,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCBF8)
  $CBFB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CBFC,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCBFC)
  $CBFF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC00,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCC00)
  $CC03,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC04,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC04)
  $CC06,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC07,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC07)
  $CC09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC0A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC0A)
  $CC0C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC0D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC0D)
  $CC0F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC10,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC10)
  $CC12,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC13,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC13)
  $CC15,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC16,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC16)
  $CC18,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC19,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC19)
  $CC1B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC1C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCC1C)
  $CC20,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC21,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCC21)
  $CC26,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC27,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCC27)
  $CC2C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC2D,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCC2D)
  $CC32,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC33,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCC33)
  $CC37,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC38,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCC38)
  $CC3C,$01 End of the graphic.
  $CC3D,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CC3E,$01 Vertical offset = #N(#PEEK(#PC)).
W $CC3F,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CC41,$01 Width = #N(#PEEK(#PC)) bytes.
  $CC42,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC43,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC43)
  $CC45,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC46,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC46)
  $CC48,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC49,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC49)
  $CC4B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC4C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC4C)
  $CC4E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC4F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC4F)
  $CC51,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC52,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC52)
  $CC54,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC55,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC55)
  $CC57,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC58,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC58)
  $CC5A,$01 End of the graphic.
  $CC5B,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CC5C,$01 Vertical offset = #N(#PEEK(#PC)).
W $CC5D,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CC5F,$01 Width = #N(#PEEK(#PC)) bytes.
  $CC60,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC61,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCC61)
  $CC62,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC63,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCC63)
  $CC64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC65,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC65)
  $CC67,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC68,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC68)
  $CC6A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC6B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC6B)
  $CC6D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC6E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC6E)
  $CC70,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC71,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC71)
  $CC73,$01 End of the graphic.
  $CC74,$08
N $CC7C #FIGHTER8,2(fighter_08)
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
  $CC85,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC85)
  $CC87,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC88,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC88)
  $CC8A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC8B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC8B)
  $CC8D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC8E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC8E)
  $CC90,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC91,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC91)
  $CC93,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC94,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC94)
  $CC96,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC97,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC97)
  $CC99,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC9A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC9A)
  $CC9C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CC9D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCC9D)
  $CC9F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCA0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCCA0)
  $CCA2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCA3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCCA3)
  $CCA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCA6,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCCA6)
  $CCA9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCAA,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCCAA)
  $CCAD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCAE,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCCAE)
  $CCB1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCB2,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCCB2)
  $CCB5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCB6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCCB6)
  $CCBA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCBB,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCCBB)
  $CCC0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCC1,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCCC1)
  $CCC6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCC7,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCCC7)
  $CCCC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCCD,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCCCD)
  $CCD2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCD3,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCCD3)
  $CCD8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCD9,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCCD9)
  $CCDD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCDE,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCCDE)
  $CCE1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCE2,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCCE2)
  $CCE6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCE7,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCCE7)
  $CCEA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCEB,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCCEB)
  $CCEE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCEF,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCCEF)
  $CCF2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCF3,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCCF3)
  $CCF6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCF7,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCCF7)
  $CCFB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CCFC,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCCFC)
  $CD00,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD01,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCD01)
  $CD05,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD06,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD06)
  $CD08,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD09,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD09)
  $CD0B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD0C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD0C)
  $CD0E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD0F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD0F)
  $CD11,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD12,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD12)
  $CD14,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD15,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD15)
  $CD17,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD18,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD18)
  $CD1A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD1B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD1B)
  $CD1D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD1E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD1E)
  $CD20,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD21,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD21)
  $CD23,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD24,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD24)
  $CD26,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD27,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCD27)
  $CD2A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD2B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCD2B)
  $CD2F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD30,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCD30)
  $CD34,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD35,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCD35)
  $CD3A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD3B,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCD3B)
  $CD40,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD41,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCD41)
  $CD45,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD46,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCD46)
  $CD4A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD4B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD4B)
  $CD4D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD4E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD4E)
  $CD50,$01 End of the graphic.
  $CD51,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CD52,$01 Vertical offset = #N(#PEEK(#PC)).
W $CD53,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CD55,$01 Width = #N(#PEEK(#PC)) bytes.
  $CD56,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD57,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD57)
  $CD59,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD5A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCD5A)
  $CD5D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD5E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCD5E)
  $CD61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD62,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCD62)
  $CD65,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD66,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD66)
  $CD68,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD69,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD69)
  $CD6B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD6C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD6C)
  $CD6E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD6F,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCD6F)
  $CD70,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD71,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCD71)
  $CD72,$01 End of the graphic.
  $CD73,$08
N $CD7B #FIGHTER9,2(fighter_09)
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
  $CD84,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCD84)
  $CD86,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD87,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCD87)
  $CD8C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD8D,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCD8D)
  $CD92,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD93,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCD93)
  $CD98,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD99,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCD99)
  $CD9E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CD9F,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCD9F)
  $CDA4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDA5,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCDA5)
  $CDA9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDAA,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCDAA)
  $CDAB,$01 End of the graphic.
  $CDAC,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CDAD,$01 Vertical offset = #N(#PEEK(#PC)).
W $CDAE,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CDB0,$01 Width = #N(#PEEK(#PC)) bytes.
  $CDB1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDB2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCDB2)
  $CDB4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDB5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCDB5)
  $CDB7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDB8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCDB8)
  $CDBA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDBB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCDBB)
  $CDBD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDBE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCDBE)
  $CDC0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDC1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCDC1)
  $CDC4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDC5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCDC5)
  $CDC7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDC8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCDC8)
  $CDCA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDCB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCDCB)
  $CDCD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDCE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCDCE)
  $CDD0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDD1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCDD1)
  $CDD3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDD4,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCDD4)
  $CDD7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDD8,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCDD8)
  $CDDB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDDC,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCDDC)
  $CDDF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDE0,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCDE0)
  $CDE4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDE5,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCDE5)
  $CDEA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDEB,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCDEB)
  $CDF0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDF1,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCDF1)
  $CDF6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDF7,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCDF7)
  $CDFC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CDFD,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCDFD)
  $CE02,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE03,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCE03)
  $CE07,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE08,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCE08)
  $CE0C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE0D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCE0D)
  $CE11,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE12,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCE12)
  $CE16,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE17,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCE17)
  $CE1B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE1C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCE1C)
  $CE20,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE21,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCE21)
  $CE24,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE25,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCE25)
  $CE28,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE29,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCE29)
  $CE2C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE2D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE2D)
  $CE2F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE30,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE30)
  $CE32,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE33,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE33)
  $CE35,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE36,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE36)
  $CE38,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE39,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE39)
  $CE3B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE3C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE3C)
  $CE3E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE3F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE3F)
  $CE41,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE42,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE42)
  $CE44,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE45,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCE45)
  $CE46,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE47,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCE47)
  $CE48,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE49,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE49)
  $CE4B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE4C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE4C)
  $CE4E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE4F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE4F)
  $CE51,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE52,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE52)
  $CE54,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE55,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE55)
  $CE57,$01 End of the graphic.
  $CE58,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CE59,$01 Vertical offset = #N(#PEEK(#PC)).
W $CE5A,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CE5C,$01 Width = #N(#PEEK(#PC)) bytes.
  $CE5D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE5E,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCE5E)
  $CE5F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE60,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCE60)
  $CE61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE62,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE62)
  $CE64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE65,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE65)
  $CE67,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE68,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCE68)
  $CE69,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE6A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE6A)
  $CE6C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE6D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE6D)
  $CE6F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE70,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE70)
  $CE72,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE73,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE73)
  $CE75,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE76,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCE76)
  $CE78,$01 End of the graphic.
  $CE79,$08
N $CE81 #FIGHTER10,2(fighter_10)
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
  $CE8A,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCE8A)
  $CE8B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE8C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCE8C)
  $CE8F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE90,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCE90)
  $CE95,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE96,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sCE96)
  $CE9D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CE9E,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sCE9E)
  $CEA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEA6,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sCEA6)
  $CEAD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEAE,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sCEAE)
  $CEB5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEB6,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCEB6)
  $CEB9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEBA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCEBA)
  $CEBC,$01 End of the graphic.
  $CEBD,$01 Horizontal offset = #N(#PEEK(#PC)).
  $CEBE,$01 Vertical offset = #N(#PEEK(#PC)).
W $CEBF,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $CEC1,$01 Width = #N(#PEEK(#PC)) bytes.
  $CEC2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEC3,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCEC3)
  $CEC4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEC5,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCEC5)
  $CEC6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEC7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCEC7)
  $CEC9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CECA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCECA)
  $CECC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CECD,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCECD)
  $CED0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CED1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCED1)
  $CED4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CED5,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCED5)
  $CED8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CED9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCED9)
  $CEDB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEDC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCEDC)
  $CEDE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEDF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCEDF)
  $CEE1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEE2,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCEE2)
  $CEE5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEE6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCEE6)
  $CEE8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEE9,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCEE9)
  $CEEC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEED,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCEED)
  $CEF0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEF1,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCEF1)
  $CEF5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEF6,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCEF6)
  $CEFB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CEFC,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sCEFC)
  $CF02,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF03,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sCF03)
  $CF09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF0A,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sCF0A)
  $CF10,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF11,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sCF11)
  $CF17,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF18,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCF18)
  $CF1D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF1E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCF1E)
  $CF21,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF22,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCF22)
  $CF26,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF27,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCF27)
  $CF2B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF2C,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCF2C)
  $CF31,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF32,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCF32)
  $CF37,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF38,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCF38)
  $CF3D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF3E,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sCF3E)
  $CF44,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF45,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sCF45)
  $CF4B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF4C,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sCF4C)
  $CF52,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF53,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sCF53)
  $CF5A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF5B,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sCF5B)
  $CF62,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF63,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sCF63)
  $CF69,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF6A,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sCF6A)
  $CF70,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF71,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sCF71)
  $CF77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF78,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCF78)
  $CF7B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF7C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCF7C)
  $CF7F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF80,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCF80)
  $CF81,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF82,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sCF82)
  $CF83,$01 End of the graphic.
  $CF84,$08
N $CF8C #FIGHTER11,2(fighter_11)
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
  $CF95,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCF95)
  $CF97,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF98,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCF98)
  $CF9A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF9B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCF9B)
  $CF9D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CF9E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCF9E)
  $CFA0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFA1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sCFA1)
  $CFA4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFA5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCFA5)
  $CFA7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFA8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCFA8)
  $CFAA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFAB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCFAB)
  $CFAD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFAE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCFAE)
  $CFB0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFB1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCFB1)
  $CFB3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFB4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCFB4)
  $CFB6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFB7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCFB7)
  $CFB9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFBA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCFBA)
  $CFBC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFBD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCFBD)
  $CFBF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFC0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sCFC0)
  $CFC2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFC3,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCFC3)
  $CFC8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFC9,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCFC9)
  $CFCE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFCF,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sCFCF)
  $CFD4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFD5,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCFD5)
  $CFD9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFDA,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCFDA)
  $CFDE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFDF,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCFDF)
  $CFE3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFE4,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCFE4)
  $CFE8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFE9,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCFE9)
  $CFED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFEE,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCFEE)
  $CFF2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFF3,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCFF3)
  $CFF7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFF8,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCFF8)
  $CFFC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $CFFD,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sCFFD)
  $D001,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D002,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD002)
  $D005,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D006,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD006)
  $D008,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D009,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD009)
  $D00B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D00C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD00C)
  $D00E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D00F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD00F)
  $D011,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D012,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD012)
  $D014,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D015,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD015)
  $D017,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D018,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD018)
  $D01A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D01B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD01B)
  $D01D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D01E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD01E)
  $D020,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D021,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD021)
  $D023,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D024,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD024)
  $D026,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D027,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD027)
  $D029,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D02A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD02A)
  $D02C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D02D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD02D)
  $D02F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D030,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD030)
  $D032,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D033,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD033)
  $D035,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D036,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD036)
  $D038,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D039,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD039)
  $D03C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D03D,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD03D)
  $D044,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D045,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD045)
  $D04C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D04D,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD04D)
  $D054,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D055,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD055)
  $D05C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D05D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD05D)
  $D061,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D062,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD062)
  $D066,$01 End of the graphic.
  $D067,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D068,$01 Vertical offset = #N(#PEEK(#PC)).
W $D069,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D06B,$01 Width = #N(#PEEK(#PC)) bytes.
  $D06C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D06D,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD06D)
  $D06E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D06F,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD06F)
  $D070,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D071,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD071)
  $D072,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D073,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD073)
  $D075,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D076,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD076)
  $D07A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D07B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD07B)
  $D07F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D080,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD080)
  $D084,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D085,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD085)
  $D088,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D089,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD089)
  $D08C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D08D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD08D)
  $D090,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D091,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD091)
  $D094,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D095,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD095)
  $D098,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D099,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD099)
  $D09C,$01 End of the graphic.
  $D09D,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D09E,$01 Vertical offset = #N(#PEEK(#PC)).
W $D09F,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D0A1,$01 Width = #N(#PEEK(#PC)) bytes.
  $D0A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0A3,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD0A3)
  $D0A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0A5,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD0A5)
  $D0A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0A7,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD0A7)
  $D0A8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0A9,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD0A9)
  $D0AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0AB,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD0AB)
  $D0AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0AD,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD0AD)
  $D0AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0AF,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD0AF)
  $D0B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0B1,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD0B1)
  $D0B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0B3,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD0B3)
  $D0B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0B5,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD0B5)
  $D0B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0B7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD0B7)
  $D0B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0BA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD0BA)
  $D0BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0BD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD0BD)
  $D0BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0C0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD0C0)
  $D0C2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0C3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD0C3)
  $D0C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0C6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD0C6)
  $D0C8,$01 End of the graphic.
  $D0C9,$08
N $D0D1 #FIGHTER12,2(fighter_12)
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
  $D0DA,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD0DA)
  $D0DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0DC,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD0DC)
  $D0DD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0DE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD0DE)
  $D0E0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0E1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD0E1)
  $D0E3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0E4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD0E4)
  $D0E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0E7,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD0E7)
  $D0EA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0EB,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD0EB)
  $D0EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0EF,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD0EF)
  $D0F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0F3,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD0F3)
  $D0F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0F7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD0F7)
  $D0F9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0FA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD0FA)
  $D0FC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D0FD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD0FD)
  $D0FF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D100,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD100)
  $D102,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D103,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD103)
  $D106,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D107,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD107)
  $D10A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D10B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD10B)
  $D10E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D10F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD10F)
  $D112,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D113,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD113)
  $D116,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D117,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD117)
  $D11A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D11B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD11B)
  $D11E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D11F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD11F)
  $D122,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D123,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD123)
  $D126,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D127,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD127)
  $D12A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D12B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD12B)
  $D12E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D12F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD12F)
  $D133,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D134,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD134)
  $D138,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D139,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD139)
  $D13D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D13E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD13E)
  $D142,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D143,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD143)
  $D147,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D148,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD148)
  $D14C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D14D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD14D)
  $D151,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D152,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD152)
  $D156,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D157,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD157)
  $D15A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D15B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD15B)
  $D15E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D15F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD15F)
  $D162,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D163,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD163)
  $D167,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D168,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD168)
  $D16C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D16D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD16D)
  $D171,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D172,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD172)
  $D176,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D177,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD177)
  $D17B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D17C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD17C)
  $D180,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D181,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD181)
  $D185,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D186,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD186)
  $D18A,$01 End of the graphic.
  $D18B,$08
N $D193 #FIGHTER13,2(fighter_13)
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
  $D19C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD19C)
  $D19E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D19F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD19F)
  $D1A1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1A2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD1A2)
  $D1A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1A5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD1A5)
  $D1A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1A8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD1A8)
  $D1AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1AB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD1AB)
  $D1AD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1AE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD1AE)
  $D1B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1B1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD1B1)
  $D1B3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1B4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD1B4)
  $D1B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1B7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD1B7)
  $D1B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1BA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD1BA)
  $D1BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1BD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD1BD)
  $D1BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1C0,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD1C0)
  $D1C3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1C4,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD1C4)
  $D1C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1CA,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD1CA)
  $D1CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1D0,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD1D0)
  $D1D5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1D6,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD1D6)
  $D1DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1DC,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD1DC)
  $D1E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1E2,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD1E2)
  $D1E7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1E8,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD1E8)
  $D1ED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1EE,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD1EE)
  $D1F1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1F2,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD1F2)
  $D1F5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1F6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD1F6)
  $D1F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1F9,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD1F9)
  $D1FC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D1FD,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD1FD)
  $D200,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D201,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD201)
  $D204,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D205,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD205)
  $D208,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D209,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD209)
  $D20C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D20D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD20D)
  $D210,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D211,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD211)
  $D214,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D215,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD215)
  $D218,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D219,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD219)
  $D21C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D21D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD21D)
  $D220,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D221,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD221)
  $D226,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D227,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD227)
  $D22C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D22D,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD22D)
  $D234,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D235,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD235)
  $D23C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D23D,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD23D)
  $D244,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D245,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD245)
  $D24C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D24D,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD24D)
  $D252,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D253,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD253)
  $D259,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D25A,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD25A)
  $D260,$01 End of the graphic.
  $D261,$08
N $D269 #FIGHTER14,2(fighter_14)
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
  $D272,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD272)
  $D273,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D274,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD274)
  $D276,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D277,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD277)
  $D27A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D27B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD27B)
  $D27E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D27F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD27F)
  $D282,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D283,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD283)
  $D286,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D287,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD287)
  $D28A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D28B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD28B)
  $D28E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D28F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD28F)
  $D292,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D293,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD293)
  $D296,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D297,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD297)
  $D29A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D29B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD29B)
  $D29E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D29F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD29F)
  $D2A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2A3,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2A3)
  $D2A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2A7,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2A7)
  $D2AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2AB,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2AB)
  $D2AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2AF,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2AF)
  $D2B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2B3,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2B3)
  $D2B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2B7,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2B7)
  $D2BA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2BB,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2BB)
  $D2BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2BF,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2BF)
  $D2C2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2C3,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2C3)
  $D2C6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2C7,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2C7)
  $D2CA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2CB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD2CB)
  $D2CD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2CE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD2CE)
  $D2D0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2D1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD2D1)
  $D2D3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2D4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD2D4)
  $D2D6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2D7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD2D7)
  $D2D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2DA,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2DA)
  $D2DD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2DE,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2DE)
  $D2E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2E2,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2E2)
  $D2E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2E6,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2E6)
  $D2E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2EA,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2EA)
  $D2ED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2EE,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2EE)
  $D2F1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2F2,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD2F2)
  $D2F5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2F6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD2F6)
  $D2FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D2FB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD2FB)
  $D2FF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D300,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD300)
  $D304,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D305,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD305)
  $D309,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D30A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD30A)
  $D30E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D30F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD30F)
  $D313,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D314,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD314)
  $D318,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D319,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD319)
  $D31D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D31E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD31E)
  $D322,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D323,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD323)
  $D327,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D328,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD328)
  $D32C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D32D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD32D)
  $D331,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D332,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD332)
  $D336,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D337,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD337)
  $D33B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D33C,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD33C)
  $D341,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D342,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD342)
  $D347,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D348,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD348)
  $D34D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D34E,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD34E)
  $D353,$01 End of the graphic.
  $D354,$08
N $D35C #FIGHTER15,2(fighter_15)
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
  $D365,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD365)
  $D366,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D367,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD367)
  $D369,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D36A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD36A)
  $D36C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D36D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD36D)
  $D36F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D370,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD370)
  $D372,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D373,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD373)
  $D375,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D376,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD376)
  $D378,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D379,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD379)
  $D37B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D37C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD37C)
  $D37E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D37F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD37F)
  $D381,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D382,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD382)
  $D384,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D385,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD385)
  $D387,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D388,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD388)
  $D38B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D38C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD38C)
  $D38F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D390,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD390)
  $D393,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D394,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD394)
  $D397,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D398,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD398)
  $D39B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D39C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD39C)
  $D3A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3A1,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD3A1)
  $D3A5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3A6,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD3A6)
  $D3AB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3AC,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD3AC)
  $D3B1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3B2,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD3B2)
  $D3B7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3B8,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD3B8)
  $D3BD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3BE,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD3BE)
  $D3C3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3C4,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD3C4)
  $D3C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3CA,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD3CA)
  $D3CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3D0,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD3D0)
  $D3D5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3D6,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD3D6)
  $D3DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3DC,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD3DC)
  $D3E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3E2,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD3E2)
  $D3E7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3E8,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD3E8)
  $D3ED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3EE,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD3EE)
  $D3F3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3F4,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD3F4)
  $D3F9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D3FA,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD3FA)
  $D3FF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D400,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD400)
  $D405,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D406,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD406)
  $D40B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D40C,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD40C)
  $D411,$01 End of the graphic.
  $D412,$08
N $D41A #FIGHTER16,2(fighter_16)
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
  $D423,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD423)
  $D425,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D426,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD426)
  $D428,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D429,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD429)
  $D42B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D42C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD42C)
  $D42E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D42F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD42F)
  $D431,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D432,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD432)
  $D434,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D435,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD435)
  $D437,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D438,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD438)
  $D43A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D43B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD43B)
  $D43D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D43E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD43E)
  $D441,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D442,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD442)
  $D445,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D446,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD446)
  $D449,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D44A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD44A)
  $D44D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D44E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD44E)
  $D452,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D453,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD453)
  $D457,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D458,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD458)
  $D45C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D45D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD45D)
  $D461,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D462,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD462)
  $D466,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D467,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD467)
  $D46C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D46D,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD46D)
  $D472,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D473,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD473)
  $D478,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D479,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD479)
  $D47F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D480,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD480)
  $D486,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D487,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD487)
  $D48D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D48E,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD48E)
  $D494,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D495,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD495)
  $D49C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D49D,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD49D)
  $D4A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4A5,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD4A5)
  $D4AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4AD,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD4AD)
  $D4B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4B5,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD4B5)
  $D4BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4BD,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD4BD)
  $D4C4,$01 End of the graphic.
  $D4C5,$08
N $D4CD #FIGHTER17,2(fighter_17)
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
  $D4D6,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD4D6)
  $D4D7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4D8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD4D8)
  $D4DA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4DB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD4DB)
  $D4DD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4DE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD4DE)
  $D4E0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4E1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD4E1)
  $D4E3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4E4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD4E4)
  $D4E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4E7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD4E7)
  $D4E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4EA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD4EA)
  $D4EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4ED,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD4ED)
  $D4EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4F0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD4F0)
  $D4F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4F3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD4F3)
  $D4F5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4F6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD4F6)
  $D4F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4F9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD4F9)
  $D4FB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4FC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD4FC)
  $D4FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D4FF,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD4FF)
  $D502,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D503,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD503)
  $D506,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D507,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD507)
  $D50C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D50D,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD50D)
  $D512,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D513,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD513)
  $D518,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D519,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD519)
  $D51E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D51F,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD51F)
  $D524,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D525,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD525)
  $D529,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D52A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD52A)
  $D52D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D52E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD52E)
  $D532,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D533,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD533)
  $D537,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D538,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD538)
  $D53B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D53C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD53C)
  $D53F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D540,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD540)
  $D543,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D544,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD544)
  $D547,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D548,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD548)
  $D54B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D54C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD54C)
  $D54F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D550,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD550)
  $D553,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D554,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD554)
  $D556,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D557,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD557)
  $D55A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D55B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD55B)
  $D55E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D55F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD55F)
  $D562,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D563,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD563)
  $D566,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D567,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD567)
  $D569,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D56A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD56A)
  $D56C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D56D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD56D)
  $D56F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D570,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD570)
  $D572,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D573,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD573)
  $D575,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D576,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD576)
  $D578,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D579,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD579)
  $D57B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D57C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD57C)
  $D57E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D57F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD57F)
  $D581,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D582,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD582)
  $D587,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D588,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD588)
  $D58D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D58E,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD58E)
  $D593,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D594,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD594)
  $D598,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D599,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD599)
  $D59C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D59D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD59D)
  $D59F,$01 End of the graphic.
  $D5A0,$08
N $D5A8 #FIGHTER18,2(fighter_18)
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
  $D5B1,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD5B1)
  $D5B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5B3,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD5B3)
  $D5B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5B5,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD5B5)
  $D5B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5B7,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD5B7)
  $D5B8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5B9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD5B9)
  $D5BB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5BC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD5BC)
  $D5BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5BF,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD5BF)
  $D5C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5C6,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD5C6)
  $D5CC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5CD,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD5CD)
  $D5D4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5D5,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD5D5)
  $D5DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5DC,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD5DC)
  $D5E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5E3,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD5E3)
  $D5E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5EA,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD5EA)
  $D5F0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5F1,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD5F1)
  $D5F7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5F8,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD5F8)
  $D5FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D5FF,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD5FF)
  $D605,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D606,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD606)
  $D60B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D60C,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD60C)
  $D611,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D612,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD612)
  $D617,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D618,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD618)
  $D61C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D61D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD61D)
  $D621,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D622,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD622)
  $D627,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D628,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD628)
  $D62D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D62E,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD62E)
  $D633,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D634,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD634)
  $D639,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D63A,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD63A)
  $D63F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D640,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD640)
  $D645,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D646,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD646)
  $D64B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D64C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD64C)
  $D650,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D651,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD651)
  $D655,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D656,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD656)
  $D65B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D65C,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD65C)
  $D661,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D662,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD662)
  $D667,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D668,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD668)
  $D66D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D66E,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD66E)
  $D673,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D674,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD674)
  $D678,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D679,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD679)
  $D67D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D67E,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD67E)
  $D67F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D680,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD680)
  $D681,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D682,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD682)
  $D683,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D684,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD684)
  $D688,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D689,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD689)
  $D68F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D690,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sD690)
  $D697,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D698,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD698)
  $D69E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D69F,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sD69F)
  $D6A5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6A6,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD6A6)
  $D6AB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6AC,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD6AC)
  $D6B1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6B2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD6B2)
  $D6B4,$01 End of the graphic.
  $D6B5,$08
N $D6BD #FIGHTER19,2(fighter_19)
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
  $D6C6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD6C6)
  $D6C8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6C9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD6C9)
  $D6CB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6CC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD6CC)
  $D6CE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6CF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD6CF)
  $D6D1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6D2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD6D2)
  $D6D4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6D5,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD6D5)
  $D6D8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6D9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD6D9)
  $D6DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6DC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD6DC)
  $D6DE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6DF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD6DF)
  $D6E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6E2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD6E2)
  $D6E4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6E5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD6E5)
  $D6E7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6E8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD6E8)
  $D6EA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6EB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD6EB)
  $D6ED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6EE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD6EE)
  $D6F0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6F1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD6F1)
  $D6F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6F5,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD6F5)
  $D6F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6F9,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD6F9)
  $D6FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D6FE,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD6FE)
  $D703,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D704,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD704)
  $D709,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D70A,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD70A)
  $D70F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D710,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD710)
  $D714,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D715,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD715)
  $D719,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D71A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD71A)
  $D71E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D71F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD71F)
  $D721,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D722,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD722)
  $D724,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D725,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD725)
  $D727,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D728,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD728)
  $D72A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D72B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD72B)
  $D72D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D72E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD72E)
  $D730,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D731,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD731)
  $D733,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D734,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD734)
  $D736,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D737,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD737)
  $D739,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D73A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD73A)
  $D73C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D73D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD73D)
  $D740,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D741,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD741)
  $D744,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D745,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD745)
  $D748,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D749,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD749)
  $D74C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D74D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD74D)
  $D750,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D751,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD751)
  $D755,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D756,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD756)
  $D75A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D75B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD75B)
  $D75F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D760,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD760)
  $D764,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D765,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD765)
  $D769,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D76A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD76A)
  $D76E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D76F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD76F)
  $D773,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D774,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD774)
  $D778,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D779,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD779)
  $D77D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D77E,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD77E)
  $D783,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D784,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD784)
  $D789,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D78A,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD78A)
  $D78F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D790,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD790)
  $D795,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D796,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD796)
  $D79A,$01 End of the graphic.
  $D79B,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D79C,$01 Vertical offset = #N(#PEEK(#PC)).
W $D79D,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D79F,$01 Width = #N(#PEEK(#PC)) bytes.
  $D7A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7A1,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD7A1)
  $D7A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7A3,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD7A3)
  $D7A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7A5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD7A5)
  $D7A7,$01 End of the graphic.
  $D7A8,$08
N $D7B0 #FIGHTER20,2(fighter_20)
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
  $D7B9,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD7B9)
  $D7BA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7BB,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD7BB)
  $D7BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7BF,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD7BF)
  $D7C3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7C4,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD7C4)
  $D7C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7CA,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD7CA)
  $D7CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7D0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD7D0)
  $D7D2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7D3,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD7D3)
  $D7D4,$01 End of the graphic.
  $D7D5,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D7D6,$01 Vertical offset = #N(#PEEK(#PC)).
W $D7D7,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D7D9,$01 Width = #N(#PEEK(#PC)) bytes.
  $D7DA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7DB,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD7DB)
  $D7DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7DD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD7DD)
  $D7DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7E0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD7E0)
  $D7E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7E3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD7E3)
  $D7E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7E6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD7E6)
  $D7E8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7E9,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD7E9)
  $D7EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7ED,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD7ED)
  $D7F0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7F1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD7F1)
  $D7F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7F5,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD7F5)
  $D7F9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7FA,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD7FA)
  $D7FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D7FF,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD7FF)
  $D803,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D804,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD804)
  $D807,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D808,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD808)
  $D80C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D80D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD80D)
  $D811,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D812,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD812)
  $D816,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D817,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD817)
  $D81B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D81C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD81C)
  $D820,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D821,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD821)
  $D825,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D826,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD826)
  $D82A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D82B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD82B)
  $D82F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D830,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD830)
  $D834,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D835,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD835)
  $D839,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D83A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD83A)
  $D83E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D83F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD83F)
  $D843,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D844,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD844)
  $D848,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D849,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD849)
  $D84C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D84D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD84D)
  $D851,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D852,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD852)
  $D856,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D857,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD857)
  $D85B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D85C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD85C)
  $D860,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D861,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD861)
  $D865,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D866,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD866)
  $D869,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D86A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD86A)
  $D86C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D86D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD86D)
  $D86F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D870,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD870)
  $D872,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D873,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD873)
  $D875,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D876,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD876)
  $D878,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D879,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD879)
  $D87B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D87C,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD87C)
  $D87D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D87E,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD87E)
  $D87F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D880,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD880)
  $D881,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D882,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD882)
  $D883,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D884,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD884)
  $D885,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D886,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD886)
  $D888,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D889,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD889)
  $D88B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D88C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD88C)
  $D88E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D88F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD88F)
  $D891,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D892,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD892)
  $D893,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D894,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD894)
  $D895,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D896,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD896)
  $D897,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D898,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD898)
  $D899,$01 End of the graphic.
  $D89A,$08
N $D8A2 #FIGHTER21,2(fighter_21)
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
  $D8AB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD8AB)
  $D8AD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8AE,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD8AE)
  $D8B3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8B4,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD8B4)
  $D8B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8BA,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD8BA)
  $D8BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8C0,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD8C0)
  $D8C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8C6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD8C6)
  $D8C8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8C9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD8C9)
  $D8CB,$01 End of the graphic.
  $D8CC,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D8CD,$01 Vertical offset = #N(#PEEK(#PC)).
W $D8CE,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D8D0,$01 Width = #N(#PEEK(#PC)) bytes.
  $D8D1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8D2,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD8D2)
  $D8D5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8D6,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD8D6)
  $D8D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8DA,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD8DA)
  $D8DD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8DE,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD8DE)
  $D8E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8E2,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD8E2)
  $D8E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8E7,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD8E7)
  $D8EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8EC,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD8EC)
  $D8F0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8F1,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD8F1)
  $D8F5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8F6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD8F6)
  $D8FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D8FB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD8FB)
  $D8FF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D900,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD900)
  $D904,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D905,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD905)
  $D909,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D90A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD90A)
  $D90E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D90F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD90F)
  $D913,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D914,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD914)
  $D918,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D919,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD919)
  $D91D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D91E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD91E)
  $D921,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D922,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD922)
  $D926,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D927,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD927)
  $D92B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D92C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD92C)
  $D930,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D931,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD931)
  $D935,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D936,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD936)
  $D93A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D93B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD93B)
  $D93F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D940,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD940)
  $D944,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D945,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD945)
  $D946,$01 End of the graphic.
  $D947,$08
N $D94F #FIGHTER22,2(fighter_22)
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
  $D958,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD958)
  $D95A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D95B,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD95B)
  $D960,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D961,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD961)
  $D966,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D967,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD967)
  $D96C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D96D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD96D)
  $D970,$01 End of the graphic.
  $D971,$01 Horizontal offset = #N(#PEEK(#PC)).
  $D972,$01 Vertical offset = #N(#PEEK(#PC)).
W $D973,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $D975,$01 Width = #N(#PEEK(#PC)) bytes.
  $D976,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D977,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sD977)
  $D978,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D979,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD979)
  $D97B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D97C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD97C)
  $D97E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D97F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD97F)
  $D981,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D982,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD982)
  $D984,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D985,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD985)
  $D987,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D988,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD988)
  $D98A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D98B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD98B)
  $D98D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D98E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD98E)
  $D990,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D991,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD991)
  $D993,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D994,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sD994)
  $D997,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D998,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD998)
  $D99A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D99B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD99B)
  $D99D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D99E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD99E)
  $D9A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9A1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD9A1)
  $D9A3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9A4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD9A4)
  $D9A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9A7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD9A7)
  $D9A9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9AA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD9AA)
  $D9AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9AD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD9AD)
  $D9AF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9B0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sD9B0)
  $D9B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9B3,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD9B3)
  $D9B7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9B8,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD9B8)
  $D9BD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9BE,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD9BE)
  $D9C3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9C4,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD9C4)
  $D9C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9CA,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD9CA)
  $D9CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9D0,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD9D0)
  $D9D5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9D6,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD9D6)
  $D9DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9DC,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD9DC)
  $D9E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9E2,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD9E2)
  $D9E7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9E8,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD9E8)
  $D9ED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9EE,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sD9EE)
  $D9F3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9F4,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD9F4)
  $D9F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9F9,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD9F9)
  $D9FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $D9FE,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sD9FE)
  $DA02,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA03,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDA03)
  $DA07,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA08,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDA08)
  $DA0B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA0C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDA0C)
  $DA0E,$01 End of the graphic.
  $DA0F,$08
N $DA17 #FIGHTER23,2(fighter_23)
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
  $DA20,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDA20)
  $DA24,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA25,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDA25)
  $DA29,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA2A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDA2A)
  $DA2E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA2F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDA2F)
  $DA33,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA34,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDA34)
  $DA38,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA39,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDA39)
  $DA3D,$01 End of the graphic.
  $DA3E,$01 Horizontal offset = #N(#PEEK(#PC)).
  $DA3F,$01 Vertical offset = #N(#PEEK(#PC)).
W $DA40,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $DA42,$01 Width = #N(#PEEK(#PC)) bytes.
  $DA43,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA44,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDA44)
  $DA46,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA47,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDA47)
  $DA49,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA4A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDA4A)
  $DA4C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA4D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDA4D)
  $DA4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA50,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDA50)
  $DA52,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA53,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDA53)
  $DA55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA56,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDA56)
  $DA58,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA59,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDA59)
  $DA5B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA5C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDA5C)
  $DA5E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA5F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDA5F)
  $DA61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA62,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDA62)
  $DA64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA65,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDA65)
  $DA67,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA68,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDA68)
  $DA6B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA6C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDA6C)
  $DA6F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA70,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDA70)
  $DA73,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA74,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDA74)
  $DA77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA78,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDA78)
  $DA7B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA7C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDA7C)
  $DA80,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA81,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDA81)
  $DA85,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA86,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDA86)
  $DA8A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA8B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDA8B)
  $DA8F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA90,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDA90)
  $DA94,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA95,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDA95)
  $DA99,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA9A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDA9A)
  $DA9E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DA9F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDA9F)
  $DAA3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAA4,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDAA4)
  $DAA8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAA9,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDAA9)
  $DAAD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAAE,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDAAE)
  $DAB2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAB3,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDAB3)
  $DAB7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAB8,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDAB8)
  $DABC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DABD,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDABD)
  $DAC1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAC2,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDAC2)
  $DAC6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAC7,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDAC7)
  $DACB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DACC,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDACC)
  $DACF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAD0,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDAD0)
  $DAD1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAD2,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDAD2)
  $DAD3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAD4,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDAD4)
  $DAD5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAD6,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDAD6)
  $DAD7,$01 End of the graphic.
  $DAD8,$08
N $DAE0 #FIGHTER24,2(fighter_24)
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
  $DAE9,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDAE9)
  $DAEA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAEB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDAEB)
  $DAED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAEE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDAEE)
  $DAF0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAF1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDAF1)
  $DAF3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAF4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDAF4)
  $DAF6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAF7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDAF7)
  $DAF9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAFA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDAFA)
  $DAFC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DAFD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDAFD)
  $DAFF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB00,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDB00)
  $DB03,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB04,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sDB04)
  $DB09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB0A,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDB0A)
  $DB10,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB11,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDB11)
  $DB17,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB18,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDB18)
  $DB1E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB1F,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDB1F)
  $DB25,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB26,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDB26)
  $DB2C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB2D,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sDB2D)
  $DB32,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB33,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDB33)
  $DB39,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB3A,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDB3A)
  $DB40,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB41,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDB41)
  $DB47,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB48,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDB48)
  $DB4E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB4F,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDB4F)
  $DB55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB56,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDB56)
  $DB5C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB5D,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDB5D)
  $DB63,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB64,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDB64)
  $DB6A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB6B,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDB6B)
  $DB71,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB72,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sDB72)
  $DB77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB78,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDB78)
  $DB7C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB7D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDB7D)
  $DB81,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB82,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDB82)
  $DB85,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB86,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDB86)
  $DB89,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB8A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDB8A)
  $DB8D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB8E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDB8E)
  $DB90,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB91,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDB91)
  $DB93,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB94,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDB94)
  $DB96,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB97,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDB97)
  $DB99,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB9A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDB9A)
  $DB9C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DB9D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDB9D)
  $DB9F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBA0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDBA0)
  $DBA2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBA3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDBA3)
  $DBA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBA6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDBA6)
  $DBA8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBA9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDBA9)
  $DBAB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBAC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDBAC)
  $DBAE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBAF,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDBAF)
  $DBB0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBB1,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDBB1)
  $DBB5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBB6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDBB6)
  $DBBA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBBB,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDBBB)
  $DBC1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBC2,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDBC2)
  $DBC8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBC9,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDBC9)
  $DBCF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBD0,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sDBD0)
  $DBD5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBD6,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDBD6)
  $DBD9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBDA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDBDA)
  $DBDC,$01 End of the graphic.
  $DBDD,$08
N $DBE5 #FIGHTER25,2(fighter_25)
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
  $DBEE,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDBEE)
  $DBEF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBF0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDBF0)
  $DBF2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBF3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDBF3)
  $DBF5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBF6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDBF6)
  $DBF8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBF9,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDBF9)
  $DBFC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DBFD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDBFD)
  $DBFF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC00,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDC00)
  $DC02,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC03,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDC03)
  $DC05,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC06,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDC06)
  $DC08,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC09,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC09)
  $DC0C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC0D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC0D)
  $DC10,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC11,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC11)
  $DC14,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC15,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDC15)
  $DC17,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC18,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC18)
  $DC1B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC1C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC1C)
  $DC1F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC20,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC20)
  $DC23,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC24,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC24)
  $DC27,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC28,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC28)
  $DC2B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC2C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC2C)
  $DC2F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC30,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC30)
  $DC33,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC34,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC34)
  $DC37,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC38,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC38)
  $DC3B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC3C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC3C)
  $DC3F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC40,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC40)
  $DC43,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC44,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC44)
  $DC47,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC48,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDC48)
  $DC4C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC4D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDC4D)
  $DC51,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC52,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDC52)
  $DC56,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC57,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDC57)
  $DC5B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC5C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDC5C)
  $DC60,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC61,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC61)
  $DC64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC65,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC65)
  $DC68,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC69,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC69)
  $DC6C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC6D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC6D)
  $DC70,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC71,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC71)
  $DC74,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC75,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDC75)
  $DC77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC78,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC78)
  $DC7B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC7C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC7C)
  $DC7F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC80,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC80)
  $DC83,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC84,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC84)
  $DC87,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC88,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDC88)
  $DC8C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC8D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC8D)
  $DC90,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC91,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC91)
  $DC94,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC95,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC95)
  $DC98,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC99,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC99)
  $DC9C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DC9D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDC9D)
  $DCA0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCA1,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDCA1)
  $DCA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCA6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDCA6)
  $DCAA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCAB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDCAB)
  $DCAF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCB0,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDCB0)
  $DCB4,$01 End of the graphic.
  $DCB5,$08
N $DCBD #FIGHTER26,2(fighter_26)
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
  $DCC6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCC6)
  $DCC8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCC9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCC9)
  $DCCB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCCC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCCC)
  $DCCE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCCF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCCF)
  $DCD1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCD2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCD2)
  $DCD4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCD5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCD5)
  $DCD7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCD8,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDCD8)
  $DCDB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCDC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCDC)
  $DCDE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCDF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCDF)
  $DCE1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCE2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCE2)
  $DCE4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCE5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCE5)
  $DCE7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCE8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCE8)
  $DCEA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCEB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCEB)
  $DCED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCEE,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDCEE)
  $DCEF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCF0,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDCF0)
  $DCF1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCF2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCF2)
  $DCF4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCF5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCF5)
  $DCF7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCF8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCF8)
  $DCFA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCFB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCFB)
  $DCFD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DCFE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDCFE)
  $DD00,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD01,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD01)
  $DD03,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD04,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD04)
  $DD06,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD07,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD07)
  $DD09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD0A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD0A)
  $DD0C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD0D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD0D)
  $DD0F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD10,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD10)
  $DD12,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD13,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD13)
  $DD15,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD16,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD16)
  $DD18,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD19,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD19)
  $DD1B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD1C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD1C)
  $DD1E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD1F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD1F)
  $DD21,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD22,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD22)
  $DD24,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD25,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD25)
  $DD27,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD28,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD28)
  $DD2A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD2B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD2B)
  $DD2D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD2E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD2E)
  $DD30,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD31,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD31)
  $DD33,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD34,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD34)
  $DD36,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD37,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD37)
  $DD39,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD3A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD3A)
  $DD3C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD3D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD3D)
  $DD3F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD40,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDD40)
  $DD41,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD42,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDD42)
  $DD43,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD44,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDD44)
  $DD45,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD46,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDD46)
  $DD47,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD48,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDD48)
  $DD49,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD4A,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDD4A)
  $DD4B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD4C,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDD4C)
  $DD4D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD4E,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDD4E)
  $DD4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD50,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD50)
  $DD52,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD53,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD53)
  $DD55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD56,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD56)
  $DD58,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD59,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD59)
  $DD5B,$01 End of the graphic.
  $DD5C,$08
N $DD64 #FIGHTER27,2(fighter_27)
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
  $DD6D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD6D)
  $DD6F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD70,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD70)
  $DD72,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD73,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD73)
  $DD75,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD76,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD76)
  $DD78,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD79,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD79)
  $DD7B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD7C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD7C)
  $DD7E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD7F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD7F)
  $DD81,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD82,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD82)
  $DD84,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD85,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD85)
  $DD87,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD88,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD88)
  $DD8A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD8B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD8B)
  $DD8D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD8E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD8E)
  $DD90,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD91,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDD91)
  $DD93,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD94,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDD94)
  $DD97,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD98,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDD98)
  $DD9B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DD9C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDD9C)
  $DDA0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDA1,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDDA1)
  $DDA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDA6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDDA6)
  $DDAA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDAB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDDAB)
  $DDAF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDB0,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDDB0)
  $DDB4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDB5,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDDB5)
  $DDB9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDBA,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDDBA)
  $DDBE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDBF,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDDBF)
  $DDC3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDC4,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDDC4)
  $DDC7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDC8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDDC8)
  $DDCA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDCB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDDCB)
  $DDCD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDCE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDDCE)
  $DDD0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDD1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDDD1)
  $DDD3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDD4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDDD4)
  $DDD6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDD7,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDDD7)
  $DDDA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDDB,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDDDB)
  $DDDE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDDF,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDDDF)
  $DDE2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDE3,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDDE3)
  $DDE6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDE7,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDDE7)
  $DDEA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDEB,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDDEB)
  $DDEE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDEF,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDDEF)
  $DDF2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDF3,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDDF3)
  $DDF6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDF7,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDDF7)
  $DDFA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDFB,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDDFB)
  $DDFE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DDFF,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDDFF)
  $DE02,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE03,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE03)
  $DE06,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE07,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE07)
  $DE0A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE0B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE0B)
  $DE0E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE0F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE0F)
  $DE12,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE13,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE13)
  $DE16,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE17,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE17)
  $DE1A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE1B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE1B)
  $DE1E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE1F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDE1F)
  $DE23,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE24,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDE24)
  $DE28,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE29,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDE29)
  $DE2D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE2E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDE2E)
  $DE32,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE33,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE33)
  $DE36,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE37,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE37)
  $DE3A,$01 End of the graphic.
  $DE3B,$08
N $DE43 #FIGHTER28,2(fighter_28)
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
  $DE4C,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDE4C)
  $DE4D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE4E,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDE4E)
  $DE4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE50,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDE50)
  $DE52,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE53,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDE53)
  $DE55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE56,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE56)
  $DE59,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE5A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE5A)
  $DE5D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE5E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE5E)
  $DE61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE62,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDE62)
  $DE64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE65,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDE65)
  $DE67,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE68,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDE68)
  $DE6A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE6B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDE6B)
  $DE6D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE6E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDE6E)
  $DE70,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE71,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE71)
  $DE74,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE75,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE75)
  $DE78,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE79,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE79)
  $DE7C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE7D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE7D)
  $DE80,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE81,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE81)
  $DE84,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE85,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDE85)
  $DE88,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE89,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDE89)
  $DE8D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE8E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDE8E)
  $DE92,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE93,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDE93)
  $DE97,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE98,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDE98)
  $DE9C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DE9D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDE9D)
  $DEA1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEA2,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDEA2)
  $DEA6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEA7,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDEA7)
  $DEAB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEAC,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDEAC)
  $DEB0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEB1,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDEB1)
  $DEB5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEB6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDEB6)
  $DEBA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEBB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDEBB)
  $DEBF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEC0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDEC0)
  $DEC2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEC3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDEC3)
  $DEC5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEC6,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDEC6)
  $DEC7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEC8,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDEC8)
  $DEC9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DECA,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDECA)
  $DECB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DECC,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDECC)
  $DECD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DECE,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDECE)
  $DECF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DED0,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDED0)
  $DED1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DED2,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDED2)
  $DED3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DED4,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDED4)
  $DED5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DED6,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDED6)
  $DED7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DED8,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDED8)
  $DED9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEDA,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDEDA)
  $DEDB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEDC,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDEDC)
  $DEDD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEDE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDEDE)
  $DEE0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEE1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDEE1)
  $DEE4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEE5,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDEE5)
  $DEE9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEEA,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDEEA)
  $DEEE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEEF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDEEF)
  $DEF1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DEF2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDEF2)
  $DEF4,$01 End of the graphic.
  $DEF5,$08
N $DEFD #FIGHTER29,2(fighter_29)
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
  $DF06,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDF06)
  $DF07,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF08,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDF08)
  $DF09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF0A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF0A)
  $DF0C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF0D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF0D)
  $DF0F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF10,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF10)
  $DF12,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF13,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF13)
  $DF15,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF16,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF16)
  $DF18,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF19,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF19)
  $DF1B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF1C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sDF1C)
  $DF1F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF20,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sDF20)
  $DF25,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF26,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDF26)
  $DF2C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF2D,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDF2D)
  $DF33,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF34,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDF34)
  $DF3A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF3B,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDF3B)
  $DF41,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF42,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDF42)
  $DF48,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF49,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDF49)
  $DF4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF50,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sDF50)
  $DF55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF56,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sDF56)
  $DF5B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF5C,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sDF5C)
  $DF61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF62,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sDF62)
  $DF67,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF68,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDF68)
  $DF6C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF6D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDF6D)
  $DF71,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF72,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF72)
  $DF74,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF75,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF75)
  $DF77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF78,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF78)
  $DF7A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF7B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF7B)
  $DF7D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF7E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF7E)
  $DF80,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF81,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF81)
  $DF83,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF84,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF84)
  $DF86,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF87,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF87)
  $DF89,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF8A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF8A)
  $DF8C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF8D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF8D)
  $DF8F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF90,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF90)
  $DF92,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF93,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF93)
  $DF95,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF96,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF96)
  $DF98,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF99,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF99)
  $DF9B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF9C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF9C)
  $DF9E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DF9F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDF9F)
  $DFA1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFA2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFA2)
  $DFA4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFA5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFA5)
  $DFA7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFA8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFA8)
  $DFAA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFAB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sDFAB)
  $DFAF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFB0,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sDFB0)
  $DFB6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFB7,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sDFB7)
  $DFBC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFBD,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sDFBD)
  $DFC2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFC3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFC3)
  $DFC5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFC6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFC6)
  $DFC8,$01 End of the graphic.
  $DFC9,$01 Horizontal offset = #N(#PEEK(#PC)).
  $DFCA,$01 Vertical offset = #N(#PEEK(#PC)).
W $DFCB,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $DFCD,$01 Width = #N(#PEEK(#PC)) bytes.
  $DFCE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFCF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFCF)
  $DFD1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFD2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFD2)
  $DFD4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFD5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFD5)
  $DFD7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFD8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFD8)
  $DFDA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFDB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFDB)
  $DFDD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFDE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFDE)
  $DFE0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFE1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFE1)
  $DFE3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFE4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFE4)
  $DFE6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFE7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFE7)
  $DFE9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFEA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFEA)
  $DFEC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFED,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sDFED)
  $DFEF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFF0,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDFF0)
  $DFF1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFF2,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDFF2)
  $DFF3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $DFF4,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sDFF4)
  $DFF5,$01 End of the graphic.
  $DFF6,$08
N $DFFE Frame #N$1E is a kick, with the leg out to the side.
N $DFFE #FIGHTER30,2(fighter_30)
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
  $E007,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE007)
  $E009,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E00A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE00A)
  $E00C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E00D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE00D)
  $E00F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E010,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE010)
  $E012,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E013,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE013)
  $E017,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E018,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE018)
  $E01C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E01D,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE01D)
  $E022,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E023,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE023)
  $E028,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E029,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE029)
  $E02E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E02F,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE02F)
  $E034,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E035,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE035)
  $E03A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E03B,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE03B)
  $E041,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E042,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE042)
  $E048,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E049,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE049)
  $E04F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E050,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE050)
  $E056,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E057,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE057)
  $E05D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E05E,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE05E)
  $E064,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E065,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE065)
  $E069,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E06A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE06A)
  $E06E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E06F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE06F)
  $E073,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E074,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE074)
  $E078,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E079,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE079)
  $E07D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E07E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE07E)
  $E082,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E083,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE083)
  $E087,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E088,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE088)
  $E08C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E08D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE08D)
  $E091,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E092,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE092)
  $E096,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E097,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE097)
  $E09A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E09B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE09B)
  $E09E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E09F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE09F)
  $E0A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0A3,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE0A3)
  $E0A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0A7,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE0A7)
  $E0AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0AB,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE0AB)
  $E0AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0AF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE0AF)
  $E0B1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0B2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE0B2)
  $E0B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0B5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE0B5)
  $E0B7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0B8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE0B8)
  $E0BA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0BB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE0BB)
  $E0BD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0BE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE0BE)
  $E0C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0C1,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE0C1)
  $E0C6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0C7,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE0C7)
  $E0CD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0CE,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE0CE)
  $E0D4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0D5,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE0D5)
  $E0DA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0DB,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE0DB)
  $E0E0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0E1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE0E1)
  $E0E3,$01 End of the graphic.
  $E0E4,$08
N $E0EC #FIGHTER31,2(fighter_31)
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
  $E0F5,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE0F5)
  $E0F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0F7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE0F7)
  $E0F9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0FA,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE0FA)
  $E0FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E0FE,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE0FE)
  $E101,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E102,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE102)
  $E104,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E105,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE105)
  $E107,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E108,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE108)
  $E10B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E10C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE10C)
  $E10F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E110,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE110)
  $E113,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E114,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE114)
  $E117,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E118,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE118)
  $E11B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E11C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE11C)
  $E11E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E11F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE11F)
  $E121,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E122,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE122)
  $E124,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E125,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE125)
  $E129,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E12A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE12A)
  $E12E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E12F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE12F)
  $E133,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E134,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE134)
  $E138,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E139,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE139)
  $E13D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E13E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE13E)
  $E142,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E143,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE143)
  $E146,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E147,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE147)
  $E14A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E14B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE14B)
  $E14E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E14F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE14F)
  $E152,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E153,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE153)
  $E156,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E157,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE157)
  $E159,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E15A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE15A)
  $E15C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E15D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE15D)
  $E15F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E160,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE160)
  $E162,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E163,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE163)
  $E165,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E166,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE166)
  $E168,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E169,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE169)
  $E16B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E16C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE16C)
  $E16E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E16F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE16F)
  $E171,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E172,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE172)
  $E174,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E175,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE175)
  $E176,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E177,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE177)
  $E178,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E179,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE179)
  $E17A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E17B,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE17B)
  $E17C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E17D,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE17D)
  $E17E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E17F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE17F)
  $E182,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E183,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE183)
  $E187,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E188,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE188)
  $E18C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E18D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE18D)
  $E191,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E192,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE192)
  $E196,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E197,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE197)
  $E19B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E19C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE19C)
  $E19E,$01 End of the graphic.
  $E19F,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E1A0,$01 Vertical offset = #N(#PEEK(#PC)).
W $E1A1,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E1A3,$01 Width = #N(#PEEK(#PC)) bytes.
  $E1A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1A5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE1A5)
  $E1A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1A8,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE1A8)
  $E1A9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1AA,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE1AA)
  $E1AB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1AC,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE1AC)
  $E1AD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1AE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE1AE)
  $E1B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1B1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE1B1)
  $E1B3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1B4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE1B4)
  $E1B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1B7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE1B7)
  $E1B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1BA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE1BA)
  $E1BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1BD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE1BD)
  $E1BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1C0,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE1C0)
  $E1C1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1C2,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE1C2)
  $E1C3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1C4,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE1C4)
  $E1C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1C6,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE1C6)
  $E1C7,$01 End of the graphic.
  $E1C8,$08
N $E1D0 #FIGHTER32,2(fighter_32)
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
  $E1D9,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE1D9)
  $E1DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1DD,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE1DD)
  $E1E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1E2,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE1E2)
  $E1E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1E7,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE1E7)
  $E1EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1EC,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE1EC)
  $E1F0,$01 End of the graphic.
  $E1F1,$01 Horizontal offset = #N(#PEEK(#PC)).
  $E1F2,$01 Vertical offset = #N(#PEEK(#PC)).
W $E1F3,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $E1F5,$01 Width = #N(#PEEK(#PC)) bytes.
  $E1F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1F7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE1F7)
  $E1F9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1FA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE1FA)
  $E1FC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E1FD,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE1FD)
  $E201,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E202,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE202)
  $E206,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E207,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE207)
  $E20A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E20B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE20B)
  $E20E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E20F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE20F)
  $E212,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E213,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE213)
  $E216,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E217,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE217)
  $E21A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E21B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE21B)
  $E21E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E21F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE21F)
  $E222,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E223,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE223)
  $E226,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E227,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE227)
  $E22A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E22B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE22B)
  $E22E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E22F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE22F)
  $E232,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E233,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE233)
  $E236,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E237,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE237)
  $E23A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E23B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE23B)
  $E23E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E23F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE23F)
  $E242,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E243,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE243)
  $E246,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E247,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE247)
  $E24A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E24B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE24B)
  $E24E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E24F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE24F)
  $E252,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E253,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE253)
  $E255,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E256,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE256)
  $E258,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E259,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE259)
  $E25B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E25C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE25C)
  $E25E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E25F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE25F)
  $E261,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E262,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE262)
  $E264,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E265,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE265)
  $E267,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E268,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE268)
  $E26A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E26B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE26B)
  $E26D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E26E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE26E)
  $E270,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E271,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE271)
  $E273,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E274,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE274)
  $E276,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E277,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE277)
  $E279,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E27A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE27A)
  $E27C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E27D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE27D)
  $E27F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E280,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE280)
  $E282,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E283,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE283)
  $E285,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E286,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE286)
  $E288,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E289,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE289)
  $E28A,$01 End of the graphic.
  $E28B,$08
N $E293 #FIGHTER33,2(fighter_33)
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
  $E29C,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE29C)
  $E29D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E29E,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE29E)
  $E29F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2A0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2A0)
  $E2A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2A3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2A3)
  $E2A5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2A6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2A6)
  $E2A8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2A9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2A9)
  $E2AB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2AC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2AC)
  $E2AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2AF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2AF)
  $E2B1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2B2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2B2)
  $E2B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2B5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2B5)
  $E2B7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2B8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2B8)
  $E2BA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2BB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2BB)
  $E2BD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2BE,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE2BE)
  $E2C1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2C2,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE2C2)
  $E2C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2C6,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE2C6)
  $E2C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2CA,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE2CA)
  $E2CD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2CE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2CE)
  $E2D0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2D1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2D1)
  $E2D3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2D4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2D4)
  $E2D6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2D7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2D7)
  $E2D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2DA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2DA)
  $E2DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2DD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2DD)
  $E2DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2E0,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE2E0)
  $E2E3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2E4,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE2E4)
  $E2E7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2E8,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE2E8)
  $E2EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2EC,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE2EC)
  $E2EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2F0,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE2F0)
  $E2F3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2F4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2F4)
  $E2F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2F7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE2F7)
  $E2F9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2FA,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE2FA)
  $E2FB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2FC,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE2FC)
  $E2FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E2FE,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE2FE)
  $E2FF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E300,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE300)
  $E301,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E302,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE302)
  $E303,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E304,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE304)
  $E305,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E306,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE306)
  $E307,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E308,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE308)
  $E309,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E30A,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE30A)
  $E30B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E30C,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE30C)
  $E30D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E30E,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE30E)
  $E30F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E310,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE310)
  $E311,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E312,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE312)
  $E313,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E314,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE314)
  $E315,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E316,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE316)
  $E319,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E31A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE31A)
  $E31E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E31F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE31F)
  $E323,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E324,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE324)
  $E329,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E32A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE32A)
  $E32D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E32E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE32E)
  $E330,$01 End of the graphic.
  $E331,$08
N $E339 #FIGHTER34,2(fighter_34)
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
  $E342,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE342)
  $E344,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E345,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE345)
  $E347,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E348,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE348)
  $E34A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E34B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE34B)
  $E34D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E34E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE34E)
  $E350,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E351,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE351)
  $E353,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E354,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE354)
  $E356,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E357,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE357)
  $E359,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E35A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE35A)
  $E35D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E35E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE35E)
  $E361,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E362,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE362)
  $E365,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E366,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE366)
  $E369,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E36A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE36A)
  $E36E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E36F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE36F)
  $E372,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E373,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE373)
  $E376,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E377,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE377)
  $E37A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E37B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE37B)
  $E37E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E37F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE37F)
  $E382,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E383,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE383)
  $E388,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E389,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE389)
  $E38E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E38F,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE38F)
  $E395,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E396,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE396)
  $E39C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E39D,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE39D)
  $E3A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3A3,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE3A3)
  $E3A8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3A9,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE3A9)
  $E3AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3AF,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE3AF)
  $E3B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3B5,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE3B5)
  $E3B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3BA,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE3BA)
  $E3BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3BF,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE3BF)
  $E3C3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3C4,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE3C4)
  $E3C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3CA,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE3CA)
  $E3CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3D0,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE3D0)
  $E3D5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3D6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE3D6)
  $E3DA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3DB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE3DB)
  $E3DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3E0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE3E0)
  $E3E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3E3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE3E3)
  $E3E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3E6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE3E6)
  $E3E8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3E9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE3E9)
  $E3EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3EC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE3EC)
  $E3EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3EF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE3EF)
  $E3F1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3F2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE3F2)
  $E3F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3F5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE3F5)
  $E3F7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3F8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE3F8)
  $E3FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3FB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE3FB)
  $E3FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E3FE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE3FE)
  $E400,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E401,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE401)
  $E403,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E404,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE404)
  $E407,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E408,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE408)
  $E40D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E40E,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE40E)
  $E415,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E416,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE416)
  $E41D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E41E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE41E)
  $E421,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E422,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE422)
  $E425,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E426,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE426)
  $E427,$01 End of the graphic.
  $E428,$08
N $E430 #FIGHTER35,2(fighter_35)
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
  $E439,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE439)
  $E43B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E43C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE43C)
  $E43E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E43F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE43F)
  $E441,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E442,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE442)
  $E444,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E445,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE445)
  $E447,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E448,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE448)
  $E44A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E44B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE44B)
  $E44D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E44E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE44E)
  $E450,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E451,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE451)
  $E453,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E454,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE454)
  $E456,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E457,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE457)
  $E459,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E45A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE45A)
  $E45C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E45D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE45D)
  $E45F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E460,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE460)
  $E462,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E463,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE463)
  $E465,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E466,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE466)
  $E468,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E469,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE469)
  $E46C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E46D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE46D)
  $E470,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E471,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE471)
  $E474,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E475,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE475)
  $E478,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E479,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE479)
  $E47C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E47D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE47D)
  $E480,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E481,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE481)
  $E484,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E485,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE485)
  $E488,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E489,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE489)
  $E48C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E48D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE48D)
  $E490,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E491,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE491)
  $E494,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E495,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE495)
  $E498,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E499,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE499)
  $E49C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E49D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE49D)
  $E4A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4A1,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE4A1)
  $E4A5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4A6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE4A6)
  $E4AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4AB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE4AB)
  $E4AF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4B0,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE4B0)
  $E4B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4B5,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE4B5)
  $E4BA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4BB,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE4BB)
  $E4C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4C1,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE4C1)
  $E4C6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4C7,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE4C7)
  $E4CC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4CD,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE4CD)
  $E4D2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4D3,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE4D3)
  $E4D7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4D8,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE4D8)
  $E4DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4DD,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE4DD)
  $E4E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4E2,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE4E2)
  $E4E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4E7,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE4E7)
  $E4EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4EC,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE4EC)
  $E4F0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4F1,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE4F1)
  $E4F5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4F6,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE4F6)
  $E4FB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E4FC,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE4FC)
  $E501,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E502,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE502)
  $E507,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E508,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE508)
  $E50D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E50E,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE50E)
  $E513,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E514,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE514)
  $E519,$01 End of the graphic.
  $E51A,$08
N $E522 #FIGHTER36,2(fighter_36)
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
  $E52B,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE52B)
  $E52C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E52D,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE52D)
  $E52E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E52F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE52F)
  $E531,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E532,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE532)
  $E536,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E537,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE537)
  $E53C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E53D,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE53D)
  $E542,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E543,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE543)
  $E549,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E54A,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE54A)
  $E550,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E551,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE551)
  $E557,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E558,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE558)
  $E55E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E55F,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE55F)
  $E564,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E565,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE565)
  $E56A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E56B,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE56B)
  $E570,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E571,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE571)
  $E575,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E576,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE576)
  $E57A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E57B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE57B)
  $E57F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E580,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE580)
  $E584,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E585,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE585)
  $E589,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E58A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE58A)
  $E58E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E58F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE58F)
  $E593,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E594,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE594)
  $E598,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E599,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE599)
  $E59D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E59E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE59E)
  $E5A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5A3,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE5A3)
  $E5A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5A8,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE5A8)
  $E5AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5AD,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE5AD)
  $E5B1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5B2,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE5B2)
  $E5B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5B7,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE5B7)
  $E5BB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5BC,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE5BC)
  $E5C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5C1,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE5C1)
  $E5C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5C6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE5C6)
  $E5CA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5CB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE5CB)
  $E5CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5D0,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE5D0)
  $E5D4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5D5,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE5D5)
  $E5D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5DA,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE5DA)
  $E5DE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5DF,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE5DF)
  $E5E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5E3,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE5E3)
  $E5E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5E7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE5E7)
  $E5E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5EA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE5EA)
  $E5EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5ED,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE5ED)
  $E5F3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5F4,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE5F4)
  $E5FB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E5FC,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE5FC)
  $E603,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E604,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE604)
  $E60B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E60C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE60C)
  $E60F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E610,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE610)
  $E612,$01 End of the graphic.
  $E613,$08
N $E61B #FIGHTER37,2(fighter_37)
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
  $E624,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE624)
  $E626,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E627,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE627)
  $E629,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E62A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE62A)
  $E62C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E62D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE62D)
  $E62F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E630,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE630)
  $E632,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E633,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE633)
  $E635,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E636,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE636)
  $E638,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E639,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE639)
  $E63B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E63C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE63C)
  $E63E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E63F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE63F)
  $E641,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E642,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE642)
  $E644,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E645,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE645)
  $E648,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E649,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE649)
  $E64D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E64E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE64E)
  $E652,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E653,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE653)
  $E657,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E658,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE658)
  $E65C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E65D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE65D)
  $E661,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E662,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE662)
  $E666,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E667,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE667)
  $E66B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E66C,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE66C)
  $E671,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E672,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE672)
  $E677,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E678,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE678)
  $E67D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E67E,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE67E)
  $E683,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E684,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE684)
  $E689,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E68A,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE68A)
  $E68F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E690,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE690)
  $E693,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E694,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE694)
  $E697,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E698,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE698)
  $E69C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E69D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE69D)
  $E6A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6A1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE6A1)
  $E6A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6A5,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE6A5)
  $E6A8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6A9,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE6A9)
  $E6AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6AD,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE6AD)
  $E6B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6B1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE6B1)
  $E6B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6B5,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE6B5)
  $E6B8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6B9,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE6B9)
  $E6BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6BD,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE6BD)
  $E6C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6C1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE6C1)
  $E6C4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6C5,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE6C5)
  $E6C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6CA,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE6CA)
  $E6CE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6CF,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE6CF)
  $E6D3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6D4,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE6D4)
  $E6D8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6D9,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE6D9)
  $E6DD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6DE,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE6DE)
  $E6E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6E3,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE6E3)
  $E6E7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6E8,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE6E8)
  $E6EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6ED,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE6ED)
  $E6F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6F3,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE6F3)
  $E6F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6F9,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE6F9)
  $E6FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E6FF,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE6FF)
  $E704,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E705,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE705)
  $E709,$01 End of the graphic.
  $E70A,$08
N $E712 #FIGHTER38,2(fighter_38)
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
  $E71B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE71B)
  $E71D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E71E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE71E)
  $E720,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E721,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE721)
  $E723,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E724,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE724)
  $E726,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E727,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE727)
  $E729,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E72A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE72A)
  $E72C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E72D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE72D)
  $E72F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E730,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE730)
  $E732,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E733,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE733)
  $E735,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E736,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE736)
  $E738,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E739,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE739)
  $E73B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E73C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE73C)
  $E73F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E740,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE740)
  $E743,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E744,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE744)
  $E747,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E748,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE748)
  $E74B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E74C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE74C)
  $E74F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E750,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE750)
  $E754,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E755,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE755)
  $E759,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E75A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE75A)
  $E75E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E75F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE75F)
  $E763,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E764,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE764)
  $E768,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E769,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE769)
  $E76E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E76F,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE76F)
  $E774,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E775,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE775)
  $E77A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E77B,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE77B)
  $E780,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E781,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE781)
  $E784,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E785,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE785)
  $E788,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E789,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE789)
  $E78C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E78D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE78D)
  $E790,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E791,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE791)
  $E794,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E795,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE795)
  $E798,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E799,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE799)
  $E79C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E79D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE79D)
  $E7A1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7A2,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE7A2)
  $E7A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7A7,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE7A7)
  $E7AB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7AC,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE7AC)
  $E7B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7B1,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE7B1)
  $E7B5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7B6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE7B6)
  $E7BA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7BB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE7BB)
  $E7BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7C0,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE7C0)
  $E7C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7C6,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE7C6)
  $E7CB,$01 End of the graphic.
  $E7CC,$08
N $E7D4 #FIGHTER39,2(fighter_39)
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
  $E7DD,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE7DD)
  $E7DE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7DF,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE7DF)
  $E7E0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7E1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE7E1)
  $E7E4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7E5,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE7E5)
  $E7E8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7E9,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE7E9)
  $E7EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7ED,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE7ED)
  $E7EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7F0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE7F0)
  $E7F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7F3,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE7F3)
  $E7F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7F7,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE7F7)
  $E7FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7FB,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE7FB)
  $E7FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E7FF,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE7FF)
  $E802,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E803,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE803)
  $E807,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E808,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE808)
  $E80C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E80D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE80D)
  $E811,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E812,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE812)
  $E816,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E817,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE817)
  $E81B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E81C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE81C)
  $E820,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E821,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE821)
  $E825,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E826,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE826)
  $E82A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E82B,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE82B)
  $E830,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E831,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE831)
  $E836,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E837,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE837)
  $E83D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E83E,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE83E)
  $E844,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E845,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE845)
  $E84B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E84C,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE84C)
  $E852,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E853,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE853)
  $E859,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E85A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE85A)
  $E85E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E85F,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE85F)
  $E864,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E865,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE865)
  $E86A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E86B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE86B)
  $E86F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E870,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE870)
  $E877,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E878,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE878)
  $E87F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E880,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE880)
  $E887,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E888,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE888)
  $E88D,$01 End of the graphic.
  $E88E,$08
N $E896 #FIGHTER40,2(fighter_40)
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
  $E89F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE89F)
  $E8A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8A3,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE8A3)
  $E8A8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8A9,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE8A9)
  $E8AF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8B0,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE8B0)
  $E8B7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8B8,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE8B8)
  $E8BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8C0,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE8C0)
  $E8C7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8C8,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE8C8)
  $E8CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8D0,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE8D0)
  $E8D7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8D8,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE8D8)
  $E8DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8E0,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE8E0)
  $E8E7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E8E8,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sE8E8)
  $E8EF,$01 End of the graphic.
  $E8F0,$08
N $E8F8 #FIGHTER41,2(fighter_41)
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
  $E901,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE901)
  $E903,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E904,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE904)
  $E906,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E907,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE907)
  $E909,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E90A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE90A)
  $E90C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E90D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE90D)
  $E90F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E910,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE910)
  $E912,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E913,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE913)
  $E915,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E916,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE916)
  $E918,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E919,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE919)
  $E91B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E91C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE91C)
  $E91E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E91F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE91F)
  $E922,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E923,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE923)
  $E926,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E927,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE927)
  $E92A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E92B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE92B)
  $E92F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E930,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE930)
  $E934,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E935,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE935)
  $E939,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E93A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE93A)
  $E93E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E93F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE93F)
  $E943,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E944,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE944)
  $E947,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E948,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE948)
  $E94B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E94C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE94C)
  $E94E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E94F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE94F)
  $E951,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E952,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE952)
  $E954,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E955,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE955)
  $E957,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E958,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE958)
  $E95A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E95B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE95B)
  $E95D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E95E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE95E)
  $E961,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E962,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE962)
  $E965,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E966,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE966)
  $E969,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E96A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE96A)
  $E96D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E96E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE96E)
  $E971,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E972,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE972)
  $E975,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E976,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE976)
  $E979,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E97A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE97A)
  $E97C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E97D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE97D)
  $E97F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E980,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE980)
  $E982,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E983,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE983)
  $E985,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E986,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE986)
  $E987,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E988,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE988)
  $E98A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E98B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE98B)
  $E98D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E98E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE98E)
  $E990,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E991,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE991)
  $E993,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E994,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE994)
  $E996,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E997,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE997)
  $E999,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E99A,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE99A)
  $E99B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E99C,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE99C)
  $E99D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E99E,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE99E)
  $E99F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9A0,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE9A0)
  $E9A1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9A2,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE9A2)
  $E9A3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9A4,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE9A4)
  $E9A5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9A6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE9A6)
  $E9AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9AB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE9AB)
  $E9AF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9B0,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE9B0)
  $E9B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9B5,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE9B5)
  $E9B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9BA,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE9BA)
  $E9BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9BF,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE9BF)
  $E9C2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9C3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE9C3)
  $E9C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9C6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sE9C6)
  $E9C8,$01 End of the graphic.
  $E9C9,$08
N $E9D1 #FIGHTER42,2(fighter_42)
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
  $E9DA,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sE9DA)
  $E9DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9DC,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sE9DC)
  $E9DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9E0,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE9E0)
  $E9E4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9E5,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sE9E5)
  $E9E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9EA,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sE9EA)
  $E9EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9F0,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE9F0)
  $E9F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9F7,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE9F7)
  $E9FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $E9FE,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sE9FE)
  $EA04,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA05,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sEA05)
  $EA0B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA0C,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sEA0C)
  $EA12,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA13,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEA13)
  $EA18,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA19,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEA19)
  $EA1E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA1F,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEA1F)
  $EA24,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA25,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEA25)
  $EA2A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA2B,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEA2B)
  $EA30,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA31,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEA31)
  $EA36,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA37,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEA37)
  $EA3C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA3D,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEA3D)
  $EA42,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA43,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEA43)
  $EA47,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA48,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEA48)
  $EA4B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA4C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEA4C)
  $EA4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA50,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEA50)
  $EA53,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA54,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEA54)
  $EA57,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA58,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEA58)
  $EA5B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA5C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEA5C)
  $EA5E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA5F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEA5F)
  $EA61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA62,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEA62)
  $EA64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA65,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEA65)
  $EA67,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA68,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEA68)
  $EA6B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA6C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEA6C)
  $EA6F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA70,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEA70)
  $EA73,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA74,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEA74)
  $EA77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA78,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEA78)
  $EA7B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA7C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEA7C)
  $EA7E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA7F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEA7F)
  $EA82,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA83,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEA83)
  $EA87,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA88,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEA88)
  $EA8C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA8D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEA8D)
  $EA91,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA92,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEA92)
  $EA96,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA97,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEA97)
  $EA9B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EA9C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEA9C)
  $EA9F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAA0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEAA0)
  $EAA2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAA3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEAA3)
  $EAA5,$01 End of the graphic.
  $EAA6,$08
N $EAAE #FIGHTER43,2(fighter_43)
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
  $EAB7,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sEAB7)
  $EAB8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAB9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEAB9)
  $EABB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EABC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEABC)
  $EABE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EABF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEABF)
  $EAC1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAC2,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEAC2)
  $EAC7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAC8,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEAC8)
  $EACC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EACD,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEACD)
  $EAD2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAD3,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sEAD3)
  $EAD9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EADA,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sEADA)
  $EAE0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAE1,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sEAE1)
  $EAE7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAE8,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sEAE8)
  $EAEF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAF0,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sEAF0)
  $EAF7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EAF8,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sEAF8)
  $EAFF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB00,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sEB00)
  $EB07,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB08,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sEB08)
  $EB0E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB0F,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sEB0F)
  $EB15,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB16,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sEB16)
  $EB1D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB1E,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sEB1E)
  $EB25,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB26,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEB26)
  $EB2B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB2C,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEB2C)
  $EB31,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB32,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEB32)
  $EB36,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB37,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEB37)
  $EB3B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB3C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEB3C)
  $EB3F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB40,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEB40)
  $EB43,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB44,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEB44)
  $EB46,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB47,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sEB47)
  $EB4D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB4E,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sEB4E)
  $EB55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB56,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sEB56)
  $EB5C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB5D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEB5D)
  $EB61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB62,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sEB62)
  $EB63,$01 End of the graphic.
  $EB64,$08
N $EB6C #FIGHTER44,2(fighter_44)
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
  $EB75,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEB75)
  $EB77,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB78,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEB78)
  $EB7A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB7B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEB7B)
  $EB7D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB7E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEB7E)
  $EB82,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB83,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sEB83)
  $EB8A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB8B,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sEB8B)
  $EB92,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB93,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sEB93)
  $EB9A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EB9B,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sEB9B)
  $EBA2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBA3,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sEBA3)
  $EBAA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBAB,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sEBAB)
  $EBB1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBB2,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sEBB2)
  $EBB8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBB9,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sEBB9)
  $EBBF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBC0,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sEBC0)
  $EBC6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBC7,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sEBC7)
  $EBCD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBCE,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sEBCE)
  $EBD4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBD5,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEBD5)
  $EBDA,$01 End of the graphic.
  $EBDB,$08
N $EBE3 #FIGHTER45,2(fighter_45)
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
  $EBEC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEBEC)
  $EBEE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBEF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEBEF)
  $EBF1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBF2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEBF2)
  $EBF4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBF5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEBF5)
  $EBF7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBF8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEBF8)
  $EBFA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBFB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEBFB)
  $EBFD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EBFE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEBFE)
  $EC00,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC01,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEC01)
  $EC03,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC04,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEC04)
  $EC06,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC07,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEC07)
  $EC09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC0A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC0A)
  $EC0D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC0E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC0E)
  $EC11,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC12,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC12)
  $EC15,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC16,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC16)
  $EC19,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC1A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC1A)
  $EC1D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC1E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC1E)
  $EC21,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC22,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC22)
  $EC25,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC26,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC26)
  $EC29,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC2A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC2A)
  $EC2D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC2E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC2E)
  $EC31,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC32,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC32)
  $EC35,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC36,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC36)
  $EC39,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC3A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEC3A)
  $EC3E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC3F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEC3F)
  $EC43,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC44,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEC44)
  $EC48,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC49,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEC49)
  $EC4E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC4F,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEC4F)
  $EC54,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC55,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEC55)
  $EC5A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC5B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC5B)
  $EC5E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC5F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC5F)
  $EC62,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC63,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC63)
  $EC66,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC67,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEC67)
  $EC69,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC6A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC6A)
  $EC6D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC6E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC6E)
  $EC71,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC72,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC72)
  $EC75,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC76,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC76)
  $EC79,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC7A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC7A)
  $EC7D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC7E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEC7E)
  $EC81,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC82,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEC82)
  $EC86,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC87,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEC87)
  $EC8B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC8C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEC8C)
  $EC90,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC91,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEC91)
  $EC95,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC96,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEC96)
  $EC9A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EC9B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEC9B)
  $EC9F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECA0,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sECA0)
  $ECA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECA6,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sECA6)
  $ECAB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECAC,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sECAC)
  $ECB0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECB1,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sECB1)
  $ECB5,$01 End of the graphic.
  $ECB6,$08
N $ECBE #FIGHTER46,2(fighter_46)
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
  $ECC7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sECC7)
  $ECC9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECCA,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sECCA)
  $ECCD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECCE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sECCE)
  $ECD0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECD1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sECD1)
  $ECD3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECD4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sECD4)
  $ECD6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECD7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sECD7)
  $ECD9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECDA,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sECDA)
  $ECDD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECDE,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sECDE)
  $ECE1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECE2,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sECE2)
  $ECE5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECE6,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sECE6)
  $ECE9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECEA,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sECEA)
  $ECED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECEE,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sECEE)
  $ECF1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECF2,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sECF2)
  $ECF5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECF6,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sECF6)
  $ECF9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECFA,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sECFA)
  $ECFD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ECFE,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sECFE)
  $ED01,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED02,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED02)
  $ED05,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED06,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED06)
  $ED09,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED0A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED0A)
  $ED0D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED0E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED0E)
  $ED11,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED12,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED12)
  $ED15,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED16,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED16)
  $ED19,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED1A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sED1A)
  $ED1C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED1D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED1D)
  $ED20,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED21,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED21)
  $ED24,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED25,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED25)
  $ED28,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED29,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED29)
  $ED2C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED2D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED2D)
  $ED30,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED31,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED31)
  $ED34,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED35,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED35)
  $ED38,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED39,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED39)
  $ED3C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED3D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED3D)
  $ED40,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED41,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED41)
  $ED44,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED45,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED45)
  $ED48,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED49,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED49)
  $ED4C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED4D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED4D)
  $ED50,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED51,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED51)
  $ED54,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED55,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED55)
  $ED58,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED59,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED59)
  $ED5C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED5D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED5D)
  $ED60,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED61,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED61)
  $ED64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED65,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED65)
  $ED68,$01 End of the graphic.
  $ED69,$08
N $ED71 #FIGHTER47,2(fighter_47)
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
  $ED7A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sED7A)
  $ED7C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED7D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sED7D)
  $ED7F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED80,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sED80)
  $ED82,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED83,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sED83)
  $ED85,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED86,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sED86)
  $ED88,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED89,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sED89)
  $ED8B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED8C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sED8C)
  $ED8E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED8F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sED8F)
  $ED91,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED92,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sED92)
  $ED94,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED95,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED95)
  $ED98,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED99,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED99)
  $ED9C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $ED9D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sED9D)
  $EDA0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDA1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDA1)
  $EDA4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDA5,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDA5)
  $EDA8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDA9,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDA9)
  $EDAC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDAD,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDAD)
  $EDB0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDB1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDB1)
  $EDB4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDB5,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDB5)
  $EDB8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDB9,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDB9)
  $EDBC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDBD,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDBD)
  $EDC0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDC1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDC1)
  $EDC4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDC5,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDC5)
  $EDC8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDC9,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDC9)
  $EDCC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDCD,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDCD)
  $EDD0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDD1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDD1)
  $EDD4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDD5,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDD5)
  $EDD8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDD9,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDD9)
  $EDDC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDDD,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDDD)
  $EDE0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDE1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDE1)
  $EDE4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDE5,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDE5)
  $EDE8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDE9,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDE9)
  $EDEC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDED,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDED)
  $EDF0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDF1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDF1)
  $EDF4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDF5,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDF5)
  $EDF8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDF9,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDF9)
  $EDFC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EDFD,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEDFD)
  $EE00,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE01,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEE01)
  $EE05,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE06,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEE06)
  $EE0A,$01 End of the graphic.
  $EE0B,$08
N $EE13 #FIGHTER48,2(fighter_48)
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
  $EE1C,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sEE1C)
  $EE1D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE1E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE1E)
  $EE20,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE21,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE21)
  $EE23,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE24,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE24)
  $EE26,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE27,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE27)
  $EE29,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE2A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE2A)
  $EE2C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE2D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE2D)
  $EE2F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE30,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE30)
  $EE32,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE33,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE33)
  $EE35,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE36,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE36)
  $EE38,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE39,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE39)
  $EE3B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE3C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE3C)
  $EE3E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE3F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE3F)
  $EE41,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE42,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE42)
  $EE44,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE45,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEE45)
  $EE48,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE49,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEE49)
  $EE4C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE4D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEE4D)
  $EE50,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE51,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEE51)
  $EE55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE56,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEE56)
  $EE5A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE5B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEE5B)
  $EE5F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE60,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEE60)
  $EE64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE65,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEE65)
  $EE68,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE69,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEE69)
  $EE6C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE6D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE6D)
  $EE6F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE70,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE70)
  $EE72,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE73,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE73)
  $EE75,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE76,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE76)
  $EE78,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE79,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE79)
  $EE7B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE7C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE7C)
  $EE7E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE7F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE7F)
  $EE81,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE82,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE82)
  $EE84,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE85,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE85)
  $EE87,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE88,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE88)
  $EE8A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE8B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE8B)
  $EE8D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE8E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE8E)
  $EE90,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE91,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE91)
  $EE93,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE94,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE94)
  $EE96,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE97,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE97)
  $EE99,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE9A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE9A)
  $EE9C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EE9D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEE9D)
  $EE9F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEA0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEEA0)
  $EEA2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEA3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEEA3)
  $EEA5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEA6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEEA6)
  $EEA8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEA9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEEA9)
  $EEAB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEAC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEEAC)
  $EEAE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEAF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEEAF)
  $EEB1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEB2,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEEB2)
  $EEB5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEB6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEEB6)
  $EEBA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEBB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEEBB)
  $EEBF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEC0,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEEC0)
  $EEC4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEC5,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEEC5)
  $EEC9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EECA,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEECA)
  $EECD,$01 End of the graphic.
  $EECE,$01 Horizontal offset = #N(#PEEK(#PC)).
  $EECF,$01 Vertical offset = #N(#PEEK(#PC)).
W $EED0,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $EED2,$01 Width = #N(#PEEK(#PC)) bytes.
  $EED3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EED4,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sEED4)
  $EED5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EED6,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sEED6)
  $EED7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EED8,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sEED8)
  $EED9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEDA,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sEEDA)
  $EEDB,$01 End of the graphic.
  $EEDC,$08
N $EEE4 #FIGHTER49,2(fighter_49)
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
  $EEED,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEEED)
  $EEEF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEF0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEEF0)
  $EEF2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEF3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEEF3)
  $EEF5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEF6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEEF6)
  $EEF8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEF9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEEF9)
  $EEFB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEFC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEEFC)
  $EEFE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EEFF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEEFF)
  $EF01,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF02,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF02)
  $EF04,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF05,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF05)
  $EF07,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF08,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF08)
  $EF0A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF0B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF0B)
  $EF0D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF0E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF0E)
  $EF10,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF11,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF11)
  $EF13,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF14,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF14)
  $EF16,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF17,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEF17)
  $EF1A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF1B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEF1B)
  $EF1E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF1F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEF1F)
  $EF23,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF24,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEF24)
  $EF28,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF29,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEF29)
  $EF2D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF2E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEF2E)
  $EF31,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF32,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEF32)
  $EF35,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF36,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEF36)
  $EF39,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF3A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEF3A)
  $EF3D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF3E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF3E)
  $EF40,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF41,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF41)
  $EF43,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF44,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF44)
  $EF46,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF47,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF47)
  $EF49,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF4A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF4A)
  $EF4C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF4D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF4D)
  $EF4F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF50,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF50)
  $EF52,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF53,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF53)
  $EF55,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF56,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF56)
  $EF58,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF59,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF59)
  $EF5B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF5C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF5C)
  $EF5E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF5F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF5F)
  $EF61,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF62,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF62)
  $EF64,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF65,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF65)
  $EF67,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF68,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF68)
  $EF6A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF6B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF6B)
  $EF6D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF6E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF6E)
  $EF70,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF71,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF71)
  $EF73,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF74,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF74)
  $EF76,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF77,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF77)
  $EF79,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF7A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF7A)
  $EF7C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF7D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF7D)
  $EF7F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF80,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEF80)
  $EF82,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF83,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEF83)
  $EF87,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF88,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEF88)
  $EF8C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF8D,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEF8D)
  $EF92,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF93,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sEF93)
  $EF98,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF99,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEF99)
  $EF9D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EF9E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEF9E)
  $EFA1,$01 End of the graphic.
  $EFA2,$01 Horizontal offset = #N(#PEEK(#PC)).
  $EFA3,$01 Vertical offset = #N(#PEEK(#PC)).
W $EFA4,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $EFA6,$01 Width = #N(#PEEK(#PC)) bytes.
  $EFA7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFA8,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sEFA8)
  $EFA9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFAA,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sEFAA)
  $EFAB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFAC,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sEFAC)
  $EFAD,$01 End of the graphic.
  $EFAE,$08
N $EFB6 #FIGHTER50,2(fighter_50)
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
  $EFBF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEFBF)
  $EFC1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFC2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEFC2)
  $EFC4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFC5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEFC5)
  $EFC7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFC8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEFC8)
  $EFCA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFCB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEFCB)
  $EFCD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFCE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEFCE)
  $EFD0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFD1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEFD1)
  $EFD4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFD5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEFD5)
  $EFD7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFD8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEFD8)
  $EFDA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFDB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEFDB)
  $EFDD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFDE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEFDE)
  $EFE0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFE1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEFE1)
  $EFE3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFE4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEFE4)
  $EFE6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFE7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sEFE7)
  $EFE9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFEA,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEFEA)
  $EFED,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFEE,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEFEE)
  $EFF1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFF2,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sEFF2)
  $EFF5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFF6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEFF6)
  $EFFA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $EFFB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sEFFB)
  $EFFF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F000,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF000)
  $F004,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F005,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF005)
  $F009,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F00A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF00A)
  $F00D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F00E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF00E)
  $F011,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F012,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF012)
  $F014,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F015,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF015)
  $F017,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F018,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF018)
  $F01A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F01B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF01B)
  $F01D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F01E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF01E)
  $F020,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F021,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF021)
  $F023,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F024,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF024)
  $F027,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F028,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF028)
  $F02B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F02C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF02C)
  $F02F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F030,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF030)
  $F033,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F034,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF034)
  $F037,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F038,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF038)
  $F03B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F03C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF03C)
  $F03F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F040,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF040)
  $F043,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F044,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF044)
  $F047,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F048,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF048)
  $F04B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F04C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF04C)
  $F04F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F050,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF050)
  $F053,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F054,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF054)
  $F057,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F058,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF058)
  $F05B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F05C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF05C)
  $F05F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F060,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF060)
  $F063,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F064,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF064)
  $F067,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F068,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF068)
  $F06C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F06D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF06D)
  $F071,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F072,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF072)
  $F076,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F077,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF077)
  $F07B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F07C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF07C)
  $F07F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F080,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF080)
  $F083,$01 End of the graphic.
  $F084,$01 Horizontal offset = #N(#PEEK(#PC)).
  $F085,$01 Vertical offset = #N(#PEEK(#PC)).
W $F086,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $F088,$01 Width = #N(#PEEK(#PC)) bytes.
  $F089,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F08A,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sF08A)
  $F08B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F08C,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sF08C)
  $F08D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F08E,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sF08E)
  $F08F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F090,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sF090)
  $F091,$01 End of the graphic.
  $F092,$08
N $F09A #FIGHTER51,2(fighter_51)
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
  $F0A3,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sF0A3)
  $F0A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0A5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0A5)
  $F0A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0A8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0A8)
  $F0AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0AB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0AB)
  $F0AD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0AE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0AE)
  $F0B0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0B1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0B1)
  $F0B3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0B4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0B4)
  $F0B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0B7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0B7)
  $F0B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0BA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0BA)
  $F0BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0BD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0BD)
  $F0BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0C0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0C0)
  $F0C2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0C3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0C3)
  $F0C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0C6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0C6)
  $F0C8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0C9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0C9)
  $F0CB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0CC,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF0CC)
  $F0CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0D0,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF0D0)
  $F0D3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0D4,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF0D4)
  $F0D8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0D9,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF0D9)
  $F0DD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0DE,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF0DE)
  $F0E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0E3,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF0E3)
  $F0E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0E7,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF0E7)
  $F0EA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0EB,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF0EB)
  $F0EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0EF,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF0EF)
  $F0F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0F3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0F3)
  $F0F5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0F6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0F6)
  $F0F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0F9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0F9)
  $F0FB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0FC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0FC)
  $F0FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F0FF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF0FF)
  $F101,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F102,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF102)
  $F104,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F105,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF105)
  $F107,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F108,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF108)
  $F10A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F10B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF10B)
  $F10D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F10E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF10E)
  $F110,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F111,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF111)
  $F113,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F114,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF114)
  $F116,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F117,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF117)
  $F119,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F11A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF11A)
  $F11C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F11D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF11D)
  $F11F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F120,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF120)
  $F122,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F123,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF123)
  $F125,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F126,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF126)
  $F128,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F129,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF129)
  $F12B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F12C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF12C)
  $F12E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F12F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF12F)
  $F131,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F132,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF132)
  $F134,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F135,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF135)
  $F137,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F138,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF138)
  $F13A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F13B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF13B)
  $F13F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F140,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF140)
  $F144,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F145,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF145)
  $F149,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F14A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF14A)
  $F14D,$01 End of the graphic.
  $F14E,$01 Horizontal offset = #N(#PEEK(#PC)).
  $F14F,$01 Vertical offset = #N(#PEEK(#PC)).
W $F150,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $F152,$01 Width = #N(#PEEK(#PC)) bytes.
  $F153,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F154,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sF154)
  $F155,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F156,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sF156)
  $F157,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F158,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sF158)
  $F159,$01 End of the graphic.
  $F15A,$08
N $F162 #FIGHTER52,2(fighter_52)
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
  $F16B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF16B)
  $F16D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F16E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF16E)
  $F170,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F171,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF171)
  $F173,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F174,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF174)
  $F176,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F177,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF177)
  $F179,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F17A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF17A)
  $F17C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F17D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF17D)
  $F17F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F180,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF180)
  $F182,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F183,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF183)
  $F186,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F187,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF187)
  $F18A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F18B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF18B)
  $F18E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F18F,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF18F)
  $F192,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F193,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF193)
  $F197,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F198,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF198)
  $F19C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F19D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF19D)
  $F1A1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1A2,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF1A2)
  $F1A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1A8,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF1A8)
  $F1AD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1AE,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF1AE)
  $F1B3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1B4,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF1B4)
  $F1B9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1BA,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF1BA)
  $F1BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1C0,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF1C0)
  $F1C4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1C5,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF1C5)
  $F1C9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1CA,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF1CA)
  $F1CE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1CF,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF1CF)
  $F1D4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1D5,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF1D5)
  $F1DA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1DB,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF1DB)
  $F1E0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1E1,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF1E1)
  $F1E6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1E7,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF1E7)
  $F1EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1ED,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF1ED)
  $F1F2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1F3,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF1F3)
  $F1F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1F9,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF1F9)
  $F1FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F1FF,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF1FF)
  $F204,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F205,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF205)
  $F20A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F20B,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF20B)
  $F210,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F211,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF211)
  $F216,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F217,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF217)
  $F21C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F21D,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF21D)
  $F222,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F223,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF223)
  $F228,$01 End of the graphic.
  $F229,$08
N $F231 #FIGHTER53,2(fighter_53)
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
  $F23A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF23A)
  $F23C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F23D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF23D)
  $F23F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F240,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF240)
  $F242,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F243,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF243)
  $F245,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F246,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF246)
  $F248,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F249,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF249)
  $F24B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F24C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF24C)
  $F24E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F24F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF24F)
  $F251,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F252,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF252)
  $F254,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F255,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF255)
  $F257,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F258,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF258)
  $F25A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F25B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF25B)
  $F25D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F25E,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF25E)
  $F261,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F262,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF262)
  $F265,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F266,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF266)
  $F269,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F26A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF26A)
  $F26D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F26E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF26E)
  $F272,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F273,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF273)
  $F277,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F278,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF278)
  $F27C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F27D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF27D)
  $F281,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F282,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF282)
  $F286,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F287,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF287)
  $F28B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F28C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF28C)
  $F290,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F291,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF291)
  $F295,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F296,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF296)
  $F29A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F29B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF29B)
  $F29F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2A0,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF2A0)
  $F2A4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2A5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2A5)
  $F2A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2A8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2A8)
  $F2AA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2AB,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF2AB)
  $F2AE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2AF,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF2AF)
  $F2B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2B3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2B3)
  $F2B5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2B6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2B6)
  $F2B8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2B9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2B9)
  $F2BB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2BC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2BC)
  $F2BE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2BF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2BF)
  $F2C1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2C2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2C2)
  $F2C4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2C5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2C5)
  $F2C7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2C8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2C8)
  $F2CA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2CB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2CB)
  $F2CD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2CE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2CE)
  $F2D0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2D1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2D1)
  $F2D3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2D4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2D4)
  $F2D6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2D7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2D7)
  $F2D9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2DA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2DA)
  $F2DC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2DD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2DD)
  $F2DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2E0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2E0)
  $F2E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2E3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2E3)
  $F2E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2E6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF2E6)
  $F2EA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2EB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF2EB)
  $F2EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2F0,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF2F0)
  $F2F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2F5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2F5)
  $F2F7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F2F8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF2F8)
  $F2FA,$01 End of the graphic.
  $F2FB,$08
N $F303 #FIGHTER54,2(fighter_54)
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
  $F30C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF30C)
  $F30E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F30F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF30F)
  $F311,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F312,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF312)
  $F314,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F315,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF315)
  $F317,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F318,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF318)
  $F31A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F31B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF31B)
  $F31D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F31E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF31E)
  $F320,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F321,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF321)
  $F323,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F324,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF324)
  $F326,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F327,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF327)
  $F329,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F32A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF32A)
  $F32C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F32D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF32D)
  $F32F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F330,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF330)
  $F333,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F334,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF334)
  $F337,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F338,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF338)
  $F33B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F33C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF33C)
  $F340,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F341,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF341)
  $F345,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F346,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF346)
  $F34A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F34B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF34B)
  $F34F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F350,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF350)
  $F354,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F355,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF355)
  $F359,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F35A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF35A)
  $F35E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F35F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF35F)
  $F363,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F364,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF364)
  $F368,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F369,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF369)
  $F36D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F36E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF36E)
  $F372,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F373,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF373)
  $F377,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F378,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF378)
  $F37B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F37C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF37C)
  $F37E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F37F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF37F)
  $F381,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F382,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF382)
  $F384,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F385,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF385)
  $F387,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F388,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF388)
  $F38B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F38C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF38C)
  $F38E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F38F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF38F)
  $F391,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F392,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF392)
  $F394,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F395,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF395)
  $F397,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F398,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF398)
  $F39A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F39B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF39B)
  $F39D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F39E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF39E)
  $F3A0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3A1,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3A1)
  $F3A3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3A4,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3A4)
  $F3A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3A7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3A7)
  $F3A9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3AA,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3AA)
  $F3AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3AD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3AD)
  $F3AF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3B0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3B0)
  $F3B2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3B3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3B3)
  $F3B5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3B6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3B6)
  $F3B8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3B9,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF3B9)
  $F3BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3BD,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF3BD)
  $F3C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3C1,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF3C1)
  $F3C4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3C5,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF3C5)
  $F3C8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3C9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3C9)
  $F3CB,$01 End of the graphic.
  $F3CC,$08
N $F3D4 #FIGHTER55,2(fighter_55)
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
  $F3DD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3DD)
  $F3DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3E0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3E0)
  $F3E2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3E3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3E3)
  $F3E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3E6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3E6)
  $F3E8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3E9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3E9)
  $F3EB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3EC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3EC)
  $F3EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3EF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3EF)
  $F3F1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3F2,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3F2)
  $F3F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3F5,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3F5)
  $F3F7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3F8,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3F8)
  $F3FA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3FB,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3FB)
  $F3FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F3FE,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF3FE)
  $F400,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F401,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF401)
  $F403,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F404,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF404)
  $F407,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F408,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF408)
  $F40B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F40C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF40C)
  $F410,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F411,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF411)
  $F415,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F416,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF416)
  $F41A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F41B,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF41B)
  $F41F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F420,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF420)
  $F424,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F425,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF425)
  $F429,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F42A,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF42A)
  $F42E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F42F,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF42F)
  $F433,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F434,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF434)
  $F438,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F439,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF439)
  $F43D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F43E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF43E)
  $F442,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F443,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF443)
  $F447,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F448,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF448)
  $F44C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F44D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF44D)
  $F451,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F452,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF452)
  $F456,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F457,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF457)
  $F45B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F45C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF45C)
  $F460,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F461,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF461)
  $F465,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F466,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF466)
  $F469,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F46A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF46A)
  $F46C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F46D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF46D)
  $F46F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F470,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF470)
  $F472,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F473,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF473)
  $F475,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F476,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF476)
  $F478,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F479,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF479)
  $F47B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F47C,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF47C)
  $F47E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F47F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF47F)
  $F481,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F482,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF482)
  $F484,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F485,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF485)
  $F487,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F488,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF488)
  $F48A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F48B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF48B)
  $F48D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F48E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF48E)
  $F490,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F491,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF491)
  $F493,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F494,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF494)
  $F497,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F498,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF498)
  $F49C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F49D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF49D)
  $F4A1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4A2,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF4A2)
  $F4A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4A7,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF4A7)
  $F4A9,$01 End of the graphic.
  $F4AA,$08
N $F4B2 #FIGHTER56,2(fighter_56)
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
  $F4BB,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sF4BB)
  $F4BC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4BD,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF4BD)
  $F4BF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4C0,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF4C0)
  $F4C2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4C3,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF4C3)
  $F4C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4C6,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF4C6)
  $F4C8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4C9,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF4C9)
  $F4CB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4CC,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF4CC)
  $F4CE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4CF,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF4CF)
  $F4D1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4D2,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF4D2)
  $F4D5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4D6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF4D6)
  $F4DA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4DB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF4DB)
  $F4DF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4E0,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF4E0)
  $F4E4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4E5,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF4E5)
  $F4E9,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4EA,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF4EA)
  $F4EE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4EF,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF4EF)
  $F4F3,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4F4,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF4F4)
  $F4F8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4F9,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF4F9)
  $F4FD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F4FE,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF4FE)
  $F502,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F503,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF503)
  $F507,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F508,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF508)
  $F50C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F50D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF50D)
  $F511,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F512,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF512)
  $F516,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F517,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF517)
  $F51B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F51C,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF51C)
  $F520,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F521,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF521)
  $F525,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F526,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF526)
  $F52A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F52B,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF52B)
  $F52E,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F52F,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF52F)
  $F531,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F532,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF532)
  $F534,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F535,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF535)
  $F537,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F538,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF538)
  $F53A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F53B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF53B)
  $F53D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F53E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF53E)
  $F540,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F541,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF541)
  $F543,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F544,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF544)
  $F546,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F547,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF547)
  $F549,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F54A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF54A)
  $F54C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F54D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF54D)
  $F54F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F550,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF550)
  $F552,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F553,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF553)
  $F555,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F556,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF556)
  $F558,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F559,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF559)
  $F55C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F55D,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF55D)
  $F561,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F562,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF562)
  $F566,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F567,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF567)
  $F569,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F56A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF56A)
  $F56C,$01 End of the graphic.
  $F56D,$08
N $F575 #FIGHTER57,2(fighter_57)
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
  $F57E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF57E)
  $F580,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F581,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF581)
  $F583,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F584,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF584)
  $F586,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F587,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF587)
  $F589,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F58A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF58A)
  $F58C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F58D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF58D)
  $F58F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F590,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF590)
  $F592,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F593,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF593)
  $F595,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F596,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF596)
  $F598,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F599,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF599)
  $F59D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F59E,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF59E)
  $F5A2,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5A3,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF5A3)
  $F5A7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5A8,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF5A8)
  $F5AC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5AD,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF5AD)
  $F5B1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5B2,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF5B2)
  $F5B6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5B7,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF5B7)
  $F5BB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5BC,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF5BC)
  $F5C0,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5C1,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF5C1)
  $F5C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5C6,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF5C6)
  $F5CB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5CC,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF5CC)
  $F5D1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5D2,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF5D2)
  $F5D7,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5D8,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sF5D8)
  $F5DE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5DF,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sF5DF)
  $F5E5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5E6,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sF5E6)
  $F5EC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5ED,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sF5ED)
  $F5F4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5F5,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sF5F5)
  $F5FC,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F5FD,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sF5FD)
  $F604,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F605,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sF605)
  $F60C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F60D,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sF60D)
  $F614,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F615,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sF615)
  $F61C,$01 End of the graphic.
  $F61D,$08
N $F625 #FIGHTER58,2(fighter_58)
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
  $F62E,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sF62E)
  $F62F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F630,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF630)
  $F633,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F634,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF634)
  $F639,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F63A,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sF63A)
  $F641,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F642,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sF642)
  $F649,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F64A,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sF64A)
  $F651,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F652,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sF652)
  $F659,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F65A,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF65A)
  $F65D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F65E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF65E)
  $F660,$01 End of the graphic.
  $F661,$01 Horizontal offset = #N(#PEEK(#PC)).
  $F662,$01 Vertical offset = #N(#PEEK(#PC)).
W $F663,$02 Length = #N(#PEEK(#PC)+#PEEK(#PC+$01)*$100) bytes.
  $F665,$01 Width = #N(#PEEK(#PC)) bytes.
  $F666,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F667,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sF667)
  $F668,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F669,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sF669)
  $F66A,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F66B,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF66B)
  $F66D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F66E,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF66E)
  $F670,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F671,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF671)
  $F674,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F675,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF675)
  $F678,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F679,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF679)
  $F67C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F67D,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF67D)
  $F67F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F680,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF680)
  $F682,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F683,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF683)
  $F685,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F686,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF686)
  $F689,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F68A,$02,$02 #UDGARRAY2,scale=4((#PC)-(#PC+$01)){0,0,$40,$04}(sF68A)
  $F68C,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F68D,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF68D)
  $F690,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F691,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF691)
  $F694,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F695,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF695)
  $F699,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F69A,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF69A)
  $F69F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6A0,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sF6A0)
  $F6A6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6A7,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sF6A7)
  $F6AD,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6AE,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sF6AE)
  $F6B4,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6B5,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sF6B5)
  $F6BB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6BC,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF6BC)
  $F6C1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6C2,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF6C2)
  $F6C5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6C6,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF6C6)
  $F6CA,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6CB,$04,$04 #UDGARRAY4,scale=4((#PC)-(#PC+$03)){0,0,$80,$04}(sF6CB)
  $F6CF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6D0,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF6D0)
  $F6D5,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6D6,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF6D6)
  $F6DB,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6DC,$05,$05 #UDGARRAY5,scale=4((#PC)-(#PC+$04)){0,0,$A0,$04}(sF6DC)
  $F6E1,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6E2,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sF6E2)
  $F6E8,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6E9,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sF6E9)
  $F6EF,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6F0,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sF6F0)
  $F6F6,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6F7,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sF6F7)
  $F6FE,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F6FF,$07,$07 #UDGARRAY7,scale=4((#PC)-(#PC+$06)){0,0,$E0,$04}(sF6FF)
  $F706,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F707,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sF707)
  $F70D,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F70E,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sF70E)
  $F714,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F715,$06,$06 #UDGARRAY6,scale=4((#PC)-(#PC+$05)){0,0,$C0,$04}(sF715)
  $F71B,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F71C,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF71C)
  $F71F,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F720,$03,$03 #UDGARRAY3,scale=4((#PC)-(#PC+$02)){0,0,$60,$04}(sF720)
  $F723,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F724,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sF724)
  $F725,$01 Pixel bytes = #N(#PEEK(#PC)&$07).#IF(#PEEK(#PC)&$40)( Indent =
. #N((#PEEK(#PC)/$08)&$07).)
  $F726,$01,$01 #UDGARRAY1,scale=4((#PC)){0,0,$20,$04}(sF726)
  $F727,$01 End of the graphic.

b $F728
  $F728,$08

b $F730 Patch Buffer
@ $F730 label=Patch_Buffer
D $F730 The patch #R$BF13 builds and #R$C3E4 copies to the screen.
  $F730
