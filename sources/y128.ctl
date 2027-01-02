; Copyright Imagine Software 1986, Konami, 2027 ArcadeGeek LTD.
; Label naming is loosely based on Action_ActionName_SubAction e.g.
; Print_HighScore_Loop.

> $4000 @org=$4000
> $4000 @rom
> $4000 @bank=0,sources/bank0.skool
> $4000 @bank=1,sources/bank1.skool
> $4000 @bank=3,sources/bank3.skool
> $4000 @bank=4,sources/bank4.skool
> $4000 @bank=6,sources/bank6.skool
> $4000 @bank=7,sources/bank7.skool
> $4000 @bank=7
> $4000 @writer=:linking.YieArKungFuAsmWriter
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $4000 @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK:#MAP({ink})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER:#MAP({paper})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#INK(id)#LET(bright=$id&$40)#LET(flash=$id&$80)#LET(ink=$id&$07)#IF({ink}>=$00)(#MAP({ink})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE))#IF({bright}>$00)( (BRIGHT))#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#POKE()(anchor,text) #YAKFPOKE($anchor)($text))
> $4000 @expand=#DEF(#BOOT #PUSHS #SIM(start=$A8E8,stop=$A910)#SIM(start=$A913,stop=$A91B)#SIM(start=$AACE,stop=$AAE8))
> $4000 @expand=#DEF(#FIGHT #BOOT#SIM(start=$B34C,stop=$B377)#SIM(start=$ABAA,stop=$ABB2,execint=$01)#SIM(start=$ABB2,stop=$AC4D,execint=$01))
> $4000 @remote=bank0:$C000
> $4000 @remote=bank1:$C000,$C006,$C00C,$C00F,$C012,$C018,$C01B,$C021,$C024
> $4000 @remote=bank1:$C000,$C027
> $4000 @remote=bank1:$C0A2,$C0A8,$C0B1
> $4000 @remote=bank1:$C06D
> $4000 @remote=bank7:$DF4B
> $4000 @remote=bank7:$E125
> $4000 @remote=bank7:$E1C9
> $4000 @remote=bank7:$E250
> $4000 @remote=bank7:$E2DE
> $4000 @remote=bank7:$E2F6
> $4000 @remote=bank7:$E342
> $4000 @remote=bank7:$E39E
> $4000 @remote=bank7:$E41C
> $4000 @remote=bank7:$E44F
> $4000 @remote=bank7:$E455
> $4000 @remote=bank7:$E48D
> $4000 @remote=bank7:$E4C5
> $4000 @remote=bank7:$E4F1
> $4000 @remote=bank7:$E524
> $4000 @remote=bank7:$E540
> $4000 @remote=bank7:$E55C
> $4000 @remote=bank7:$E578
> $4000 @remote=bank7:$E5C2
> $4000 @remote=bank7:$E5FA
> $4000 @remote=bank7:$E64C
> $4000 @remote=bank7:$E677
> $4000 @remote=bank7:$E6A2
> $4000 @remote=bank7:$E747
> $4000 @remote=bank7:$E772
> $4000 @remote=bank7:$E7AA
> $4000 @remote=bank7:$E7D5
> $4000 @remote=bank7:$E879
> $4000 @remote=bank7:$E91C
> $4000 @remote=bank7:$E938
> $4000 @remote=bank7:$E939
> $4000 @remote=bank7:$E94B
> $4000 @remote=bank7:$E9A7
> $4000 @remote=bank7:$EA03
> $4000 @remote=bank7:$EA5F
> $4000 @remote=bank7:$EAAD
> $4000 @remote=bank7:$EAD0
> $4000 @remote=bank7:$EAD3
> $4000 @remote=bank7:$EAE6
> $4000 @remote=bank7:$EAE9
> $4000 @remote=bank7:$EAFC
> $4000 @remote=bank7:$EB0F
> $4000 @remote=bank7:$EB22
> $4000 @remote=bank7:$EB35
> $4000 @remote=bank7:$EB38
> $4000 @remote=bank7:$EB4B
> $4000 @remote=bank7:$EB5E
> $4000 @remote=bank7:$EB71
> $4000 @remote=bank7:$EB74
> $4000 @remote=bank7:$EBE3
> $4000 @remote=bank7:$EC00
> $4000 @remote=bank7:$EC13
> $4000 @remote=bank7:$EC26
> $4000 @remote=bank7:$EC48
> $4000 @remote=bank7:$ECD3
> $4000 @remote=bank7:$ECE9
> $4000 @remote=bank7:$ECFF
> $4000 @remote=bank7:$ED00
> $4000 @remote=bank7:$ED13
> $4000 @remote=bank7:$ED26
> $4000 @remote=bank7:$ED37
> $4000 @remote=bank7:$ED4A
> $4000 @remote=bank7:$ED4D
> $4000 @remote=bank7:$ED60
> $4000 @remote=bank7:$EDB8
> $4000 @remote=bank7:$EDCB
> $4000 @remote=bank7:$EDDE
> $4000 @remote=bank7:$EDF1
> $4000 @remote=bank7:$EE04
> $4000 @remote=bank7:$EE17
> $4000 @remote=bank7:$EE2A
> $4000 @remote=bank7:$EFAB
> $4000 @remote=bank7:$F00B
> $4000 @remote=bank7:$F0E3
> $4000 @remote=bank7:$F13A
> $4000 @remote=bank7:$F148
> $4000 @remote=bank7:$F195,$F1B0
> $4000 @remote=bank7:$F2FD
> $4000 @remote=bank7:$F3F0,$F406
> $4000 @remote=bank7:$F437
> $4000 @remote=bank7:$F490
> $4000 @remote=bank7:$F4B4
> $4000 @remote=bank7:$F57A
> $4000 @remote=bank7:$F67D,$F680
> $4000 @remote=bank7:$F7F8
> $4000 @remote=bank7:$F8E4
> $4000 @remote=bank7:$F90D

b $4000 Loading Screen
@ $4000 label=Loading
D $4000 Shown while the game loads, and again as the title screen.
E $4000 View the equivalent data in;
. #LIST
. { #YAKF$4000 }
. { #YAKFTWO$4000 }
. LIST#
N $4000 #UDGTABLE
. { =h Yie Ar Kung-Fu 128K Loading Screen. }
. { #SCR$02(loading) }
. UDGTABLE#
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

b $5B00 Backdrop Buffer
@ $5B00 label=BackdropBuffer
D $5B00 A clean copy of the bottom two-thirds of the backdrop, used to erase the
. fighters.
E $5B00 View the equivalent data in;
. #LIST
. { #YAKF$F400 }
. LIST#
  $5B00,$1000,$20

w $6B00 Table: Screen Rows
@ $6B00 label=Table_ScreenRows
D $6B00 The address of each of the #N$C0 rows of pixels on the second screen,
. from the bottom to the top.
E $6B00 View the equivalent data in;
. #LIST
. { #YAKF$766E }
. { #YAKFTWO$AD60 }
. LIST#
  $6B00,$0180,$10

b $6C80 Opponent Graphics Buffer
@ $6C80 label=OpponentGraphicsBuffer
D $6C80 The frames for the current opponent are copied here from bank 3 or bank
. 4 by #R$B025.
  $6C80,$0B4C,$10

u $77CC
B $77CC,$0834,$10

b $8000 Table: Mirrored Bytes
@ $8000 label=Table_MirroredBytes
D $8000 Every byte value with its bits in reverse order, used to flip graphics
. so that they face the other way.
E $8000 View the equivalent data in;
. #LIST
. { #YAKF$5B00 }
. LIST#
  $8000,$0100,$10

b $8100 Graphics: Oolong
@ $8100 label=Graphics_Oolong
D $8100 Each row of a frame has a mask byte and then a graphic byte for every
. column.
E $8100 View the equivalent data in;
. #LIST
. { #YAKF$8000 }
. LIST#
N $8100 Frame #N$00.
  $8100,$01 Width in bytes.
  $8101,$01 Height.
  $8102,$0172,$0A
. #UDGARRAY$05,$47,,$0A($8103-$824B-$02-$50){,,$50,$4A}(oolong-1)
  $8274,$01 Unused.
N $8275 Frame #N$01.
@ $8275 label=Graphics_Oolong_FrameOne
  $8275,$01 Width in bytes.
  $8276,$01 Height.
  $8277,$0172,$0A
. #UDGARRAY$05,$47,,$0A($8278-$83C0-$02-$50){,,$50,$4A}(oolong-2)
  $83E9,$01 Unused.
N $83EA Frame #N$02.
@ $83EA label=Graphics_Oolong_FrameTwo
  $83EA,$01 Width in bytes.
  $83EB,$01 Height.
  $83EC,$DC,$0A #UDGARRAY$05,$47,,$0A($83ED-$8495-$02-$50){,,$50,$2C}(oolong-3)
  $84C8,$01 Unused.
N $84C9 Frame #N$03.
@ $84C9 label=Graphics_Oolong_FrameThree
  $84C9,$01 Width in bytes.
  $84CA,$01 Height.
  $84CB,$D2,$0A #UDGARRAY$05,$47,,$0A($84CC-$8574-$02-$50){,,$50,$2A}(oolong-4)
  $859D,$01 Unused.
N $859E Frame #N$04.
@ $859E label=Graphics_Oolong_FrameFour
  $859E,$01 Width in bytes.
  $859F,$01 Height.
  $85A0,$0104,$0A
. #UDGARRAY$05,$47,,$0A($85A1-$8699-$02-$50){,,$50,$34}(oolong-5)
  $86A4,$01 Unused.
N $86A5 Frame #N$05.
@ $86A5 label=Graphics_Oolong_FrameFive
  $86A5,$01 Width in bytes.
  $86A6,$01 Height.
  $86A7,$0104,$0A
. #UDGARRAY$05,$47,,$0A($86A8-$87A0-$02-$50){,,$50,$34}(oolong-6)
  $87AB,$01 Unused.
N $87AC Frame #N$06.
@ $87AC label=Graphics_Oolong_FrameSix
  $87AC,$01 Width in bytes.
  $87AD,$01 Height.
  $87AE,$0136,$0A
. #UDGARRAY$05,$47,,$0A($87AF-$88A7-$02-$50){,,$50,$3E}(oolong-7)
  $88E4,$01 Unused.
N $88E5 Frame #N$07.
@ $88E5 label=Graphics_Oolong_FrameSeven
  $88E5,$01 Width in bytes.
  $88E6,$01 Height.
  $88E7,$0190,$0A
. #UDGARRAY$05,$47,,$0A($88E8-$8A30-$02-$50){,,$50,$50}(oolong-8)
  $8A77,$01 Unused.
N $8A78 Frame #N$08.
@ $8A78 label=Graphics_Oolong_FrameEight
  $8A78,$01 Width in bytes.
  $8A79,$01 Height.
  $8A7A,$0140,$0A
. #UDGARRAY$05,$47,,$0A($8A7B-$8B73-$02-$50){,,$50,$40}(oolong-9)
  $8BBA,$01 Unused.
N $8BBB Frame #N$09.
@ $8BBB label=Graphics_Oolong_FrameNine
  $8BBB,$01 Width in bytes.
  $8BBC,$01 Height.
  $8BBD,$0172,$0A
. #UDGARRAY$05,$47,,$0A($8BBE-$8D06-$02-$50){,,$50,$4A}(oolong-10)
  $8D2F,$01 Unused.
N $8D30 Frame #N$0A.
@ $8D30 label=Graphics_Oolong_FrameTen
  $8D30,$01 Width in bytes.
  $8D31,$01 Height.
  $8D32,$0136,$0A
. #UDGARRAY$05,$47,,$0A($8D33-$8E2B-$02-$50){,,$50,$3E}(oolong-11)
  $8E68,$01 Unused.
N $8E69 Frame #N$0B.
@ $8E69 label=Graphics_Oolong_FrameEleven
  $8E69,$01 Width in bytes.
  $8E6A,$01 Height.
  $8E6B,$0154,$0A
. #UDGARRAY$05,$47,,$0A($8E6C-$8FB4-$02-$50){,,$50,$44}(oolong-12)
  $8FBF,$01 Unused.
N $8FC0 Frame #N$0C.
@ $8FC0 label=Graphics_Oolong_FrameTwelve
  $8FC0,$01 Width in bytes.
  $8FC1,$01 Height.
  $8FC2,$0122,$0A
. #UDGARRAY$05,$47,,$0A($8FC3-$90BB-$02-$50){,,$50,$3A}(oolong-13)
  $90E4,$01 Unused.
N $90E5 Frame #N$0D.
@ $90E5 label=Graphics_Oolong_FrameThirteen
  $90E5,$01 Width in bytes.
  $90E6,$01 Height.
  $90E7,$017C,$0A
. #UDGARRAY$05,$47,,$0A($90E8-$9230-$02-$50){,,$50,$4C}(oolong-14)
  $9263,$01 Unused.
N $9264 Frame #N$0E.
@ $9264 label=Graphics_Oolong_FrameFourteen
  $9264,$01 Width in bytes.
  $9265,$01 Height.
  $9266,$0136,$0A
. #UDGARRAY$05,$47,,$0A($9267-$935F-$02-$50){,,$50,$3E}(oolong-15)
  $939C,$01 Unused.
N $939D Frame #N$0F.
@ $939D label=Graphics_Oolong_FrameFifteen
  $939D,$01 Width in bytes.
  $939E,$01 Height.
  $939F,$015E,$0A
. #UDGARRAY$05,$47,,$0A($93A0-$94E8-$02-$50){,,$50,$46}(oolong-16)
  $94FD,$01 Unused.
N $94FE Frame #N$10.
@ $94FE label=Graphics_Oolong_FrameSixteen
  $94FE,$01 Width in bytes.
  $94FF,$01 Height.
  $9500,$017C,$0A
. #UDGARRAY$05,$47,,$0A($9501-$9649-$02-$50){,,$50,$4C}(oolong-17)
  $967C,$01 Unused.
N $967D Frame #N$11.
@ $967D label=Graphics_Oolong_FrameSeventeen
  $967D,$01 Width in bytes.
  $967E,$01 Height.
  $967F,$0190,$0A
. #UDGARRAY$05,$47,,$0A($9680-$97C8-$02-$50){,,$50,$50}(oolong-18)
  $980F,$01 Unused.
N $9810 Frame #N$12.
@ $9810 label=Graphics_Oolong_FrameEighteen
  $9810,$01 Width in bytes.
  $9811,$01 Height.
  $9812,$0172,$0A
. #UDGARRAY$05,$47,,$0A($9813-$995B-$02-$50){,,$50,$4A}(oolong-19)
  $9984,$01 Unused.
N $9985 Frame #N$13.
@ $9985 label=Graphics_Oolong_FrameNineteen
  $9985,$01 Width in bytes.
  $9986,$01 Height.
  $9987,$0140,$0A
. #UDGARRAY$05,$47,,$0A($9988-$9A80-$02-$50){,,$50,$40}(oolong-20)
  $9AC7,$01 Unused.
N $9AC8 Frame #N$14.
@ $9AC8 label=Graphics_Oolong_FrameTwenty
  $9AC8,$01 Width in bytes.
  $9AC9,$01 Height.
  $9ACA,$01BC,$0C
. #UDGARRAY$06,$47,,$0C($9ACB-$9C55-$02-$60){,,$60,$4A}(oolong-21)
  $9C86,$01 Unused.
N $9C87 Frame #N$15.
@ $9C87 label=Graphics_Oolong_FrameTwentyOne
  $9C87,$01 Width in bytes.
  $9C88,$01 Height.
  $9C89,$012C,$0A
. #UDGARRAY$05,$47,,$0A($9C8A-$9D82-$02-$50){,,$50,$3C}(oolong-22)
  $9DB5,$01 Unused.

u $9DB6
B $9DB6,$0466,$10

b $A21C Graphics: Feedle Rock Left
@ $A21C label=Graphics_FeedleRockLeft
D $A21C Drawn at the left of the stage where Feedle is the opponent. The last
. byte of each row is not drawn.
  $A21C,$F0,$06 #UDGARRAY$05,$47,,$06($A21C-$A2E0-$01-$30){,,$50,$50}(rock-left)
  $A30C,$01 Unused.

b $A30D Graphics: Feedle Rock Right
@ $A30D label=Graphics_FeedleRockRight
D $A30D Drawn at the right of the stage where Feedle is the opponent. The last
. byte of each row is not drawn.
  $A30D,$F0,$06
. #UDGARRAY$05,$47,,$06($A30D-$A3D1-$01-$30){,,$50,$50}(rock-right)

u $A3FD
B $A3FD,$9F,$10

c $A49C Wipe Memory
@ $A49C label=WipeMemory
D $A49C Used when loading fails, so that nothing is left in memory.
E $A49C View the equivalent code in;
. #LIST
. { #YAKF$FC00 }
. LIST#
  $A49C,$04 Start with #REGiy at #N($0000,$04,$04).
N $A4A0 This has no end. It keeps going until it overwrites itself.
@ $A4A0 label=WipeMemory_Loop
  $A4A0,$04 Clear the byte which is #N$75 bytes after #REGiy.
  $A4A4,$02 Move on to the next byte.
  $A4A6,$02 Jump back to #R$A4A0.

c $A4A8 Find Tape Edge
@ $A4A8 label=FindTapeEdge
D $A4A8 Waits for the signal from the tape to change. This works like
. #SKOOLKID$05E7(LD_EDGE_1) in the ROM, but it doesn't look for the BREAK key.
R $A4A8 A How long to wait before looking
R $A4A8 B Time counter, which gives up on reaching zero
R $A4A8 C Current state of the signal and the border
R $A4A8 O:B Time counter when the change was found
R $A4A8 O:F Carry flag is set if a change was found
E $A4A8 View the equivalent code in;
. #LIST
. { #YAKF$FC0C }
. LIST#
  $A4A8,$03 Decrease the delay by one and loop back to #R$A4A8 until it is zero.
  $A4AB,$01 Clear the carry flag.
N $A4AC Count the time until the signal changes.
@ $A4AC label=FindTapeEdge_Loop
  $A4AC,$02 Increment the time counter by one, and return if the time has run
. out.
  $A4AE,$05 Read the signal from the tape, and move it to bit 5.
  $A4B3,$01 Compare this with the last state of the signal.
  $A4B4,$02,b$01 Keep only bit 5.
  $A4B6,$02 Jump back to #R$A4AC until the signal changes.
N $A4B8 The signal has changed, so change the border to match.
  $A4B8,$03 Flip the state of the signal and the border.
  $A4BB,$02,b$01 Keep only bits 0-2, which are the border colour.
  $A4BD,$02,b$01 Set bit 3, to keep the tape output turned off.
  $A4BF,$02 Set the border colour.
  $A4C1,$01 Set the carry flag, to show that a change was found.
  $A4C2,$01 Return.

c $A4C3 Load Block
@ $A4C3 label=LoadBlock
D $A4C3 Loads a block from the tape. This is based on #SKOOLKID$0556(LD_BYTES)
. in the ROM, but the start of the block is different. If anything goes wrong,
. #R$A707 wipes the memory.
R $A4C3 DE Number of bytes to load
R $A4C3 IX Where to put them
E $A4C3 View the equivalent code in;
. #LIST
. { #YAKF$FC27 }
. LIST#
  $A4C3,$01 Disable interrupts.
  $A4C4,$02 This changes the zero flag, but nothing uses it.
  $A4C6,$04 Set the border colour to #INK$07.
  $A4CA,$04 Return to #R$A708 when this is finished, by putting it on the stack.
M $A4CE,$08 Store the current state of the signal in #REGc.
  $A4CE,$03 Read the signal from the tape, and move it to bit 5.
  $A4D1,$02,b$01 Keep only bit 5.
  $A4D3,$02,b$01 Start with the border as #INK$02.
  $A4D5,$01 Store the result in #REGc.
  $A4D6,$01 This sets the zero flag, but nothing uses it.
N $A4D7 Wait for any signal at all. Everything starts again from here if the
. signal stops too early.
@ $A4D7 label=LoadBlock_FindSignal
  $A4D7,$05 Call #R$A4A8, and jump back to #R$A4D7 until there is a change.
  $A4DC,$03 Set a counter for a delay of about a second.
@ $A4DF label=LoadBlock_Delay_Loop
  $A4DF,$02 Decrease #REGb by one and loop back to #R$A4DF until it is zero.
  $A4E1,$05 Decrease the delay by one and loop back to #R$A4DF until it is zero.
  $A4E6,$07 Call #R$A4A8, and jump back to #R$A4D7 if the signal has stopped.
N $A4ED Look for two short pulses, one after the other. The time counter counts
. upwards, so a higher value is a longer pulse.
@ $A4ED label=LoadBlock_FindShortPulses
  $A4ED,$09 Time one pulse using #R$A4A8, and jump back to #R$A4D7 if the signal
. has stopped.
  $A4F6,$05 Jump back to #R$A4ED if this is a long pulse.
N $A4FB A short pulse has just been found, so see if another one follows it.
@ $A4FB label=LoadBlock_NextShortPulse
  $A4FB,$09 Time the next pulse using #R$A4A8, and jump back to #R$A4D7 if the
. signal has stopped.
  $A504,$05 Jump back to #R$A4ED if this is a long pulse.
N $A509 The start of a block is made of groups of long pulses, in a pattern
. which repeats until the data begins.
@ $A509 label=LoadBlock_StartPattern
  $A509,$04 Point #REGiy at #R$A719.
N $A50D #REGiy points at the current group in the pattern.
@ $A50D label=LoadBlock_NextGroup
  $A50D,$03 Fetch the number of long pulses to look for.
@ $A510 label=LoadBlock_LongPulse_Loop
  $A510,$09 Time one pulse using #R$A4A8, and jump back to #R$A4D7 if the signal
. has stopped.
  $A519,$05 Jump back to #R$A4FB if this is a short pulse, which doesn't belong
. in a group.
  $A51E,$03 Count this pulse, and loop back to #R$A510 until all of them have
. been found.
N $A521 The two pulses after each group are timed together. If they take long
. enough, the pattern has finished.
  $A521,$09 Time one pulse using #R$A4A8, and jump back to #R$A4D7 if the signal
. has stopped.
  $A52A,$07 Carry on timing for another pulse, and jump back to #R$A4D7 if the
. signal has stopped.
  $A531,$05 Jump to #R$A540 if this is the end of the pattern.
  $A536,$02 Move on to the next group in #R$A719.
  $A538,$06 Jump back to #R$A50D if this isn't the end of the table.
  $A53E,$02 Jump back to #R$A509 to start the pattern again.
N $A540 The data comes next, so use different border colours.
@ $A540 label=LoadBlock_ReadMarker
M $A540,$04 Change the border colours.
  $A540,$01 Fetch the state of the signal and the border.
  $A541,$02,b$01 Flip bits 0-1.
  $A543,$01 Store the result back in #REGc.
N $A544 There is a marker before the data, which is only six bits long. Bit 2 of
. #REGl comes out at the other end when all six have been read.
  $A544,$02 Set the time counter.
  $A546,$02 Set up #REGl to receive six bits.
  $A548,$02 Set the delay for the first pulse.
  $A54A,$02 Jump to #R$A54E.
N $A54C Read the next bit, which is made of two pulses.
@ $A54C label=LoadBlock_ReadMarker_Loop
  $A54C,$02 Set the delay for the first pulse.
N $A54E The first bit joins here, as it uses a slightly shorter delay.
@ $A54E label=LoadBlock_ReadMarkerBit
  $A54E,$04 Call #R$A4A8, and return if the signal has stopped.
  $A552,$02 Store the time in the shadow #REGaf, although nothing uses it.
  $A554,$06 Time the second pulse using #R$A4A8, and return if the signal has
. stopped.
  $A55A,$02 This has no effect.
  $A55C,$03 Compare the time with #N($C3), which sets the carry flag for a long
. bit.
  $A55F,$02 Move the bit into #REGl.
  $A561,$05 Set the time counter again, and loop back to #R$A54C until there are
. six bits.
  $A566,$06 Jump to #R$A49C if the marker isn't #N$3A.
N $A56C The marker is right, so load the data. All of the bytes are combined in
. #REGh, to check for errors.
  $A56C,$02 This has no effect.
  $A56E,$02 Start the error check at #N$00.
  $A570,$02 Set the time counter.
  $A572,$02 Set up #REGl to receive eight bits.
  $A574,$04 Point #REGiy at #R$A71D, ready for #R$A5B4.
  $A578,$02 Set the delay for the first pulse.
  $A57A,$02 Jump to #R$A592.
N $A57C Store the last byte, then set up for the next one. The bytes on the tape
. are scrambled.
@ $A57C label=LoadBlock_StoreByte
  $A57C,$02 Start with #N$60.
  $A57E,$01 Combine this with the byte from the tape.
  $A57F,$02 Add #N($AE), which gives the real byte.
  $A581,$03 Write the byte to memory.
  $A584,$02 Move on to the next address.
  $A586,$01 Decrease the number of bytes left by one.
  $A587,$02 Set the time counter.
  $A589,$02 Set up #REGl to receive eight bits.
  $A58B,$01 This only takes up time.
  $A58C,$02 Set a shorter delay, to make up for the time taken to store the
. byte.
  $A58E,$02 Jump to #R$A592.
N $A590 Read the next bit, which is made of two pulses.
@ $A590 label=LoadBlock_ReadByte_Loop
  $A590,$02 Set the delay for the first pulse.
N $A592 The first bit of each byte joins here, as it uses a shorter delay.
. #R$A5B4 does as well, when it starts to load another part of the game.
@ $A592 label=LoadBlock_ReadBit
  $A592,$04 Call #R$A4A8, and return if the signal has stopped.
  $A596,$02 These only take up time.
  $A598,$06 Time the second pulse using #R$A4A8, and return if the signal has
. stopped.
  $A59E,$02 This has no effect.
  $A5A0,$03 Compare the time with #N($D7), which sets the carry flag for a long
. bit.
  $A5A3,$02 Move the bit into #REGl.
  $A5A5,$05 Set the time counter again, and loop back to #R$A590 until there are
. eight bits.
  $A5AA,$03 Combine this byte with the error check.
  $A5AD,$04 Jump back to #R$A57C until all of the bytes have been loaded.
N $A5B1 #R$A6AF alters this jump, so that it goes to #R$A5B4 while the game is
. loading.
@ $A5B1 label=LoadBlock_Finished
  $A5B1,$03 Jump to #R$A707.

c $A5B4 Load Next Part
@ $A5B4 label=LoadNextPart
D $A5B4 Joined on to the end of #R$A4C3 by changing the jump at #R$A5B1, so that
. the whole game loads as one long block. Each time a part has loaded, this
. looks up the next one in #R$A71D and pages in its bank.
  $A5B4,$08 Store the last byte, in the same way as #R$A57C.
  $A5BC,$02 Move on to the next address.
  $A5BE,$01 Decrease the number of bytes left by one, although it is replaced
. below.
N $A5BF There are three groups of seven bits between the parts of the game.
. #REGl starts with bit 1 set, which comes out at the other end when all seven
. have been read.
  $A5BF,$02 Set up #REGl to receive seven bits.
  $A5C1,$04 Set the delay and the time counter.
  $A5C5,$04 Read the first group using #R$A62B, and return if the signal has
. stopped. Nothing looks at these bits.
N $A5C9 Get the address of the next part ready while the tape is still moving.
  $A5C9,$06 Fetch the bank for this part from #R$A71D, and jump to #R$A625 if
. this is the end of the table.
  $A5CF,$01 Keep the state of the signal in #REGl.
  $A5D0,$05 Page in the bank.
  $A5D5,$0C Point #REGix at the address for this part.
  $A5E1,$01 Restore the state of the signal to #REGc.
  $A5E2,$02 Set a very short delay, as all of that took some time.
N $A5E4 Read the second group, which has to be right.
@ $A5E4 label=LoadNextPart_SecondGroup
  $A5E4,$02 Set up #REGl to receive seven bits.
  $A5E6,$02 Set the time counter.
  $A5E8,$04 Read the bits using #R$A62B, and return if the signal has stopped.
  $A5EC,$05 Jump to #R$A5F4 if this is #N($7F), so all of the bits are set.
  $A5F1,$03 Set *#R$A6AE, which makes the loading fail.
N $A5F4 Read the third group.
@ $A5F4 label=LoadNextPart_ThirdGroup
  $A5F4,$02 Set up #REGl to receive seven bits.
  $A5F6,$04 Set the delay and the time counter.
  $A5FA,$04 Read the bits using #R$A62B, and return if the signal has stopped.
. Nothing looks at these either.
N $A5FE Fetch the length of the next part, which leaves out its last byte.
  $A5FE,$06 Fetch the length from #R$A71D.
  $A604,$01 Keep the state of the signal in #REGl.
  $A605,$05 Move on to the next entry in the table.
  $A60A,$01 Restore the state of the signal to #REGc.
  $A60B,$02 Test if the length is zero, without changing it until after the next
. steps.
  $A60D,$02 Set the time counter.
  $A60F,$02 Set up #REGl to receive eight bits.
  $A611,$02 Set the delay for the first pulse.
  $A613,$03 Jump back to #R$A592 to load this part, unless this is the end of
. the table.
N $A616 Everything in the table has been loaded. The last #N$0390 bytes carry on
. from the end of the last part, and this time the byte after them is for the
. error check.
  $A616,$07 Put the jump at #R$A5B1 back to #R$A707.
  $A61D,$03 Load #N$0390 bytes.
  $A620,$02 Set the delay for the first pulse.
  $A622,$03 Jump back to #R$A592.
N $A625 This is the end of the table, so there isn't a bank to page in.
@ $A625 label=LoadNextPart_EndOfTable
  $A625,$02 Set a longer delay instead.
  $A627,$02 Jump back to #R$A5E4.
N $A629 Read the next bit, which is made of two pulses.
@ $A629 label=LoadNextPart_ReadGroup_Loop
  $A629,$02 Set the delay for the first pulse.
N $A62B The first bit joins here, with its own delay.
@ $A62B label=LoadNextPart_ReadGroup
  $A62B,$03 Time the first pulse using #R$A4A8. This doesn't test if the signal
. has stopped.
  $A62E,$02 These only take up time.
  $A630,$06 Time the second pulse using #R$A4A8, and return if the signal has
. stopped.
  $A636,$03 Compare the time with #N($DB), which sets the carry flag for a long
. bit.
  $A639,$02 Move the bit into #REGl.
  $A63B,$05 Set the time counter again, and loop back to #R$A629 until there are
. seven bits.
  $A640,$01 Return.

c $A641 Test Tape Signal
@ $A641 label=TestTapeSignal
D $A641 Loads a short block, then measures the signal which comes after it on
. the tape.
R $A641 DE Number of bytes to load
R $A641 IX Where to put them
E $A641 View the equivalent code in;
. #LIST
. { #YAKF$FD11 }
. LIST#
  $A641,$03 Call #R$A4C3.
  $A644,$03 Point #REGhl at #R$8100(#N$9000).
  $A647,$02 Set a counter for #N$FF measurements.
@ $A649 label=TestTapeSignal_Loop
  $A649,$01 Stash the counter on the stack.
  $A64A,$03 Call #R$A656.
  $A64D,$02 Write the measurement to memory, and move on.
  $A64F,$01 Restore the counter from the stack.
  $A650,$02 Decrease the counter by one and loop back to #R$A649 until it is
. zero.
  $A652,$03 Call #R$A672.
  $A655,$01 Return.

c $A656 Measure Tape Signal
@ $A656 label=MeasureTapeSignal
D $A656 Counts how many times the signal from the tape changes in a fixed time.
R $A656 O:E Number of changes
E $A656 View the equivalent code in;
. #LIST
. { #YAKF$FD26 }
. LIST#
  $A656,$03 Start with no changes, and the signal off.
  $A659,$02 Set a counter to read the signal #N$FF times.
@ $A65B label=MeasureTapeSignal_Loop
  $A65B,$04 Read the signal from the tape.
  $A65F,$02,b$01 Keep only bit 6.
  $A661,$03 Jump to #R$A66D if the signal hasn't changed.
  $A664,$01 Count this change.
M $A665,$05 Store the new state of the signal in #REGc.
  $A665,$02 Flip the last state of the signal.
  $A667,$02,b$01 Keep only bit 6.
  $A669,$01 Store the result in #REGc.
N $A66A Both paths meet here, whether the signal changed or not.
@ $A66A label=MeasureTapeSignal_Next
  $A66A,$02 Decrease the counter by one and loop back to #R$A65B until it is
. zero.
  $A66C,$01 Return.
N $A66D The signal hasn't changed. Waste some time, so that this takes about as
. long as counting a change.
@ $A66D label=MeasureTapeSignal_NoChange
  $A66D,$02 Do nothing twice.
  $A66F,$03 Jump to #R$A66A.

c $A672 Compare Measurements
@ $A672 label=CompareMeasurements
D $A672 Sets *#R$A6AE if the signal was not much the same at the start and the
. end of the measurements.
E $A672 View the equivalent code in;
. #LIST
. { #YAKF$FD42 }
. LIST#
  $A672,$03 Start the total at #N($0000,$04,$04).
  $A675,$03 Point #REGde at measurement #N($32), at #R$8100(#N$9032).
  $A678,$02 Set a counter for #N$32 measurements.
@ $A67A label=CompareMeasurements_First_Loop
  $A67A,$01 Stash the counter on the stack.
  $A67B,$05 Add this measurement to the total.
  $A680,$01 Move on to the next measurement.
  $A681,$01 Restore the counter from the stack.
  $A682,$02 Decrease the counter by one and loop back to #R$A67A until it is
. zero.
  $A684,$01 Stash the first total on the stack.
N $A685 Do the same for the last #N$32 measurements.
  $A685,$03 Start the total at #N($0000,$04,$04).
  $A688,$03 Point #REGde at the first one of these, at #R$8100(#N$90CD).
  $A68B,$02 Set a counter for #N$32 measurements.
@ $A68D label=CompareMeasurements_Last_Loop
  $A68D,$01 Stash the counter on the stack.
  $A68E,$05 Add this measurement to the total.
  $A693,$01 Move on to the next measurement.
  $A694,$01 Restore the counter from the stack.
  $A695,$02 Decrease the counter by one and loop back to #R$A68D until it is
. zero.
  $A697,$01 Restore the first total from the stack.
  $A698,$05 Jump to #R$A6AA if the last total is #N$0D00 or more.
  $A69D,$03 Subtract the first total from the last total.
  $A6A0,$01 Return if the last total is lower than the first.
  $A6A1,$07 Return if the last total is higher by less than #N$32.
  $A6A8,$02 The totals are too far apart, so use #N$01 to show this.
N $A6AA #REGa isn't zero, which makes the loading fail.
@ $A6AA label=CompareMeasurements_Fail
  $A6AA,$03 Write the result to *#R$A6AE.
  $A6AD,$01 Return.

g $A6AE Tape Loader Flag
@ $A6AE label=TapeLoaderFlag
D $A6AE If this is not #N$00 after loading, the memory is wiped.
E $A6AE View the equivalent data in;
. #LIST
. { #YAKF$FD84 }
. LIST#
  $A6AE,$01

c $A6AF Start Tape Loader
@ $A6AF label=StartTapeLoader
D $A6AF Tests the tape, then loads the loading screen and the game.
E $A6AF Continue on to #R$A6E6.
E $A6AF View the equivalent code in;
. #LIST
. { #YAKF$FD85 }
. LIST#
  $A6AF,$01 Disable interrupts.
  $A6B0,$03 Set the stack pointer to #R$A754(#N$A8DE).
  $A6B3,$03 Clear the interrupt register.
N $A6B6 Hide the whole screen until it has loaded.
  $A6B6,$03 Point #REGhl at #N$5800 (attribute buffer).
  $A6B9,$03 Set counters for #N$0300 attributes.
N $A6BC Hide one attribute.
@ $A6BC label=StartTapeLoader_Loop
  $A6BC,$02 Write #COLOUR$00 to the attribute buffer.
  $A6BE,$01 Move on to the next attribute.
  $A6BF,$02 Decrease the low counter and loop back to #R$A6BC until it is zero.
  $A6C1,$03 Decrease the high counter and loop back to #R$A6BC until the screen
. is hidden.
N $A6C4 Test the tape.
  $A6C4,$0A Load #N$11 bytes to #R$8100(#N$A000), and test the signal, using
. #R$A641.
N $A6CE The whole game is a single block, which starts with the loading screen.
  $A6CE,$07 Load #N$1B00 bytes to #N$4000 (screen buffer). The last one is left
. out of the length, as #R$A5B4 stores it.
  $A6D5,$06 Alter the jump at #R$A5B1, so that #R$A5B4 loads the rest of the
. game.
  $A6DB,$03 Call #R$A4C3.
N $A6DE A tape which failed a test still loads all the way to the end, before
. the memory is wiped.
  $A6DE,$08 Jump to #R$A49C if *#R$A6AE is set.

c $A6E6 Game Entry Point
@ $A6E6 label=GameEntryPoint
D $A6E6 Wipes the tape loader, then sets up the registers and interrupts which
. the ROM needs and starts the game.
E $A6E6 View the equivalent code in;
. #LIST
. { #YAKF$FDAE }
. { #YAKFTWO$FF27 }
. LIST#
  $A6E6,$0D Clear #N$021C bytes from #R$A49C, which is most of the tape loader.
  $A6F3,$04 Point #REGiy at #SKOOLKID$5C3A(ERR_NR).
  $A6F7,$02 Set interrupt mode 1.
  $A6F9,$03 Clear the memory refresh register.
  $A6FC,$03 Start with the normal value of #REGhl' for BASIC, which is
. #N$2758.
  $A6FF,$01 Switch to the shadow registers, as the ROM expects this value there.
  $A700,$03 Set the stack pointer to #R$5B00(#N$6AA4).
  $A703,$01 Enable interrupts.
  $A704,$03 Jump to #R$A8E8.

c $A707 Restore Border
@ $A707 label=RestoreBorder
D $A707 Sets the border after a block has loaded, and wipes the memory if there
. was an error.
R $A707 H Error check, which is #N$00 if the block loaded properly
E $A707 View the equivalent code in;
. #LIST
. { #YAKF$FDBF }
. LIST#
  $A707,$01 Drop the address which #R$A4C3 put on the stack, as that is for when
. the signal stops. It comes back to #R$A708.
N $A708 Both ways of finishing meet here.
@ $A708 label=RestoreBorder_Test
  $A708,$03 Set the carry flag if the error check is #N$00.
  $A70B,$01 Stash the carry flag on the stack.
M $A70C,$08 Set the border colour to #INK$00.
  $A70C,$01 Set #REGa to #N$00.
  $A70D,$02,b$01 Keep only bits 3-5, although they are already clear.
  $A70F,$03 Move the colour down to bits 0-2.
  $A712,$02 Set the border colour.
  $A714,$01 Restore the carry flag from the stack.
  $A715,$01 Return if the block loaded properly.
  $A716,$03 Jump to #R$A49C.

b $A719 Table: Leader Pattern
@ $A719 label=Table_LeaderPattern
D $A719 Used by #R$A4C3 to recognise the start of a block on the tape.
E $A719 View the equivalent data in;
. #LIST
. { #YAKF$FDCF }
. LIST#
  $A719,$04,$01

b $A71D Table: Game Parts
@ $A71D label=Table_GameParts
D $A71D Used by #R$A5B4 while loading: where each part of the game goes, its
. length without the last byte, and the value for port #N$7FFD (which pages in
. its bank).
W $A71D,$04,$04
  $A721,$01
W $A722,$04,$04
  $A726,$01
W $A727,$04,$04
  $A72B,$01
W $A72C,$04,$04
  $A730,$01
W $A731,$04,$04
  $A735,$01
W $A736,$04,$04
  $A73A,$01
W $A73B,$04,$04
  $A73F,$01
W $A740,$04,$04
  $A744,$01
W $A745,$04,$04
  $A749,$01
W $A74A,$04,$04
  $A74E,$01
  $A74F,$05,$05 Terminator.

u $A754
B $A754,$0194,$10

c $A8E8 Initialise Game
@ $A8E8 label=InitialiseGame
D $A8E8 Sets up the stack and a table of interrupt vectors at
. #R$A4C3(#N$A500), over what was the tape loader. Every vector points to
. #R$A672(#N$A6A6), where there is a jump to #R$A93F.
E $A8E8 View the equivalent code in;
. #LIST
. { #YAKF$6A80 }
. { #YAKFTWO$ACA8 }
. LIST#
  $A8E8,$03 Set the border colour to #INK$00.
  $A8EB,$03 Set the stack pointer to the end of #R$BE63.
  $A8EE,$05 Write #N$10 to *#R$BDCF, which is bank 0 with the first screen
. showing.
  $A8F3,$05 Page in bank 7 using #R$AFF1.
N $A8F8 Every byte of the table is the same, so it doesn't matter which vector
. the interrupt uses.
  $A8F8,$0D Write #N($A6) to #N$0102 bytes, starting from
. #R$A4C3(#N$A500).
  $A905,$05 Write a JP instruction to #R$A672(#N$A6A6).
  $A90A,$06 Make it jump to #R$A93F.
  $A910,$03 Jump to #R$A991.

c $A913 Start Interrupts
@ $A913 label=StartInterrupts
D $A913 Switches to interrupt mode 2, using the table which #R$A8E8 creates.
  $A913,$01 Disable interrupts.
  $A914,$04 Point the interrupt register at the table which starts at
. #R$A4C3(#N$A500).
  $A918,$02 Set interrupt mode 2.
  $A91A,$01 Enable interrupts.
  $A91B,$01 Return.

c $A91C Stop Interrupts
@ $A91C label=StopInterrupts
D $A91C Stops the music, then goes back to interrupt mode 1.
  $A91C,$01 Disable interrupts.
  $A91D,$03 Fetch *#R$BDCF.
  $A920,$02,b$01 Set bit 4, to keep the right ROM paged in.
  $A922,$01 Stash this on the stack.
  $A923,$05 Page in bank 1 using #R$AFF1.
  $A928,$03 Call #R$C06D@bank1(StopMusic), which stops the music.
  $A92B,$03 Call #R$C006@bank1(JumpTable_Music) once more, which silences the
. sound chip.
  $A92E,$04 Restore the last bank from the stack, and write it to *#R$BDCF.
  $A932,$05 Page the last bank back in.
N $A937 See
. #POKE(fix_crash_between_levels_128k_on_+3,Fix Crash Between Levels
. (128K on +3)).
  $A937,$04 Point the interrupt register back at the ROM.
N $A93B See
. #POKE(fix_crash_between_levels_128k_on_+3,Fix Crash Between Levels
. (128K on +3)).
  $A93B,$02 Set interrupt mode 1.
  $A93D,$01 Enable interrupts.
  $A93E,$01 Return.

c $A93F Interrupt Handler
@ $A93F label=InterruptHandler
D $A93F Plays the music, which pages in bank 1, then puts back the bank which
. was in use and updates the frame counters.
  $A93F,$0A Stash all of the registers which this changes on the stack,
. including the shadow ones.
  $A949,$04 Fetch *#R$BDCF and stash it on the stack.
  $A94D,$05 Page in bank 1 using #R$AFF1.
  $A952,$03 Play one step of the music by calling
. #R$C006@bank1(JumpTable_Music).
  $A955,$01 Restore the last bank from the stack.
  $A956,$05 Page the last bank back in.
  $A95B,$03 Write it back to *#R$BDCF.
  $A95E,$06 Jump to #R$A965 if *#R$B7F2 is zero.
  $A964,$01 Count down one frame.
N $A965 Store the delay which #R$B3CE waits for.
@ $A965 label=InterruptHandler_SetDelay
  $A965,$03 Write the result to *#R$B7F2.
  $A968,$03 Call #R$B9AB, so that the random numbers depend on how much time has
. passed.
N $A96B Count down the time left in the fight.
  $A96B,$07 Take one off *#R$A98D.
  $A972,$04 Jump to #R$A97A unless this was the last frame.
  $A976,$04 Set *#R$A98F.
N $A97A Count this frame.
@ $A97A label=InterruptHandler_CountFrame
  $A97A,$07 Add one to *#R$A990.
  $A981,$0A Restore all of the registers from the stack.
  $A98B,$02 Return. Interrupts are already on again, as #R$AFF1 does this.

g $A98D Frame Counters
@ $A98D label=Time_Remaining
D $A98D These are updated by #R$A93F.
N $A98D The time left in the fight, which counts down in frames from #N$3A98.
B $A98D,$01 Low byte.
B $A98E,$01 High byte. #R$F160@bank7(CountDownOpponentDelay) uses this to make
. the opponents react faster as time runs out.
@ $A98F label=Time_Up
B $A98F,$01 Set when there is no time left.
@ $A990 label=Frame_Counter
B $A990,$01 Goes up by one on every frame, but nothing reads it.

c $A991 Title Screen
@ $A991 label=TitleScreen
D $A991 Keeps a copy of the loading screen in bank 1, then shows the title
. screens until a game starts.
E $A991 View the equivalent code in;
. #LIST
. { #YAKF$B7AA }
. LIST#
N $A991 #UDGTABLE
. { #SCR$02(loading) }
. { #BOOT#SIM(start=$AA09,stop=$AA0C,execint=$01)#SCR$02(high-score-table)#POPS }
. UDGTABLE#
  $A991,$05 Page in bank 7 using #R$AFF1.
  $A996,$03 Call #R$B009.
N $A999 Keep the loading screen, so that it can be shown again after each game.
  $A999,$06 Copy from #N$4000 (screen buffer) to
. #R$DEA8@bank1(SavedLoadingScreen).
  $A99F,$03 Copy #N$1B00 bytes. #R$AFC2 copies #N$0100 more than this.
  $A9A2,$05 Write #N$11 to *#R$BDC0, to copy to bank 1.
  $A9A7,$05 Write #N$12 to *#R$BDC1. Bank 2 is always in the memory anyway, and
. so is the screen.
  $A9AC,$03 Call #R$AFC2.
  $A9AF,$03 Call #R$AAAF.
N $A9B2 Start again from here after each game.
@ $A9B2 label=TitleScreen_Restart
  $A9B2,$03 Call #R$AACE.
  $A9B5,$09 Clear the second screen using #R$AB1A, which puts back the bank in
. *#R$BE35 afterwards.
  $A9BE,$08 Write #N($C8) to *#R$B9CB for both players. This makes the first
. extra life come after 20,000 points, and the others are 25,000 apart.
  $A9C6,$0E Write "0" to all #N$08 digits of the score for player one, in
. #R$BE39.
  $A9D4,$09 Copy this to the score for player two.
  $A9DD,$06 Call #R$A91C and #R$B009.
N $A9E3 Get both of the title screens ready.
  $A9E3,$16 Copy the loading screen from #R$DEA8@bank1(SavedLoadingScreen) to
. the second screen, using #R$AFC2.
  $A9F9,$05 Page in bank 1 using #R$AFF1.
N $A9FE #HTML(#AUDIO0(title-screen.wav))
  $A9FE,$03 Start the title music by calling #R$C024@bank1(JumpTable_Music).
  $AA01,$05 Page in bank 7 using #R$AFF1.
  $AA06,$03 Call #R$B017.
  $AA09,$03 Print the high score table on the first screen, which is hidden,
. using #R$AA54.
  $AA0C,$03 Call #R$A913.
N $AA0F Show the loading screen.
@ $AA0F label=TitleScreen_ShowPicture
  $AA0F,$03 Call #R$B017.
  $AA12,$02 Set a counter for #N($C8) frames.
N $AA14 Wait for the next frame.
@ $AA14 label=TitleScreen_PictureWait
  $AA14,$06 Jump to #R$AA2B if #R$AFE9 finds that a key is being pressed.
  $AA1A,$02 Decrease the counter and loop back to #R$AA14 until the time is up.
N $AA1C Show the high score table, which is already on the main screen.
  $AA1C,$03 Call #R$B009.
  $AA1F,$02 Set a counter for #N($C8) frames.
N $AA21 Wait for the next frame.
@ $AA21 label=TitleScreen_TableWait
  $AA21,$06 Jump to #R$AA2B if #R$AFE9 finds that a key is being pressed.
  $AA27,$02 Decrease the counter and loop back to #R$AA21 until the time is up.
  $AA29,$02 Jump back to #R$AA0F to show the loading screen again.
N $AA2B A key has been pressed.
@ $AA2B label=TitleScreen_ShowMenu
  $AA2B,$09 Clear both of the screens, using #R$B017, #R$AAE9 and #R$AACE.
  $AA34,$03 Call #R$AA3D.
  $AA37,$03 Call #R$B34C.
  $AA3A,$03 Jump to #R$ABAA.

c $AA3D Print Menu
@ $AA3D label=PrintMenu
D $AA3D Prints the options from #R$DE3C@bank7(Messages_Menu).
E $AA3D View the equivalent code in;
. #LIST
. { #YAKFTWO$B4AB }
. LIST#
N $AA3D #UDGTABLE
. { #BOOT#SIM(start=$AA34,stop=$AA37,execint=$01)#SCR$02(menu)#POPS }
. UDGTABLE#
  $AA3D,$05 Page in bank 7 using #R$AFF1.
  $AA42,$03 Call #R$AAAF.
  $AA45,$06 Alter #R$AB53 so that #R$AB40 prints on the first screen.
  $AA4B,$06 Print #R$DE3C@bank7(Messages_Menu) using #R$AB40.
  $AA51,$03 Jump to #R$B009 to show it.

c $AA54 Print High Score Table
@ $AA54 label=PrintHighScoreTable
D $AA54 Prints the table at #R$DCD9@bank7(Messages_HighScoreTable).
N $AA54 #UDGTABLE
. { #BOOT#SIM(start=$AA09,stop=$AA0C,execint=$01)#SCR$02(high-score-table)#POPS }
. UDGTABLE#
  $AA54,$03 Call #R$AAAF.
  $AA57,$06 Alter #R$AB53 so that #R$AB40 prints on the first screen.
  $AA5D,$06 Jump to #R$AB40 to print #R$DCD9@bank7(Messages_HighScoreTable).

c $AA63 Wait For Key Release
@ $AA63 label=WaitForKeyRelease
D $AA63 Waits until no keys are being pressed, so that the menu only counts each
. press once.
  $AA63,$03 Read every row of the keyboard at once.
  $AA66,$02,b$01 Ignore bits 5-7, as they aren't keys.
  $AA68,$03 Loop back to #R$AA63 while any key is being pressed.
  $AA6B,$01 Return.

c $AA6C Read Menu Key
@ $AA6C label=ReadMenuKey
D $AA6C Checks the keys listed at #R$AA85.
R $AA6C O:A Number which is being pressed
E $AA6C View the equivalent code in;
. #LIST
. { #YAKF$B882 }
. LIST#
  $AA6C,$03 Call #R$AA63.
N $AA6F Start from the first key.
@ $AA6F label=ReadMenuKey_Start
  $AA6F,$03 Set a counter for #N$0A keys, and start from "0".
  $AA72,$03 Point #REGhl at #R$AA85.
N $AA75 Test the next key.
@ $AA75 label=ReadMenuKey_Loop
  $AA75,$04 Read the row of the keyboard for this key.
  $AA79,$04 Jump to #R$AA83 if this key is being pressed.
  $AA7D,$01 Move on to the next entry in the table.
  $AA7E,$01 Move on to the next number.
  $AA7F,$04 Decrease the counter and loop back to #R$AA75 until all of the keys
. have been tested, then start again from #R$AA6F.
N $AA83 A key is being pressed.
@ $AA83 label=ReadMenuKey_Pressed
  $AA83,$01 Fetch its number.
  $AA84,$01 Return.

b $AA85 Table: Menu Keys
@ $AA85 label=Table_MenuKeys
D $AA85 The port and the bit for each key, starting with "0".
  $AA85,$14,$02

c $AA99 Add To Score
@ $AA99 label=AddToScore
D $AA99 Adds to one digit of a score, and carries to the digits on its left.
R $AA99 D Amount to add
R $AA99 E Digit to add it to, where #N$00 is the highest
R $AA99 HL Address of the score
E $AA99 View the equivalent code in;
. #LIST
. { #YAKF$F290 }
. { #YAKFTWO$D06D }
. LIST#
  $AA99,$05 Add the amount to this digit of the score.
N $AA9E Store the digit, carrying to the next one if it is too big.
@ $AA9E label=AddToScore_Carry
  $AA9E,$01 Keep the digit in #REGb.
  $AA9F,$04 Jump to #R$AAA5 if it is past "9".
  $AAA3,$01 Store the digit.
  $AAA4,$01 Return.
N $AAA5 Carry one to the digit on the left.
@ $AAA5 label=AddToScore_NextDigit
  $AAA5,$03 Take ten off the digit and store it.
  $AAA8,$01 Move left by one digit.
  $AAA9,$03 Return if this is an empty byte, as there are no more digits.
  $AAAC,$01 Add one to the digit.
  $AAAD,$02 Jump back to #R$AA9E to test this digit.

c $AAAF Wipe Screen
@ $AAAF label=WipeScreen
D $AAAF Wipes the first screen one column at a time, from right to left.
E $AAAF Continue on to #R$AACE.
E $AAAF View the equivalent code in;
. #LIST
. { #YAKF$B9E1 }
. LIST#
  $AAAF,$03 Point #REGhl at the last attribute, at #N$5AFF (attribute buffer).
  $AAB2,$02 Set a counter for #N$20 columns.
N $AAB4 Wipe the next column, from the bottom to the top.
@ $AAB4 label=WipeScreen_Column
  $AAB4,$03 Set #REGde to move up by one row.
  $AAB7,$02 Set a counter for #N$18 rows.
  $AAB9,$01 Wait for the next frame.
N $AABA Wipe the next attribute.
@ $AABA label=WipeScreen_Row
  $AABA,$02 Write #COLOUR$00 to the attribute buffer.
  $AABC,$01 Move up one row.
  $AABD,$02 Decrease the row counter and loop back to #R$AABA until the column
. has gone.
  $AABF,$03 Set a counter for a short delay.
N $AAC2 Slow the wipe down.
@ $AAC2 label=WipeScreen_Wait
  $AAC2,$05 Decrease the counter and loop back to #R$AAC2 until it is zero.
  $AAC7,$04 Move to the bottom of the column on the left.
  $AACB,$03 Decrease the column counter and loop back to #R$AAB4 until the
. screen has gone.

c $AACE Clear Screen
@ $AACE label=ClearScreen
D $AACE Clears the first screen straight away.
E $AACE View the equivalent code in;
. #LIST
. { #YAKFTWO$ACC6 }
. LIST#
  $AACE,$0D Clear all of the pixels on the first screen, from #N$4000 (screen
. buffer).
  $AADB,$0D Write #COLOUR$07 to all of the attributes, from #N$5800 (attribute
. buffer).
  $AAE8,$01 Return.

c $AAE9 Wipe Second Screen
@ $AAE9 label=WipeSecondScreen
D $AAE9 The same as #R$AAAF, for the second screen at
. #R$C000@bank7(SecondScreen).
E $AAE9 View the equivalent code in;
. #LIST
. { #YAKF$B9E1 }
. LIST#
  $AAE9,$06 Keep a copy of *#R$BDCF in *#R$BE35.
  $AAEF,$0A Page in bank 7 and show the second screen.
  $AAF9,$03 Point #REGhl at the last attribute.
  $AAFC,$02 Set a counter for #N$20 columns.
N $AAFE Wipe the next column, from the bottom to the top.
@ $AAFE label=WipeSecondScreen_Column
  $AAFE,$03 Set #REGde to the length of a row.
  $AB01,$02 Set a counter for #N$18 rows.
  $AB03,$01 Wait for the next frame.
N $AB04 Wipe the next attribute.
@ $AB04 label=WipeSecondScreen_Row
  $AB04,$02 Write #COLOUR$00 to the attributes.
  $AB06,$03 Move up one row.
  $AB09,$02 Decrease the row counter and loop back to #R$AB04 until the column
. has gone.
  $AB0B,$03 Set a counter for a short delay.
N $AB0E Slow the wipe down.
@ $AB0E label=WipeSecondScreen_Wait
  $AB0E,$05 Decrease the counter and loop back to #R$AB0E until it is zero.
  $AB13,$04 Move to the bottom of the column on the left.
  $AB17,$03 Decrease the column counter and loop back to #R$AAFE until the
. screen has gone.
N $AB1A #R$A991 joins in here, to clear the screen without the wipe.
@ $AB1A label=WipeSecondScreen_Clear
  $AB1A,$0D Clear all of the pixels on the second screen, from
. #R$C000@bank7(SecondScreen).
  $AB27,$0D Write #COLOUR$07 to all of the attributes.
  $AB34,$0B Put back the bank and the screen from *#R$BE35.
  $AB3F,$01 Return.

c $AB40 Print Text
@ $AB40 label=PrintText
D $AB40 Prints a message using the font at #R$FA7B@bank7(Font). Each message
. starts with a row and a column. #N$0D is followed by a new row and column, "="
. is a space and #N$00 ends the message.
R $AB40 HL Address of the message
E $AB40 View the equivalent code in;
. #LIST
. { #YAKF$B8F0 }
. { #YAKFTWO$D2D8 }
. LIST#
  $AB40,$01 Stash the address of the message on the stack.
  $AB41,$02 Fetch the row, which counts up from the bottom of the screen.
  $AB43,$02 Clear the high byte of the row.
  $AB45,$04 Multiply it by #N($10), as there are #N$08 rows of pixels and each
. one has a two byte address.
  $AB49,$02 Move back by one row of pixels.
  $AB4B,$04 Add #R$6B00.
  $AB4F,$03 Fetch the screen address.
  $AB52,$01 Move the screen address to #REGhl.
N $AB53 The table is for the second screen. The routines which print things
. alter this number, so it is #N$8000 to print on the first screen, or
. #N($0000,$04,$04) for the second.
@ $AB53 label=PrintText_Screen
  $AB53,$06 Take the number away from the screen address.
  $AB59,$01 Move the screen address to #REGde.
  $AB5A,$01 Restore the address of the message from the stack.
  $AB5B,$02 Move on to the column and fetch it.
  $AB5D,$01 Move on to the first character.
  $AB5E,$01 Stash the address of the message on the stack.
  $AB5F,$05 Add the column to the screen address.
  $AB64,$01 Restore the address of the message from the stack.
N $AB65 Print the next character.
@ $AB65 label=PrintText_Loop
  $AB65,$02 Fetch a character, and move on to the next one.
  $AB67,$02 Return if this is the end of the message.
  $AB69,$04 Loop back to #R$AB65 if this is #N($01), which is skipped.
  $AB6D,$04 Jump back to #R$AB40 for a new position if this is #N$0D.
  $AB71,$04 Do the same for #N$FF.
  $AB75,$02 Stash the address of the message and the screen address on the
. stack.
  $AB77,$03 Call #R$AB7F.
  $AB7A,$02 Restore the screen address and the address of the message from the
. stack.
  $AB7C,$03 Move right by one column, and jump back to #R$AB65.

c $AB7F Print Character
@ $AB7F label=PrintCharacter
D $AB7F Prints one character with the font at #R$FA7B@bank7(Font).
R $AB7F A Character to print
R $AB7F DE Screen address
E $AB7F View the equivalent code in;
. #LIST
. { #YAKFTWO$DAB1 }
. LIST#
  $AB7F,$02 Set a counter for #N$08 rows of pixels.
  $AB81,$05 Take away the code for "0", which is the first character in the
. font.
  $AB86,$03 Multiply it by #N$08.
  $AB89,$06 Add #R$FA7B@bank7(Font), keeping the screen address on the stack.
  $AB8F,$01 Switch these, so that #REGde points at the character and #REGhl at
. the screen.
N $AB90 Print the next row.
@ $AB90 label=PrintCharacter_Loop
  $AB90,$01 Stash the row counter on the stack.
  $AB91,$02 Copy the row to the screen.
  $AB93,$01 Move on to the next row of the character.
  $AB94,$03 Call #R$AB9B.
  $AB97,$01 Restore the row counter from the stack.
  $AB98,$02 Decrease the row counter and loop back to #R$AB90 until the
. character has been printed.
  $AB9A,$01 Return.

c $AB9B Next Pixel Row
@ $AB9B label=NextPixelRow
D $AB9B Moves a screen address down by one row of pixels.
R $AB9B HL Screen address
R $AB9B O:HL Screen address of the row below
  $AB9B,$01 Move down one row.
  $AB9C,$01 Fetch the high byte of the address.
  $AB9D,$02,b$01 Keep only bits 0-2.
  $AB9F,$01 Return if this is still inside the same character row.
  $ABA0,$04 Move down to the next character row.
  $ABA4,$01 Return if this is in the next third of the screen.
  $ABA5,$04 Move back up to the first row of pixels in this character row.
  $ABA9,$01 Return.

c $ABAA Play Stage
@ $ABAA label=PlayStage
D $ABAA Prepares a stage and runs the fight, then takes a life when the player
. has lost and moves on to the next turn.
E $ABAA View the equivalent code in;
. #LIST
. { #YAKF$731C }
. { #YAKF$E38C }
. { #YAKF$E552 }
. { #YAKFTWO$B203 }
. { #YAKFTWO$C47A }
. { #YAKFTWO$DB2B }
. LIST#
N $ABAA #UDGTABLE
. { #FIGHT#SCR$02,$00,$00,$20,$18,$C000,$D800(fight)#POPS }
. { #FIGHT#SIM(start=$ACFC,stop=$AD23,execint=$01)#SCR$02,$00,$00,$20,$18,$C000,$D800(time-out)#POPS }
. UDGTABLE#
  $ABAA,$05 Page in bank 7 using #R$AFF1.
  $ABAF,$03 Call #R$B025.
N $ABB2 This is the main loop of the fight.
@ $ABB2 label=PlayStage_Loop
  $ABB2,$05 Page in bank 7 using #R$AFF1.
  $ABB7,$07 Jump to #R$ACFC if *#R$A98F shows that the time has run out.
  $ABBE,$03 Call #R$F0E3@bank7(FaceFighters).
  $ABC1,$06 Jump to #R$ABD7 if #R$AF21 finds that ENTER isn't being pressed.
N $ABC7 ENTER stops the game and goes back to the title screen.
  $ABC7,$03 Fetch *#R$BDCF.
  $ABCA,$02,b$01 Keep only bit 3, which is set if the second screen is showing.
  $ABCC,$01 Stash this on the stack.
  $ABCD,$03 Call #R$AAE9 if the second screen is showing.
  $ABD0,$01 Restore the flag from the stack.
  $ABD1,$03 Call #R$AAAF if the first screen is showing.
  $ABD4,$03 Jump to #R$A9B2.
N $ABD7 The game is still going, so choose an action for the player.
@ $ABD7 label=PlayStage_ChooseAction
  $ABD7,$03 Call #R$AF27.
  $ABDA,$06 Jump to #R$AC44 if *#R$BAB7 shows that the player is in the middle
. of an action.
  $ABE0,$06 Jump to #R$ABEC if *#R$B9E5 is zero.
  $ABE6,$04 Take one off *#R$B9E5.
  $ABEA,$02 Jump to #R$ABF2, as it is too soon for another action.
N $ABEC The player can start a new action.
@ $ABEC label=PlayStage_ReadControls
  $ABEC,$06 Call #R$F195@bank7(ReadControls), and jump to #R$AC1A if a direction
. is being pressed.
N $ABF2 Nothing is being pressed, so the player stands still.
@ $ABF2 label=PlayStage_StandStill
  $ABF2,$06 Write #N$00 to *#R$BDBA, which is the player.
  $ABF8,$03 Clear *#R$B9D9 for the player.
  $ABFB,$06 Jump to #R$AC09 if *#R$B9E2 is #N($FF), which gives a small chance
. of stepping on the spot.
  $AC01,$06 Stand the player up, using #R$F13A@bank7(GetFighterPosition) and
. #R$E342@bank7(StandFighter).
  $AC07,$02 Jump to #R$AC44.
N $AC09 Step on the spot.
@ $AC09 label=PlayStage_StepOnTheSpot
  $AC09,$03 Call #R$F13A@bank7(GetFighterPosition).
  $AC0C,$06 Write #R$E2DE@bank7(StepOnTheSpot) to *#R$B9D9 for the player.
  $AC12,$03 Write #N$00 to *#R$B9E2, so that there is only one step.
  $AC15,$03 Call #R$E2DE@bank7(StepOnTheSpot).
  $AC18,$02 Jump to #R$AC44.
N $AC1A A direction is being pressed. The actions are in groups of eight:
. moving, then punches, then kicks.
@ $AC1A label=PlayStage_StartAction
  $AC1A,$01 Keep the direction in #REGb.
  $AC1B,$06 Jump to #R$AC34 if *#R$BD83 shows that fire isn't being pressed.
  $AC21,$05 Write #N$03 to *#R$B9E5 for the player.
  $AC26,$04 Move on to the punches.
  $AC2A,$06 Jump to #R$AC34 if *#R$BD85 shows that the player is punching.
  $AC30,$04 Move on to the kicks.
N $AC34 Look up the action.
@ $AC34 label=PlayStage_SetAction
  $AC34,$01 The directions start from #N($01), so take one off.
  $AC35,$0B Fetch the address of the action from #R$BA11.
  $AC40,$01 Move this to #REGhl.
  $AC41,$03 Write it to *#R$B9D9 for the player.
N $AC44 Now the opponents have their turn.
@ $AC44 label=PlayStage_OpponentTurn
  $AC44,$03 Call #R$B9AB.
  $AC47,$03 Call #R$F00B@bank7(ChooseOpponentActions), which runs the action for
. the player as well.
  $AC4A,$03 Call #R$B3CE.
  $AC4D,$07 Jump to #R$AD27 if *#R$BD94 shows that the player hasn't been hit.
N $AC54 The player has been hit.
  $AC54,$04 Clear *#R$BD94 for the player.
N $AC58 See #POKE(infinite_energy_128k,Infinite Energy (128K)).
  $AC58,$04 Take one off *#R$BDCB.
  $AC5C,$06 Jump to #R$AC75 unless there are #N$03 units left, keeping the
. address of the energy on the stack.
  $AC62,$03 Call #R$A91C.
  $AC65,$05 Page in bank 1 using #R$AFF1.
N $AC6A #HTML(#AUDIO0(low-energy.wav))
  $AC6A,$03 Start the music for low energy by calling
. #R$C027@bank1(JumpTable_Music).
  $AC6D,$05 Page in bank 7 using #R$AFF1.
  $AC72,$03 Call #R$A913.
N $AC75 Test if the player has lost.
@ $AC75 label=PlayStage_TestEnergy
  $AC75,$01 Restore the address of the energy from the stack.
  $AC76,$05 Jump back to #R$ABB2 if there is any energy left.
N $AC7B The player has lost the fight. This is also used when the time runs out.
@ $AC7B label=PlayStage_LoseLife
  $AC7B,$03 Call #R$AF7E.
  $AC7E,$05 Write #N$08 to *#R$BDCB.
  $AC83,$07 Point #REGhl at the entry for the current player in *#R$BDCD.
N $AC8A See #POKE(infinite_lives_128k,Infinite Lives (128K)).
  $AC8A,$03 Take away a life, and jump to #R$ACBF if there are any left.
N $AC8D The current player has no more lives.
  $AC8D,$05 Page in bank 1 using #R$AFF1.
N $AC92 #HTML(#AUDIO0(game-over.wav))
  $AC92,$03 Start the game over music by calling
. #R$C0B1@bank1(StartTune_GameOver).
  $AC95,$05 Page in bank 7 using #R$AFF1.
  $AC9A,$03 Call #R$F3F0@bank7(PrintGameOver).
  $AC9D,$05 Page in bank 1 using #R$AFF1.
N $ACA2 Wait for the music to finish.
@ $ACA2 label=PlayStage_GameOverMusic
  $ACA2,$05 Loop back to #R$ACA2 until #R$C00C@bank1(JumpTable_Music) finds that
. it is over.
  $ACA7,$02 Set a counter for #N$64 frames.
N $ACA9 Wait for the next frame.
@ $ACA9 label=PlayStage_GameOverWait
  $ACA9,$03 Decrease the counter and loop back to #R$ACA9 until the time is up.
  $ACAC,$05 Page in bank 7 using #R$AFF1.
N $ACB1 Leave the other player to carry on alone.
  $ACB1,$0A Switch to the other player in *#R$BDBC, if *#R$BDBE shows that there
. are two.
  $ACBB,$02 Clear *#R$BDBE, as only one player is left.
  $ACBD,$02 Jump to #R$ACC9.
N $ACBF The current player still has some lives. Give the other player a turn.
@ $ACBF label=PlayStage_NextPlayer
  $ACBF,$0A Switch to the other player in *#R$BDBC, if *#R$BDBE shows that there
. are two.
N $ACC9 Test if the game is over.
@ $ACC9 label=PlayStage_TestLives
  $ACC9,$0A Jump back to #R$ABAA if *#R$BDCD shows that either player has any
. lives left.
  $ACD3,$03 Call #R$A91C.
  $ACD6,$05 Page in bank 1 using #R$AFF1.
N $ACDB #HTML(#AUDIO0(high-scores.wav))
  $ACDB,$03 Start the high score music by calling
. #R$C0A8@bank1(StartTune_HighScores).
  $ACDE,$05 Page in bank 7 using #R$AFF1.
  $ACE3,$03 Call #R$A913.
  $ACE6,$03 Call #R$F90D@bank7(EnterHighScores).
N $ACE9 Clear the screen which is showing.
  $ACE9,$03 Fetch *#R$BDCF.
  $ACEC,$02,b$01 Keep only bit 3.
  $ACEE,$02 Jump to #R$ACF6 if the second screen is showing.
  $ACF0,$03 Call #R$AAAF.
  $ACF3,$03 Jump to #R$A9B2.
N $ACF6 The second screen is showing.
@ $ACF6 label=PlayStage_WipeSecond
  $ACF6,$03 Call #R$AAE9.
  $ACF9,$03 Jump to #R$A9B2.
N $ACFC The time has run out, which loses a life.
@ $ACFC label=PlayStage_TimeOut
  $ACFC,$06 Alter #R$AB53 so that #R$AB40 prints on the first screen.
  $AD02,$06 Print #R$DCB4@bank7(Message_TimeOut) using #R$AB40.
  $AD08,$06 Print the number of the player, which is the second line of
. #R$DCC1@bank7(Messages_GameOver).
  $AD0E,$12 Print both of these on the second screen as well.
  $AD20,$03 Make them flash, using #R$F406@bank7(Flash_Message).
  $AD23,$03 Jump back to #R$AC7B.

g $AD26 Feedle Fight Flag
@ $AD26 label=Feedle_FightFlag
D $AD26 Used by #R$AD27.
B $AD26,$01 #N$03 if the opponent is Feedle, or #N$00 if not.

c $AD27 Test Opponents Hit
@ $AD27 label=TestOpponentsHit
D $AD27 Takes energy from any opponent who has been hit. The three attackers in
. the Feedle fight share the same energy, and the player wins when it runs out.
E $AD27 View the equivalent code in;
. #LIST
. { #YAKF$EFE1 }
. { #YAKFTWO$C06C }
. LIST#
  $AD27,$04 Clear *#R$AD26.
  $AD2B,$03 Call #R$F148@bank7(GetOpponentNumber).
  $AD2E,$07 Start with one opponent, and jump to #R$AD3B unless this is Feedle.
  $AD35,$06 Start with #N$03 opponents instead, and write this to *#R$AD26.
N $AD3B Test the next opponent.
@ $AD3B label=TestOpponentsHit_Loop
  $AD3B,$01 Stash the opponent counter on the stack.
  $AD3C,$03 Write the number of this opponent to *#R$BDBA.
  $AD3F,$08 Jump to #R$AD8C if *#R$BD94 shows that they haven't been hit.
  $AD47,$02 Clear the flag.
  $AD49,$06 Jump to #R$AD77 if *#R$AD26 shows that this isn't Feedle.
N $AD4F Feedle is knocked back, whatever else they were doing.
  $AD4F,$05 Fetch the number of this opponent, and stash it on the stack twice.
  $AD54,$0B Write #R$EC26@bank7(KnockBackFeedle) to *#R$B9D9 for this opponent.
  $AD5F,$01 Restore the number of the opponent from the stack.
  $AD60,$06 Clear *#R$BAB7 for this opponent, so that the action starts from the
. beginning.
  $AD66,$01 Restore the number of the opponent from the stack.
M $AD67,$08 Turn this opponent around, using *#R$BD86.
  $AD67,$05 Fetch the direction of this opponent from *#R$BD86.
  $AD6C,$02,b$01 Flip bit 0.
  $AD6E,$01 Write it back.
  $AD6F,$06 Start the action, using #R$F13A@bank7(GetFighterPosition) and
. #R$EC26@bank7(KnockBackFeedle).
  $AD75,$02 Jump to #R$AD7D.
N $AD77 This isn't Feedle.
@ $AD77 label=TestOpponentsHit_WalkForwards
  $AD77,$06 Write #R$E39E@bank7(WalkForwards) to *#R$AD93, so that the opponent
. comes back towards the player.
N $AD7D Take some energy.
@ $AD7D label=TestOpponentsHit_TakeEnergy
  $AD7D,$08 Take one off *#R$BDCC, and jump to #R$AD8C if there is any left.
  $AD85,$01 Drop the opponent counter from the stack.
  $AD86,$03 Call #R$B7F4.
  $AD89,$03 Jump to #R$AD95, as the player has won.
N $AD8C Move on to the next opponent.
@ $AD8C label=TestOpponentsHit_Next
  $AD8C,$04 Restore the opponent counter from the stack, and loop back to
. #R$AD3B until all of the opponents have been tested.
  $AD90,$03 Jump to #R$ABB2.

g $AD93 Next Opponent Action
@ $AD93 label=Opponent_NextAction
D $AD93 Makes the opponent choose a certain action next, instead of a random
. one.
W $AD93,$02 Address of the action, or #N($0000,$04,$04) for none.

c $AD95 Win Stage
@ $AD95 label=WinStage
D $AD95 Celebrates a win, then turns the energy which is left into points. There
. is a bonus for not being hit at all.
E $AD95 View the equivalent code in;
. #LIST
. { #YAKFTWO$C06C }
. { #YAKFTWO$C0F6 }
. LIST#
N $AD95 #UDGTABLE
. { #FIGHT#SIM(start=$AD95,stop=$AEDF,execint=$01)#SCR$02,$00,$00,$20,$18,$C000,$D800(perfect)#POPS }
. UDGTABLE#
  $AD95,$03 Call #R$A91C.
  $AD98,$05 Page in bank 1 using #R$AFF1.
N $AD9D #HTML(#AUDIO0(win.wav))
  $AD9D,$03 Start the music for winning by calling
. #R$C018@bank1(JumpTable_Music).
  $ADA0,$05 Page in bank 7 using #R$AFF1.
  $ADA5,$03 Call #R$A913.
N $ADA8 The player shows off with random punches and kicks, while the opponent
. lies on the floor.
  $ADA8,$02 Set a counter for #N$64 steps.
N $ADAA Show the next step.
@ $ADAA label=WinStage_Loop
  $ADAA,$01 Stash the step counter on the stack.
  $ADAB,$03 Call #R$F0E3@bank7(FaceFighters).
  $ADAE,$06 Jump to #R$ADCA if *#R$BAB7 shows that the player is in the middle
. of an action.
  $ADB4,$03 Call #R$B9AB.
  $ADB7,$02,b$01 Keep only bits 0-3.
  $ADB9,$02 Skip the actions for moving, which leaves #N($08) to #N$17.
  $ADBB,$0F Write the address of the action, from #R$BA11, to *#R$B9D9 for the
. player.
N $ADCA Make the opponent fall over, once they have finished what they were
. doing.
@ $ADCA label=WinStage_Opponent
  $ADCA,$06 Jump to #R$AE0E if *#R$BAB8 shows that the opponent is in the middle
. of an action.
  $ADD0,$06 Jump to #R$AE0E if *#R$AFC1 shows that they are already on the
. floor.
  $ADD6,$06 Jump to #R$ADF3 if *#R$BD8D shows that this opponent doesn't have a
. chain.
N $ADDC Remove the chain. #R$EFAB@bank7(EraseChain) works on the screen which
. isn't showing, so the flag is changed for a moment to make it work on the
. other one.
  $ADDC,$01 Wait for the next frame.
  $ADDD,$01 Disable interrupts.
M $ADDE,$08 Flip bit 3 of *#R$BDCF.
  $ADDE,$03 Fetch *#R$BDCF.
  $ADE1,$02,b$01 Flip bit 3.
  $ADE3,$03 Write it back to *#R$BDCF.
  $ADE6,$03 Call #R$EFAB@bank7(EraseChain).
M $ADE9,$08 Flip bit 3 of *#R$BDCF back again.
  $ADE9,$03 Fetch *#R$BDCF.
  $ADEC,$02,b$01 Flip bit 3.
  $ADEE,$03 Write it back to *#R$BDCF.
  $ADF1,$01 Enable interrupts.
  $ADF2,$01 Set #REGa to #N$00.
N $ADF3 Put the opponent on the floor. #REGa is #N$00 either way.
@ $ADF3 label=WinStage_FallOver
  $ADF3,$03 Stop the opponent from shaking, by clearing *#R$BD98 for them.
  $ADF6,$03 Clear *#R$BD8D.
  $ADF9,$04 Write #N$FF to *#R$AFC1.
  $ADFD,$06 Write #R$E2F6@bank7(LieDefeated) to *#R$B9D9 for the opponent.
  $AE03,$05 Write #N$01 to *#R$BDBA, which is the opponent.
  $AE08,$06 Start the action, using #R$F13A@bank7(GetFighterPosition) and
. #R$E2F6@bank7(LieDefeated).
N $AE0E Show this step.
@ $AE0E label=WinStage_Update
  $AE0E,$03 Call #R$F00B@bank7(ChooseOpponentActions).
  $AE11,$03 Call #R$B3CE.
  $AE14,$03 Restore the step counter from the stack, and loop back to #R$ADAA
. until this is finished.
  $AE17,$05 Page in bank 1 using #R$AFF1.
N $AE1C Wait for the music to finish.
@ $AE1C label=WinStage_Music
  $AE1C,$05 Loop back to #R$AE1C until #R$C00C@bank1(JumpTable_Music) finds that
. it is over.
  $AE21,$05 Page in bank 7 using #R$AFF1.
N $AE26 Turn the energy which is left into points.
  $AE26,$04 Fetch *#R$BDCB, and use this as the energy counter.
  $AE2A,$01 Switch to the shadow #REGaf register, to keep the energy for later.
  $AE2B,$09 Point #REGhl at the score for player one, in #R$BE39, and jump to
. #R$AE37 if *#R$BDBC shows that they are playing.
  $AE34,$03 Point #REGhl at the score for player two.
N $AE37 Add 100 points for the next unit of energy.
@ $AE37 label=WinStage_EnergyBonus
  $AE37,$01 Stash the energy counter on the stack.
  $AE38,$04 Add #N($01) to digit #N($05), which is the hundreds.
  $AE3C,$01 Stash the address of the score on the stack.
  $AE3D,$03 Call #R$AA99.
  $AE40,$04 Page in bank 0 using #R$AFF1, although nothing in it is used.
N $AE44 Take the same 100 points off the countdown to an extra life.
  $AE44,$08 Fetch *#R$B9CB for the current player.
  $AE4C,$04 Take one off the countdown, and jump to #R$AE5A if it isn't zero.
N $AE50 This is meant to award an extra life, but #REGa is always #N$01 here, so
. the next test always jumps past it. The life comes with the next hit instead.
. If there is more energy to count, the countdown goes from #N$00 to #N$FF and
. the life is lost.
  $AE50,$03 Jump to #R$AE5A if the countdown wasn't already zero.
  $AE53,$02 Start again from #N$FA.
  $AE55,$05 Add one to *#R$BDCD for the current player.
N $AE5A Take the unit of energy off the bar.
@ $AE5A label=WinStage_DrawBonus
  $AE5A,$05 Page in bank 7 using #R$AFF1.
  $AE5F,$04 Take one off *#R$BDCB.
  $AE63,$03 Call #R$B7F4.
N $AE66 #HTML(#AUDIO0(energy-bonus.wav)(#INCLUDE(EnergyBonus)))
  $AE66,$03 Call #R$AF01.
  $AE69,$03 Call #R$F8E4@bank7(UpdateHighScore).
  $AE6C,$06 Print the scores on both screens, using #R$B96C and #R$B987.
  $AE72,$02 Set a counter for #N$02 frames.
N $AE74 Wait for the next frame.
@ $AE74 label=WinStage_BonusWait
  $AE74,$03 Decrease the counter and loop back to #R$AE74 until the time is up.
  $AE77,$02 Restore the address of the score and the energy counter from the
. stack.
  $AE79,$02 Decrease the energy counter and loop back to #R$AE37 until all of it
. has been counted.
N $AE7B Test if the player won without being hit.
  $AE7B,$01 Switch back to the energy which was left at the end of the fight.
  $AE7C,$04 Jump to #R$AEDF if it isn't #N$08.
N $AE80 There is a bonus for a perfect fight, which is 1,000 points for each
. opponent so far. The message goes no higher than 7,000, but the score gets the
. full amount.
  $AE80,$01 Stash the address of the score on the stack.
  $AE81,$08 Fetch the opponent for the current player, from *#R$BD92.
  $AE89,$01 Count from #N($01) instead of #N$00.
  $AE8A,$01 Keep this in #REGd, as the number of thousands to add to the score.
  $AE8B,$04 Jump to #R$AE91 if it is lower than #N$07.
  $AE8F,$02 Use #N$07 for the message.
N $AE91 Write the number of thousands into the message.
@ $AE91 label=WinStage_Perfect
  $AE91,$02,b$01 Keep only bits 0-2.
  $AE93,$01 Keep the number in #REGb.
  $AE94,$05 Turn it into a digit, and write it to #R$AF14(#N$AF1C).
  $AE99,$02 Point at digit #N($04), which is the thousands.
  $AE9B,$01 Restore the address of the score from the stack.
  $AE9C,$05 Call #R$AA99, keeping the number from the message on the stack. This
. only carries one, so if the digit is "9" for the last opponent then it goes
. past "9" and prints the symbol for a life.
N $AEA1 Take the points off the countdown to an extra life. This uses the number
. from the message.
  $AEA1,$07 Multiply the number by #N($0A), as the countdown is in hundreds.
  $AEA8,$08 Point #REGhl at the entry for the current player in *#R$B9CB.
  $AEB0,$02 Take the points away. The result isn't stored, so this only does
. something if there are enough points for the extra life.
  $AEB2,$04 Jump to #R$AEC0 if there would still be some points to go.
N $AEB6 The player has earned an extra life.
@ $AEB6 label=WinStage_ExtraLife
  $AEB6,$02 Start again from #N$FA.
N $AEB8 See #POKE(don't_add_extra_lives_128k,Don't Add Extra Lives (128K)).
  $AEB8,$05 Add one to *#R$BDCD for the current player.
  $AEBD,$03 Call #R$B7F4.
N $AEC0 Print the message on the screen which is showing.
@ $AEC0 label=WinStage_PrintPerfect
  $AEC0,$03 Fetch *#R$BDCF.
  $AEC3,$02,b$01 Keep only bit 3.
  $AEC5,$03 Use the second screen.
  $AEC8,$02 Jump to #R$AECD if the second screen is showing.
  $AECA,$03 Use the first screen instead.
N $AECD Print the message.
@ $AECD label=WinStage_PrintMessage
  $AECD,$03 Alter #R$AB53 to choose the screen.
  $AED0,$06 Print #R$AF12 using #R$AB40.
  $AED6,$03 Call #R$F8E4@bank7(UpdateHighScore).
  $AED9,$06 Print the scores on both screens, using #R$B96C and #R$B987.
N $AEDF Move on to the next opponent.
@ $AEDF label=WinStage_NextOpponent
  $AEDF,$02 Set a counter for #N$64 frames.
N $AEE1 Wait for the next frame.
@ $AEE1 label=WinStage_Wait
  $AEE1,$03 Decrease the counter and loop back to #R$AEE1 until the time is up.
  $AEE4,$08 Add one to *#R$BD92 for the current player.
  $AEEC,$05 Jump to #R$AEF7 unless the next opponent is Chain.
  $AEF1,$06 Write #N$05 to *#R$BD8D and *#R$BDDD, although #R$B025 sets both of
. these again.
N $AEF7 Go back to the start after beating Blues.
@ $AEF7 label=WinStage_TestLast
  $AEF7,$05 Jump to #R$ABAA if that wasn't the last opponent.
  $AEFC,$02 Start again with Buchu.
  $AEFE,$03 Jump to #R$ABAA.

c $AF01 Make Bonus Sound
@ $AF01 label=MakeBonusSound
D $AF01 The sound for each unit of energy, as it is turned into points.
N $AF01 #HTML(#AUDIO0(energy-bonus.wav)(#INCLUDE(EnergyBonus)))
  $AF01,$02 Set the length of the sound to #N$0100 changes.
  $AF03,$01 Start with the speaker off.
  $AF04,$02 Set the pitch.
N $AF06 Change the speaker.
@ $AF06 label=MakeBonusSound_Loop
  $AF06,$01 Stash the length and the pitch on the stack.
  $AF07,$02,b$01 Flip bit 4, which is the speaker.
  $AF09,$02 Send this to the speaker.
N $AF0B Wait for a moment.
@ $AF0B label=MakeBonusSound_Wait
  $AF0B,$03 Decrease #REGc and loop back to #R$AF0B until it is zero.
  $AF0E,$01 Restore the length and the pitch from the stack.
  $AF0F,$02 Decrease the length and loop back to #R$AF06 until the sound is
. over.
  $AF11,$01 Return.

t $AF12 Messages: Perfect
@ $AF12 label=Messages_Perfect
D $AF12 The bonus for winning a fight without being hit. #R$AD95 changes the
. number of thousands.
B $AF12,$02 Row and column.
  $AF14,$0C #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0C)))(perfect)
B $AF20,$01 Terminator.

c $AF21 Test Enter Key
@ $AF21 label=TestEnterKey
D $AF21 Tests if ENTER is being pressed, which stops the game.
R $AF21 O:F Carry flag set if ENTER isn't pressed
  $AF21,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$BF | ENTER | L | K | J | H }
. TABLE#
  $AF25,$01 Move the bit for ENTER into the carry flag.
  $AF26,$01 Return.

c $AF27 Pause Game
@ $AF27 label=PauseGame
D $AF27 Pauses the game if CAPS SHIFT or SYMBOL SHIFT is pressed, until another
. key is pressed.
E $AF27 View the equivalent code in;
. #LIST
. { #YAKF$E459 }
. { #YAKFTWO$D3C0 }
. LIST#
  $AF27,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FE | CAPS SHIFT | Z | X | C | V }
. TABLE#
  $AF2B,$02,b$01 Keep only bit 0.
  $AF2D,$02 Jump to #R$AF75 if CAPS SHIFT isn't pressed.
N $AF2F Pause the game.
@ $AF2F label=PauseGame_Pause
  $AF2F,$03 Call #R$A91C.
  $AF32,$04 Set the border colour to #INK$01.
  $AF36,$02 Set a counter for #N$32 frames, so that there is time to let go of
. the key.
N $AF38 Wait for the next frame.
@ $AF38 label=PauseGame_Delay
  $AF38,$03 Decrease the counter and loop back to #R$AF38 until the time is up.
N $AF3B Wait for a key.
@ $AF3B label=PauseGame_WaitForKey
  $AF3B,$05 Loop back to #R$AF3B until #R$AFE9 finds that a key is being
. pressed.
  $AF40,$03 Set the border colour to #INK$00.
  $AF43,$03 Call #R$A913.
N $AF46 The music was stopped, so start it again.
  $AF46,$03 Call #R$F148@bank7(GetOpponentNumber).
  $AF49,$07 Page in bank 1 using #R$AFF1, keeping the number of the opponent on
. the stack.
  $AF50,$04 Jump to #R$AF59 if this isn't one of the first five opponents.
N $AF54 #HTML(#AUDIO0(first-fight.wav))
  $AF54,$03 Start the music for the first five opponents by calling
. #R$C00F@bank1(JumpTable_Music).
  $AF57,$02 Jump to #R$AF5C.
N $AF59 This is one of the other opponents.
N $AF59 #HTML(#AUDIO0(second-fight.wav))
@ $AF59 label=PauseGame_SecondMusic
  $AF59,$03 Start their music by calling #R$C012@bank1(JumpTable_Music).
N $AF5C Both paths meet here.
@ $AF5C label=PauseGame_TestEnergy
  $AF5C,$05 Page in bank 7 using #R$AFF1.
  $AF61,$06 Return if *#R$BDCB shows that the player has #N$04 or more units of
. energy left.
  $AF67,$05 Page in bank 1 using #R$AFF1.
N $AF6C #HTML(#AUDIO0(low-energy.wav))
  $AF6C,$03 Start the music for low energy instead, by calling
. #R$C027@bank1(JumpTable_Music).
  $AF6F,$05 Page in bank 7 using #R$AFF1.
  $AF74,$01 Return.
N $AF75 SYMBOL SHIFT pauses the game as well.
@ $AF75 label=PauseGame_TestSymbolShift
  $AF75,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$7F | SPACE | SYMBOL SHIFT | M | N | B }
. TABLE#
  $AF79,$02,b$01 Keep only bit 1.
  $AF7B,$02 Jump to #R$AF2F if SYMBOL SHIFT is pressed.
  $AF7D,$01 Return.

c $AF7E Show Player Defeated
@ $AF7E label=ShowPlayerDefeated
D $AF7E Plays the music for losing, while the player lies on the floor.
E $AF7E View the equivalent code in;
. #LIST
. { #YAKFTWO$DBAF }
. LIST#
  $AF7E,$03 Call #R$A91C.
  $AF81,$05 Page in bank 1 using #R$AFF1.
N $AF86 #HTML(#AUDIO0(lose.wav))
  $AF86,$03 Start the music for losing by calling
. #R$C01B@bank1(JumpTable_Music).
  $AF89,$05 Page in bank 7 using #R$AFF1.
  $AF8E,$03 Call #R$A913.
  $AF91,$02 Set a counter for #N$64 steps.
N $AF93 Show the next step.
@ $AF93 label=ShowPlayerDefeated_Loop
  $AF93,$01 Stash the step counter on the stack.
  $AF94,$06 Jump to #R$AFAB if *#R$BAB7 shows that the player is in the middle
. of an action.
  $AF9A,$06 Jump to #R$AFAB if *#R$AFC1 shows that the player is already on the
. floor.
  $AFA0,$05 Write #N$FF to *#R$AFC1.
  $AFA5,$06 Write #R$E2F6@bank7(LieDefeated) to *#R$B9D9 for the player.
N $AFAB Show this step.
@ $AFAB label=ShowPlayerDefeated_Update
  $AFAB,$03 Call #R$F0E3@bank7(FaceFighters).
  $AFAE,$03 Call #R$B9AB.
  $AFB1,$03 Call #R$F00B@bank7(ChooseOpponentActions).
  $AFB4,$05 Write #N$01 to *#R$B9E5 for the opponent, so that they don't start
. another action.
  $AFB9,$03 Call #R$B3CE.
  $AFBC,$03 Restore the step counter from the stack, and loop back to #R$AF93
. until this is finished.
  $AFBF,$01 Return.

u $AFC0
C $AFC0,$01

g $AFC1 Defeated Flag
@ $AFC1 label=Fighter_Defeated
D $AFC1 Stops the fighters from hitting each other when the fight has been
. decided.
B $AFC1,$01 #N$FF when the loser is on their back.

c $AFC2 Copy Between Banks
@ $AFC2 label=CopyBetweenBanks
D $AFC2 Copies bytes from the bank in *#R$BDC1 to the bank in *#R$BDC0.
R $AFC2 HL Address to copy from
R $AFC2 DE Address to copy to
R $AFC2 BC Number of bytes
  $AFC2,$01 Disable interrupts.
  $AFC3,$01 Add one to the high byte of the length, as the counters below need
. this. If the low byte is #N$00 then it isn't needed, and #N$0100 extra bytes
. are copied.
N $AFC4 Copy the next byte.
@ $AFC4 label=CopyBetweenBanks_Loop
  $AFC4,$01 Stash the length on the stack.
  $AFC5,$08 Page in the bank from *#R$BDC1.
  $AFCD,$01 Fetch a byte.
  $AFCE,$01 Switch to the shadow #REGaf register, to keep the byte.
  $AFCF,$05 Page in the bank from *#R$BDC0.
  $AFD4,$01 Switch back to the byte.
  $AFD5,$01 Store the byte.
  $AFD6,$02 Move on to the next address in both banks.
  $AFD8,$01 Restore the length from the stack.
  $AFD9,$04 Decrease the low byte of the length and loop back to #R$AFC4 until
. it is zero.
  $AFDD,$02 Decrease the high byte of the length and loop back to #R$AFC4 until
. everything has been copied.
  $AFDF,$08 Page the last bank back in, from *#R$BDCF.
  $AFE7,$01 Enable interrupts.
  $AFE8,$01 Return.

c $AFE9 Test Any Key
@ $AFE9 label=TestAnyKey
D $AFE9 Tests if any key at all is being pressed.
R $AFE9 O:F Zero flag set if no keys are being pressed
  $AFE9,$03 Read every row of the keyboard at once.
  $AFEC,$02,b$01 Keep only bits 0-4, which are the keys.
  $AFEE,$02 Set the zero flag if all of these are set, so no keys are being
. pressed.
  $AFF0,$01 Return.

c $AFF1 Select Bank
@ $AFF1 label=SelectBank
D $AFF1 Pages in a bank at #N$C000 and keeps the value sent to the port at
. *#R$BDCF. Interrupts are always on when this returns.
R $AFF1 A Bank
  $AFF1,$01 Disable interrupts.
  $AFF2,$01 Stash #REGbc on the stack.
  $AFF3,$02,b$01 Keep only bits 0-2, which are the bank.
  $AFF5,$01 Keep the bank in #REGc.
  $AFF6,$03 Fetch *#R$BDCF.
  $AFF9,$02,b$01 Keep only bits 3-7, so that the same screen is showing.
  $AFFB,$01 Put in the new bank.
  $AFFC,$02,b$01 Set bit 4, to keep the right ROM paged in.
  $AFFE,$03 Write this to *#R$BDCF.
  $B001,$05 Page in the bank.
  $B006,$01 Restore #REGbc from the stack.
  $B007,$01 Enable interrupts.
  $B008,$01 Return.

c $B009 Show Main Screen
@ $B009 label=ShowMainScreen
D $B009 Displays the screen at #N$4000 (screen buffer).
  $B009,$05 Reset bit 3 of *#R$BDCF.
  $B00E,$03 Write this back to *#R$BDCF.
  $B011,$05 Show the first screen.
  $B016,$01 Return.

c $B017 Show Second Screen
@ $B017 label=ShowSecondScreen
D $B017 Displays the screen at #R$C000@bank7(SecondScreen).
  $B017,$05 Set bit 3 of *#R$BDCF.
  $B01C,$03 Write this back to *#R$BDCF.
  $B01F,$05 Show the second screen.
  $B024,$01 Return.

c $B025 Prepare Stage
@ $B025 label=PrepareStage
D $B025 Fetches the graphics for the next opponent using #R$BCE2, then the
. backdrop from bank 6.
E $B025 View the equivalent code in;
. #LIST
. { #YAKF$7418 }
. { #YAKF$7605 }
. { #YAKFTWO$BEC1 }
. { #YAKFTWO$D1BA }
. LIST#
N $B025 #UDGTABLE
. { #BOOT#SIM(start=$B34C,stop=$B377)#SIM(start=$B025,stop=$B172,execint=$01)#SCR$02(player-one)#POPS }
. { #BOOT#SIM(start=$B34C,stop=$B377)#SIM(start=$ABAA,stop=$ABB2,execint=$01)#SCR$02(stage)#POPS }
. UDGTABLE#
  $B025,$03 Call #R$A91C.
  $B028,$08 Fetch the opponent for the current player, from *#R$BD92.
  $B030,$04 Jump to #R$B048 if this isn't Blues.
N $B034 Blues looks the same as the player, so there are no graphics to fetch.
  $B034,$0B Copy the actions for Blues from #R$BAFC(#N$BC3D) to *#R$B9EB.
  $B03F,$06 Use the frames for the player, from #R$BC82.
  $B045,$03 Jump to #R$B0A4.
N $B048 Fetch the graphics for this opponent. They go in the same place for
. every opponent.
@ $B048 label=PrepareStage_FetchOpponent
  $B048,$0B Point #REGhl at the entry for this opponent in #R$BCE2.
  $B053,$03 Fetch the address of the graphics.
  $B056,$04 Move on, and fetch the length.
  $B05A,$02 Move on, and fetch the bank.
  $B05C,$02,b$01 Set bit 4, to keep the right ROM paged in.
  $B05E,$03 Write this to *#R$BDC1.
  $B061,$05 Write #N$12 to *#R$BDC0, for bank 2, which is always in the memory.
  $B066,$02 Skip the bank and the unused byte.
  $B068,$01 Stash the address of the entry on the stack.
  $B069,$07 Copy the graphics to #R$6C80 using #R$AFC2.
  $B070,$02 Restore the address of the entry from the stack, and stash the end
. of the graphics.
N $B072 Fetch the list of actions.
  $B072,$04 Fetch the address of the list, and move on.
  $B076,$01 Stash the address of the entry on the stack.
  $B077,$09 Copy #N$20 bytes to *#R$B9EB.
  $B080,$01 Restore the address of the entry from the stack.
N $B081 Fetch the second set of graphics, and put them after the others. Nothing
. uses these.
  $B081,$04 Fetch the address of the graphics, and move on.
  $B085,$04 Fetch the length, and move on.
  $B089,$03 Fetch the bank, and skip the unused byte.
  $B08C,$02,b$01 Set bit 4, to keep the right ROM paged in.
  $B08E,$03 Write this to *#R$BDC1.
  $B091,$02 Swap the address of the entry with the end of the first graphics, on
. the stack, and copy to there.
  $B093,$03 Call #R$AFC2.
  $B096,$01 Restore the address of the entry from the stack.
  $B097,$04 Fetch the address of the list of frames.
  $B09B,$09 Write this to *#R$BC84 for all #N$03 opponents.
N $B0A4 Clear the screens.
@ $B0A4 label=PrepareStage_ClearScreens
  $B0A4,$03 Fetch *#R$BDCF.
  $B0A7,$02,b$01 Keep only bit 3.
  $B0A9,$02 Jump to #R$B0B3 if the first screen is showing.
  $B0AB,$06 Clear the first screen using #R$AACE, and wipe the second using
. #R$AAE9.
  $B0B1,$02 Jump to #R$B0B6.
N $B0B3 The first screen is showing.
@ $B0B3 label=PrepareStage_WipeFirst
  $B0B3,$03 Call #R$AAAF.
N $B0B6 Draw the backdrop on the second screen, where it can't be seen yet.
@ $B0B6 label=PrepareStage_DrawBackdrop
  $B0B6,$03 Call #R$B009.
  $B0B9,$0A Start with the first backdrop, and jump to #R$B0C6 if this is one of
. the first five opponents.
  $B0C3,$03 Use the second one instead.
N $B0C6 Both paths meet here.
@ $B0C6 label=PrepareStage_FetchBackdrop
  $B0C6,$01 Stash the choice of backdrop on the stack.
  $B0C7,$07 Fetch the address of the pixels from *#R$BDD0.
  $B0CE,$06 Write #R$6B00 to *#R$BAFA, which starts from the bottom of the
. screen.
  $B0D4,$05 Write #N$17 to *#R$BDC0, to copy to bank 7.
  $B0D9,$05 Write #N$16 to *#R$BDC1, to copy from bank 6.
  $B0DE,$01 Move the address of the pixels to #REGhl.
  $B0DF,$02 Set a counter for #N$98 rows.
N $B0E1 Copy the next row, moving up the screen.
@ $B0E1 label=PrepareStage_BackdropRow
  $B0E1,$02 Stash the row counter and the address of the pixels on the stack.
  $B0E3,$08 Move *#R$BAFA on to the next row, for next time.
  $B0EB,$05 Fetch the screen address of this row.
  $B0F0,$01 Restore the address of the pixels from the stack.
  $B0F1,$06 Copy #N$20 bytes using #R$AFC2.
  $B0F7,$03 Restore the row counter from the stack, and loop back to #R$B0E1
. until the backdrop has been copied.
  $B0FA,$01 Restore the choice of backdrop from the stack.
  $B0FB,$08 Fetch the address of the attributes from *#R$BDD0(#N$BDD4).
  $B103,$09 Copy all of the attributes to the second screen using #R$AFC2.
  $B10C,$05 Page in bank 7 using #R$AFF1.
N $B111 Draw the edges of the energy bars. Each bar is #N$08 units long.
  $B111,$0D Draw the top edge of the bar for the player.
  $B11E,$0B Move past "KO", and do the same for the opponent.
  $B129,$0D Draw the next row of pixels, which is the sides of each unit, for
. the player.
  $B136,$0B Do the same for the opponent.
  $B141,$03 Call #R$B32E.
  $B144,$06 Alter #R$AB53 so that #R$AB40 prints on the second screen.
  $B14A,$06 Print #R$B89F using #R$AB40.
  $B150,$08 Write the number of the current player into the second line of
. #R$DCC1@bank7(Messages_GameOver).
N $B158 Show whose turn it is on the first screen, while the music plays.
  $B158,$06 Alter #R$AB53 so that #R$AB40 prints on the first screen.
  $B15E,$06 Print the number of the player, using #R$AB40.
  $B164,$05 Page in bank 1 using #R$AFF1.
  $B169,$03 Call #R$A91C.
N $B16C #HTML(#AUDIO0(start-stage.wav))
  $B16C,$03 Start the music by calling #R$C021@bank1(JumpTable_Music).
  $B16F,$03 Call #R$A913.
N $B172 Wait for the music to finish.
@ $B172 label=PrepareStage_Music
  $B172,$05 Loop back to #R$B172 until #R$C00C@bank1(JumpTable_Music) finds that
. it is over.
  $B177,$0D Write #COLOUR$00 to all of the attributes for the first screen, from
. #N$5800 (attribute buffer).
  $B184,$05 Page in bank 7 using #R$AFF1.
  $B189,$06 Jump to #R$B197 if *#R$BDBC shows that player one is playing.
  $B18F,$06 Flash "2UP" using #R$B2FF.
  $B195,$02 Jump to #R$B19D.
N $B197 Player one is playing.
@ $B197 label=PrepareStage_PlayerOne
  $B197,$06 Flash "1UP" using #R$B2FF.
N $B19D Reveal the stage.
@ $B19D label=PrepareStage_Reveal
  $B19D,$0B Copy all of the pixels from the second screen to the first, which is
. still hidden.
  $B1A8,$0B Copy the lower two thirds of the screen to #R$5B00, for putting back
. behind the fighters.
  $B1B3,$03 Call #R$B307.
N $B1B6 Set up all of the variables for the fight.
@ $B1B6 label=PrepareStage_SetVariables
  $B1B6,$0E Write #N$02 to the height of every fighter, in *#R$BDA9.
  $B1C4,$06 Write #N$02 to *#R$BDDE and *#R$B899.
  $B1CA,$05 Write #N$2C to *#R$BDB2.
  $B1CF,$05 Write #N$04 to *#R$BDDD. This and *#R$BDDE are cleared again below.
  $B1D4,$05 Write #N$30 to *#R$BDA9 for the player.
  $B1D9,$05 Write #N$BE to *#R$BDA9 for the opponent.
  $B1DE,$03 Call #R$F148@bank7(GetOpponentNumber), which also points #REGhl at
. the number of the opponent.
  $B1E1,$05 Put a HALT instruction at #R$B3E2.
  $B1E6,$05 Jump to #R$B213 if this isn't Feedle.
N $B1EB Feedle's attackers come from both sides, so three fighters have to be
. drawn.
  $B1EB,$07 Start the first two at the left edge.
  $B1F2,$09 Make them face right, in *#R$BD8E and *#R$BD86.
  $B1FB,$03 Replace the HALT with a NOP, to make up for the extra drawing.
  $B1FE,$0A Set *#R$B9D2 for all of them, so that they wait to run on.
  $B208,$06 Make the third attacker face left.
  $B20E,$05 Start this one at the right edge.
N $B213 Set up what the opponent throws.
@ $B213 label=PrepareStage_SetProjectile
  $B213,$09 Use frame #N($00), and jump to #R$B21E unless this is Fan.
  $B21C,$02 Use frame #N$02 instead, for the fan.
N $B21E Clear everything else.
@ $B21E label=PrepareStage_ClearVariables
  $B21E,$03 Write this to *#R$F680@bank7(Projectile_Frame).
  $B221,$06 Write #N$3A98 to *#R$A98D, which is five minutes.
  $B227,$04 Clear *#R$B9D8.
  $B22B,$03 Clear *#R$AFC1.
  $B22E,$03 Clear *#R$A98F.
  $B231,$03 Clear *#R$B9D0.
  $B234,$09 Clear *#R$BD8D, *#R$BD8C and *#R$BD8B.
  $B23D,$06 Clear *#R$BD8E for the player and the opponent.
  $B243,$03 Clear *#R$BD85.
  $B246,$03 Clear *#R$BDBF.
  $B249,$03 Clear *#R$EE9E@bank7(Chain_PullingBack).
  $B24C,$03 Clear *#R$B89E.
  $B24F,$0C Clear *#R$BAB7 for every fighter.
  $B25B,$0C Clear *#R$BD98 for every fighter.
  $B267,$09 Clear *#R$BDDA for all #N$03 projectiles.
N $B270 Choose how long the opponents wait before they start.
  $B270,$03 Call #R$B9AB.
  $B273,$02,b$01 Keep only bits 0-3.
  $B275,$02,b$01 Set bit 0, so that this is never zero.
  $B277,$03 Write this to *#R$B9E5 for the opponent.
  $B27A,$06 Write another random number for the second attacker.
  $B280,$06 Write another random number for the third attacker.
N $B286 Start the music for the fight.
  $B286,$05 Page in bank 1 using #R$AFF1.
  $B28B,$03 Call #R$C06D@bank1(StopMusic), which stops the last tune.
  $B28E,$08 Fetch the opponent for the current player, from *#R$BD92.
  $B296,$04 Jump to #R$B29F if this isn't one of the first five opponents.
N $B29A #HTML(#AUDIO0(first-fight.wav))
  $B29A,$03 Start the music for the first five opponents by calling
. #R$C00F@bank1(JumpTable_Music).
  $B29D,$02 Jump to #R$B2A2.
N $B29F This is one of the other opponents.
N $B29F #HTML(#AUDIO0(second-fight.wav))
@ $B29F label=PrepareStage_SecondMusic
  $B29F,$03 Start their music by calling #R$C012@bank1(JumpTable_Music).
N $B2A2 Give each fighter their first frame.
@ $B2A2 label=PrepareStage_SetFrames
  $B2A2,$05 Page in bank 7 using #R$AFF1.
  $B2A7,$06 Write #R$8100 to *#R$BDA1 for the player.
  $B2AD,$03 Call #R$F148@bank7(GetOpponentNumber).
  $B2B0,$07 Start with #R$6C80, and jump to #R$B2BA if this isn't Blues.
  $B2B7,$03 Use #R$8100 for Blues as well.
N $B2BA Both paths meet here.
@ $B2BA label=PrepareStage_SetOpponentFrame
  $B2BA,$03 Write this to *#R$BDA1 for the opponent.
  $B2BD,$09 Write #R$6C80 to *#R$BDA1 for the other attackers.
  $B2C6,$0D Clear #N$38 bytes, from *#R$BDDD to *#R$BE0D(#N$BE14).
  $B2D3,$0F Clear *#R$B9D9 for every fighter.
  $B2E2,$06 Clear *#R$BAB7 for every fighter, for the second time.
  $B2E8,$04 Jump to #R$B2F4 if the opponent isn't Chain.
  $B2EC,$03 Set *#R$BD8D.
  $B2EF,$05 Write #N$04 to *#R$BDDD.
N $B2F4 Both fighters start with all of their energy.
@ $B2F4 label=PrepareStage_SetEnergy
  $B2F4,$08 Write #N$08 to *#R$BDCB and *#R$BDCC.
N $B2FC #HTML(#AUDIO0(swap-attack.wav)(#INCLUDE(SwapAttack)))
  $B2FC,$03 Jump to #R$F1B0@bank7. This swaps to the kick, and draws its icon.

c $B2FF Flash Player Name
@ $B2FF label=FlashPlayerName
D $B2FF Makes the name of the current player flash in the scores at the top of
. the screen.
R $B2FF HL Attribute address of the name
  $B2FF,$02 Set a counter for #N$04 columns.
N $B301 Make the next column flash.
@ $B301 label=FlashPlayerName_Loop
  $B301,$03 Set the FLASH bit of this attribute, and move on to the next one.
  $B304,$02 Decrease the counter and loop back to #R$B301 until all of the
. columns are done.
  $B306,$01 Return.

c $B307 Reveal Stage
@ $B307 label=RevealStage
D $B307 Copies the attributes from the second screen to the first, one column at
. a time from left to right. The pixels are already there, so this makes the
. stage appear.
  $B307,$03 Point #REGhl at the attributes for the second screen.
  $B30A,$03 Point #REGde at #N$5800 (attribute buffer).
  $B30D,$02 Set a counter for #N$20 columns.
N $B30F Reveal the next column.
@ $B30F label=RevealStage_Column
  $B30F,$03 Stash the column counter and both addresses on the stack.
  $B312,$02 Set a counter for #N$18 rows.
  $B314,$01 Wait for the next frame.
N $B315 Copy the attribute for the next row.
@ $B315 label=RevealStage_Row
  $B315,$02 Copy one attribute to the first screen.
  $B317,$05 Move down one row on the second screen, and stash the address on the
. stack.
  $B31C,$06 Take away #N$8000 to find the same place on the first screen.
  $B322,$02 Move this to #REGde, and restore the address from the stack.
  $B324,$02 Decrease the row counter and loop back to #R$B315 until the column
. is done.
  $B326,$02 Restore both addresses from the stack.
  $B328,$02 Move on to the next column of both screens.
  $B32A,$03 Restore the column counter from the stack, and loop back to #R$B30F
. until the whole stage is showing.
  $B32D,$01 Return.

c $B32E Print Fighter Names
@ $B32E label=PrintFighterNames
D $B32E Prints the names of the player and the opponent on the second screen.
E $B32E View the equivalent code in;
. #LIST
. { #YAKF$752F }
. LIST#
N $B32E #UDGTABLE
. { #FIGHT#SCR$02,$00,$02,$20,$04,$C000,$D800(fighter-names)#POPS }
. UDGTABLE#
  $B32E,$06 Alter #R$AB53 so that #R$AB40 prints on the second screen.
  $B334,$06 Print "OOLONG" from #R$B8B8, using #R$AB40.
  $B33A,$03 Call #R$F148@bank7(GetOpponentNumber).
  $B33D,$0C Fetch the address of the name of this opponent from
. #R$DED2@bank7(Table_OpponentNames).
  $B349,$03 Jump to #R$AB40 to print it.

c $B34C Choose Menu Option
@ $B34C label=ChooseMenuOption
D $B34C Resets the scores, energy and lives, then acts on the menu until a game
. starts.
E $B34C View the equivalent code in;
. #LIST
. { #YAKF$B7AA }
. { #YAKF$B816 }
. { #YAKF$B81A }
. { #YAKFTWO$B4C6 }
. { #YAKFTWO$B4E4 }
. LIST#
  $B34C,$0E Write #N$00 to all #N$04 bytes of *#R$BD94.
  $B35A,$08 Write #N$08 to *#R$BDCB and *#R$BDCC.
  $B362,$05 Write #N$05 to *#R$BDCD, for the lives of player one.
  $B367,$04 Write #N$00 to *#R$BDCE, for the lives of player two.
  $B36B,$06 Write #N$00 to *#R$BD92 and *#R$BD93, so that both players start
. with the first opponent.
  $B371,$06 Write #N$00 to *#R$BDBE and *#R$BDBC, to start with a one player
. game.
N $B377 Wait for the player to choose an option.
@ $B377 label=ChooseMenuOption_ReadKey
  $B377,$03 Call #R$AA6C.
  $B37A,$04 Jump to #R$AAAF if "1" was pressed, to start a one player game.
  $B37E,$03 Jump to #R$B3C1 if "2" was pressed, to start a two player game.
  $B381,$03 Jump to #R$B38A if "3" wasn't pressed.
N $B384 Option 3 uses the keyboard.
  $B384,$04 Write #N$00 to *#R$BD84.
  $B388,$02 Jump to #R$B377.
N $B38A Test for option 4.
@ $B38A label=ChooseMenuOption_TestKempston
  $B38A,$03 Jump to #R$B394 if "4" wasn't pressed.
N $B38D Option 4 uses a Kempston joystick.
  $B38D,$05 Write #N$01 to *#R$BD84.
  $B392,$02 Jump to #R$B377.
N $B394 Test for option 5.
@ $B394 label=ChooseMenuOption_TestSinclair
  $B394,$03 Jump to #R$B39E if "5" wasn't pressed.
N $B397 Option 5 uses a Sinclair joystick. This skips entry #N$02 in
. #R$DF7B@bank7(Table_Controls), which is a cursor joystick.
  $B397,$05 Write #N$03 to *#R$BD84.
  $B39C,$02 Jump to #R$B377.
N $B39E Test for option 6.
@ $B39E label=ChooseMenuOption_TestRedefine
  $B39E,$03 Jump to #R$B3AD if "6" wasn't pressed.
N $B3A1 Option 6 redefines the keys, and then uses the keyboard.
  $B3A1,$03 Call #R$F7F8@bank7(RedefineKeys).
  $B3A4,$03 Call #R$AA3D.
  $B3A7,$04 Write #N$00 to *#R$BD84.
  $B3AB,$02 Jump to #R$B377.
N $B3AD Test for option 7.
@ $B3AD label=ChooseMenuOption_TestDefault
  $B3AD,$03 Jump to #R$B377 if "7" wasn't pressed.
N $B3B0 Option 7 puts back the default keys, and then uses the keyboard.
  $B3B0,$0B Copy #N$14 bytes from #R$DFC8@bank7(Controls_DefaultKeys) to
. #R$DF83@bank7(Controls_CurrentKeys).
  $B3BB,$04 Write #N$00 to *#R$BD84.
  $B3BF,$02 Jump to #R$B377.
N $B3C1 Start a two player game.
@ $B3C1 label=ChooseMenuOption_TwoPlayers
  $B3C1,$05 Write #N$01 to *#R$BDBE.
  $B3C6,$05 Write #N$05 to *#R$BDCE, for the lives of player two.
  $B3CB,$03 Jump to #R$AAAF.

c $B3CE Update Fight Screen
@ $B3CE label=UpdateFightScreen
D $B3CE Shows one step of the fight. The game has two screens: everything is
. drawn on the one which isn't showing, and then they are swapped, so that the
. fighters don't flicker.
  $B3CE,$05 Write #N$02 to *#R$B7F2.
N $B3D3 Draw everything on the screen which isn't showing.
  $B3D3,$03 Call #R$B423.
  $B3D6,$03 Call #R$B962.
  $B3D9,$03 Call #R$B7F4.
N $B3DC Wait until it is time to show it. #R$A93F counts this down.
@ $B3DC label=UpdateFightScreen_Wait
  $B3DC,$06 Loop back to #R$B3DC until *#R$B7F2 is zero.
  $B3E2,$01 Wait for the next frame.
N $B3E3 Remove the stars or fans from the screen which is about to be hidden.
  $B3E3,$07 Call #R$F57A@bank7(EraseProjectiles) if *#R$BD8B shows that Star has
. thrown something.
  $B3EA,$07 Call #R$F57A@bank7(EraseProjectiles) if *#R$BD8C shows that Fan has
. thrown something.
N $B3F1 Swap the screens.
  $B3F1,$03 Fetch *#R$BDCF.
  $B3F4,$02,b$01 Flip bit 3, which chooses the screen to show.
  $B3F6,$03 Write this back to *#R$BDCF.
  $B3F9,$05 Send it to the port, which shows the other screen.
N $B3FE The chain, stars and fans are drawn straight on to the screen which is
. showing. The fighters are already on it, so these can be tested against them.
  $B3FE,$04 Write #N$00 to *#R$B9BF.
  $B402,$07 Call #R$EE2A@bank7(ThrowOutChain) if *#R$BD8D shows that the
. opponent is Chain.
  $B409,$07 Call #R$F4B4@bank7(MoveStars) if *#R$BD8B shows that Star has thrown
. something.
  $B410,$07 Call #R$F2FD@bank7(MoveFans) if *#R$BD8C shows that Fan has thrown
. something.
N $B417 Test if any of the attacks have landed.
  $B417,$04 Page in bank 0, using #R$AFF1.
  $B41B,$03 Call #R$C000@bank0(TestHits).
  $B41E,$05 Page bank 7 back in, using #R$AFF1.

c $B423 Draw Fighters
@ $B423 label=DrawFighters
D $B423 Erases the fighters from the screen which isn't showing, then draws them
. there in their new positions.
E $B423 View the equivalent code in;
. #LIST
. { #YAKF$E6CF }
. { #YAKFTWO$CAD9 }
. LIST#
  $B423,$08 Fetch the opponent for the current player, from *#R$BD92.
  $B42B,$07 Jump to #R$B438 with #N$02 fighters if the opponent isn't Feedle.
  $B432,$03 Use #N$04 fighters for Feedle.
  $B435,$03 Write this to *#R$BDBF.
N $B438 Erase each fighter from the place where they were last drawn on this
. screen, which was two steps ago.
@ $B438 label=DrawFighters_EraseLoop
  $B438,$05 Stash the fighter counter on the stack, and write one less than it
. to *#R$BDBA.
  $B43D,$08 Fetch the screen address for this fighter from *#R$BE05.
  $B445,$05 Jump to #R$B49B if this is zero, as they haven't been drawn.
  $B44A,$02 Stash the screen address on the stack, and copy it to #REGhl.
  $B44C,$03 Fetch *#R$BDCF.
  $B44F,$02,b$01 Keep only bit 3.
  $B451,$03 Jump to #R$B45F if the first screen is showing, so this one is the
. second screen.
N $B454 The first screen is #N$1300 bytes before the backdrop at #R$5B00.
  $B454,$07 Write this distance into the instruction at #R$B493.
  $B45B,$01 Point #REGhl at the backdrop.
  $B45C,$03 Jump to #R$B467.
N $B45F The second screen is #N$9300 bytes before it, as addresses wrap around.
@ $B45F label=DrawFighters_EraseSecond
  $B45F,$07 Write this distance into the instruction at #R$B493.
  $B466,$01 Point #REGhl at the backdrop.
N $B467 Find out how much to erase.
@ $B467 label=DrawFighters_EraseSize
  $B467,$01 Stash the address in the backdrop on the stack.
  $B468,$0B Fetch the width and height for this fighter from *#R$BE0D.
  $B473,$01 Add one column, as a frame can be shifted into the next one.
  $B474,$02 Restore both addresses from the stack.
N $B476 Put back one row of the backdrop.
@ $B476 label=DrawFighters_EraseRow
  $B476,$03 Stash the size and both addresses on the stack.
  $B479,$04 Copy the row to the screen.
  $B47D,$02 Restore both addresses from the stack.
  $B47F,$02 Move the screen address down one row of pixels.
  $B481,$02,b$01 Keep only bits 0-2.
  $B483,$03 Jump to #R$B491 if this is still in the same character row.
  $B486,$07 Move on to the next character row, and jump to #R$B491 if this is in
. the next third of the screen.
  $B48D,$04 Move back to the right third.
N $B491 Find this row in the backdrop.
@ $B491 label=DrawFighters_EraseNextRow
  $B491,$02 Stash the screen address on the stack, and copy it to #REGhl.
@ $B493 label=DrawFighters_Distance
  $B493,$04 Point #REGhl at the backdrop. The distance is written here at the
. start of the loop.
  $B497,$02 Restore the screen address and the size from the stack.
  $B499,$02 Decrease the row counter and loop back to #R$B476 until the fighter
. is gone.
N $B49B Move on to the next fighter.
@ $B49B label=DrawFighters_EraseNext
  $B49B,$05 Restore the fighter counter from the stack, and loop back to #R$B438
. until all of the fighters have been erased.
N $B4A0 Keep where everything was drawn in the last step, as that is what has to
. be erased next time.
  $B4A0,$0B Copy #N$1C bytes from #R$BDDD to #R$BDF9.
N $B4AB Now draw all of the fighters. The player is drawn last so that they are
. in front, unless an opponent landed the last hit.
  $B4AB,$07 Point #REGhl at the opponent for the current player, in *#R$BD92.
  $B4B2,$04 Write #N$00 to *#R$BDCA.
  $B4B6,$01 Fetch the opponent.
  $B4B7,$03 Use #N$04 fighters for Feedle.
  $B4BA,$02 Test if the opponent is Feedle.
  $B4BC,$02 Jump to #R$B4C1 if it is.
  $B4BE,$03 Use #N$02 fighters for everybody else.
N $B4C1 Draw the next fighter.
@ $B4C1 label=DrawFighters_DrawLoop
  $B4C1,$06 Stash the fighter counter on the stack, and write one less than it
. to *#R$BDBA.
  $B4C7,$06 Test *#R$BDC6 for this fighter.
  $B4CD,$01 Fetch the number of the fighter.
  $B4CE,$02 Jump to #R$B4D9 if they don't have to be in front.
  $B4D0,$03 Write their number to *#R$BDCA.
  $B4D3,$03 Jump to #R$B4D9 if this is the player, as they are drawn last
. anyway.
  $B4D6,$03 Jump to #R$B50B to leave this fighter until the end.
N $B4D9 Draw this fighter now.
@ $B4D9 label=DrawFighters_DrawNow
  $B4D9,$0B Fetch the frame for this fighter from *#R$BDA1.
  $B4E4,$04 Jump to #R$B50B if they don't have one.
  $B4E8,$04 Write the address of the frame to *#R$B7F0.
  $B4EC,$03 Call #R$B5D8.
  $B4EF,$09 Point #REGhl at the entry for this fighter in *#R$BDE9, keeping the
. offset on the stack.
  $B4F8,$07 Copy the screen address from *#R$BDE5.
  $B4FF,$0C Copy the size from *#R$BDE7 to the entry for this fighter in
. *#R$BDF1.
N $B50B Move on to the next fighter.
@ $B50B label=DrawFighters_DrawNext
  $B50B,$05 Restore the fighter counter from the stack, and loop back to #R$B4C1
. until all of the fighters have been done.
N $B510 Draw the fighter who has to be in front.
  $B510,$06 Jump to #R$B547 if *#R$BDCA is zero, as everybody has been drawn.
  $B516,$03 Write the number of the fighter to *#R$BDBA.
  $B519,$0B Fetch the frame for this fighter from *#R$BDA1.
  $B524,$04 Write the address of the frame to *#R$B7F0.
  $B528,$03 Call #R$B5D8.
  $B52B,$09 Point #REGhl at the entry for this fighter in *#R$BDE9, keeping the
. offset on the stack.
  $B534,$07 Copy the screen address from *#R$BDE5.
  $B53B,$0C Copy the size from *#R$BDE7 to the entry for this fighter in
. *#R$BDF1.
N $B547 The stage for Feedle has a rock at each side, so that attackers can come
. out from behind them.
@ $B547 label=DrawFighters_DrawRocks
  $B547,$05 Return if *#R$BDBF shows that the opponent isn't Feedle.
  $B54C,$03 Fetch *#R$BDCF.
  $B54F,$02,b$01 Keep only bit 3.
  $B551,$03 Point #REGhl at #N$5040 (screen buffer), which is at the left edge.
  $B554,$02 Jump to #R$B55A if the second screen is showing, so this one is the
. first screen.
  $B556,$04 Point to the same place on the second screen instead.
N $B55A Draw the rocks.
@ $B55A label=DrawFighters_DrawLeftRock
  $B55A,$02 Stash the screen address on the stack, and move it to #REGde.
  $B55C,$03 Set the size to #N$28 rows of #N$05 columns.
  $B55F,$01 Stash the size on the stack.
  $B560,$06 Draw #R$A21C using #R$B5B8.
  $B566,$02 Restore the size and the screen address from the stack.
  $B568,$05 Move #N$1B columns to the right.
  $B56D,$06 Draw #R$A30D using #R$B5B8.
N $B573 Draw a solid block under the left rock.
  $B573,$03 Set the size to #N$06 rows of #N$05 columns.
  $B576,$03 Point #REGhl at #N$56C0 (screen buffer).
  $B579,$03 Fetch *#R$BDCF.
  $B57C,$02,b$01 Keep only bit 3.
  $B57E,$02 Set #REGa to #N($FF), for a solid row.
  $B580,$02 Jump to #R$B585 if the second screen is showing.
  $B582,$03 Point to the same place on the second screen instead.
N $B585 Draw the next row.
@ $B585 label=DrawFighters_LeftBase
  $B585,$03 Stash the size and the screen address on the stack, and set a
. counter for the columns.
N $B588 Fill the next column.
@ $B588 label=DrawFighters_LeftBase_Column
  $B588,$04 Fill this column, and loop back to #R$B588 until the row is done.
  $B58C,$04 Restore the screen address from the stack, and move down one row
. using #R$AB9B.
  $B590,$02 Set #REGa to #N$FF again.
  $B592,$03 Restore the size from the stack, and loop back to #R$B585 until the
. block is done.
N $B595 Draw a solid block under the right rock.
  $B595,$03 Set the size to #N$06 rows of #N$05 columns.
  $B598,$03 Point #REGhl at #N$56DB (screen buffer).
  $B59B,$03 Fetch *#R$BDCF.
  $B59E,$02,b$01 Keep only bit 3.
  $B5A0,$02 Set #REGa to #N($FF), for a solid row.
  $B5A2,$02 Jump to #R$B5A7 if the second screen is showing.
  $B5A4,$03 Point to the same place on the second screen instead.
N $B5A7 Draw the next row.
@ $B5A7 label=DrawFighters_RightBase
  $B5A7,$03 Stash the size and the screen address on the stack, and set a
. counter for the columns.
N $B5AA Fill the next column.
@ $B5AA label=DrawFighters_RightBase_Column
  $B5AA,$04 Fill this column, and loop back to #R$B5AA until the row is done.
  $B5AE,$04 Restore the screen address from the stack, and move down one row
. using #R$AB9B.
  $B5B2,$02 Set #REGa to #N$FF again.
  $B5B4,$03 Restore the size from the stack, and loop back to #R$B5A7 until the
. block is done.
  $B5B7,$01 Return.

c $B5B8 Draw Rock
@ $B5B8 label=DrawRock
D $B5B8 Draws one of the rocks for Feedle over the fighters.
R $B5B8 B Height in pixels
R $B5B8 C Width in columns
R $B5B8 DE Screen address
R $B5B8 HL Address of the graphic
  $B5B8,$03 Stash the size and the screen address on the stack, and set a
. counter for the columns.
N $B5BB Draw the next column.
@ $B5BB label=DrawRock_Column
  $B5BB,$03 Merge this byte with the screen.
  $B5BE,$02 Move on to the next column.
  $B5C0,$02 Decrease the column counter and loop back to #R$B5BB until the row
. is done.
  $B5C2,$02 Restore the screen address from the stack, and skip the last byte of
. the row.
  $B5C4,$02 Move the screen address down one row of pixels.
  $B5C6,$02,b$01 Keep only bits 0-2.
  $B5C8,$02 Jump to #R$B5D4 if this is still in the same character row.
  $B5CA,$06 Move on to the next character row, and jump to #R$B5D4 if this is in
. the next third of the screen.
  $B5D0,$04 Move back to the right third.
N $B5D4 Move on to the next row.
@ $B5D4 label=DrawRock_Next
  $B5D4,$03 Restore the size from the stack, and loop back to #R$B5B8 until the
. rock is drawn.
  $B5D7,$01 Return.

c $B5D8 Draw Fighter
@ $B5D8 label=DrawFighter
D $B5D8 Draws the frame at *#R$B7F0 for the current fighter, on the screen which
. isn't showing. Fighters move by multiples of #N$04 pixels, so there are #N$04
. versions of the code: one for each direction, both with and without shifting
. the frame by #N$04 pixels.
E $B5D8 View the equivalent code in;
. #LIST
. { #YAKF$E8CC }
. LIST#
  $B5D8,$0C Jump to #R$B6DD if *#R$BD8E shows that this fighter is facing left.
  $B5E4,$08 Point #REGhl at the position of this fighter, in *#R$BDA9.
  $B5EC,$01 Fetch the horizontal position.
  $B5ED,$02,b$01 Keep only bits 0-2.
  $B5EF,$03 Jump to #R$B64E if the position is part of the way across a column.
N $B5F2 The fighter is facing right and lines up with a column, so draw the
. frame as it is.
  $B5F2,$03 Fetch the horizontal position into #REGb and the height into #REGa.
  $B5F5,$09 Add the height of the frame, to find its top row.
  $B5FE,$08 Look up the address of this row in #R$6B00.
  $B606,$06 Divide the horizontal position by #N$08 to make a column.
  $B60C,$04 Add the column to the address of the row.
  $B610,$03 Fetch *#R$BDCF.
  $B613,$02,b$01 Keep only bit 3.
  $B615,$02 Jump to #R$B61C if the first screen is showing, so this one is the
. second screen.
  $B617,$05 Move the address to the first screen.
N $B61C Store where the frame is drawn.
@ $B61C label=DrawFighter_Right_SetAddress
  $B61C,$03 Write the screen address to *#R$BDE5.
  $B61F,$01 Move the screen address to #REGde.
  $B620,$0A Fetch the width and height of the frame, and write them to *#R$BDE7.
  $B62A,$01 Move on to the first row of the frame.
N $B62B Draw the next row.
@ $B62B label=DrawFighter_Right_Row
  $B62B,$03 Stash the size and the screen address on the stack, and set a
. counter for the columns.
N $B62E Draw the next column. Each one has a mask byte and then a graphic byte.
@ $B62E label=DrawFighter_Right_Column
  $B62E,$05 Cut the shape of the fighter out of the screen using the mask, and
. merge the graphic with it.
  $B633,$02 Move on to the next column.
  $B635,$02 Decrease the column counter and loop back to #R$B62E until the row
. is done.
  $B637,$01 Restore the screen address from the stack.
  $B638,$02 Move the screen address down one row of pixels.
  $B63A,$02,b$01 Keep only bits 0-2.
  $B63C,$03 Jump to #R$B64A if this is still in the same character row.
  $B63F,$07 Move on to the next character row, and jump to #R$B64A if this is in
. the next third of the screen.
  $B646,$04 Move back to the right third.
N $B64A Move on to the next row.
@ $B64A label=DrawFighter_Right_Next
  $B64A,$03 Restore the size from the stack, and loop back to #R$B62B until the
. frame is drawn.
  $B64D,$01 Return.
N $B64E The fighter is facing right, but is #N$04 pixels into a column, so each
. row has to be shifted.
@ $B64E label=DrawFighter_RightShifted
  $B64E,$03 Fetch the horizontal position into #REGb and the height into #REGa.
  $B651,$09 Add the height of the frame, to find its top row.
  $B65A,$08 Look up the address of this row in #R$6B00.
  $B662,$06 Divide the horizontal position by #N$08 to make a column.
  $B668,$04 Add the column to the address of the row.
  $B66C,$03 Fetch *#R$BDCF.
  $B66F,$02,b$01 Keep only bit 3.
  $B671,$02 Jump to #R$B678 if the first screen is showing, so this one is the
. second screen.
  $B673,$05 Move the address to the first screen.
N $B678 Store where the frame is drawn.
@ $B678 label=DrawFighter_RightShifted_SetAddress
  $B678,$03 Write the screen address to *#R$BDE5.
  $B67B,$01 Move the screen address to #REGde.
  $B67C,$0B Fetch the width and height of the frame, and write them to *#R$BDE7.
N $B687 Draw the next row.
@ $B687 label=DrawFighter_RightShifted_Row
  $B687,$0A Start the row with #N$0F in the buffer at *#R$BDC2 for the mask, and
. #N$00 for the graphic, so that the first #N$04 pixels are empty.
  $B691,$03 Stash the size and the screen address on the stack, and set a
. counter for the columns.
N $B694 Draw the next column.
@ $B694 label=DrawFighter_RightShifted_Column
  $B694,$01 Stash the column counter on the stack.
  $B695,$03 Fetch the mask byte and the graphic byte.
  $B698,$01 Stash the address in the frame on the stack.
  $B699,$09 Join the last #N$04 pixels of the mask from the previous column to
. the first #N$04 of this one, and keep the rest in *#R$BDC2.
  $B6A2,$07 Do the same with the graphic.
  $B6A9,$04 Cut the shape of the fighter out of the screen using the mask, and
. merge the graphic with it.
  $B6AD,$02 Restore the address in the frame and the column counter from the
. stack.
  $B6AF,$02 Move on to the next column.
  $B6B1,$02 Decrease the column counter and loop back to #R$B694 until the row
. is done.
N $B6B3 Draw the #N$04 pixels which are left over in one more column.
  $B6B3,$01 Stash the address in the frame on the stack.
  $B6B4,$03 Point #REGhl at *#R$BDC2.
  $B6B7,$04 Move the last #N$04 pixels of the graphic to the left of the byte,
. and clear the others.
  $B6BB,$01 Move back to the mask.
  $B6BC,$04 Do the same with the mask, but set the others.
  $B6C0,$05 Cut the shape of the fighter out of the screen using the mask, and
. merge the graphic with it.
  $B6C5,$01 Restore the address in the frame from the stack.
  $B6C6,$01 Restore the screen address from the stack.
  $B6C7,$02 Move the screen address down one row of pixels.
  $B6C9,$02,b$01 Keep only bits 0-2.
  $B6CB,$03 Jump to #R$B6D9 if this is still in the same character row.
  $B6CE,$07 Move on to the next character row, and jump to #R$B6D9 if this is in
. the next third of the screen.
  $B6D5,$04 Move back to the right third.
N $B6D9 Move on to the next row.
@ $B6D9 label=DrawFighter_RightShifted_Next
  $B6D9,$03 Restore the size from the stack, and loop back to #R$B687 until the
. frame is drawn.
  $B6DC,$01 Return.
N $B6DD The fighter is facing left.
@ $B6DD label=DrawFighter_Left
  $B6DD,$08 Point #REGhl at the position of this fighter, in *#R$BDA9.
  $B6E5,$01 Fetch the horizontal position.
  $B6E6,$02,b$01 Keep only bits 0-2.
  $B6E8,$03 Jump to #R$B754 if the position lines up with a column. A flipped
. frame is drawn #N$04 pixels further to the right, so this is the one which has
. to be shifted.
N $B6EB The fighter is #N$04 pixels into a column, so draw the frame without
. shifting it.
  $B6EB,$03 Fetch the horizontal position into #REGb and the height into #REGa.
  $B6EE,$0B Add the height of the frame, to find its top row. Keep the width in
. #REGc.
  $B6F9,$08 Look up the address of this row in #R$6B00.
  $B701,$06 Divide the horizontal position by #N$08 to make a column.
  $B707,$04 Add the column to the address of the row.
  $B70B,$03 Fetch *#R$BDCF.
  $B70E,$02,b$01 Keep only bit 3.
  $B710,$02 Jump to #R$B717 if the first screen is showing, so this one is the
. second screen.
  $B712,$05 Move the address to the first screen.
N $B717 Store where the frame is drawn.
@ $B717 label=DrawFighter_Left_SetAddress
  $B717,$03 Write the screen address to *#R$BDE5.
  $B71A,$04 Move to the right of the frame, and copy the screen address to
. #REGde.
  $B71E,$0A Fetch the width and height of the frame, and write them to *#R$BDE7.
  $B728,$01 Move on to the first row of the frame.
N $B729 Draw the next row.
@ $B729 label=DrawFighter_Left_Row
  $B729,$03 Stash the size and the screen address on the stack, and set a
. counter for the columns.
N $B72C Draw the next column, flipping each byte with #R$8000.
@ $B72C label=DrawFighter_Left_Column
  $B72C,$01 Fetch the byte on the screen.
  $B72D,$06 Cut the shape of the fighter out of it, using the flipped mask.
  $B733,$07 Merge the flipped graphic with it.
  $B73A,$01 Write the result to the screen.
  $B73B,$02 Move on in the frame, and one column to the left on the screen.
  $B73D,$02 Decrease the column counter and loop back to #R$B72C until the row
. is done.
  $B73F,$01 Restore the screen address from the stack.
  $B740,$02 Move the screen address down one row of pixels.
  $B742,$02,b$01 Keep only bits 0-2.
  $B744,$02 Jump to #R$B750 if this is still in the same character row.
  $B746,$06 Move on to the next character row, and jump to #R$B750 if this is in
. the next third of the screen.
  $B74C,$04 Move back to the right third.
N $B750 Move on to the next row.
@ $B750 label=DrawFighter_Left_Next
  $B750,$03 Restore the size from the stack, and loop back to #R$B729 until the
. frame is drawn.
  $B753,$01 Return.
N $B754 The fighter is facing left and lines up with a column, so each row has
. to be shifted.
@ $B754 label=DrawFighter_LeftShifted
  $B754,$03 Fetch the horizontal position into #REGb and the height into #REGa.
  $B757,$0A Add the height of the frame, to find its top row. Keep the width in
. #REGc.
  $B761,$08 Look up the address of this row in #R$6B00.
  $B769,$06 Divide the horizontal position by #N$08 to make a column.
  $B76F,$04 Add the column to the address of the row.
  $B773,$03 Fetch *#R$BDCF.
  $B776,$02,b$01 Keep only bit 3.
  $B778,$02 Jump to #R$B77F if the first screen is showing, so this one is the
. second screen.
  $B77A,$05 Move the address to the first screen.
N $B77F Store where the frame is drawn.
@ $B77F label=DrawFighter_LeftShifted_SetAddress
  $B77F,$03 Write the screen address to *#R$BDE5.
  $B782,$04 Move to the right of the frame, and copy the screen address to
. #REGde.
  $B786,$0A Fetch the width and height of the frame, and write them to *#R$BDE7.
  $B790,$01 Move on to the first row of the frame.
N $B791 Draw the next row.
@ $B791 label=DrawFighter_LeftShifted_Row
  $B791,$0A Start the row with #N$0F in the buffer at *#R$BDC2 for the mask, and
. #N$00 for the graphic, so that the first #N$04 pixels are empty.
  $B79B,$03 Stash the size and the screen address on the stack, and set a
. counter for the columns.
N $B79E Draw the next column.
@ $B79E label=DrawFighter_LeftShifted_Column
  $B79E,$01 Stash the column counter on the stack.
  $B79F,$03 Fetch the mask byte and the graphic byte.
  $B7A2,$01 Stash the address in the frame on the stack.
  $B7A3,$09 Join the last #N$04 pixels of the mask from the previous column to
. the first #N$04 of this one, and keep the rest in *#R$BDC2.
  $B7AC,$07 Do the same with the graphic.
  $B7B3,$08 Flip both bytes with #R$8000, then cut the shape of the fighter out
. of the screen and merge the graphic with it.
  $B7BB,$02 Restore the address in the frame and the column counter from the
. stack.
  $B7BD,$02 Move on in the frame, and one column to the left on the screen.
  $B7BF,$02 Decrease the column counter and loop back to #R$B79E until the row
. is done.
N $B7C1 Draw the #N$04 pixels which are left over in one more column.
  $B7C1,$02 Stash the address in the frame on the stack.
  $B7C3,$03 Point #REGhl at *#R$BDC2.
  $B7C6,$04 Move the last #N$04 pixels of the mask to the left of the byte, and
. set the others.
  $B7CA,$01 Fetch the mask.
  $B7CB,$05 Do the same with the graphic, but clear the others.
  $B7D0,$08 Flip both bytes with #R$8000, then cut the shape of the fighter out
. of the screen and merge the graphic with it.
  $B7D8,$01 Restore the address in the frame from the stack.
  $B7D9,$01 Restore the screen address from the stack.
  $B7DA,$02 Move the screen address down one row of pixels.
  $B7DC,$02,b$01 Keep only bits 0-2.
  $B7DE,$03 Jump to #R$B7EC if this is still in the same character row.
  $B7E1,$07 Move on to the next character row, and jump to #R$B7EC if this is in
. the next third of the screen.
  $B7E8,$04 Move back to the right third.
N $B7EC Move on to the next row.
@ $B7EC label=DrawFighter_LeftShifted_Next
  $B7EC,$03 Restore the size from the stack, and loop back to #R$B791 until the
. frame is drawn.
  $B7EF,$01 Return.

g $B7F0 Drawing Variables
@ $B7F0 label=Frame_Pointer
D $B7F0 Used while the fighters are being drawn.
W $B7F0,$02 Address of the frame which is being drawn.
@ $B7F2 label=Frame_Delay
B $B7F2,$01 Number of interrupts to wait for, which keeps the game at the same
. speed.
B $B7F3,$01 Unused.

c $B7F4 Draw Energy And Lives
@ $B7F4 label=DrawEnergyAndLives
D $B7F4 The energy bars are drawn on both screens, but the lives are only drawn
. on the one which is showing.
E $B7F4 View the equivalent code in;
. #LIST
. { #YAKF$752F }
. { #YAKFTWO$B188 }
. { #YAKFTWO$CF86 }
. LIST#
  $B7F4,$03 This has no effect, as the next instruction replaces it.
N $B7F7 The bars are always full. Losing a unit changes its colours to match the
. sky behind it.
  $B7F7,$03 Point #REGhl at the first bar, at #N$5886 (attribute buffer).
  $B7FA,$0B Add the number of units which the player has lost, from *#R$BDCB.
  $B805,$05 Call #R$F148@bank7(GetOpponentNumber), keeping the address on the
. stack.
  $B80A,$06 Use #COLOUR($38), and jump to #R$B812 if this is one of the first
. five opponents.
  $B810,$02 Use #COLOUR$28 for the others.
N $B812 Hide this unit.
@ $B812 label=DrawEnergyAndLives_PlayerEnergy
  $B812,$01 Write the colour to the first screen.
  $B813,$05 Write it to the same place on the second screen.
N $B818 Do the same for the opponent, whose bar goes the other way.
  $B818,$0A Point #REGhl after the units which are left, using *#R$BDCC.
  $B822,$05 Call #R$F148@bank7(GetOpponentNumber), keeping the address on the
. stack.
  $B827,$0B Use #COLOUR$28 for the lives and #COLOUR$38 for the bar, and jump to
. #R$B839 if this is one of the first five opponents.
  $B832,$05 Use #COLOUR$32 for the lives with the others.
  $B837,$02 Use #COLOUR$28 for the bar.
N $B839 Hide this unit and the one after it.
@ $B839 label=DrawEnergyAndLives_OpponentEnergy
  $B839,$04 Write the colour to the first screen.
  $B83D,$04 Find the same place on the second screen.
  $B841,$03 Write the colour there as well.
N $B844 Draw the lives for player one. The symbols are already on the screen,
. and this gives a colour to one for each spare life.
  $B844,$03 Point #REGhl at the first symbol, at #N$5841 (attribute buffer).
  $B847,$03 Fetch *#R$BDCF.
  $B84A,$02,b$01 Keep only bit 3.
  $B84C,$02 Jump to #R$B851 if the first screen is showing.
  $B84E,$03 Use the second screen instead.
N $B851 Work out how many to draw.
@ $B851 label=DrawEnergyAndLives_PlayerOneLives
  $B851,$06 Jump to #R$B868 if *#R$BDCD shows that player one has no lives.
  $B857,$03 Don't count the life which is being used, and jump to #R$B868 if
. there are no others.
  $B85A,$06 Start with #N$06 symbols, and jump to #R$B861 if there are at least
. this many lives.
  $B860,$01 Use the number of lives instead.
N $B861 Colour the symbols from left to right.
@ $B861 label=DrawEnergyAndLives_PlayerOneSymbols
  $B861,$03 Fetch *#R$B88B.
N $B864 Colour the next symbol.
@ $B864 label=DrawEnergyAndLives_PlayerOne_Loop
  $B864,$04 Write the colour, move right, and loop back to #R$B864 until all of
. the lives are showing.
N $B868 Do the same for player two, from right to left.
@ $B868 label=DrawEnergyAndLives_PlayerTwoLives
  $B868,$03 Point #REGhl at the last symbol, at #N$585E (attribute buffer).
  $B86B,$03 Fetch *#R$BDCF.
  $B86E,$02,b$01 Keep only bit 3.
  $B870,$02 Jump to #R$B875 if the first screen is showing.
  $B872,$03 Use the second screen instead.
N $B875 Work out how many to draw.
@ $B875 label=DrawEnergyAndLives_PlayerTwoCount
  $B875,$05 Return if *#R$BDCD shows that player two has no lives.
  $B87A,$02 Don't count the life which is being used, and return if there are no
. others.
  $B87C,$06 Start with #N$06 symbols, and jump to #R$B883 if there are at least
. this many lives.
  $B882,$01 Use the number of lives instead.
N $B883 Colour the symbols from right to left.
@ $B883 label=DrawEnergyAndLives_PlayerTwoSymbols
  $B883,$03 Fetch *#R$B88B.
N $B886 Colour the next symbol.
@ $B886 label=DrawEnergyAndLives_PlayerTwo_Loop
  $B886,$04 Write the colour, move left, and loop back to #R$B886 until all of
. the lives are showing.
  $B88A,$01 Return.

g $B88B Lives Colour
@ $B88B label=Lives_Colour
D $B88B Used by #R$B7F4.
B $B88B,$01 The colour of the markers for the lives of both players, which
. depends on the backdrop.

c $B88C Test Overlap
@ $B88C label=TestOverlap
D $B88C Tests if two ranges overlap. #R$C000@bank0(TestHits) uses this to see if
. an attack is level with a fighter.
R $B88C L Start of the first range
R $B88C H Length of the first range
R $B88C E Start of the second range
R $B88C D Length of the second range
R $B88C O:F Carry flag set if they don't overlap
  $B88C,$04 Return with the carry flag set if the first range ends before the
. second one starts.
  $B890,$03 Set the carry flag if the second range ends before the first one
. starts.
  $B893,$01 Return.

u $B894
C $B894,$01

g $B895 Attack Numbers
@ $B895 label=Fighters_AttackNumber
D $B895 The attack which each fighter is making, as an entry in
. #R$C3C6@bank0(Table_HitPoints).
B $B895,$01 Player.
B $B896,$01 Opponent.
B $B897,$02,$01 The other attackers, for Feedle. #R$F2A2@bank7(ThrowProjectile)
. also writes the attack numbers of stars and fans here, but nothing uses those.
@ $B899 label=Chain_DrawnLength
B $B899,$01 Length of the chain which was drawn last, or #N$00 for none.
B $B89A,$04 Unused.
@ $B89E label=Chain_ColumnOffset
B $B89E,$01 Added to the column where the chain starts, for the way it is going.

t $B89F Messages: Status Panel
@ $B89F label=Messages_StatusPanel
D $B89F The symbols for the lives, "KO" and the name of the player.
E $B89F View the equivalent data in;
. #LIST
. { #YAKFTWO$D2E4 }
. LIST#
B $B89F,$02 Row and column.
  $B8A1,$07 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$07)))(lives-1)
B $B8A8,$01 New position.
B $B8A9,$02 Row and column.
  $B8AB,$07 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$07)))(lives-2)
B $B8B2,$01 New position.
B $B8B3,$02 Row and column.
  $B8B5,$02 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$02)))(ko)
B $B8B7,$01 Terminator.
B $B8B8,$02 Row and column.
  $B8BA,$06 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$06)))(player-name)
B $B8C0,$01 Terminator.

u $B8C1
C $B8C1,$01

c $B8C2 Show Hit Mark
@ $B8C2 label=ShowHitMark
D $B8C2 Draws a mark where a hit has landed, on both screens, and stops the game
. for a moment before it is removed.
E $B8C2 View the equivalent code in;
. #LIST
. { #YAKF$EFE1 }
. LIST#
  $B8C2,$05 Page bank 7 back in, using #R$AFF1.
  $B8C7,$0E Look up the height of the mark, from *#R$B9C2, in #R$6B00.
M $B8D5,$04 Move up to the top of the character row, so that the mark lines up
. with one attribute.
  $B8D5,$01 Fetch the high byte of the address.
  $B8D6,$02,b$01 Keep only bits 3-7.
  $B8D8,$01 Put this back.
  $B8D9,$09 Fetch the horizontal position of the mark from *#R$B9C1, and divide
. it by #N$08 to make a column.
  $B8E2,$05 Add the column to the address of the row.
N $B8E7 Draw the mark on both screens.
  $B8E7,$03 Point #REGhl at #R$B921.
  $B8EA,$02 Stash the address of the mark and the screen address on the stack.
  $B8EC,$03 Call #R$B929 for the second screen.
  $B8EF,$01 Restore the screen address from the stack.
  $B8F0,$06 Take away #N$8000 to find the same place on the first screen.
  $B8F6,$03 Write this to *#R$B9CE, so that #R$F490@bank7(EraseHitMark) can
. remove the mark.
  $B8F9,$01 Move the screen address to #REGde.
  $B8FA,$01 Restore the address of the mark from the stack.
  $B8FB,$01 Stash the screen address on the stack.
  $B8FC,$03 Call #R$B929 for the first screen.
  $B8FF,$01 Restore the screen address from the stack.
  $B900,$03 Call #R$B934 for the first screen.
  $B903,$01 Move the attribute address to #REGhl.
  $B904,$04 Add #N$8000 to find the same place on the second screen.
  $B908,$04 Write *#R$B9C8 there as well.
N $B90C Stop everything for a moment, so that the hit can be seen.
  $B90C,$02 Set a counter for #N$0A frames.
N $B90E Wait for the next frame.
@ $B90E label=ShowHitMark_Wait
  $B90E,$03 Decrease the counter and loop back to #R$B90E until the time is up.
N $B911 Remove the mark.
  $B911,$04 Put back the attribute from *#R$B920 on the second screen.
  $B915,$06 Take away #N$8000 to find the same place on the first screen.
  $B91B,$01 Put back the attribute there as well.
  $B91C,$03 Call #R$F490@bank7(EraseHitMark).
  $B91F,$01 Return.

g $B920 Hit Mark Attribute
@ $B920 label=HitMark_Attribute
D $B920 Used by #R$B8C2.
B $B920,$01 The attribute which was behind the hit mark.

b $B921 Graphics: Hit Mark
@ $B921 label=Graphics_HitMark
D $B921 Drawn for a moment where a hit lands.
E $B921 View the equivalent data in;
. #LIST
. { #YAKF$7BE0 }
. LIST#
  $B921,$08 #UDG(#PC)

c $B929 Draw Hit Mark
@ $B929 label=DrawHitMark
D $B929 Copies the hit mark to one of the screens.
R $B929 HL Address of #R$B921
R $B929 DE Screen address
  $B929,$03 Stash the screen address on the stack, and set a counter for #N$08
. rows.
N $B92C Draw the next row.
@ $B92C label=DrawHitMark_Loop
  $B92C,$02 Copy one byte of the mark to the screen.
  $B92E,$02 Move on to the next row of both.
  $B930,$02 Decrease the counter and loop back to #R$B92C until the mark is
. drawn.
  $B932,$01 Restore the screen address from the stack.
  $B933,$01 Return.

c $B934 Colour Hit Mark
@ $B934 label=ColourHitMark
D $B934 Colours the hit mark on the first screen, and keeps the attribute which
. was behind it.
R $B934 DE Screen address
R $B934 O:DE Attribute address
  $B934,$04 Fetch the third of the screen that this address is in.
  $B938,$02,b$01 Keep only bits 0-1.
  $B93A,$02,b$01 Turn it into the high byte of the attribute address.
  $B93C,$01 Move this to #REGde.
  $B93D,$04 Keep the attribute which is already there in *#R$B920.
  $B941,$04 Keep the address in *#R$BE35.
  $B945,$04 Copy *#R$B9C8 to the screen.
  $B949,$01 Return.

c $B94A Get Horizontal Position
@ $B94A label=GetHorizontalPosition
D $B94A Fetches how far across the screen the current fighter is.
R $B94A O:A Horizontal position of the current fighter
  $B94A,$02 Stash #REGhl and #REGde on the stack.
  $B94C,$08 Point #REGhl at the entry for this fighter in *#R$BDA9.
  $B954,$01 Fetch the horizontal position.
  $B955,$02 Restore #REGde and #REGhl from the stack.
  $B957,$01 Return.

c $B958 Get Fighter Direction
@ $B958 label=GetFighterDirection
D $B958 Tests which way the current fighter is facing.
R $B958 O:F Zero flag set if the current fighter is facing right
  $B958,$07 Point #REGhl at the entry for this fighter in *#R$BD8E.
  $B95F,$02 Test the direction without changing it.
  $B961,$01 Return.

c $B962 Print Scores
@ $B962 label=PrintScores
D $B962 Updates the high score, then prints the scores on the screen which isn't
. showing.
E $B962 View the equivalent code in;
. #LIST
. { #YAKF$752F }
. { #YAKFTWO$D0C9 }
. LIST#
N $B962 #UDGTABLE
. { #FIGHT#SIM(start=$ABB2,stop=$AC4D,execint=$01)#SCR$02,$00,$00,$20,$04(scores)#POPS }
. UDGTABLE#
  $B962,$03 Call #R$F8E4@bank7(UpdateHighScore).
  $B965,$03 Fetch *#R$BDCF.
  $B968,$02,b$01 Keep only bit 3.
  $B96A,$02 Jump to #R$B987 if the first screen is showing.
N $B96C Print the scores on the first screen.
@ $B96C label=PrintScores_FirstScreen
  $B96C,$09 Print the score for player one, from #R$BE39, using #R$AB65.
  $B975,$09 Print the score for player two.
  $B97E,$09 Print the label for the high score, and return.

c $B987 Print Scores On Second Screen
@ $B987 label=PrintScoresOnSecondScreen
D $B987 Prints the scores for both players on the second screen. The high
. score goes on the first screen instead.
E $B987 View the equivalent code in;
. #LIST
. { #YAKF$752F }
. { #YAKFTWO$D0C9 }
. LIST#
N $B987 #UDGTABLE
. { #FIGHT#SCR$02,$00,$00,$20,$04,$C000,$D800(scores-second-screen)#POPS }
. UDGTABLE#
  $B987,$09 Print the score for player one, from #R$BE39, using #R$AB65.
  $B990,$09 Print the score for player two.
  $B999,$09 Print the label for the high score.
  $B9A2,$09 Print the high score and return. This goes to #N$402C (screen
. buffer), which is on the first screen, so the second screen never gets one.

c $B9AB Get Random Number
@ $B9AB label=GetRandomNumber
D $B9AB Makes a random number from the next byte of memory and the time left
. in the fight.
R $B9AB O:A Random number
E $B9AB View the equivalent code in;
. #LIST
. { #YAKFTWO$C71E }
. LIST#
  $B9AB,$08 Fetch the byte at *#R$BDD8, and move the pointer on.
  $B9B3,$04 Combine this with the low byte of *#R$A98D.
  $B9B7,$03 Write the result to *#R$B9E2.
  $B9BA,$01 Return.

g $B9BB Hit Variables
@ $B9BB label=Player_HitPosition
D $B9BB Used to work out if an attack has landed, and to mark where it did.
E $B9BB View the equivalent data in;
. #LIST
. { #YAKF$F0CE }
. LIST#
B $B9BB,$01 Horizontal position of the player, moved to line up with a column.
@ $B9BC label=Opponent_HitPosition
B $B9BC,$01 The same for the opponent.
@ $B9BD label=Hit_Pixel
B $B9BD,$01 Pixel to test in a byte of the frame.
@ $B9BE label=Hit_Column
B $B9BE,$01 Column to test in the frame.
@ $B9BF label=Hit_Landed
B $B9BF,$01 Set when a hit has landed, until the mark has been drawn.
@ $B9C0 label=Hit_FrameWidth
B $B9C0,$01 Width of the frame in pixels.
@ $B9C1 label=HitMark_Position
B $B9C1,$01 Horizontal position of the hit mark.
@ $B9C2 label=HitMark_Height
B $B9C2,$01 Height of the hit mark.
N $B9C3 How long each fighter has to wait before they can land another hit.
@ $B9C3 label=Fighters_HitDelay
B $B9C3,$01 Player.
B $B9C4,$01 Opponent.
B $B9C5,$02,$01 The other attackers, for Feedle.
@ $B9C7 label=Buchu_Flying
B $B9C7,$01 Set while Buchu is flying through the air. Being hit, or hitting the
. player, clears it and ends the attack.
@ $B9C8 label=HitMark_Colour
B $B9C8,$01 Attribute for the hit mark.
N $B9C9 Set to #N$FF for a jump to the left or #N$01 for the right, but nothing
. reads these.
@ $B9C9 label=Fighters_JumpDirection
B $B9C9,$01 Player.
B $B9CA,$01 Opponent.
N $B9CB These count down as each player scores, and give an extra life when they
. run out.
@ $B9CB label=Players_ExtraLifeCountdown
B $B9CB,$01 Player one.
B $B9CC,$01 Player two.
@ $B9CD label=Projectile_Number
B $B9CD,$01 Number of the star or fan which is being tested or drawn.
@ $B9CE label=HitMark_ScreenAddress
W $B9CE,$02 Where the hit mark is on the screen.
@ $B9D0 label=Projectile_Count
B $B9D0,$01 Number of stars or fans in the air.

c $B9D1 Do Nothing
@ $B9D1 label=DoNothing
D $B9D1 One of the actions for the opponents in #R$BA11.
  $B9D1,$01 Return.

g $B9D2 Fight Variables
@ $B9D2 label=Fighters_OffScreen
D $B9D2 The chain, and which action each fighter is performing.
E $B9D2 View the equivalent data in;
. #LIST
. { #YAKF$ED66 }
. LIST#
N $B9D2 Set while one of the attackers in the Feedle fight is waiting to run on
. to the screen. The entry for the player is never set.
B $B9D2,$01 Player.
B $B9D3,$03,$01 The attackers.
@ $B9D6 label=Controls_NameEntry
B $B9D6,$01 Set while a name is being entered for the high score table, so that
. the punch and kick key doesn't change the icon.
@ $B9D7 label=Chain_PulledBack
B $B9D7,$01 Set when the whole chain has been pulled back.
@ $B9D8 label=Chain_Thrown
B $B9D8,$01 Not #N$00 while the chain has been thrown.
N $B9D9 Address of the action which each fighter is performing, or
. #N($0000,$04,$04) to stand still.
@ $B9D9 label=Fighters_Action
W $B9D9,$02 Player.
W $B9DB,$02 Opponent.
W $B9DD,$02 Second attacker, for Feedle.
W $B9DF,$02 Third attacker, for Feedle.
B $B9E1,$01 Unused.
@ $B9E2 label=Random_Number
B $B9E2,$01 The last random number from #R$B9AB.
B $B9E3,$02 Unused.
N $B9E5 How long until each fighter can start another action.
@ $B9E5 label=Fighters_ActionDelay
B $B9E5,$01 Player.
B $B9E6,$01 Opponent.
B $B9E7,$01 Second attacker, for Feedle.
B $B9E8,$01 Third attacker, for Feedle.
B $B9E9,$02 Unused.
N $B9EB The actions for the current opponent, copied from #R$BAFC.
@ $B9EB label=Opponent_CloseActions
B $B9EB,$10 For when they are close to the player.
@ $B9FB label=Opponent_FarActions
B $B9FB,$10 For when they are further away.
B $BA0B,$01 Unused.
N $BA0C Set while each fighter is making an attack which could land.
@ $BA0C label=Fighters_AttackFlag
B $BA0C,$01 Player.
B $BA0D,$01 Opponent.
B $BA0E,$01 Second attacker, for Feedle.
B $BA0F,$01 Third attacker, for Feedle.
B $BA10,$01 Unused.

w $BA11 Table: Fighter Routines
@ $BA11 label=Table_FighterRoutines
D $BA11 The address of each routine which controls a fighter. All but one are in
. bank 7. Several of the entries for opponents are the same.
E $BA11 View the equivalent data in;
. #LIST
. { #YAKF$772E }
. { #YAKFTWO$C127 }
. LIST#
N $BA11 The actions for the player, which Blues also uses. These go clockwise
. through the directions, starting from up and left.
  $BA11,$02 #N$00: #R$E1C9@bank7(Jump Left).
  $BA13,$02 #N$01: #R$E41C@bank7(Jump Up).
  $BA15,$02 #N$02: #R$E250@bank7(Jump Right).
  $BA17,$02 #N$03: #R$E48D@bank7(Walk Right).
  $BA19,$02 #N$04: #R$E44F@bank7(Crouch).
  $BA1B,$02 #N$05: #R$E44F@bank7(Crouch).
  $BA1D,$02 #N$06: #R$E44F@bank7(Crouch).
  $BA1F,$02 #N$07: #R$E455@bank7(Walk Left).
N $BA21 The same directions with the fire button, when it is set to punch.
  $BA21,$02 #N$08: #R$E5FA@bank7(Perform Up Left Punch).
  $BA23,$02 #N$09: #R$E4F1@bank7(Perform Up Punch).
  $BA25,$02 #N$0A: #R$E6A2@bank7(Perform Up Right Punch).
  $BA27,$02 #N$0B: #R$E540@bank7(Perform Right Punch).
  $BA29,$02 #N$0C: #R$E747@bank7(Perform Down Right Punch).
  $BA2B,$02 #N$0D: #R$E64C@bank7(Perform Down Punch).
  $BA2D,$02 #N$0E: #R$E677@bank7(Perform Down Left Punch).
  $BA2F,$02 #N$0F: #R$E772@bank7(Perform Left Punch).
N $BA31 The same directions with the fire button, when it is set to kick.
  $BA31,$02 #N$10: #R$E7D5@bank7(Perform Up Left Kick).
  $BA33,$02 #N$11: #R$E4C5@bank7(Perform Up Kick).
  $BA35,$02 #N$12: #R$E879@bank7(Perform Up Right Kick).
  $BA37,$02 #N$13: #R$E524@bank7(Perform Right Kick).
  $BA39,$02 #N$14: #R$E7AA@bank7(Perform Down Right Kick).
  $BA3B,$02 #N$15: #R$E55C@bank7(Perform Down Kick).
  $BA3D,$02 #N$16: #R$E578@bank7(Perform Down Left Kick).
  $BA3F,$02 #N$17: #R$E5C2@bank7(Perform Left Kick).
N $BA41 The actions for the opponents, which the lists at #R$BAFC choose from.
  $BA41,$02 #N$18: #R$F437@bank7(Approach Player).
  $BA43,$02 #N$19: #R$E91C@bank7(Kick With Buchu).
  $BA45,$02 #N$1A: #R$E938@bank7(Do Nothing With Buchu).
  $BA47,$02 #N$1B: #R$E939@bank7(Punch Low With Buchu).
  $BA49,$02 #N$1C: #R$E94B@bank7(Fly High With Buchu).
  $BA4B,$02 #N$1D: #R$E9A7@bank7(Fly Low With Buchu).
  $BA4D,$02 #N$1E: #R$EA03@bank7(Fly Middle With Buchu).
  $BA4F,$02 #N$1F: #R$F437@bank7(Approach Player).
  $BA51,$02 #N$20: #R$EA5F@bank7(Throw High Star).
  $BA53,$02 #N$21: #R$EAAD@bank7(Throw Low Star).
  $BA55,$02 #N$22: #R$EAD0@bank7(Walk Forwards With Star).
  $BA57,$02 #N$23: #R$EAD3@bank7(Kick High With Star).
  $BA59,$02 #N$24: #R$EAE6@bank7(Walk Forwards With Star).
  $BA5B,$02 #N$25: #R$EAE9@bank7(Kick With Star).
  $BA5D,$02 #N$26: #R$B9D1, which does nothing.
  $BA5F,$02 #N$27: #R$F437@bank7(Approach Player).
  $BA61,$02 #N$28: #R$EAFC@bank7(Strike High With Nuncha).
  $BA63,$02 #N$29: #R$EB0F@bank7(Strike With Nuncha).
  $BA65,$02 #N$2A: #R$EB22@bank7(Strike Low With Nuncha).
  $BA67,$02 #N$2B: #R$EB35@bank7(Walk Forwards With Nuncha).
  $BA69,$02 #N$2C: #R$F437@bank7(Approach Player).
  $BA6B,$02 #N$2D: #R$EB38@bank7(Strike High With Pole).
  $BA6D,$02 #N$2E: #R$EB4B@bank7(Strike With Pole).
  $BA6F,$02 #N$2F: #R$EB5E@bank7(Strike Low With Pole).
  $BA71,$02 #N$30: #R$EB71@bank7(Walk Forwards With Pole).
  $BA73,$02 #N$31: #R$F437@bank7(Approach Player).
  $BA75,$02 #N$32: #R$EBE3@bank7(Punch High With Feedle).
  $BA77,$02 #N$33: #R$EC00@bank7(Punch Low With Feedle).
  $BA79,$02 #N$34: #R$EC13@bank7(Punch With Feedle).
  $BA7B,$02 #N$35: #R$EC26@bank7(Knock Back Feedle).
  $BA7D,$02 #N$36: #R$F437@bank7(Approach Player).
  $BA7F,$02 #N$37: #R$E125@bank7(Walk Away).
  $BA81,$02 #N$38: #R$ECE9@bank7(Throw Chain Low).
  $BA83,$02 #N$39: #R$EC48@bank7(Throw Chain High).
  $BA85,$02 #N$3A: #R$ECD3@bank7(Throw Chain Middle).
  $BA87,$02 #N$3B: #R$ECE9@bank7(Throw Chain Low).
  $BA89,$02 #N$3C: #R$F437@bank7(Approach Player).
  $BA8B,$02 #N$3D: #R$ECFF@bank7(Do Nothing With Club).
  $BA8D,$02 #N$3E: #R$ED00@bank7(Strike With Club).
  $BA8F,$02 #N$3F: #R$ED13@bank7(Strike Low With Club).
  $BA91,$02 #N$40: #R$ED26@bank7(Hold Shield).
  $BA93,$02 #N$41: #R$F437@bank7(Approach Player).
  $BA95,$02 #N$42: #R$ED37@bank7(Kick High With Fan).
  $BA97,$02 #N$43: #R$ED4A@bank7(Walk Forwards With Fan).
  $BA99,$02 #N$44: #R$ED4D@bank7(Kick With Fan).
  $BA9B,$02 #N$45: #R$ED60@bank7(Throw Fan).
  $BA9D,$02 #N$46: #R$E125@bank7(Walk Away).
  $BA9F,$02 #N$47: #R$F437@bank7(Approach Player).
  $BAA1,$02 #N$48: #R$EDB8@bank7(Swing High With Sword).
  $BAA3,$02 #N$49: #R$EDCB@bank7(Swing With Sword).
  $BAA5,$02 #N$4A: #R$EDDE@bank7(Swing Low With Sword).
  $BAA7,$02 #N$4B: #R$F437@bank7(Approach Player).
  $BAA9,$02 #N$4C: #R$EDF1@bank7(Kick High With Tonfun).
  $BAAB,$02 #N$4D: #R$EE17@bank7(Strike Low With Tonfun).
  $BAAD,$02 #N$4E: #R$EE04@bank7(Strike With Tonfun).
  $BAAF,$02 #N$4F: #R$E2DE@bank7(Step On The Spot).
  $BAB1,$02 #N$50: #R$E125@bank7(Walk Away).
  $BAB3,$02 #N$51: #R$EB74@bank7(Run With Feedle).
  $BAB5,$02 #N$52: #R$E39E@bank7(Walk Forwards).

g $BAB7 Action Variables
@ $BAB7 label=Fighters_ActionFlag
D $BAB7 How far each fighter has got through the current action.
N $BAB7 Set while each fighter is part of the way through an action.
B $BAB7,$01 Player.
B $BAB8,$01 Opponent.
B $BAB9,$01 Second attacker, for Feedle.
B $BABA,$01 Third attacker, for Feedle.
N $BABB How far each fighter has got through #R$BAE1 or #R$BC62.
@ $BABB label=Fighters_JumpPosition
W $BABB,$02 Player.
W $BABD,$02 Opponent.
W $BABF,$04,$02 The other attackers, for Feedle.
B $BAC3,$01 Unused.
N $BAC4 Which of the two walking frames each fighter uses next.
@ $BAC4 label=Fighters_WalkingFrame
B $BAC4,$01 Player.
B $BAC5,$01 Opponent.
B $BAC6,$02,$01 The other attackers, for Feedle.
B $BAC8,$04 Unused.
N $BACC Number of steps left in this part of the action.
@ $BACC label=Fighters_ActionTimer
B $BACC,$01 Player.
B $BACD,$01 Opponent.
B $BACE,$02,$01 The other attackers, for Feedle.
N $BAD0 Each fighter has four flags, and one is cleared at the end of each stage
. of an action.
@ $BAD0 label=Fighters_StageFlags
B $BAD0,$04 Player.
B $BAD4,$04 Opponent.
B $BAD8,$07,$04 The other attackers, for Feedle.
@ $BADF label=Throw_Flag
B $BADF,$01 Set while Star or Fan is drawing back to throw. The last of the
. stage flags has the same address.
@ $BAE0 label=Edge_Flag
B $BAE0,$01 Set when a fighter reaches the edge of the screen.

b $BAE1 Table: Jump Heights
@ $BAE1 label=Table_JumpHeights
D $BAE1 The height of a fighter at each step of a jump.
E $BAE1 View the equivalent data in;
. #LIST
. { #YAKF$ED66 }
. { #YAKFTWO$D894 }
. LIST#
  $BAE1,$19

g $BAFA Backdrop Row
@ $BAFA label=Backdrop_Row
D $BAFA Used by #R$B025 while it copies a backdrop to the screen.
W $BAFA,$02 Position in the table of screen addresses at #R$6B00.

b $BAFC Table: Opponent Actions
@ $BAFC label=Table_OpponentActions
D $BAFC Lists of entries in #R$BA11, one for each opponent. The list for the
. current opponent is copied to #R$B9EB.
E $BAFC View the equivalent data in;
. #LIST
. { #YAKF$772E }
. { #YAKFTWO$B33A }
. LIST#
  $BAFC,$21,$10
  $BB1D,$20,$10
  $BB3D,$20,$10
  $BB5D,$20,$10
  $BB7D,$20,$10
  $BB9D,$20,$10
  $BBBD,$20,$10
  $BBDD,$20,$10
  $BBFD,$20,$10
  $BC1D,$20,$10
N $BC3D This is the list for the last opponent, Blues.
  $BC3D,$20,$10

g $BC5D Crouch Flags
@ $BC5D label=Fighters_CrouchFlag
D $BC5D Set by an attack which starts from a crouch, so that the fighter goes
. back to a crouch when it ends.
B $BC5D,$01 Player.
B $BC5E,$01 Opponent.
B $BC5F,$02,$01 The other attackers, for Feedle.
B $BC61,$01 Unused.

b $BC62 Table: Attack Heights
@ $BC62 label=Table_AttackHeights
D $BC62 The height of a fighter at each step of the attacks which leave the
. ground.
N $BC62 These are for #R$E879@bank7(Perform Up Right Kick). It takes #N$0E
. steps, so it also uses the first two heights of the next attack.
  $BC62,$0C
N $BC6E These are for #R$E6A2@bank7(Perform Up Right Punch).
  $BC6E,$08
N $BC76 These are for #R$E7D5@bank7(Perform Up Left Kick).
  $BC76,$0C

w $BC82 Table: Current Frames
@ $BC82 label=Table_CurrentFrames
D $BC82 The first points to the list of frames for the player, and the others to
. the list for the opponent.
  $BC82,$08,$02

w $BC8A Table: Frame Lists
@ $BC8A label=Table_FrameLists
D $BC8A The addresses of four frames for the player, then for each opponent (in
. the buffer at #R$6C80).
E $BC8A View the equivalent data in;
. #LIST
. { #YAKF$7898 }
. { #YAKFTWO$BCD9 }
. LIST#
  $BC8A,$08,$02 Oolong.
  $BC92,$08,$02 Buchu.
  $BC9A,$08,$02 Star.
  $BCA2,$08,$02 Nuncha.
  $BCAA,$08,$02 Pole.
  $BCB2,$08,$02 Feedle.
  $BCBA,$08,$02 Chain.
  $BCC2,$08,$02 Club.
  $BCCA,$08,$02 Fan.
  $BCD2,$08,$02 Sword.
  $BCDA,$08,$02 Tonfun.

b $BCE2 Table: Opponents
@ $BCE2 label=Table_Opponents
D $BCE2 Where to find everything for each of the first ten opponents. #R$B025
. handles Blues separately, using the graphics for Oolong.
E $BCE2 View the equivalent data in;
. #LIST
. { #YAKF$B8F6 }
. LIST#
N $BCE2 Each entry also has a second set of graphics, which is copied into the
. buffer after the first. Nothing uses these: every frame is in the first set,
. and the stars and fans are drawn from #R$DF4B@bank7(Graphics_Projectiles).
N $BCE2 Buchu.
W $BCE2,$02 Graphics, at #R$C000@bank3(#N$C000) in bank #N$03.
W $BCE4,$02 Length.
  $BCE6,$02,$01 Bank, and an unused byte.
W $BCE8,$02 List of actions.
W $BCEA,$02 Second graphics, at #R$C000@bank4(#N$C000) in bank #N$04.
W $BCEC,$02 Length.
  $BCEE,$02,$01 Bank, and an unused byte.
W $BCF0,$02 List of frames.
N $BCF2 Star.
W $BCF2,$02 Graphics, at #R$C8AA@bank3(#N$C8AA) in bank #N$03.
W $BCF4,$02 Length.
  $BCF6,$02,$01 Bank, and an unused byte.
W $BCF8,$02 List of actions.
W $BCFA,$02 Second graphics, at #R$C000@bank4(#N$C000) in bank #N$04.
W $BCFC,$02 Length.
  $BCFE,$02,$01 Bank, and an unused byte.
W $BD00,$02 List of frames.
N $BD02 Nuncha.
W $BD02,$02 Graphics, at #R$D2FE@bank3(#N$D2FE) in bank #N$03.
W $BD04,$02 Length.
  $BD06,$02,$01 Bank, and an unused byte.
W $BD08,$02 List of actions.
W $BD0A,$02 Second graphics, at #R$C000@bank4(#N$C000) in bank #N$04.
W $BD0C,$02 Length.
  $BD0E,$02,$01 Bank, and an unused byte.
W $BD10,$02 List of frames.
N $BD12 Pole.
W $BD12,$02 Graphics, at #R$DDCA@bank3(#N$DDCA) in bank #N$03.
W $BD14,$02 Length.
  $BD16,$02,$01 Bank, and an unused byte.
W $BD18,$02 List of actions.
W $BD1A,$02 Second graphics, at #R$C000@bank4(#N$C000) in bank #N$04.
W $BD1C,$02 Length.
  $BD1E,$02,$01 Bank, and an unused byte.
W $BD20,$02 List of frames.
N $BD22 Feedle.
W $BD22,$02 Graphics, at #R$C000@bank4(#N$C000) in bank #N$04.
W $BD24,$02 Length.
  $BD26,$02,$01 Bank, and an unused byte.
W $BD28,$02 List of actions.
W $BD2A,$02 Second graphics, at #R$C000@bank4(#N$C000) in bank #N$04.
W $BD2C,$02 Length, which is only one byte.
  $BD2E,$02,$01 Bank, and an unused byte.
W $BD30,$02 List of frames.
N $BD32 Chain.
W $BD32,$02 Graphics, at #R$C78D@bank4(#N$C78D) in bank #N$04.
W $BD34,$02 Length.
  $BD36,$02,$01 Bank, and an unused byte.
W $BD38,$02 List of actions.
W $BD3A,$02 Second graphics, at #R$C000@bank4(#N$C000) in bank #N$04.
W $BD3C,$02 Length, which is only one byte.
  $BD3E,$02,$01 Bank, and an unused byte.
W $BD40,$02 List of frames.
N $BD42 Club.
W $BD42,$02 Graphics, at #R$E634@bank3(#N$E634) in bank #N$03.
W $BD44,$02 Length.
  $BD46,$02,$01 Bank, and an unused byte.
W $BD48,$02 List of actions.
W $BD4A,$02 Second graphics, at #R$C000@bank4(#N$C000) in bank #N$04.
W $BD4C,$02 Length, which is only one byte.
  $BD4E,$02,$01 Bank, and an unused byte.
W $BD50,$02 List of frames.
N $BD52 Fan.
W $BD52,$02 Graphics, at #R$EDE8@bank3(#N$EDE8) in bank #N$03.
W $BD54,$02 Length.
  $BD56,$02,$01 Bank, and an unused byte.
W $BD58,$02 List of actions.
W $BD5A,$02 Second graphics, at #R$C000@bank4(#N$C000) in bank #N$04.
W $BD5C,$02 Length.
  $BD5E,$02,$01 Bank, and an unused byte.
W $BD60,$02 List of frames.
N $BD62 Sword.
W $BD62,$02 Graphics, at #R$F5D4@bank3(#N$F5D4) in bank #N$03.
W $BD64,$02 Length.
  $BD66,$02,$01 Bank, and an unused byte.
W $BD68,$02 List of actions.
W $BD6A,$02 Second graphics, at #R$C000@bank4(#N$C000) in bank #N$04.
W $BD6C,$02 Length.
  $BD6E,$02,$01 Bank, and an unused byte.
W $BD70,$02 List of frames.
N $BD72 Tonfun.
W $BD72,$02 Graphics, at #R$D2D9@bank4(#N$D2D9) in bank #N$04.
W $BD74,$02 Length.
  $BD76,$02,$01 Bank, and an unused byte.
W $BD78,$02 List of actions.
W $BD7A,$02 Second graphics.
W $BD7C,$02 Length, which is only one byte.
  $BD7E,$02,$01 Bank, and an unused byte.
W $BD80,$02 List of frames.

g $BD82 Game Variables
@ $BD82 label=Controls_Direction
D $BD82 This includes the controls, the position and frame of each fighter, and
. the energy and lives.
E $BD82 View the equivalent data in;
. #LIST
. { #YAKF$792C }
. { #YAKF$7936 }
. { #YAKF$F2FD }
. LIST#
B $BD82,$01 Direction which is pressed: #N($01) for up and left, then clockwise
. to #N$08 for left. This is #N$00 for none.
@ $BD83 label=Controls_Fire
B $BD83,$01 Set if fire is pressed.
@ $BD84 label=Controls_Selected
B $BD84,$01 The controls chosen from the menu, as an entry in
. #R$DF7B@bank7(Table_Controls).
@ $BD85 label=Attack_Type
B $BD85,$01 What the fire button does: #N$00 to punch, or #N$01 to kick.
N $BD86 The way each fighter is moving: #N$00 for right, or #N$01 for left.
@ $BD86 label=Fighters_Direction
B $BD86,$01 Player.
B $BD87,$01 Opponent.
B $BD88,$01 Second attacker, for Feedle.
B $BD89,$01 Third attacker, for Feedle.
B $BD8A,$01 Unused.
@ $BD8B label=Stars_Flag
B $BD8B,$01 Set once Star has thrown something.
@ $BD8C label=Fans_Flag
B $BD8C,$01 Set once Fan has thrown something.
@ $BD8D label=Chain_FightFlag
B $BD8D,$01 Set if the opponent is Chain.
N $BD8E The way each fighter is drawn: #N$00 for facing right, or #N$01 for
. left.
@ $BD8E label=Fighters_FrameDirection
B $BD8E,$01 Player.
B $BD8F,$01 Opponent.
B $BD90,$01 Second attacker, for Feedle.
B $BD91,$01 Third attacker, for Feedle.
N $BD92 Number of the opponent which each player has reached.
@ $BD92 label=Players_Opponent
B $BD92,$01 Player one.
B $BD93,$01 Player two.
N $BD94 Set when a fighter has been hit, until their energy has been taken.
@ $BD94 label=Fighters_Hit
B $BD94,$01 Player.
B $BD95,$01 Opponent.
B $BD96,$01 Second attacker, for Feedle.
B $BD97,$01 Third attacker, for Feedle.
N $BD98 Number of steps left for a fighter to shake after a hit.
@ $BD98 label=Fighters_ShakeTimer
B $BD98,$01 Player.
B $BD99,$01 Opponent.
B $BD9A,$01 Second attacker, for Feedle.
B $BD9B,$01 Third attacker, for Feedle.
@ $BD9C label=Chain_Pattern
B $BD9C,$05,b$01 Each row of pixels in the chain.
N $BDA1 Address of the frame which each fighter is drawn with.
@ $BDA1 label=Fighters_Frame
W $BDA1,$02 Player.
W $BDA3,$02 Opponent.
W $BDA5,$02 Second attacker, for Feedle.
W $BDA7,$02 Third attacker, for Feedle.
N $BDA9 Horizontal position and height of each fighter.
@ $BDA9 label=Fighters_Position
B $BDA9,$01 Position of the player.
B $BDAA,$01 Height of the player.
B $BDAB,$01 Position of the opponent.
B $BDAC,$01 Height of the opponent.
B $BDAD,$01 Position of the second attacker, for Feedle.
B $BDAE,$01 Height of the second attacker.
B $BDAF,$01 Position of the third attacker, for Feedle.
B $BDB0,$01 Height of the third attacker.
@ $BDB1 label=Chain_EndPosition
B $BDB1,$01 Horizontal position of the end of the chain.
@ $BDB2 label=Chain_Height
B $BDB2,$01 Height of the chain.
@ $BDB3 label=Opponent_Side
B $BDB3,$01 #N$01 if the opponent is to the right of the player, or #N$00 if
. not.
N $BDB4 Horizontal position and height of each star or fan.
@ $BDB4 label=Projectiles_Position
B $BDB4,$01 Position of the first.
B $BDB5,$01 Height of the first.
B $BDB6,$02,$01 The second.
B $BDB8,$02,$01 The third.
@ $BDBA label=Current_Fighter
W $BDBA,$02 Number of the fighter which is being updated: #N($0000,$04,$04) for
. the player, and higher for the opponents.
@ $BDBC label=Current_Player
W $BDBC,$02 #N($0000,$04,$04) for player one, or #N($0001,$04,$04) for player
. two.
@ $BDBE label=TwoPlayer_Flag
B $BDBE,$01 Set in a two player game.
@ $BDBF label=Feedle_DrawRocks
B $BDBF,$01 Not #N$00 if the opponent is Feedle, as the rocks at the sides have
. to be drawn over the fighters.
@ $BDC0 label=Copy_ToBank
B $BDC0,$01 Port value for the bank which #R$AFC2 copies to.
@ $BDC1 label=Copy_FromBank
B $BDC1,$01 Port value for the bank which it copies from.
@ $BDC2 label=Shift_Buffer
B $BDC2,$02 Holds bits of the frame and its mask, while each row is shifted by
. #N$04 pixels.
B $BDC4,$02 Unused.
N $BDC6 Set for the fighter who landed the last hit, so that they are drawn in
. front.
@ $BDC6 label=Fighters_OnTop
B $BDC6,$01 Player.
B $BDC7,$01 Opponent.
B $BDC8,$02,$01 The other attackers, for Feedle.
@ $BDCA label=Fighter_DrawLast
B $BDCA,$01 Number of the fighter to draw last, or #N$00 for none.
@ $BDCB label=Player_Energy
B $BDCB,$01 Energy of the player.
@ $BDCC label=Opponent_Energy
B $BDCC,$01 Energy of the opponent.
N $BDCD Lives of each player.
@ $BDCD label=Players_Lives
B $BDCD,$01 Player one.
B $BDCE,$01 Player two.
@ $BDCF label=Current_Bank
B $BDCF,$01 The last value sent to port #N$7FFD. Bit 3 is set if the second
. screen is showing.

w $BDD0 Table: Backdrops
@ $BDD0 label=Table_Backdrops
D $BDD0 The pixels and then the attributes for both backdrops, which are in bank
. 6.
E $BDD0 View the equivalent data in;
. #LIST
. { #YAKFTWO$B026 }
. { #YAKFTWO$B036 }
. LIST#
  $BDD0,$02 #R$C000@bank6(Waterfall).
  $BDD2,$02 #R$D300@bank6(Temple).
  $BDD4,$02 #R$E600@bank6(Waterfall attributes).
  $BDD6,$02 #R$E900@bank6(Temple attributes).

g $BDD8 Drawing Variables
@ $BDD8 label=Random_Pointer
D $BDD8 Where everything has been drawn, so that it can be erased. Most of this
. is cleared at the start of each fight.
W $BDD8,$02 Address which #R$B9AB fetches the next number from.
N $BDDA Set for each star or fan which is in the air.
@ $BDDA label=Projectiles_Flag
B $BDDA,$01 First.
B $BDDB,$01 Second.
B $BDDC,$01 Third.
@ $BDDD label=Chain_FullLength
B $BDDD,$01 How long the chain will get before it is pulled back.
@ $BDDE label=Chain_Length
B $BDDE,$01 How long the chain is now.
@ $BDDF label=Chain_Direction
B $BDDF,$01 #N$00 if the chain is going to the right, or #N$01 for the left.
B $BDE0,$01 Unused.
@ $BDE1 label=Chain_StartAddress
W $BDE1,$02 Screen address where the chain starts.
@ $BDE3 label=Chain_DrawnAddress
W $BDE3,$02 Screen address where the chain was drawn last.
@ $BDE5 label=Frame_ScreenAddress
W $BDE5,$02 Screen address of the frame which is being drawn.
@ $BDE7 label=Frame_Size
W $BDE7,$02 Width in bytes, then height, of the frame which is being drawn.
@ $BDE9 label=Fighters_ScreenAddress
W $BDE9,$08,$02 Screen address of each fighter.
@ $BDF1 label=Fighters_FrameSize
W $BDF1,$08,$02 Width and height of the frame for each fighter.
N $BDF9 #R$B423 copies everything from #R$BDDD to here after each step. The
. screens are used in turn, so this is what has to be erased from the screen
. which is drawn next.
@ $BDF9 label=Drawing_Copy
B $BDF9,$0C Copy of #R$BDDD.
@ $BE05 label=Fighters_ScreenAddress_Copy
W $BE05,$08,$02 Copy of #R$BDE9.
@ $BE0D label=Fighters_FrameSize_Copy
W $BE0D,$08,$02 Copy of #R$BDF1.
B $BE15,$20 Unused.
N $BE35 Used by several routines to hold a value for a moment.
@ $BE35 label=Temporary_Value
B $BE35,$01 Low byte.
B $BE36,$01 High byte.
@ $BE37 label=Projectile_HitFlag
B $BE37,$01 Set if a star or a fan has just hit the player.
. #R$F7F8@bank7(RedefineKeys) also keeps the number of the control here.
B $BE38,$01 Unused.

t $BE39 Messages: Scores
@ $BE39 label=Messages_Scores
D $BE39 The scores for both players and the high score.
E $BE39 View the equivalent data in;
. #LIST
. { #YAKF$765D }
. { #YAKFTWO$D146 }
. { #YAKFTWO$D148 }
. LIST#
  $BE39,$0D #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0D)))(scores-1)
B $BE46,$01 Terminator.
  $BE47,$0D #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0D)))(scores-2)
B $BE54,$01 Terminator.
  $BE55,$04 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$04)))(high)
B $BE59,$01 Terminator.
  $BE5A,$08 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$08)))(high-score)
B $BE62,$01 Terminator.

s $BE63 Stack
@ $BE63 label=Stack
D $BE63 The stack starts at #R$BE63(#N$BFFE) and works downwards.
E $BE63 View the equivalent data in;
. #LIST
. { #YAKF$6AC1 }
. LIST#
N $BE63 See
. #POKE(fix_crash_between_levels_128k_on_+3,Fix Crash Between Levels
. (128K on +3)).
  $BE63,$019D

i $C000 Paged Memory
