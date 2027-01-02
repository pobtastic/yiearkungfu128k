; Copyright Imagine Software 1986, Konami, 2027 ArcadeGeek LTD.
; This is RAM bank 7, which is paged in at $C000.

> $C000 @org=$C000
> $C000 @writer=:linking.YieArKungFuAsmWriter
> $C000 @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK:#MAP({ink})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER:#MAP({paper})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $C000 @expand=#DEF(#INK(id)#LET(bright=$id&$40)#LET(flash=$id&$80)#LET(ink=$id&$07)#IF({ink}>=$00)(#MAP({ink})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE))#IF({bright}>$00)( (BRIGHT))#IF({flash}>$00)( (FLASH: ON)))
> $C000 @expand=#DEF(#BOOT #PUSHS #SIM(start=$A8E8,stop=$A910)#SIM(start=$A913,stop=$A91B)#SIM(start=$AACE,stop=$AAE8))
> $C000 @remote=bank3:$C000,$C1D9,$C49B,$C674,$C7B7
> $C000 @remote=bank3:$C8AA,$CA1F,$CC41,$CDB6,$CF17
> $C000 @remote=bank3:$D2FE,$D6DB,$D882,$D99D
> $C000 @remote=bank3:$DDCA,$E189,$E2FE,$E475
> $C000 @remote=bank3:$E634,$E9FD,$EB80,$ECC3
> $C000 @remote=bank3:$EDE8,$EF5D,$F175,$F2EA,$F45F
> $C000 @remote=bank3:$F5D4,$F9A7,$FB4E,$FCD1
> $C000 @remote=bank4:$C000,$C284,$C3C6,$C508,$C64A
> $C000 @remote=bank4:$C78D,$CB51,$CD33,$CF15
> $C000 @remote=bank4:$D2D9,$D6C0,$D849,$D9E4
> $C000 @remote=main:$8100,$859E,$86A5,$87AC,$88E5,$8A78,$8BBB,$8D30,$8E69,$8FC0,$90E5,$9264,$939D,$94FE,$967D,$9810,$9985,$8275,$9AC8,$9C87
> $C000 @remote=main:$A98D,$A98E
> $C000 @remote=main:$AA54
> $C000 @remote=main:$AAAF
> $C000 @remote=main:$AACE
> $C000 @remote=main:$AAE9
> $C000 @remote=main:$AB40,$AB53
> $C000 @remote=main:$AB9B
> $C000 @remote=main:$B009
> $C000 @remote=main:$B895,$B89E,$B897,$B899
> $C000 @remote=main:$B94A
> $C000 @remote=main:$B958
> $C000 @remote=main:$B9AB
> $C000 @remote=main:$B9BB,$B9C3,$B9C9,$B9C7,$B9D0,$B9BF,$B9C1,$B9C2,$B9C8,$B9CD,$B9CE
> $C000 @remote=main:$B9D2,$B9E2,$BA0C,$B9D7,$B9D8,$B9E5,$B9D6,$B9D9,$B9EB,$B9FB
> $C000 @remote=main:$BAB7,$BAE0,$BABB,$BAC4,$BACC,$BAD0,$BADF
> $C000 @remote=main:$BC62,$BC6E,$BC76
> $C000 @remote=main:$BD82,$BD86,$BDA1,$BDA9,$BDAA,$BD8D,$BD98,$BD8B,$BD8C,$BD8E,$BD8F,$BDB2,$BDCB,$BD83,$BD84,$BD85,$BD87,$BD92,$BD94,$BD95,$BD9C,$BDA3,$BDB1,$BDB3,$BDB4,$BDB5,$BDBA,$BDCC,$BDCF,$BDBC
> $C000 @remote=main:$BDD8,$BDDD,$BDDE,$BDDF,$BDDA,$BDE1,$BDE3,$BE35,$BE37

b $C000 Second Screen
@ $C000 label=SecondScreen
D $C000 A fight is drawn on this screen and the main one in turn, so that the
. one being changed is never seen.
  $C000,$1800,$20 Pixels.
  $D800,$0300,$20 Attributes.
  $DB00,$01B4,$10

t $DCB4 Message: Time Out
@ $DCB4 label=Message_TimeOut
D $DCB4 Printed when the time for a fight runs out.
B $DCB4,$02 Row and column.
  $DCB6,$0A #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0A)))(time-out-1)
B $DCC0,$01 Terminator.

t $DCC1 Messages: Game Over
@ $DCC1 label=Messages_GameOver
D $DCC1 The number of the player is changed by #R$B025@main(PrepareStage).
E $DCC1 View the equivalent data in;
. #LIST
. { #YAKF$AD42 }
. { #YAKFTWO$B29D }
. LIST#
B $DCC1,$02 Row and column.
  $DCC3,$0A #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0A)))(game-over-1)
B $DCCD,$01 New position.
B $DCCE,$02 Row and column.
  $DCD0,$08 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$08)))(game-over-2)
B $DCD8,$01 Terminator.

t $DCD9 Messages: High Score Table
@ $DCD9 label=Messages_HighScoreTable
D $DCD9 The table of high scores, which #R$F940 adds new names and scores to.
B $DCD9,$02 Row and column.
  $DCDB,$13 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$13)))(high-scores-1)
B $DCEE,$01 New position.
B $DCEF,$02 Row and column.
  $DCF1,$0D #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0D)))(high-scores-2)
B $DCFE,$01 New position.
B $DCFF,$02 Row and column.
  $DD01,$08 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$08)))(high-scores-3)
B $DD09,$01 New position.
B $DD0A,$02 Row and column.
  $DD0C,$0D #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0D)))(high-scores-4)
B $DD19,$01 New position.
B $DD1A,$02 Row and column.
  $DD1C,$08 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$08)))(high-scores-5)
B $DD24,$01 New position.
B $DD25,$02 Row and column.
  $DD27,$0D #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0D)))(high-scores-6)
B $DD34,$01 New position.
B $DD35,$02 Row and column.
  $DD37,$08 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$08)))(high-scores-7)
B $DD3F,$01 New position.
B $DD40,$02 Row and column.
  $DD42,$0D #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0D)))(high-scores-8)
B $DD4F,$01 New position.
B $DD50,$02 Row and column.
  $DD52,$08 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$08)))(high-scores-9)
B $DD5A,$01 New position.
B $DD5B,$02 Row and column.
  $DD5D,$0D #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0D)))(high-scores-10)
B $DD6A,$01 New position.
B $DD6B,$02 Row and column.
  $DD6D,$08 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$08)))(high-scores-11)
B $DD75,$01 New position.
B $DD76,$02 Row and column.
  $DD78,$0D #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0D)))(high-scores-12)
B $DD85,$01 New position.
B $DD86,$02 Row and column.
  $DD88,$08 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$08)))(high-scores-13)
B $DD90,$01 New position.
B $DD91,$02 Row and column.
  $DD93,$0D #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0D)))(high-scores-14)
B $DDA0,$01 New position.
B $DDA1,$02 Row and column.
  $DDA3,$08 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$08)))(high-scores-15)
B $DDAB,$01 New position.
B $DDAC,$02 Row and column.
  $DDAE,$0D #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0D)))(high-scores-16)
B $DDBB,$01 New position.
B $DDBC,$02 Row and column.
  $DDBE,$08 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$08)))(high-scores-17)
B $DDC6,$01 New position.
B $DDC7,$02 Row and column.
  $DDC9,$16 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$16)))(high-scores-18)
B $DDDF,$01 New position.
B $DDE0,$02 Row and column.
  $DDE2,$1C #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$1C)))(high-scores-19)
B $DDFE,$01 Terminator.

t $DDFF Dropped High Score
@ $DDFF label=DroppedHighScore
D $DDFF Entries which are pushed off the bottom of #R$DCD9 are copied here by
. #R$F940, but they are never printed.
  $DDFF,$0D Name.
B $DE0C,$01 New position.
B $DE0D,$02 Row and column.
  $DE0F,$08 Score.
B $DE17,$01 New position.
B $DE18,$03 #R$F940 reads the first two of these as an empty address, which
. shows that there is nothing below the bottom entry.

u $DE1B
B $DE1B,$01

w $DE1C Table: High Score Entries
@ $DE1C label=Table_HighScoreEntries
D $DE1C The address of each name in #R$DCD9 and of the name below it, starting
. at the bottom of the table.
  $DE1C,$20,$04

t $DE3C Messages: Menu
@ $DE3C label=Messages_Menu
D $DE3C The options which are printed by #R$AA3D@main(PrintMenu).
E $DE3C View the equivalent data in;
. #LIST
. { #YAKF$AD42 }
. { #YAKFTWO$B3B3 }
. LIST#
B $DE3C,$02 Row and column.
  $DE3E,$12 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$12)))(menu-1)
B $DE50,$01 New position.
B $DE51,$02 Row and column.
  $DE53,$12 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$12)))(menu-2)
B $DE65,$01 New position.
B $DE66,$02 Row and column.
  $DE68,$0A #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0A)))(menu-3)
B $DE72,$01 New position.
B $DE73,$02 Row and column.
  $DE75,$13 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$13)))(menu-4)
B $DE88,$01 New position.
B $DE89,$02 Row and column.
  $DE8B,$13 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$13)))(menu-5)
B $DE9E,$01 New position.
B $DE9F,$02 Row and column.
  $DEA1,$0F #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0F)))(menu-6)
B $DEB0,$01 New position.
B $DEB1,$02 Row and column.
  $DEB3,$0E #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0E)))(menu-7)
B $DEC1,$01 New position.
B $DEC2,$02 Row and column.
  $DEC4,$0D #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0D)))(menu-8)
B $DED1,$01 Terminator.

w $DED2 Table: Opponent Names
@ $DED2 label=Table_OpponentNames
D $DED2 The address of each name in #R$DEE8, in the order that the
. opponents are fought.
  $DED2,$16,$02

t $DEE8 Messages: Opponent Names
@ $DEE8 label=Messages_OpponentNames
D $DEE8 The names which are printed above the energy bar of each opponent.
E $DEE8 View the equivalent data in;
. #LIST
. { #YAKF$6A40 }
. { #YAKFTWO$ACF0 }
. LIST#
B $DEE8,$02 Row and column.
  $DEEA,$06 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$06)))(opponent-1)
B $DEF0,$01 Terminator.
B $DEF1,$02 Row and column.
  $DEF3,$06 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$06)))(opponent-2)
B $DEF9,$01 Terminator.
B $DEFA,$02 Row and column.
  $DEFC,$06 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$06)))(opponent-3)
B $DF02,$01 Terminator.
B $DF03,$02 Row and column.
  $DF05,$06 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$06)))(opponent-4)
B $DF0B,$01 Terminator.
B $DF0C,$02 Row and column.
  $DF0E,$06 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$06)))(opponent-5)
B $DF14,$01 Terminator.
B $DF15,$02 Row and column.
  $DF17,$06 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$06)))(opponent-6)
B $DF1D,$01 Terminator.
B $DF1E,$02 Row and column.
  $DF20,$06 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$06)))(opponent-7)
B $DF26,$01 Terminator.
B $DF27,$02 Row and column.
  $DF29,$06 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$06)))(opponent-8)
B $DF2F,$01 Terminator.
B $DF30,$02 Row and column.
  $DF32,$06 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$06)))(opponent-9)
B $DF38,$01 Terminator.
B $DF39,$02 Row and column.
  $DF3B,$06 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$06)))(opponent-10)
B $DF41,$01 Terminator.
B $DF42,$02 Row and column.
  $DF44,$06 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$06)))(opponent-11)
B $DF4A,$01 Terminator.

b $DF4B Graphics: Projectiles
@ $DF4B label=Graphics_Projectiles
D $DF4B The first two frames are the star and the others are the fan. #R$F2FD
. also uses the start of #R$DF7B as a frame of the fan, by mistake.
E $DF4B View the equivalent data in;
. #LIST
. { #YAKF$7BE0 }
. { #YAKFTWO$8961 }
. LIST#
  $DF4B,$08 #UDG(#PC)
  $DF53,$08 #UDG(#PC)
  $DF5B,$08 #UDG(#PC)
  $DF63,$08 #UDG(#PC)
  $DF6B,$08 #UDG(#PC)
  $DF73,$08 #UDG(#PC)

w $DF7B Table: Controls
@ $DF7B label=Table_Controls
D $DF7B The address of the list for each control method: the keyboard, a
. Kempston joystick, a cursor joystick and a Sinclair joystick.
  $DF7B,$08,$02

b $DF83 Controls: Current Keys
@ $DF83 label=Controls_CurrentKeys
D $DF83 The keys which are in use. Redefining the keys changes these, and the
. menu option for the default keys copies them from #R$DFC8.
E $DF83 View the equivalent data in;
. #LIST
. { #YAKF$786C }
. LIST#
  $DF83,$14,$02

b $DF97 Controls: Joysticks
@ $DF97 label=Controls_Joysticks
D $DF97 The ports and bits which #R$F195 uses to read each type of joystick.
E $DF97 View the equivalent data in;
. #LIST
. { #YAKF$7814 }
. { #YAKF$7840 }
. LIST#
N $DF97 Each list has a port and the type of jump which tests it, then a bit for
. each control and the high byte of the port for the next one. The order is
. fire, left, right, up and down.
  $DF97,$0C Kempston joystick.
N $DFA3 This one can't be chosen from the menu. The high byte for left is
. #N($F8), but the "5" key needs #N($F7), so left wouldn't work.
  $DFA3,$0C Cursor joystick.
  $DFAF,$0C Sinclair joystick.
N $DFBB Turns the up, down, left and right controls into a direction.
@ $DFBB label=Controls_JoystickDirections
  $DFBB,$0D

b $DFC8 Controls: Default Keys
@ $DFC8 label=Controls_DefaultKeys
D $DFC8 The keys which the game starts with, in the same format as #R$DF83.
  $DFC8,$14,$02

u $DFDC
S $DFDC,$5C

c $E038 Step Fighter
@ $E038 label=StepFighter
D $E038 Moves a fighter to a new position at ground level, and switches between
. their two walking frames.
R $E038 B Horizontal position
  $E038,$05 Set the position of the fighter, at a height of #N$02.
  $E03D,$08 Point #REGhl at the flag for this fighter, starting from
. *#R$BAC4@main(Fighters_WalkingFrame), which says which of the two frames comes
. next.
  $E045,$01 Fetch the flag.
  $E046,$02,b$01 Flip bit 0.
  $E048,$01 Write it back, so that the other frame is used next time.
  $E049,$02,b$01 Flip bit 0 back again, to use the frame from before the change.
N $E04B Find the list of frames for this fighter.
  $E04B,$08 Point #REGhl at the entry for this fighter in
. #R$BC82@main(Table_CurrentFrames).
  $E053,$03 Fetch the address of the list.
N $E056 The first two entries in the list are the walking frames.
  $E056,$05 Point #REGhl at the entry for the chosen frame.
  $E05B,$04 Fetch the address of the frame.
  $E05F,$03 Jump to #R$E0A6.

c $E062 Animate Defeated Fighter
@ $E062 label=AnimateDefeatedFighter
D $E062 The same as #R$E038, but switches between the third and fourth frames in
. the list, which show the fighter on their back.
R $E062 B Horizontal position
E $E062 View the equivalent code in;
. #LIST
. { #YAKFTWO$D949 }
. LIST#
  $E062,$05 Set the position of the fighter, at a height of #N$02.
  $E067,$08 Point #REGhl at the flag for this fighter, starting from
. *#R$BAC4@main(Fighters_WalkingFrame), which says which of the two frames comes
. next.
  $E06F,$01 Fetch the flag.
  $E070,$02,b$01 Flip bit 0.
  $E072,$01 Write it back, so that the other frame is used next time.
  $E073,$02,b$01 Flip bit 0 back again, to use the frame from before the change.
N $E075 Find the list of frames for this fighter.
  $E075,$06 Point #REGhl at the entry for this fighter in
. #R$BC82@main(Table_CurrentFrames).
  $E07B,$03 Fetch the address of the list.
  $E07E,$06 Skip the two walking frames.
  $E084,$05 Point #REGhl at the entry for the chosen frame.
  $E089,$04 Fetch the address of the frame.
  $E08D,$03 Jump to #R$E0A6.

c $E090 Set Fighter Position
@ $E090 label=SetFighterPosition
D $E090 Stores where a fighter is.
R $E090 B Horizontal position
R $E090 C Height
  $E090,$08 Point #REGhl at the position of this fighter, starting from
. *#R$BDA9@main(Fighters_Position).
  $E098,$01 Store the horizontal position.
  $E099,$02 Store the height.
  $E09B,$01 Return.

c $E09C Set Fighter Height
@ $E09C label=SetFighterHeight
D $E09C Stores how high a fighter is, without moving them left or right.
R $E09C A Height
  $E09C,$08 Point #REGhl at the height of this fighter, starting from
. *#R$BDAA@main.
  $E0A4,$01 Store the new height.
  $E0A5,$01 Return.

c $E0A6 Set Fighter Frame
@ $E0A6 label=SetFighterFrame
D $E0A6 Stores the frame which a fighter is drawn with.
R $E0A6 HL Address of the frame
  $E0A6,$01 Stash the frame address on the stack.
  $E0A7,$08 Point #REGhl at the current frame of this fighter, starting from
. *#R$BDA1@main(Fighters_Frame).
  $E0AF,$01 Restore the frame address from the stack, into #REGde.
  $E0B0,$03 Store the frame address.
  $E0B3,$01 Return.

c $E0B4 Start Action
@ $E0B4 label=StartAction
D $E0B4 Tests if a fighter is already part of the way through an action, and
. marks the action as started if not. Each action calls this first, so that it
. can set itself up only once.
R $E0B4 O:F Zero flag set if the action has only just started
  $E0B4,$07 Point #REGhl at the action flag for this fighter, starting from
. *#R$BAB7@main(Fighters_ActionFlag).
  $E0BB,$03 Return if the flag is set, as the action has already started.
N $E0BE The action is only just starting. #REGa is #N$00 here.
  $E0BE,$03 Clear *#R$BAE0@main(Edge_Flag), as the fighter isn't known to be at
. the edge of the screen yet.
  $E0C1,$01 Stash the zero flag on the stack.
  $E0C2,$02 Set the action flag to #N$FF.
  $E0C4,$01 Restore the zero flag from the stack, to tell the action to set
. itself up.
  $E0C5,$01 Return.

c $E0C6 Set Stage Flag
@ $E0C6 label=SetStageFlag
D $E0C6 Actions with more than one stage have four flags each. They all start
. set, and each one is cleared when that stage is over.
R $E0C6 A Stage
R $E0C6 C New value
  $E0C6,$09 Point #REGhl at the four flags for this fighter, starting from
. *#R$BAD0@main(Fighters_StageFlags).
  $E0CF,$04 Move on to the flag for this stage.
  $E0D3,$01 Store the new value.
  $E0D4,$01 Return.

c $E0D5 Test Stage Flag
@ $E0D5 label=TestStageFlag
D $E0D5 Tests one of the flags from #R$E0C6.
R $E0D5 A Stage
R $E0D5 O:F Zero flag set if the stage is over
  $E0D5,$09 Point #REGhl at the four flags for this fighter, starting from
. *#R$BAD0@main(Fighters_StageFlags).
  $E0DE,$04 Move on to the flag for this stage.
  $E0E2,$02 Test the flag, without changing it or #REGa.
  $E0E4,$01 Return.

u $E0E5
C $E0E5,$0D

c $E0F2 Set Action Timer
@ $E0F2 label=SetActionTimer
D $E0F2 Sets how long a fighter stays in this part of an action.
R $E0F2 A Number of steps
E $E0F2 View the equivalent code in;
. #LIST
. { #YAKF$E5F7 }
. LIST#
  $E0F2,$07 Point #REGhl at the timer for this fighter, starting from
. *#R$BACC@main(Fighters_ActionTimer).
  $E0F9,$01 Store the number of steps.
  $E0FA,$01 Return.

c $E0FB Count Down Action Timer
@ $E0FB label=CountDownActionTimer
D $E0FB Takes one step off the time set by #R$E0F2.
R $E0FB O:F Zero flag set when the time is up
E $E0FB View the equivalent code in;
. #LIST
. { #YAKF$E5F7 }
. LIST#
  $E0FB,$07 Point #REGhl at the timer for this fighter, starting from
. *#R$BACC@main(Fighters_ActionTimer).
  $E102,$01 Take one step off the timer, which sets the zero flag when it runs
. out.
  $E103,$01 Fetch the time which is left.
  $E104,$01 Return.

c $E105 Get Action Timer
@ $E105 label=GetActionTimer
D $E105 Fetches the time which is left.
R $E105 O:A Number of steps left
  $E105,$07 Point #REGhl at the timer for this fighter, starting from
. *#R$BACC@main(Fighters_ActionTimer).
  $E10C,$01 Fetch the time which is left.
  $E10D,$01 Return.

c $E10E Set Action Flag
@ $E10E label=SetActionFlag
D $E10E Sets the flag which #R$E0B4 tests. Every use of this clears it, to let
. the fighter start a new action.
R $E10E A New value
  $E10E,$07 Point #REGhl at the action flag for this fighter, starting from
. *#R$BAB7@main(Fighters_ActionFlag).
  $E115,$01 Store the new value.
  $E116,$01 Return.

c $E117 Set Jump Position
@ $E117 label=SetJumpPosition
D $E117 Stores how far a fighter has got through a table of heights.
R $E117 HL Position in the table
  $E117,$01 Stash the position on the stack.
  $E118,$08 Point #REGhl at the jump position for this fighter, starting from
. *#R$BABB@main(Fighters_JumpPosition).
  $E120,$01 Restore the position from the stack, into #REGde.
  $E121,$03 Store the position.
  $E124,$01 Return.

c $E125 Walk Away
@ $E125 label=WalkAway
D $E125 Turns an opponent around, then walks them away from the player for a
. random time. They turn back early if they reach the edge of the screen.
R $E125 B Horizontal position
  $E125,$05 Jump to #R$E141 if the opponent is already walking.
N $E12A Turn the opponent around.
  $E12A,$03 Call #R$E19A.
  $E12D,$02,b$01 Flip bit 0, to face the other way.
  $E12F,$08 Store the new direction, starting from
. *#R$BD86@main(Fighters_Direction).
N $E137 Choose how long to walk for.
  $E137,$03 Fetch the random number from *#R$B9E2@main(Random_Number).
  $E13A,$02,b$01 Keep only bits 0-3.
  $E13C,$02,b$01 Set bit 0, so that the time is never zero.
  $E13E,$03 Jump to #R$E0F2.
N $E141 The opponent is already walking, so take another step.
@ $E141 label=WalkAway_Step
  $E141,$03 Call #R$E19A.
  $E144,$03 Jump to #R$E14C if the opponent is facing right.
  $E147,$03 Call #R$E455.
  $E14A,$02 Jump to #R$E14F.
N $E14C The opponent is facing right.
@ $E14C label=WalkAway_Right
  $E14C,$03 Call #R$E48D.
N $E14F Both directions carry on from here.
@ $E14F label=WalkAway_TestEdge
  $E14F,$06 Jump to #R$E158 if *#R$BAE0@main(Edge_Flag) shows that the opponent
. isn't at the edge of the screen.
  $E155,$03 Jump to #R$F475, to turn back towards the player.
N $E158 There is still room to walk, so test if the time is up.
@ $E158 label=WalkAway_CountDown
  $E158,$03 Call #R$E0FB.
  $E15B,$01 Return if there is time left.
  $E15C,$03 Jump to #R$E309.

c $E15F Get Jump Position
@ $E15F label=GetJumpPosition
D $E15F Fetches the position stored by #R$E117.
R $E15F O:DE Position in the table
  $E15F,$08 Point #REGhl at the jump position for this fighter, starting from
. *#R$BABB@main(Fighters_JumpPosition).
  $E167,$03 Fetch the position.
  $E16A,$01 Return.

u $E16B
C $E16B,$09

c $E174 Test Fighter Direction
@ $E174 label=TestFighterDirection
D $E174 Tests which way a fighter is facing.
R $E174 O:F Zero flag set if the fighter is facing right
  $E174,$07 Point #REGhl at the direction of this fighter, starting from
. *#R$BD86@main(Fighters_Direction).
  $E17B,$02 Test the direction, without changing it or #REGa.
  $E17D,$01 Return.

c $E17E Strike
@ $E17E label=Strike
D $E17E Stores the number of the attack, and sets the flag which says that it
. can land. This does nothing if *#R$B9C3@main(Fighters_HitDelay) shows that the
. fighter has to wait before landing another hit.
R $E17E A Attack number, which is an entry in #R$C3C6@bank0(Table_HitPoints)
  $E17E,$07 Point #REGhl at the delay for this fighter, starting from
. *#R$B9C3@main(Fighters_HitDelay).
  $E185,$01 Keep the attack number in #REGaf'.
  $E186,$03 Return if the fighter still has to wait.
N $E189 The attack can go ahead.
  $E189,$0A Set the flag for this fighter, starting from
. *#R$BA0C@main(Fighters_AttackFlag), which says that they are attacking.
  $E193,$01 Fetch the attack number back from #REGaf'.
  $E194,$05 Store the attack number for this fighter, starting from
. *#R$B895@main(Fighters_AttackNumber).
  $E199,$01 Return.

c $E19A Get Fighter Direction
@ $E19A label=GetFighterDirection
D $E19A The same as #R$E174, but keeps the other registers.
R $E19A O:A #N$00 if the fighter is facing right, or #N$01 for left
  $E19A,$02 Stash #REGhl and #REGde on the stack.
  $E19C,$07 Point #REGhl at the direction of this fighter, starting from
. *#R$BD86@main(Fighters_Direction).
  $E1A3,$01 Fetch the direction.
  $E1A4,$02 Restore #REGde and #REGhl from the stack.
  $E1A6,$01 Return.

c $E1A7 Move Fighter Forwards
@ $E1A7 label=MoveFighterForwards
D $E1A7 Works out the next position in the direction the fighter is facing.
. *#R$BAE0@main(Edge_Flag) is set if they have reached the edge.
R $E1A7 B Horizontal position
R $E1A7 C Distance to move
R $E1A7 O:A New horizontal position
  $E1A7,$04 Write #N$00 to *#R$BAE0@main(Edge_Flag), as the fighter isn't known
. to be at the edge yet.
  $E1AB,$03 Call #R$E174.
  $E1AE,$01 Fetch the current position.
  $E1AF,$02 Jump to #R$E1BD if the fighter is facing right.
N $E1B1 The fighter is facing left.
  $E1B1,$01 Move to the left.
  $E1B2,$02 Jump to #R$E1B7 if this went past zero.
  $E1B4,$03 Return if the new position is #N$11 or more.
N $E1B7 Stop the fighter at the left edge.
@ $E1B7 label=MoveFighterForwards_LeftEdge
  $E1B7,$02 Set the new position to #N$10.
  $E1B9,$03 Write this to *#R$BAE0@main(Edge_Flag) as well, to show that the
. fighter is at the edge.
  $E1BC,$01 Return.
N $E1BD The fighter is facing right.
@ $E1BD label=MoveFighterForwards_Right
  $E1BD,$01 Move to the right.
  $E1BE,$02 Jump to #R$E1C3 if this went past #N$FF.
  $E1C0,$03 Return if the new position is lower than #N$C7.
N $E1C3 Stop the fighter at the right edge.
@ $E1C3 label=MoveFighterForwards_RightEdge
  $E1C3,$02 Set the new position to #N$C8.
  $E1C5,$03 Write this to *#R$BAE0@main(Edge_Flag) as well, to show that the
. fighter is at the edge.
  $E1C8,$01 Return.

c $E1C9 Jump Left
@ $E1C9 label=JumpLeft
D $E1C9 The action for pressing up and left. A fighter can only jump towards the
. other one. With Feedle, who comes from both sides, it depends on the way the
. player is facing.
R $E1C9 B Horizontal position
E $E1C9 View the equivalent code in;
. #LIST
. { #YAKF$EB6F }
. { #YAKFTWO$D8E7 }
. LIST#
  $E1C9,$05 Jump to #R$E20B if the fighter is already in the air.
N $E1CE Get ready to jump.
  $E1CE,$06 Set the frame to #R$8275@main(standing).
  $E1D4,$06 Start from the beginning of #R$BAE1@main(Table_JumpHeights).
  $E1DA,$05 Set the timer to #N$12 steps.
N $E1DF Now test if the fighter is allowed to jump this way.
  $E1DF,$07 Jump to #R$E1ED if the opponent isn't Feedle.
  $E1E6,$06 Jump to #R$E1FC if the fighter is facing right.
  $E1EC,$01 Return.
N $E1ED Any other opponent is on one side of the player, so compare their
. positions.
@ $E1ED label=JumpLeft_TestSide
  $E1ED,$06 Jump to #R$E200 if this is the player.
  $E1F3,$09 Return if the opponent is to the right of the player, or level with
. them, as they are jumping towards the player.
N $E1FC The fighter would be jumping away, so call off the jump.
@ $E1FC label=JumpLeft_Cancel
  $E1FC,$01 Set #REGa to #N$00.
  $E1FD,$03 Jump to #R$E10E, so that the action hasn't started after all.
N $E200 This is the player.
@ $E200 label=JumpLeft_Player
  $E200,$09 Return if the player is to the right of the opponent, or level with
. them.
  $E209,$02 Jump to #R$E1FC.
N $E20B The fighter is in the air, so move them along.
@ $E20B label=JumpLeft_Move
  $E20B,$09 Set *#R$B9C9@main(Fighters_JumpDirection) for this fighter to
. #N($FF), for a jump to the left.
  $E214,$06 Set the frame to #R$9AC8@main(jumping).
  $E21A,$03 Fetch the horizontal position of the fighter.
  $E21D,$02 Move #N$08 pixels to the left.
  $E21F,$04 Jump to #R$E225 if the new position is #N$11 or more.
  $E223,$02 Stop at the left edge, which is #N$10.
@ $E225 label=JumpLeft_SetPosition
  $E225,$02,b$01 Line the fighter up with a column.
  $E227,$01 Store the new position in #REGb.
N $E228 Fetch the height for this step of the jump.
  $E228,$03 Call #R$E15F.
  $E22B,$05 Fetch the height from #R$BAE1@main(Table_JumpHeights), and store it
. in #REGc.
  $E230,$05 Move on to the next height for the next step, using #R$E117.
  $E235,$03 Call #R$E090.
N $E238 Play the sound for a jump.
N $E238 #HTML(#AUDIO0(jump.wav)(#INCLUDE(Jump)))
  $E238,$01 Copy the height into #REGb, to set the length of the sound.
  $E239,$04 Fetch the time which is left. #R$E2D1 doesn't use this.
  $E23D,$03 Call #R$E2D1.
  $E240,$03 Call #R$E0FB.
  $E243,$01 Return if the jump isn't over yet.
N $E244 The fighter has landed.
  $E244,$09 Set *#R$B9C9@main(Fighters_JumpDirection) for this fighter to #N$00.
  $E24D,$03 Jump to #R$E309.

c $E250 Jump Right
@ $E250 label=JumpRight
D $E250 The action for pressing up and right. This has the same limits as
. #R$E1C9.
R $E250 B Horizontal position
E $E250 View the equivalent code in;
. #LIST
. { #YAKF$EB8F }
. { #YAKFTWO$D8E7 }
. LIST#
  $E250,$05 Jump to #R$E291 if the fighter is already in the air.
N $E255 Get ready to jump.
  $E255,$06 Set the frame to #R$8275@main(standing).
  $E25B,$06 Start from the beginning of #R$BAE1@main(Table_JumpHeights).
  $E261,$05 Set the timer to #N$10 steps. This is two less than a jump to the
. left.
N $E266 Now test if the fighter is allowed to jump this way.
  $E266,$07 Jump to #R$E273 if the opponent isn't Feedle.
  $E26D,$05 Jump to #R$E282 if the fighter is facing left.
  $E272,$01 Return.
N $E273 Any other opponent is on one side of the player, so compare their
. positions.
@ $E273 label=JumpRight_TestSide
  $E273,$06 Jump to #R$E286 if this is the player.
  $E279,$09 Return if the opponent is to the left of the player, as they are
. jumping towards the player.
N $E282 The fighter would be jumping away, so call off the jump.
@ $E282 label=JumpRight_Cancel
  $E282,$01 Set #REGa to #N$00.
  $E283,$03 Jump to #R$E10E, so that the action hasn't started after all.
N $E286 This is the player.
@ $E286 label=JumpRight_Player
  $E286,$09 Return if the player is to the left of the opponent.
  $E28F,$02 Jump to #R$E282.
N $E291 The fighter is in the air, so move them along.
@ $E291 label=JumpRight_Move
  $E291,$09 Set *#R$B9C9@main(Fighters_JumpDirection) for this fighter to
. #N($01), for a jump to the right.
  $E29A,$06 Set the frame to #R$9AC8@main(jumping).
  $E2A0,$03 Fetch the horizontal position of the fighter.
  $E2A3,$02 Move #N$08 pixels to the right.
  $E2A5,$04 Jump to #R$E2AB if the new position is lower than #N$C7.
  $E2A9,$02 Stop at the right edge, which is #N$C8.
@ $E2AB label=JumpRight_SetPosition
  $E2AB,$02,b$01 Line the fighter up with a column.
  $E2AD,$01 Store the new position in #REGb.
N $E2AE Fetch the height for this step of the jump.
  $E2AE,$03 Call #R$E15F.
  $E2B1,$05 Fetch the height from #R$BAE1@main(Table_JumpHeights), and store it
. in #REGc.
  $E2B6,$05 Move on to the next height for the next step, using #R$E117.
  $E2BB,$03 Call #R$E090.
N $E2BE #HTML(#AUDIO0(jump.wav)(#INCLUDE(Jump)))
  $E2BE,$04 Call #R$E2D1 with the height, to play the sound for a jump.
  $E2C2,$03 Call #R$E0FB.
  $E2C5,$01 Return if the jump isn't over yet.
N $E2C6 The fighter has landed.
  $E2C6,$09 Set *#R$B9C9@main(Fighters_JumpDirection) for this fighter to #N$00.
  $E2CF,$02 Jump to #R$E309.

c $E2D1 Make Jump Sound
@ $E2D1 label=MakeJumpSound
D $E2D1 Makes one click for each step of a jump. The speaker moves too fast for
. the pitch to be heard, but the height sets the length of the click, so they
. get longer as the fighter rises and shorter as they fall.
R $E2D1 B Height
N $E2D1 #HTML(#AUDIO0(jump.wav)(#INCLUDE(Jump)))
  $E2D1,$01 Fetch the height.
  $E2D2,$02,b$01 Set bit 0, so that the counter is never zero.
  $E2D4,$01 Use this to count how many times the speaker moves.
  $E2D5,$01 Start with the speaker off, and a border of #INK$00.
@ $E2D6 label=MakeJumpSound_Loop
  $E2D6,$02,b$01 Flip the speaker bit.
  $E2D8,$02 Send it to the speaker.
  $E2DA,$01 Wait for a moment.
  $E2DB,$02 Decrease the counter, and jump to #R$E2D6 until it is zero.
  $E2DD,$01 Return.

c $E2DE Step On The Spot
@ $E2DE label=StepOnTheSpot
D $E2DE Switches between the two walking frames for up to #N$03 steps, without
. moving.
R $E2DE B Horizontal position
  $E2DE,$05 Jump to #R$E2ED if the fighter is already stepping.
N $E2E3 Choose how many steps to take.
  $E2E3,$03 Fetch *#R$B9E2@main(Random_Number).
  $E2E6,$02,b$01 Keep only bits 0-1.
  $E2E8,$02,b$01 Set bit 0, which leaves either #N$01 or #N$03.
  $E2EA,$03 Call #R$E0F2.
N $E2ED Take a step.
@ $E2ED label=StepOnTheSpot_Step
  $E2ED,$03 Call #R$E038, with the position the fighter is already at.
  $E2F0,$03 Call #R$E0FB.
  $E2F3,$01 Return if there are steps left.
  $E2F4,$02 Jump to #R$E309.

c $E2F6 Lie Defeated
@ $E2F6 label=LieDefeated
D $E2F6 The action for a fighter who has lost.
R $E2F6 B Horizontal position
E $E2F6 View the equivalent code in;
. #LIST
. { #YAKFTWO$D95F }
. LIST#
  $E2F6,$05 Jump to #R$E300 if the fighter is already down.
  $E2FB,$05 Set the timer to #N$C8 steps.
N $E300 Switch to the other frame, which kicks the legs of any fighter who has
. two frames for this.
@ $E300 label=LieDefeated_Step
  $E300,$03 Call #R$E062.
  $E303,$03 Call #R$E0FB.
  $E306,$01 Return if there is time left.
  $E307,$02 Jump to #R$E30C.

c $E309 Finish Action
@ $E309 label=FinishAction
D $E309 Stands the fighter up, then clears everything to do with the action so
. that a new one can start.
E $E309 View the equivalent code in;
. #LIST
. { #YAKF$E64C }
. { #YAKF$E664 }
. LIST#
  $E309,$03 Call #R$E342.
N $E30C #R$E2F6 joins in here, so that the fighter isn't stood up.
@ $E30C label=FinishAction_Reset
  $E30C,$04 Call #R$E10E to clear the action flag.
  $E310,$09 Clear *#R$BA0C@main(Fighters_AttackFlag) for this fighter, as they
. aren't attacking any more.
  $E319,$06 Set *#R$B9C3@main(Fighters_HitDelay) for this fighter to #N($01),
. although this is cleared again below.
N $E31F Set all four stage flags, ready for the next action.
  $E31F,$06 Point #REGhl at the flags for this fighter, starting from
. *#R$BAD0@main(Fighters_StageFlags).
  $E325,$02 Set #REGa to #N$FF.
  $E327,$08 Write this to all four flags.
  $E32F,$01 This does nothing, as the flags are changed by the next few
. instructions.
  $E330,$0A Clear *#R$B9C3@main(Fighters_HitDelay) for this fighter, so that
. they can hit straight away.
  $E33A,$03 Return if this isn't the player.
N $E33D The player can use the punch and kick key again.
  $E33D,$04 Write #N$00 to *#R$F6A0.
  $E341,$01 Return.

c $E342 Stand Fighter
@ $E342 label=StandFighter
D $E342 Puts a fighter back on the ground in their current walking frame. After
. a low attack they are left crouching instead, for one more step.
E $E342 View the equivalent code in;
. #LIST
. { #YAKF$E5AA }
. LIST#
  $E342,$07 Point #REGhl at the crouch flag for this fighter, starting from
. *#R$BC5D@main(Fighters_CrouchFlag).
  $E349,$04 Jump to #R$E355 if the flag isn't set.
N $E34D The fighter has just made a low attack, so go back to a crouch.
  $E34D,$02 Clear the flag, so that they stand up next time.
  $E34F,$03 Point #REGhl at #R$9C87@main(the crouching frame).
  $E352,$03 Jump to #R$E0A6.
N $E355 Put the fighter back on the ground.
@ $E355 label=StandFighter_Ground
  $E355,$02 Set the height to #N$02.
  $E357,$0A Write this to the height of this fighter, starting from
. *#R$BDAA@main.
  $E361,$03 Jump to #R$E37E if this isn't the player.
N $E364 Find the walking frame for the player.
  $E364,$0B Fetch the address of the list of frames from
. #R$BC82@main(Table_CurrentFrames).
  $E36F,$08 Point #REGhl at one of the first two entries in the list, using
. *#R$BAC4@main(Fighters_WalkingFrame).
  $E377,$04 Fetch the address of the frame.
  $E37B,$03 Jump to #R$E0A6.
N $E37E Do the same for an opponent, using their own entries.
@ $E37E label=StandFighter_Opponent
  $E37E,$0B Fetch the address of the list of frames from
. #R$BC82@main(Table_CurrentFrames).
  $E389,$01 Stash this on the stack.
  $E38A,$0A Fetch the entry for this opponent, starting from
. *#R$BAC4@main(Fighters_WalkingFrame).
  $E394,$01 Restore the address of the list from the stack.
  $E395,$02 Point #REGhl at one of the first two entries in the list.
  $E397,$04 Fetch the address of the frame.
  $E39B,$03 Jump to #R$E0A6.

c $E39E Walk Forwards
@ $E39E label=WalkForwards
D $E39E Walks an opponent the way they are facing for a random time, turning
. around if they reach the edge of the screen.
E $E39E View the equivalent code in;
. #LIST
. { #YAKFTWO$C15C }
. LIST#
  $E39E,$03 Call #R$F13A.
  $E3A1,$05 Jump to #R$E3B0 if the opponent is already walking.
N $E3A6 Choose how long to walk for.
  $E3A6,$03 Fetch *#R$B9E2@main(Random_Number).
  $E3A9,$02,b$01 Keep only bits 0-3.
  $E3AB,$02,b$01 Set bit 0, so that the time is never zero.
  $E3AD,$03 Call #R$E0F2.
N $E3B0 Take a step.
@ $E3B0 label=WalkForwards_Step
  $E3B0,$05 Jump to #R$E3CB if the opponent is facing left.
  $E3B5,$03 Call #R$E48D.
N $E3B8 Both directions carry on from here.
@ $E3B8 label=WalkForwards_TestEdge
  $E3B8,$06 Jump to #R$E3D0 if *#R$BAE0@main(Edge_Flag) shows that the opponent
. isn't at the edge of the screen.
N $E3BE Turn the opponent around, and carry on walking.
  $E3BE,$04 Write #N$00 to *#R$BAE0@main(Edge_Flag).
  $E3C2,$04 Fetch the direction using #R$E174, which also points #REGhl at it.
  $E3C6,$02,b$01 Flip bit 0, to face the other way.
  $E3C8,$01 Store the new direction.
  $E3C9,$02 Jump to #R$E3D0.
N $E3CB The opponent is facing left.
@ $E3CB label=WalkForwards_Left
  $E3CB,$03 Call #R$E455.
  $E3CE,$02 Jump to #R$E3B8.
N $E3D0 Test if the time is up.
@ $E3D0 label=WalkForwards_CountDown
  $E3D0,$03 Call #R$F13A.
  $E3D3,$03 Call #R$E0FB.
  $E3D6,$01 Return if there is time left.
  $E3D7,$03 Jump to #R$E309.

c $E3DA Shake Fighter
@ $E3DA label=ShakeFighter
D $E3DA Moves a fighter left and right by #N$08 pixels at a time after they have
. been hit.
E $E3DA View the equivalent code in;
. #LIST
. { #YAKFTWO$BFE6 }
. { #YAKFTWO$C029 }
. LIST#
  $E3DA,$03 Call #R$F13A.
N $E3DD The flag for the walking frame is used here to choose which way to move.
  $E3DD,$07 Point #REGhl at the flag for this fighter, starting from
. *#R$BAC4@main(Fighters_WalkingFrame).
  $E3E4,$01 Fetch the flag.
  $E3E5,$02,b$01 Flip bit 0.
  $E3E7,$01 Write it back, so that the next move is the other way.
  $E3E8,$02 Jump to #R$E3F8 if the flag is now clear, to move left.
N $E3EA Move to the right.
  $E3EA,$01 Fetch the horizontal position.
  $E3EB,$02,b$01 Line the fighter up with a column.
  $E3ED,$02 Move #N$08 pixels to the right.
  $E3EF,$05 Jump to #R$E404 if the new position is lower than #N$C7.
  $E3F4,$02 Stop at the right edge.
  $E3F6,$02 Jump to #R$E404.
N $E3F8 Move to the left.
@ $E3F8 label=ShakeFighter_Left
  $E3F8,$01 Fetch the horizontal position.
  $E3F9,$02,b$01 Line the fighter up with a column.
  $E3FB,$02 Move #N$08 pixels to the left.
  $E3FD,$05 Jump to #R$E404 if the new position is #N$11 or more.
  $E402,$02 Stop at the left edge.
N $E404 Both directions carry on from here.
@ $E404 label=ShakeFighter_SetPosition
  $E404,$03 Call #R$E090.
  $E407,$08 Take one step off *#R$BD98@main(Fighters_ShakeTimer) for this
. fighter.
N $E40F Chain might have been hit while the chain was out.
  $E40F,$05 Return if *#R$BD8D@main(Chain_FightFlag) shows that the opponent
. isn't Chain.
  $E414,$07 Jump to #R$ECB3 if *#R$B9D7@main(Chain_PulledBack) shows that the
. chain has been pulled back.
  $E41B,$01 Return.

c $E41C Jump Up
@ $E41C label=JumpUp
D $E41C The action for pressing up.
R $E41C B Horizontal position
E $E41C View the equivalent code in;
. #LIST
. { #YAKF$EB88 }
. { #YAKFTWO$D805 }
. LIST#
  $E41C,$05 Jump to #R$E432 if the fighter is already in the air.
N $E421 Get ready to jump.
  $E421,$06 Start from the beginning of #R$BAE1@main(Table_JumpHeights).
  $E427,$05 Set the timer to #N$10 steps.
  $E42C,$06 Set the frame to #R$9AC8@main(jumping).
N $E432 Fetch the height for this step of the jump.
@ $E432 label=JumpUp_Move
  $E432,$03 Call #R$E15F.
  $E435,$04 Point #REGhl at the height in #R$BAE1@main(Table_JumpHeights).
  $E439,$01 Move on to the next height for the next step.
  $E43A,$01 Stash the address of the height on the stack.
  $E43B,$04 Call #R$E117.
  $E43F,$01 Restore the address of the height from the stack.
  $E440,$04 Fetch the height, and set the position using #R$E090.
N $E444 #HTML(#AUDIO0(jump.wav)(#INCLUDE(Jump)))
  $E444,$04 Call #R$E2D1 with the height, to play the sound for a jump.
  $E448,$03 Call #R$E0FB.
  $E44B,$01 Return if the jump isn't over yet.
  $E44C,$03 Jump to #R$E309.

c $E44F Crouch
@ $E44F label=Crouch
D $E44F The action for pressing down, with or without left or right.
E $E44F View the equivalent code in;
. #LIST
. { #YAKF$EB51 }
. { #YAKFTWO$D637 }
. LIST#
  $E44F,$03 Point #REGhl at #R$9C87@main(the crouching frame).
  $E452,$03 Jump to #R$E0A6.

c $E455 Walk Left
@ $E455 label=WalkLeft
D $E455 The action for pressing left. Opponents also use this to walk.
R $E455 B Horizontal position
E $E455 View the equivalent code in;
. #LIST
. { #YAKF$EC0C }
. { #YAKFTWO$D792 }
. LIST#
  $E455,$09 Set *#R$BD86@main(Fighters_Direction) for this fighter to #N($01),
. to face left.
  $E45E,$01 Fetch the horizontal position.
  $E45F,$02 Move #N$04 pixels to the left.
  $E461,$04 Jump to #R$E46A if the new position is #N$11 or more.
N $E465 Stop at the left edge.
  $E465,$02 Set the new position to #N$10.
  $E467,$03 Write this to *#R$BAE0@main(Edge_Flag), to show that the fighter is
. at the edge.
@ $E46A label=WalkLeft_SetPosition
  $E46A,$04 Call #R$E090 with the new position.
  $E46E,$03 Jump to #R$E038.

c $E471 Run Left
@ $E471 label=RunLeft
D $E471 The same as #R$E455, but Feedle can go all the way to the edge of the
. screen.
R $E471 B Horizontal position
  $E471,$09 Set *#R$BD86@main(Fighters_Direction) for this fighter to #N($01),
. to face left.
  $E47A,$01 Fetch the horizontal position.
  $E47B,$02 Move #N$04 pixels to the left.
  $E47D,$04 Jump to #R$E486 if the new position is #N$09 or more.
N $E481 This means to stop at #N($08), but the new position is copied over it
. below. That makes no difference, as Feedle always lands on #N$08 exactly.
  $E481,$02 Set the new position to #N$08.
  $E483,$03 Write the position to *#R$BAE0@main(Edge_Flag), to show that the
. fighter is at the edge.
@ $E486 label=RunLeft_SetPosition
  $E486,$04 Call #R$E090 with the new position.
  $E48A,$03 Jump to #R$E038.

c $E48D Walk Right
@ $E48D label=WalkRight
D $E48D The action for pressing right. Opponents also use this to walk.
R $E48D B Horizontal position
E $E48D View the equivalent code in;
. #LIST
. { #YAKF$ECA4 }
. { #YAKFTWO$D792 }
. LIST#
  $E48D,$09 Set *#R$BD86@main(Fighters_Direction) for this fighter to #N($00),
. to face right.
  $E496,$01 Fetch the horizontal position.
  $E497,$02 Move #N$04 pixels to the right.
  $E499,$04 Jump to #R$E4A2 if the new position is lower than #N$C7.
N $E49D Stop at the right edge.
  $E49D,$02 Set the new position to #N$C8.
  $E49F,$03 Write this to *#R$BAE0@main(Edge_Flag), to show that the fighter is
. at the edge.
@ $E4A2 label=WalkRight_SetPosition
  $E4A2,$04 Call #R$E090 with the new position.
  $E4A6,$03 Jump to #R$E038.

c $E4A9 Run Right
@ $E4A9 label=RunRight
D $E4A9 The same as #R$E48D, but Feedle can go all the way to the edge of the
. screen.
R $E4A9 B Horizontal position
  $E4A9,$09 Set *#R$BD86@main(Fighters_Direction) for this fighter to #N($00),
. to face right.
  $E4B2,$01 Fetch the horizontal position.
  $E4B3,$02 Move #N$04 pixels to the right.
  $E4B5,$04 Jump to #R$E4BE if the new position is lower than #N$DD.
N $E4B9 Stop at the right edge.
  $E4B9,$02 Set the new position to #N$DC.
  $E4BB,$03 Write this to *#R$BAE0@main(Edge_Flag), to show that the fighter is
. at the edge.
@ $E4BE label=RunRight_SetPosition
  $E4BE,$04 Call #R$E090 with the new position.
  $E4C2,$03 Jump to #R$E038.

c $E4C5 Perform Up Kick
@ $E4C5 label=PerformUpKick
D $E4C5 The action for kicking while pressing up, using #R$86A5@main(this
. frame).
E $E4C5 View the equivalent code in;
. #LIST
. { #YAKF$EADE }
. LIST#
  $E4C5,$05 Jump to #R$E4DA if the attack has already started.
N $E4CA Get ready to attack.
  $E4CA,$06 Set the frame to #R$9AC8@main(jumping).
  $E4D0,$05 Set the height to #N($0C), to leave the ground.
  $E4D5,$05 Set the timer to #N$06 steps, using #R$E0F2.
N $E4DA The fighter is ready, so attack.
@ $E4DA label=PerformUpKick_Strike
  $E4DA,$05 Set the height to #N$1B.
  $E4DF,$06 Set the frame to #R$86A5@main(this one).
  $E4E5,$05 Strike with attack #N($09), using #R$E17E.
  $E4EA,$03 Call #R$E0FB.
  $E4ED,$01 Return if there is time left.
  $E4EE,$03 Jump to #R$E309.

c $E4F1 Perform Up Punch
@ $E4F1 label=PerformUpPunch
D $E4F1 The action for punching while pressing up, using #R$859E@main(this
. frame).
E $E4F1 View the equivalent code in;
. #LIST
. { #YAKF$EAA4 }
. LIST#
  $E4F1,$05 Jump to #R$E506 if the attack has already started.
N $E4F6 Get ready to attack.
  $E4F6,$06 Set the frame to #R$9AC8@main(jumping).
  $E4FC,$05 Set the height to #N($0C), to leave the ground.
  $E501,$05 Set the timer to #N$06 steps, using #R$E0F2.
N $E506 The fighter is ready, so attack.
@ $E506 label=PerformUpPunch_Strike
  $E506,$05 Set the height to #N$1B.
  $E50B,$06 Set the frame to #R$859E@main(this one).
  $E511,$01 Stash the position on the stack.
  $E512,$05 Strike with attack #N($01), using #R$E17E.
  $E517,$01 Restore the position from the stack.
  $E518,$03 Call #R$E0FB.
  $E51B,$01 Return if there is time left.
N $E51C The attack is over.
  $E51C,$05 Put the fighter back on the ground, at a height of #N$02.
  $E521,$03 Jump to #R$E309.

c $E524 Perform Right Kick
@ $E524 label=PerformRightKick
D $E524 The action for kicking while pressing right, using #R$8BBB@main(this
. frame).
E $E524 View the equivalent code in;
. #LIST
. { #YAKF$E552 }
. LIST#
  $E524,$05 Jump to #R$E534 if the attack has already started.
N $E529 Get ready to attack.
  $E529,$05 Set the timer to #N$06 steps.
  $E52E,$06 Set the frame to #R$8BBB@main(this one), using #R$E0A6.
N $E534 The fighter is ready, so attack.
@ $E534 label=PerformRightKick_Strike
  $E534,$05 Strike with attack #N($0A), using #R$E17E.
  $E539,$03 Call #R$E0FB.
  $E53C,$01 Return if there is time left.
  $E53D,$03 Jump to #R$E309.

c $E540 Perform Right Punch
@ $E540 label=PerformRightPunch
D $E540 The action for punching while pressing right, using #R$8A78@main(this
. frame).
E $E540 View the equivalent code in;
. #LIST
. { #YAKF$E552 }
. LIST#
  $E540,$05 Jump to #R$E550 if the attack has already started.
N $E545 Get ready to attack.
  $E545,$06 Set the frame to #R$8A78@main(this one).
  $E54B,$05 Set the timer to #N$06 steps, using #R$E0F2.
N $E550 The fighter is ready, so attack.
@ $E550 label=PerformRightPunch_Strike
  $E550,$05 Strike with attack #N($04), using #R$E17E.
  $E555,$03 Call #R$E0FB.
  $E558,$01 Return if there is time left.
  $E559,$03 Jump to #R$E309.

c $E55C Perform Down Kick
@ $E55C label=PerformDownKick
D $E55C The action for kicking while pressing down, using #R$90E5@main(this
. frame).
E $E55C View the equivalent code in;
. #LIST
. { #YAKF$E552 }
. LIST#
  $E55C,$05 Jump to #R$E56C if the attack has already started.
N $E561 Get ready to attack.
  $E561,$05 Set the timer to #N$06 steps.
  $E566,$06 Set the frame to #R$90E5@main(this one), using #R$E0A6.
N $E56C The fighter is ready, so attack.
@ $E56C label=PerformDownKick_Strike
  $E56C,$05 Strike with attack #N($0C), using #R$E17E.
  $E571,$03 Call #R$E0FB.
  $E574,$01 Return if there is time left.
  $E575,$03 Jump to #R$E309.

c $E578 Perform Down Left Kick
@ $E578 label=PerformDownLeftKick
D $E578 The action for kicking while pressing down and left, using
. #R$939D@main(this frame).
E $E578 View the equivalent code in;
. #LIST
. { #YAKF$E552 }
. LIST#
  $E578,$05 Jump to #R$E591 if the attack has already started.
N $E57D Get ready to attack.
  $E57D,$06 Set the frame to #R$9C87@main(crouching).
  $E583,$09 Set *#R$BC5D@main(Fighters_CrouchFlag) for this fighter, so that
. they go back to a crouch afterwards.
  $E58C,$05 Set the timer to #N$06 steps, using #R$E0F2.
N $E591 The fighter is ready, so attack.
@ $E591 label=PerformDownLeftKick_Strike
  $E591,$06 Jump to #R$E5B0 if the first stage is over.
  $E597,$06 Set the frame to #R$939D@main(this one).
  $E59D,$05 Strike with attack #N($0D), using #R$E17E.
  $E5A2,$03 Call #R$E0FB.
  $E5A5,$01 Return if there is time left.
N $E5A6 The attack is over. There was going to be another stage here, as a flag
. and a timer are set for it, but the code carries straight on and ends the
. action.
  $E5A6,$05 Mark the first stage as over, using #R$E0C6.
  $E5AB,$05 Set the timer to #N$01 steps.
N $E5B0 Everything here is changed again by #R$E309, apart from the crouch flag.
@ $E5B0 label=PerformDownLeftKick_Finish
  $E5B0,$06 Set the frame to #R$9AC8@main(jumping).
  $E5B6,$09 Set *#R$BC5D@main(Fighters_CrouchFlag) for this fighter, so that
. they go back to a crouch afterwards.
  $E5BF,$03 Jump to #R$E309.

c $E5C2 Perform Left Kick
@ $E5C2 label=PerformLeftKick
D $E5C2 The action for kicking while pressing left, using #R$967D@main(this
. frame).
E $E5C2 View the equivalent code in;
. #LIST
. { #YAKF$E552 }
. LIST#
  $E5C2,$05 Jump to #R$E5CE if the attack has already started.
N $E5C7 This attack strikes straight away.
  $E5C7,$05 Set the timer to #N$06 steps.
  $E5CC,$02 Jump to #R$E5D4.
N $E5CE The attack has already started.
@ $E5CE label=PerformLeftKick_TestStage
  $E5CE,$06 Jump to #R$E5ED if the first stage is over.
N $E5D4 Attack until the time is up.
@ $E5D4 label=PerformLeftKick_Strike
  $E5D4,$06 Set the frame to #R$967D@main(this one).
  $E5DA,$05 Strike with attack #N($0E), using #R$E17E.
  $E5DF,$03 Call #R$E0FB.
  $E5E2,$01 Return if there is time left.
N $E5E3 The attack is over, so finish by standing for one step.
  $E5E3,$05 Mark the first stage as over, using #R$E0C6.
  $E5E8,$05 Set the timer to #N$01 steps, using #R$E0F2.
N $E5ED This is the last stage.
@ $E5ED label=PerformLeftKick_Stand
  $E5ED,$06 Set the frame to #R$8275@main(standing).
  $E5F3,$03 Call #R$E0FB.
  $E5F6,$01 Return if there is time left.
  $E5F7,$03 Jump to #R$E309.

c $E5FA Perform Up Left Punch
@ $E5FA label=PerformUpLeftPunch
D $E5FA The action for punching while pressing up and left, using
. #R$9810@main(this frame).
E $E5FA View the equivalent code in;
. #LIST
. { #YAKF$E552 }
. LIST#
  $E5FA,$05 Jump to #R$E60A if the attack has already started.
N $E5FF Get ready to attack.
  $E5FF,$05 Set the timer to #N$02 steps.
  $E604,$06 Set the frame to #R$9C87@main(crouching), using #R$E0A6.
N $E60A The attack has already started.
@ $E60A label=PerformUpLeftPunch_TestStage
  $E60A,$06 Jump to #R$E624 if the first stage is over.
N $E610 Wait in a crouch until the time is up.
  $E610,$03 Call #R$E0FB.
  $E613,$01 Return if there is time left.
  $E614,$05 Mark the first stage as over, using #R$E0C6.
  $E619,$06 Set the frame to #R$9810@main(this one).
  $E61F,$05 Set the timer to #N$06 steps, using #R$E0F2.
N $E624 Attack until the time is up.
@ $E624 label=PerformUpLeftPunch_Strike
  $E624,$07 Jump to #R$E645 if the second stage is over.
  $E62B,$04 Strike with attack #N($00), using #R$E17E.
  $E62F,$03 Call #R$E0FB.
  $E632,$01 Return if there is time left.
  $E633,$07 Mark the second stage as over, using #R$E0C6.
  $E63A,$06 Set the frame to #R$8275@main(standing).
  $E640,$05 Set the timer to #N$01 steps, using #R$E0F2.
N $E645 This is the last stage, which is just standing for one step.
@ $E645 label=PerformUpLeftPunch_Stand
  $E645,$03 Call #R$E0FB.
  $E648,$01 Return if there is time left.
  $E649,$03 Jump to #R$E309.

c $E64C Perform Down Punch
@ $E64C label=PerformDownPunch
D $E64C The action for punching while pressing down, using #R$8FC0@main(this
. frame).
E $E64C View the equivalent code in;
. #LIST
. { #YAKF$E552 }
. LIST#
  $E64C,$05 Jump to #R$E665 if the attack has already started.
N $E651 Get ready to attack.
  $E651,$06 Set the frame to #R$9C87@main(crouching).
  $E657,$09 Set *#R$BC5D@main(Fighters_CrouchFlag) for this fighter, so that
. they go back to a crouch afterwards.
  $E660,$05 Set the timer to #N$06 steps, using #R$E0F2.
N $E665 The fighter is ready, so attack.
@ $E665 label=PerformDownPunch_Strike
  $E665,$06 Set the frame to #R$8FC0@main(this one).
  $E66B,$05 Strike with attack #N($06), using #R$E17E.
  $E670,$03 Call #R$E0FB.
  $E673,$01 Return if there is time left.
  $E674,$03 Jump to #R$E309.

c $E677 Perform Down Left Punch
@ $E677 label=PerformDownLeftPunch
D $E677 The action for punching while pressing down and left, using
. #R$9264@main(this frame).
E $E677 View the equivalent code in;
. #LIST
. { #YAKF$E552 }
. LIST#
  $E677,$05 Jump to #R$E690 if the attack has already started.
N $E67C Get ready to attack.
  $E67C,$05 Set the timer to #N$06 steps.
  $E681,$09 Set *#R$BC5D@main(Fighters_CrouchFlag) for this fighter, so that
. they go back to a crouch afterwards.
  $E68A,$06 Set the frame to #R$9C87@main(crouching), using #R$E0A6.
N $E690 The fighter is ready, so attack.
@ $E690 label=PerformDownLeftPunch_Strike
  $E690,$06 Set the frame to #R$9264@main(this one).
  $E696,$05 Strike with attack #N($07), using #R$E17E.
  $E69B,$03 Call #R$E0FB.
  $E69E,$01 Return if there is time left.
  $E69F,$03 Jump to #R$E309.

c $E6A2 Perform Up Right Punch
@ $E6A2 label=PerformUpRightPunch
D $E6A2 The action for punching while pressing up and right, using
. #R$87AC@main(this frame). It moves the fighter forwards through the air, with
. the heights from #R$BC6E@main.
R $E6A2 B Horizontal position
E $E6A2 View the equivalent code in;
. #LIST
. { #YAKF$EAF2 }
. LIST#
  $E6A2,$05 Jump to #R$E6B8 if the attack has already started.
N $E6A7 Get ready to attack.
  $E6A7,$05 Set the timer to #N$04 steps.
  $E6AC,$06 Set the frame to #R$9AC8@main(jumping).
  $E6B2,$06 Start from the beginning of #R$BC6E@main, using #R$E117.
N $E6B8 First the fighter rises, moving forwards.
@ $E6B8 label=PerformUpRightPunch_Rise
  $E6B8,$06 Jump to #R$E6EB if the first stage is over.
  $E6BE,$03 Call #R$E15F.
  $E6C1,$05 Fetch the height from #R$BC6E@main, and store it in #REGc.
  $E6C6,$05 Move on to the next height for the next step, using #R$E117.
  $E6CB,$01 Stash the height on the stack.
  $E6CC,$05 Move #N$04 pixels forwards, using #R$E1A7.
  $E6D1,$01 Restore the height from the stack.
  $E6D2,$04 Call #R$E090 with the new position.
  $E6D6,$06 Set the frame to #R$9AC8@main(jumping).
  $E6DC,$03 Call #R$E0FB.
  $E6DF,$01 Return if there is time left.
  $E6E0,$05 Mark the first stage as over, using #R$E0C6.
  $E6E5,$05 Set the timer to #N$04 steps.
  $E6EA,$01 Return.
N $E6EB Next they curl up in the air.
@ $E6EB label=PerformUpRightPunch_Curl
  $E6EB,$07 Jump to #R$E708 if the second stage is over.
  $E6F2,$06 Set the frame to #R$9C87@main(crouching).
  $E6F8,$03 Call #R$E0FB.
  $E6FB,$01 Return if there is time left.
  $E6FC,$07 Mark the second stage as over, using #R$E0C6.
  $E703,$05 Set the timer to #N$04 steps, using #R$E0F2.
N $E708 Then they attack, at the same height.
@ $E708 label=PerformUpRightPunch_Strike
  $E708,$07 Jump to #R$E72A if the third stage is over.
  $E70F,$06 Set the frame to #R$87AC@main(this one).
  $E715,$05 Strike with attack #N($02), using #R$E17E.
  $E71A,$03 Call #R$E0FB.
  $E71D,$01 Return if there is time left.
  $E71E,$07 Mark the third stage as over, using #R$E0C6.
  $E725,$05 Set the timer to #N$04 steps, using #R$E0F2.
N $E72A Finally they fall straight down.
@ $E72A label=PerformUpRightPunch_Fall
  $E72A,$06 Set the frame to #R$9AC8@main(jumping).
  $E730,$03 Call #R$E15F.
  $E733,$05 Fetch the height from #R$BC6E@main, and store it in #REGc.
  $E738,$05 Move on to the next height for the next step, using #R$E117.
  $E73D,$03 Call #R$E090.
  $E740,$03 Call #R$E0FB.
  $E743,$01 Return if there is time left.
  $E744,$03 Jump to #R$E309.

c $E747 Perform Down Right Punch
@ $E747 label=PerformDownRightPunch
D $E747 The action for punching while pressing down and right, using
. #R$8D30@main(this frame).
E $E747 View the equivalent code in;
. #LIST
. { #YAKF$E552 }
. LIST#
  $E747,$05 Jump to #R$E760 if the attack has already started.
N $E74C Get ready to attack.
  $E74C,$06 Set the frame to #R$9C87@main(crouching).
  $E752,$09 Set *#R$BC5D@main(Fighters_CrouchFlag) for this fighter, so that
. they go back to a crouch afterwards.
  $E75B,$05 Set the timer to #N$06 steps, using #R$E0F2.
N $E760 The fighter is ready, so attack.
@ $E760 label=PerformDownRightPunch_Strike
  $E760,$06 Set the frame to #R$8D30@main(this one).
  $E766,$05 Strike with attack #N($05), using #R$E17E.
  $E76B,$03 Call #R$E0FB.
  $E76E,$01 Return if there is time left.
  $E76F,$03 Jump to #R$E309.

c $E772 Perform Left Punch
@ $E772 label=PerformLeftPunch
D $E772 The action for punching while pressing left, using #R$94FE@main(this
. frame).
E $E772 View the equivalent code in;
. #LIST
. { #YAKF$E552 }
. LIST#
  $E772,$05 Jump to #R$E77E if the attack has already started.
N $E777 This attack strikes straight away.
  $E777,$05 Set the timer to #N$06 steps.
  $E77C,$02 Jump to #R$E784.
N $E77E The attack has already started.
@ $E77E label=PerformLeftPunch_TestStage
  $E77E,$06 Jump to #R$E79D if the first stage is over.
N $E784 Attack until the time is up.
@ $E784 label=PerformLeftPunch_Strike
  $E784,$06 Set the frame to #R$94FE@main(this one).
  $E78A,$05 Strike with attack #N($03), using #R$E17E.
  $E78F,$03 Call #R$E0FB.
  $E792,$01 Return if there is time left.
N $E793 The attack is over, so finish by standing for one step.
  $E793,$05 Mark the first stage as over, using #R$E0C6.
  $E798,$05 Set the timer to #N$01 steps, using #R$E0F2.
N $E79D This is the last stage.
@ $E79D label=PerformLeftPunch_Stand
  $E79D,$06 Set the frame to #R$8275@main(standing).
  $E7A3,$03 Call #R$E0FB.
  $E7A6,$01 Return if there is time left.
  $E7A7,$03 Jump to #R$E309.

c $E7AA Perform Down Right Kick
@ $E7AA label=PerformDownRightKick
D $E7AA The action for kicking while pressing down and right, using
. #R$8E69@main(this frame).
E $E7AA View the equivalent code in;
. #LIST
. { #YAKF$E552 }
. LIST#
  $E7AA,$05 Jump to #R$E7C3 if the attack has already started.
N $E7AF Get ready to attack.
  $E7AF,$05 Set the timer to #N$06 steps.
  $E7B4,$09 Set *#R$BC5D@main(Fighters_CrouchFlag) for this fighter, so that
. they go back to a crouch afterwards.
  $E7BD,$06 Set the frame to #R$9C87@main(crouching), using #R$E0A6.
N $E7C3 The fighter is ready, so attack.
@ $E7C3 label=PerformDownRightKick_Strike
  $E7C3,$06 Set the frame to #R$8E69@main(this one).
  $E7C9,$05 Strike with attack #N($0B), using #R$E17E.
  $E7CE,$03 Call #R$E0FB.
  $E7D1,$01 Return if there is time left.
  $E7D2,$03 Jump to #R$E309.

c $E7D5 Perform Up Left Kick
@ $E7D5 label=PerformUpLeftKick
D $E7D5 The action for kicking while pressing up and left, using
. #R$9985@main(this frame). It moves the fighter forwards through the air, with
. the heights from #R$BC76@main.
R $E7D5 B Horizontal position
E $E7D5 View the equivalent code in;
. #LIST
. { #YAKF$EB3D }
. LIST#
  $E7D5,$05 Jump to #R$E7EB if the attack has already started.
N $E7DA Get ready to attack.
  $E7DA,$06 Set the frame to #R$8275@main(standing).
  $E7E0,$05 Set the timer to #N$04 steps.
  $E7E5,$06 Start from the beginning of #R$BC76@main, using #R$E117.
N $E7EB First the fighter rises, moving forwards.
@ $E7EB label=PerformUpLeftKick_Rise
  $E7EB,$06 Jump to #R$E81D if the first stage is over.
  $E7F1,$03 Call #R$E15F.
  $E7F4,$05 Fetch the height from #R$BC76@main, and store it in #REGc.
  $E7F9,$05 Move on to the next height for the next step, using #R$E117.
  $E7FE,$01 Stash the height on the stack.
  $E7FF,$05 Move #N$04 pixels forwards, using #R$E1A7.
  $E804,$01 Restore the height from the stack.
  $E805,$04 Call #R$E090 with the new position.
  $E809,$03 Call #R$E0FB.
  $E80C,$01 Return if there is time left.
  $E80D,$05 Mark the first stage as over, using #R$E0C6.
  $E812,$06 Set the frame to #R$9AC8@main(jumping).
  $E818,$05 Set the timer to #N$04 steps, using #R$E0F2.
N $E81D Next they pass over the top of the jump.
@ $E81D label=PerformUpLeftKick_Top
  $E81D,$07 Jump to #R$E852 if the second stage is over.
  $E824,$03 Call #R$E15F.
  $E827,$05 Fetch the height from #R$BC76@main, and store it in #REGc.
  $E82C,$05 Move on to the next height for the next step, using #R$E117.
  $E831,$01 Stash the height on the stack.
  $E832,$05 Move #N$04 pixels forwards, using #R$E1A7.
  $E837,$01 Restore the height from the stack.
  $E838,$04 Call #R$E090 with the new position.
  $E83C,$03 Call #R$E0FB.
  $E83F,$01 Return if there is time left.
  $E840,$07 Mark the second stage as over, using #R$E0C6.
  $E847,$05 Set the timer to #N$04 steps.
  $E84C,$06 Set the frame to #R$9985@main(this one), using #R$E0A6.
N $E852 Finally they attack on the way down.
@ $E852 label=PerformUpLeftKick_Strike
  $E852,$03 Call #R$E15F.
  $E855,$05 Fetch the height from #R$BC76@main, and store it in #REGc.
  $E85A,$05 Move on to the next height for the next step, using #R$E117.
  $E85F,$01 Stash the height on the stack.
  $E860,$05 Move #N$04 pixels forwards, using #R$E1A7.
  $E865,$01 Restore the height from the stack.
  $E866,$04 Call #R$E090 with the new position.
  $E86A,$05 Strike with attack #N($08), using #R$E17E.
  $E86F,$03 Call #R$E0FB.
  $E872,$01 Return if there is time left.
N $E873 The fighter has landed.
  $E873,$03 Call #R$E038.
  $E876,$03 Jump to #R$E309.

c $E879 Perform Up Right Kick
@ $E879 label=PerformUpRightKick
D $E879 The action for kicking while pressing up and right, using
. #R$88E5@main(this frame). It moves the fighter forwards through the air, with
. the heights from #R$BC62@main(Table_AttackHeights).
R $E879 B Horizontal position
E $E879 View the equivalent code in;
. #LIST
. { #YAKF$E552 }
. LIST#
  $E879,$05 Jump to #R$E88B if the attack has already started.
N $E87E Get ready to attack.
  $E87E,$06 Start from the beginning of #R$BC62@main(Table_AttackHeights).
  $E884,$05 Set the timer to #N$04 steps.
  $E889,$02 Jump to #R$E891.
N $E88B The attack has already started.
@ $E88B label=PerformUpRightKick_TestStage
  $E88B,$06 Jump to #R$E8BD if the first stage is over.
N $E891 First the fighter rises, moving forwards.
@ $E891 label=PerformUpRightKick_Rise
  $E891,$06 Set the frame to #R$9AC8@main(jumping).
  $E897,$03 Call #R$E15F.
  $E89A,$05 Fetch the height from #R$BC62@main(Table_AttackHeights), and store
. it in #REGc.
  $E89F,$05 Move on to the next height for the next step, using #R$E117.
  $E8A4,$01 Stash the height on the stack.
  $E8A5,$05 Move #N$04 pixels forwards, using #R$E1A7.
  $E8AA,$01 Restore the height from the stack.
  $E8AB,$04 Call #R$E090 with the new position.
  $E8AF,$03 Call #R$E0FB.
  $E8B2,$01 Return if there is time left.
  $E8B3,$05 Mark the first stage as over, using #R$E0C6.
  $E8B8,$05 Set the timer to #N$04 steps, using #R$E0F2.
N $E8BD Next they attack at the top of the jump.
@ $E8BD label=PerformUpRightKick_Strike
  $E8BD,$07 Jump to #R$E8F7 if the second stage is over.
  $E8C4,$06 Set the frame to #R$88E5@main(this one).
  $E8CA,$03 Call #R$E15F.
  $E8CD,$05 Fetch the height from #R$BC62@main(Table_AttackHeights), and store
. it in #REGc.
  $E8D2,$05 Move on to the next height for the next step, using #R$E117.
  $E8D7,$01 Stash the height on the stack.
  $E8D8,$05 Move #N$04 pixels forwards, using #R$E1A7.
  $E8DD,$01 Restore the height from the stack.
  $E8DE,$04 Call #R$E090 with the new position.
  $E8E2,$05 Strike with attack #N($0F), using #R$E17E.
  $E8E7,$03 Call #R$E0FB.
  $E8EA,$01 Return if there is time left.
  $E8EB,$07 Mark the second stage as over, using #R$E0C6.
  $E8F2,$05 Set the timer to #N$06 steps, using #R$E0F2. There are only #N$04
. heights left in the table, so the last two steps use the start of #R$BC6E@main
. instead, and the fighter bobs back up just before landing.
N $E8F7 Finally they come back down.
@ $E8F7 label=PerformUpRightKick_Fall
  $E8F7,$06 Set the frame to #R$9AC8@main(jumping).
  $E8FD,$03 Call #R$E15F.
  $E900,$05 Fetch the height from #R$BC62@main(Table_AttackHeights), and store
. it in #REGc.
  $E905,$05 Move on to the next height for the next step, using #R$E117.
  $E90A,$01 Stash the height on the stack.
  $E90B,$05 Move #N$04 pixels forwards, using #R$E1A7.
  $E910,$01 Restore the height from the stack.
  $E911,$04 Call #R$E090 with the new position.
  $E915,$03 Call #R$E0FB.
  $E918,$01 Return if there is time left.
  $E919,$03 Jump to #R$E309.

c $E91C Kick With Buchu
@ $E91C label=KickWithBuchu
D $E91C An attack used by Buchu, with #R$C49B@bank3(this frame).
E $E91C View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $E91C,$03 Call #R$E0B4.
  $E91F,$04 Jump to #R$E92E with attack #N$10 if the attack has already started.
N $E923 Get ready to attack.
  $E923,$06 Set the frame to #R$C49B@bank3(this one).
  $E929,$05 Set the timer to #N$14 steps, using #R$E0F2.
N $E92E Most of the attacks by opponents join in here to strike.
@ $E92E label=Finish_OpponentAttack
  $E92E,$03 Call #R$E17E.
N $E931 Wait for the attack to end.
@ $E931 label=Finish_OpponentAttack_CountDown
  $E931,$03 Call #R$E0FB.
  $E934,$01 Return if there is time left.
  $E935,$03 Jump to #R$E309.

c $E938 Do Nothing With Buchu
@ $E938 label=DoNothingWithBuchu
D $E938 Buchu can choose this, but it returns straight away.
  $E938,$01 Return.

c $E939 Punch Low With Buchu
@ $E939 label=PunchLowWithBuchu
D $E939 An attack used by Buchu, with #R$C674@bank3(this frame).
E $E939 View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $E939,$03 Call #R$E0B4.
  $E93C,$04 Jump to #R$E92E with attack #N$11 if the attack has already started.
N $E940 Get ready to attack.
  $E940,$06 Set the frame to #R$C674@bank3(this one).
  $E946,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $E94B Fly High With Buchu
@ $E94B label=FlyHighWithBuchu
D $E94B The special attack used by Buchu, at a height of #N$26. Buchu launches
. with #R$C1D9@bank3(this frame), then flies with #R$C7B7@bank3(this frame)
. until somebody is hit, or they reach the edge of the screen or run out of
. time. Now and then the time is set by the distance to the player, rather than
. being #N$32 steps.
R $E94B B Horizontal position
E $E94B View the equivalent code in;
. #LIST
. { #YAKF$F0D4 }
. LIST#
  $E94B,$05 Jump to #R$E977 if the attack has already started.
N $E950 Launch into the air.
  $E950,$06 Set the frame to #R$C1D9@bank3(this one).
N $E956 Choose how long to fly for.
  $E956,$03 Call #R$F07D.
  $E959,$01 Keep the distance in #REGb.
  $E95A,$03 Fetch *#R$B9E2@main(Random_Number).
  $E95D,$02,b$01 Keep only bits 0-2.
  $E95F,$02 Jump to #R$E96C unless they are all clear.
N $E961 One time in eight, only fly as far as the player.
  $E961,$07 Divide the distance by #N($08), which is how far Buchu flies in each
. step.
  $E968,$02 Add #N$03 more steps, to end up just past the player.
  $E96A,$02 Jump to #R$E96E.
N $E96C Otherwise fly for as long as possible.
@ $E96C label=FlyHighWithBuchu_Far
  $E96C,$02 Fly for #N$32 steps, which is enough to cross the whole screen.
N $E96E Both times carry on from here.
@ $E96E label=FlyHighWithBuchu_SetTimer
  $E96E,$03 Call #R$E0F2.
  $E971,$02,b$01 Set #REGa to #N$FF.
  $E973,$03 Write this to *#R$B9C7@main(Buchu_Flying).
  $E976,$01 Return.
N $E977 Buchu is flying, so move them along.
@ $E977 label=FlyHighWithBuchu_Move
  $E977,$01 Stash the position on the stack.
  $E978,$05 Move #N$08 pixels forwards, using #R$E1A7.
  $E97D,$01 Restore the position from the stack.
  $E97E,$06 Set the new position, with the height at #N($26).
  $E984,$06 Set the frame to #R$C7B7@bank3(this one).
  $E98A,$05 Strike with attack #N($13), using #R$E17E.
  $E98F,$06 Jump to #R$E9A0 if *#R$BAE0@main(Edge_Flag) shows that Buchu has
. reached the edge of the screen.
  $E995,$07 Jump to #R$E309 if *#R$B9C7@main(Buchu_Flying) has been cleared, as
. somebody has been hit.
  $E99C,$03 Call #R$E0FB.
  $E99F,$01 Return if there is time left.
N $E9A0 The flight is over.
@ $E9A0 label=FlyHighWithBuchu_Finish
  $E9A0,$04 Write #N$00 to *#R$B9C7@main(Buchu_Flying).
  $E9A4,$03 Jump to #R$E309.

c $E9A7 Fly Low With Buchu
@ $E9A7 label=FlyLowWithBuchu
D $E9A7 The same as #R$E94B, at a height of #N($0A).
R $E9A7 B Horizontal position
E $E9A7 View the equivalent code in;
. #LIST
. { #YAKF$F0D4 }
. LIST#
  $E9A7,$05 Jump to #R$E9D3 if the attack has already started.
N $E9AC Launch into the air.
  $E9AC,$06 Set the frame to #R$C1D9@bank3(this one).
N $E9B2 Choose how long to fly for.
  $E9B2,$03 Call #R$F07D.
  $E9B5,$01 Keep the distance in #REGb.
  $E9B6,$03 Fetch *#R$B9E2@main(Random_Number).
  $E9B9,$02,b$01 Keep only bits 0-2.
  $E9BB,$02 Jump to #R$E9C8 unless they are all clear.
N $E9BD One time in eight, only fly as far as the player.
  $E9BD,$07 Divide the distance by #N($08), which is how far Buchu flies in each
. step.
  $E9C4,$02 Add #N$03 more steps, to end up just past the player.
  $E9C6,$02 Jump to #R$E9CA.
N $E9C8 Otherwise fly for as long as possible.
@ $E9C8 label=FlyLowWithBuchu_Far
  $E9C8,$02 Fly for #N$32 steps, which is enough to cross the whole screen.
N $E9CA Both times carry on from here.
@ $E9CA label=FlyLowWithBuchu_SetTimer
  $E9CA,$03 Call #R$E0F2.
  $E9CD,$02,b$01 Set #REGa to #N$FF.
  $E9CF,$03 Write this to *#R$B9C7@main(Buchu_Flying).
  $E9D2,$01 Return.
N $E9D3 Buchu is flying, so move them along.
@ $E9D3 label=FlyLowWithBuchu_Move
  $E9D3,$01 Stash the position on the stack.
  $E9D4,$05 Move #N$08 pixels forwards, using #R$E1A7.
  $E9D9,$01 Restore the position from the stack.
  $E9DA,$06 Set the new position, with the height at #N($0A).
  $E9E0,$06 Set the frame to #R$C7B7@bank3(this one).
  $E9E6,$05 Strike with attack #N($15), using #R$E17E.
  $E9EB,$07 Jump to #R$E309 if *#R$B9C7@main(Buchu_Flying) has been cleared, as
. somebody has been hit.
  $E9F2,$06 Jump to #R$E9FC if *#R$BAE0@main(Edge_Flag) shows that Buchu has
. reached the edge of the screen.
  $E9F8,$03 Call #R$E0FB.
  $E9FB,$01 Return if there is time left.
N $E9FC The flight is over.
@ $E9FC label=FlyLowWithBuchu_Finish
  $E9FC,$04 Write #N$00 to *#R$B9C7@main(Buchu_Flying).
  $EA00,$03 Jump to #R$E309.

c $EA03 Fly Middle With Buchu
@ $EA03 label=FlyMiddleWithBuchu
D $EA03 The same as #R$E94B, at a height of #N$16.
R $EA03 B Horizontal position
E $EA03 View the equivalent code in;
. #LIST
. { #YAKF$F0D4 }
. LIST#
  $EA03,$05 Jump to #R$EA2F if the attack has already started.
N $EA08 Launch into the air.
  $EA08,$06 Set the frame to #R$C1D9@bank3(this one).
N $EA0E Choose how long to fly for.
  $EA0E,$03 Call #R$F07D.
  $EA11,$01 Keep the distance in #REGb.
  $EA12,$03 Fetch *#R$B9E2@main(Random_Number).
  $EA15,$02,b$01 Keep only bits 0-2.
  $EA17,$02 Jump to #R$EA24 unless they are all clear.
N $EA19 One time in eight, only fly as far as the player.
  $EA19,$07 Divide the distance by #N($08), which is how far Buchu flies in each
. step.
  $EA20,$02 Add #N$03 more steps, to end up just past the player.
  $EA22,$02 Jump to #R$EA26.
N $EA24 Otherwise fly for as long as possible.
@ $EA24 label=FlyMiddleWithBuchu_Far
  $EA24,$02 Fly for #N$32 steps, which is enough to cross the whole screen.
N $EA26 Both times carry on from here.
@ $EA26 label=FlyMiddleWithBuchu_SetTimer
  $EA26,$03 Call #R$E0F2.
  $EA29,$02,b$01 Set #REGa to #N$FF.
  $EA2B,$03 Write this to *#R$B9C7@main(Buchu_Flying).
  $EA2E,$01 Return.
N $EA2F Buchu is flying, so move them along.
@ $EA2F label=FlyMiddleWithBuchu_Move
  $EA2F,$01 Stash the position on the stack.
  $EA30,$05 Move #N$08 pixels forwards, using #R$E1A7.
  $EA35,$01 Restore the position from the stack.
  $EA36,$06 Set the new position, with the height at #N($16).
  $EA3C,$06 Set the frame to #R$C7B7@bank3(this one).
  $EA42,$05 Strike with attack #N($14), using #R$E17E.
  $EA47,$07 Jump to #R$E309 if *#R$B9C7@main(Buchu_Flying) has been cleared, as
. somebody has been hit.
  $EA4E,$06 Jump to #R$EA58 if *#R$BAE0@main(Edge_Flag) shows that Buchu has
. reached the edge of the screen.
  $EA54,$03 Call #R$E0FB.
  $EA57,$01 Return if there is time left.
N $EA58 The flight is over.
@ $EA58 label=FlyMiddleWithBuchu_Finish
  $EA58,$04 Write #N$00 to *#R$B9C7@main(Buchu_Flying).
  $EA5C,$03 Jump to #R$E309.

c $EA5F Throw High Star
@ $EA5F label=ThrowHighStar
D $EA5F A special attack used by Star. They draw back with #R$CA1F@bank3(this
. frame), then throw with #R$CF17@bank3(this frame). This ends early if there
. are already #N$03 stars.
E $EA5F View the equivalent code in;
. #LIST
. { #YAKF$F241 }
. LIST#
  $EA5F,$05 Jump to #R$EA80 if the attack has already started.
N $EA64 Draw back, ready to throw.
  $EA64,$04 Write #N$FF to *#R$BADF@main(Throw_Flag).
  $EA68,$06 Set the frame to #R$CA1F@bank3(this one).
  $EA6E,$03 Fetch *#R$B9E2@main(Random_Number).
  $EA71,$02,b$01 Keep only bits 0-3.
  $EA73,$02,b$01 Set bits 0-2, which leaves either #N$07 or #N$0F.
  $EA75,$03 Set the timer to this, using #R$E0F2.
  $EA78,$08 Jump to #R$E309 if *#R$B9D0@main(Projectile_Count) shows that there
. are already #N$03 stars.
N $EA80 Test which part of the throw this is.
@ $EA80 label=ThrowHighStar_TestStage
  $EA80,$06 Jump to #R$EAA6 if *#R$BADF@main(Throw_Flag) shows that the star has
. been thrown.
  $EA86,$03 Call #R$E0FB.
  $EA89,$01 Return if there is time left.
N $EA8A Throw the star.
  $EA8A,$06 Set the frame to #R$CF17@bank3(this one).
  $EA90,$03 Fetch *#R$B9E2@main(Random_Number).
  $EA93,$02,b$01 Keep only bits 0-3.
  $EA95,$02,b$01 Set bits 0-2, which leaves either #N$07 or #N$0F.
  $EA97,$03 Set the timer to this, using #R$E0F2.
  $EA9A,$07 Throw a star from a height of #N($28), with attack #N($2E), using
. #R$F2A2.
  $EAA1,$04 Write #N$00 to *#R$BADF@main(Throw_Flag).
  $EAA5,$01 Return.
N $EAA6 The star has been thrown, so hold this frame until the time is up.
@ $EAA6 label=ThrowHighStar_Hold
  $EAA6,$03 Call #R$E0FB.
  $EAA9,$01 Return if there is time left.
  $EAAA,$03 Jump to #R$E309.

c $EAAD Throw Low Star
@ $EAAD label=ThrowLowStar
D $EAAD A special attack used by Star, with #R$D1D9@bank3(this frame).
E $EAAD View the equivalent code in;
. #LIST
. { #YAKF$F25D }
. LIST#
  $EAAD,$05 Jump to #R$EAC9 if the attack has already started.
N $EAB2 Throw the star straight away. There is no limit here, but #R$F2A2 does
. nothing if there are already #N$03 stars.
  $EAB2,$06 Set the frame to #R$D1D9@bank3(this one).
  $EAB8,$03 Fetch *#R$B9E2@main(Random_Number).
  $EABB,$02,b$01 Keep only bits 0-3.
  $EABD,$02,b$01 Set bits 0-2, which leaves either #N$07 or #N$0F.
  $EABF,$03 Set the timer to this, using #R$E0F2.
  $EAC2,$07 Throw a star from a height of #N($0E), with attack #N($2F), using
. #R$F2A2.
N $EAC9 The star has been thrown, so hold this frame until the time is up.
@ $EAC9 label=ThrowLowStar_Hold
  $EAC9,$03 Call #R$E0FB.
  $EACC,$01 Return if there is time left.
  $EACD,$03 Jump to #R$E309.

c $EAD0 Walk Forwards With Star
@ $EAD0 label=WalkForwardsWithStar
D $EAD0 Star uses #R$E39E as it is.
  $EAD0,$03 Jump to #R$E39E.

c $EAD3 Kick High With Star
@ $EAD3 label=KickHighWithStar
D $EAD3 An attack used by Star, with #R$CC41@bank3(this frame).
E $EAD3 View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $EAD3,$03 Call #R$E0B4.
  $EAD6,$05 Jump to #R$E92E with attack #N$16 if the attack has already started.
N $EADB Get ready to attack.
  $EADB,$06 Set the frame to #R$CC41@bank3(this one).
  $EAE1,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $EAE6 Walk Forwards With Star
@ $EAE6 label=WalkForwardsWithStar_Copy
D $EAE6 The same as #R$EAD0.
  $EAE6,$03 Jump to #R$E39E.

c $EAE9 Kick With Star
@ $EAE9 label=KickWithStar
D $EAE9 An attack used by Star, with #R$CDB6@bank3(this frame).
E $EAE9 View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $EAE9,$03 Call #R$E0B4.
  $EAEC,$05 Jump to #R$E92E with attack #N$18 if the attack has already started.
N $EAF1 Get ready to attack.
  $EAF1,$06 Set the frame to #R$CDB6@bank3(this one).
  $EAF7,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $EAFC Strike High With Nuncha
@ $EAFC label=StrikeHighWithNuncha
D $EAFC An attack used by Nuncha, with #R$D6DB@bank3(this frame).
E $EAFC View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $EAFC,$03 Call #R$E0B4.
  $EAFF,$05 Jump to #R$E92E with attack #N$19 if the attack has already started.
N $EB04 Get ready to attack.
  $EB04,$06 Set the frame to #R$D6DB@bank3(this one).
  $EB0A,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $EB0F Strike With Nuncha
@ $EB0F label=StrikeWithNuncha
D $EB0F An attack used by Nuncha, with #R$D882@bank3(this frame).
E $EB0F View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $EB0F,$03 Call #R$E0B4.
  $EB12,$05 Jump to #R$E92E with attack #N$1A if the attack has already started.
N $EB17 Get ready to attack.
  $EB17,$06 Set the frame to #R$D882@bank3(this one).
  $EB1D,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $EB22 Strike Low With Nuncha
@ $EB22 label=StrikeLowWithNuncha
D $EB22 An attack used by Nuncha, with #R$D99D@bank3(this frame).
E $EB22 View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $EB22,$03 Call #R$E0B4.
  $EB25,$05 Jump to #R$E92E with attack #N$1B if the attack has already started.
N $EB2A Get ready to attack.
  $EB2A,$06 Set the frame to #R$D99D@bank3(this one).
  $EB30,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $EB35 Walk Forwards With Nuncha
@ $EB35 label=WalkForwardsWithNuncha
D $EB35 Nuncha uses #R$E39E as it is.
  $EB35,$03 Jump to #R$E39E.

c $EB38 Strike High With Pole
@ $EB38 label=StrikeHighWithPole
D $EB38 An attack used by Pole, with #R$E189@bank3(this frame).
E $EB38 View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $EB38,$03 Call #R$E0B4.
  $EB3B,$05 Jump to #R$E92E with attack #N$1C if the attack has already started.
N $EB40 Get ready to attack.
  $EB40,$06 Set the frame to #R$E189@bank3(this one).
  $EB46,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $EB4B Strike With Pole
@ $EB4B label=StrikeWithPole
D $EB4B An attack used by Pole, with #R$E2FE@bank3(this frame).
E $EB4B View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $EB4B,$03 Call #R$E0B4.
  $EB4E,$05 Jump to #R$E92E with attack #N$1D if the attack has already started.
N $EB53 Get ready to attack.
  $EB53,$06 Set the frame to #R$E2FE@bank3(this one).
  $EB59,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $EB5E Strike Low With Pole
@ $EB5E label=StrikeLowWithPole
D $EB5E An attack used by Pole, with #R$E475@bank3(this frame).
E $EB5E View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $EB5E,$03 Call #R$E0B4.
  $EB61,$05 Jump to #R$E92E with attack #N$1E if the attack has already started.
N $EB66 Get ready to attack.
  $EB66,$06 Set the frame to #R$E475@bank3(this one).
  $EB6C,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $EB71 Walk Forwards With Pole
@ $EB71 label=WalkForwardsWithPole
D $EB71 Pole uses #R$E39E as it is.
  $EB71,$03 Jump to #R$E39E.

c $EB74 Run With Feedle
@ $EB74 label=RunWithFeedle
D $EB74 Runs one of the attackers across the screen. When they reach the edge,
. they wait for a random time and then come back in from a random side.
R $EB74 B Horizontal position
  $EB74,$03 Call #R$B9AB@main(GetRandomNumber).
  $EB77,$04 Write #N$00 to *#R$BAE0@main(Edge_Flag).
  $EB7B,$05 Jump to #R$EB8A if the attacker is facing left.
  $EB80,$03 Call #R$E4A9.
  $EB83,$06 Jump to #R$EB92 if *#R$BAE0@main(Edge_Flag) shows that they have
. reached the edge of the screen.
  $EB89,$01 Return.
N $EB8A The attacker is facing left.
@ $EB8A label=RunWithFeedle_Left
  $EB8A,$03 Call #R$E471.
  $EB8D,$05 Return if *#R$BAE0@main(Edge_Flag) shows that they aren't at the
. edge of the screen.
N $EB92 The attacker has gone off the edge of the screen.
@ $EB92 label=RunWithFeedle_Edge
  $EB92,$06 Jump to #R$EBA3 if *#R$BDCB@main(Player_Energy) shows that the
. player has some energy left.
N $EB98 The player has lost, so keep this attacker away.
  $EB98,$0A Set *#R$B9E5@main(Fighters_ActionDelay) for this fighter to #N($00).
. This is taken down by one before it is tested, so it makes a very long delay.
  $EBA2,$01 Return.
N $EBA3 Bring the attacker back in after a while.
@ $EBA3 label=RunWithFeedle_Return
  $EBA3,$03 Call #R$B9AB@main(GetRandomNumber).
  $EBA6,$0A Set *#R$B9D2@main(Fighters_OffScreen) for this fighter, so that they
. can't be hit while they are waiting.
  $EBB0,$07 Point #REGhl at the delay for this fighter, starting from
. *#R$B9E5@main(Fighters_ActionDelay), and fetch *#R$B9E2@main(Random_Number).
  $EBB7,$02,b$01 Keep only bits 0-5.
  $EBB9,$01 Store the delay.
N $EBBA Choose which side to come in from.
  $EBBA,$04 Point #REGhl at the entry for this fighter, starting from
. *#R$BD8E@main(Fighters_FrameDirection).
  $EBBE,$03 Fetch *#R$B9E2@main(Random_Number).
  $EBC1,$02,b$01 Keep only bits 0 and 2.
  $EBC3,$02 Jump to #R$EBD4 unless both are clear, which is three times out of
. four.
N $EBC5 Come in from the right.
  $EBC5,$02 Face left.
  $EBC7,$06 Set *#R$BD86@main(Fighters_Direction) for this fighter to #N($01),
. to move left.
  $EBCD,$07 Start at the right edge, using #R$E090.
N $EBD4 Come in from the left.
@ $EBD4 label=RunWithFeedle_FromLeft
  $EBD4,$02 Face right.
  $EBD6,$06 Set *#R$BD86@main(Fighters_Direction) for this fighter to #N($00),
. to move right.
  $EBDC,$07 Start at the left edge, using #R$E090.

c $EBE3 Punch High With Feedle
@ $EBE3 label=PunchHighWithFeedle
D $EBE3 An attack used by Feedle, with #R$C284@bank4(this frame).
  $EBE3,$03 Call #R$E0B4.
  $EBE6,$05 Jump to #R$EBF6 with attack #N$1F if the attack has already started.
N $EBEB Get ready to attack.
  $EBEB,$06 Set the frame to #R$C284@bank4(this one).
  $EBF1,$05 Set the timer to #N$06 steps, using #R$E0F2.
N $EBF6 All of the attacks by Feedle join in here to strike.
@ $EBF6 label=Finish_FeedleAttack
  $EBF6,$03 Call #R$E17E.
  $EBF9,$03 Call #R$E0FB.
  $EBFC,$01 Return if there is time left.
  $EBFD,$03 Jump to #R$E309.

c $EC00 Punch Low With Feedle
@ $EC00 label=PunchLowWithFeedle
D $EC00 An attack used by Feedle, with #R$C3C6@bank4(this frame).
  $EC00,$03 Call #R$E0B4.
  $EC03,$05 Jump to #R$EBF6 with attack #N$20 if the attack has already started.
N $EC08 Get ready to attack.
  $EC08,$06 Set the frame to #R$C3C6@bank4(this one).
  $EC0E,$05 Set the timer to #N$06 steps, using #R$E0F2.

c $EC13 Punch With Feedle
@ $EC13 label=PunchWithFeedle
D $EC13 An attack used by Feedle, with #R$C508@bank4(this frame).
  $EC13,$03 Call #R$E0B4.
  $EC16,$05 Jump to #R$EBF6 with attack #N$21 if the attack has already started.
N $EC1B Get ready to attack.
  $EC1B,$06 Set the frame to #R$C508@bank4(this one).
  $EC21,$05 Set the timer to #N$06 steps, using #R$E0F2.

c $EC26 Knock Back Feedle
@ $EC26 label=KnockBackFeedle
D $EC26 Slides one of the attackers off the screen with #R$C64A@bank4(this
. frame) after they have been hit, then brings in another using #R$EB92.
R $EC26 B Horizontal position
  $EC26,$06 Jump to #R$EC32 if the attacker is already sliding away.
  $EC2C,$06 Set the frame to #R$C64A@bank4(this one).
N $EC32 Keep going until they reach the edge.
@ $EC32 label=KnockBackFeedle_Move
  $EC32,$01 Stash the position on the stack.
  $EC33,$05 Move #N$08 pixels, using #R$E1A7. The attacker has already been
. turned around, so this is away from the player.
  $EC38,$01 Restore the position from the stack.
  $EC39,$04 Call #R$E090 with the new position.
  $EC3D,$05 Return if *#R$BAE0@main(Edge_Flag) shows that they aren't at the
. edge of the screen.
  $EC42,$03 Call #R$E309.
  $EC45,$03 Jump to #R$EB92, to bring in another attacker.

c $EC48 Throw Chain High
@ $EC48 label=ThrowChainHigh
D $EC48 A special attack used by Chain, with #R$CF15@bank4(this frame). The
. chain is only as long as the distance to the player, and #R$EE2A moves it.
  $EC48,$05 Jump to #R$ECA9 if the attack has already started.
  $EC4D,$06 Set the frame to #R$CF15@bank4(this one).
  $EC53,$08 Write #N$23 to *#R$BDB2@main(Chain_Height), for the height of the
. chain, and *#R$B9D8@main(Chain_Thrown), to show that it is out.
N $EC5B All of the chain attacks carry on from here. Work out which way the
. chain goes and how long it will be.
@ $EC5B label=ThrowChain_Start
  $EC5B,$08 Jump to #R$EC65 with an offset of #N$05 columns if *#R$BD8F@main
. shows that Chain is facing right.
  $EC63,$02 Use an offset of minus #N$05 columns for the left.
@ $EC65 label=ThrowChain_SetOffset
  $EC65,$03 Write the offset to *#R$B89E@main(Chain_ColumnOffset).
  $EC68,$08 Subtract the position of the player from the position of Chain.
  $EC70,$02 Jump to #R$EC8F if Chain is to the right of the player.
N $EC72 Chain is on the left, so the chain goes to the right.
  $EC72,$09 Make the distance positive, then take one off it and divide it by
. #N$08 to make a number of columns.
  $EC7B,$02,b$01 Set bit 0, so that the length is never zero.
  $EC7D,$02,b$01 Keep only bits 0-4.
  $EC7F,$03 Write the length to *#R$BDDD@main(Chain_FullLength).
  $EC82,$07 Write #N$00 to *#R$BDDF@main(Chain_Direction), for the right, and
. *#R$EE9E, as the chain is on its way out.
  $EC89,$05 Start with a length of #N($01), in *#R$BDDE@main(Chain_Length).
  $EC8E,$01 Return.
N $EC8F Chain is on the right, so the chain goes to the left.
@ $EC8F label=ThrowChain_GoLeft
  $EC8F,$06 Divide the distance by #N$08 to make a number of columns.
  $EC95,$02,b$01 Set bit 0, so that the length is never zero.
  $EC97,$02,b$01 Keep only bits 0-4.
  $EC99,$03 Write the length to *#R$BDDD@main(Chain_FullLength).
  $EC9C,$08 Write #N$01 to *#R$BDDF@main(Chain_Direction), for the left, and
. *#R$BDDE@main(Chain_Length), to start with a length of #N$01.
  $ECA4,$04 Write #N$00 to *#R$EE9E, as the chain is on its way out.
  $ECA8,$01 Return.
N $ECA9 The chain is on its way, so keep striking until it has been pulled back.
@ $ECA9 label=ThrowChain_Strike
  $ECA9,$05 Strike with attack #N($80), using #R$E17E. This is past the end of
. the hit table, as #R$F5D7 tests the end of the chain instead.
  $ECAE,$05 Return if *#R$B9D7@main(Chain_PulledBack) shows that the chain is
. still out.
N $ECB3 The chain is back, so tidy up. #R$E3DA also uses this when Chain is hit.
@ $ECB3 label=ThrowChain_Finish
  $ECB3,$07 Write #N$00 to *#R$B9D8@main(Chain_Thrown) and
. *#R$B89E@main(Chain_ColumnOffset).
  $ECBA,$05 Put the chain back to its normal height, by writing #N$2D to
. *#R$BDB2@main(Chain_Height).
  $ECBF,$05 Put it back to its normal length, by writing #N$04 to
. *#R$BDDD@main(Chain_FullLength).
  $ECC4,$07 Jump to #R$E309 if *#R$BD8F@main shows that Chain is facing right.
  $ECCB,$05 Write #N$01 to *#R$B89E@main(Chain_ColumnOffset). This is the wrong
. offset for facing left, but #R$F0E3 puts it right.
  $ECD0,$03 Jump to #R$E309.

c $ECD3 Throw Chain Middle
@ $ECD3 label=ThrowChainMiddle
D $ECD3 The same as #R$EC48, but lower and with #R$CD33@bank4(this frame).
  $ECD3,$05 Jump to #R$ECA9 if the attack has already started.
  $ECD8,$06 Set the frame to #R$CD33@bank4(this one).
  $ECDE,$08 Write #N$1A to *#R$BDB2@main(Chain_Height), for the height of the
. chain, and *#R$B9D8@main(Chain_Thrown), to show that it is out.
  $ECE6,$03 Jump to #R$EC5B.

c $ECE9 Throw Chain Low
@ $ECE9 label=ThrowChainLow
D $ECE9 The same as #R$EC48, but near the ground and with #R$CB51@bank4(this
. frame).
  $ECE9,$05 Jump to #R$ECA9 if the attack has already started.
  $ECEE,$06 Set the frame to #R$CB51@bank4(this one).
  $ECF4,$08 Write #N$07 to *#R$BDB2@main(Chain_Height), for the height of the
. chain, and *#R$B9D8@main(Chain_Thrown), to show that it is out.
  $ECFC,$03 Jump to #R$EC5B.

c $ECFF Do Nothing With Club
@ $ECFF label=DoNothingWithClub
D $ECFF Club can choose this, but it returns straight away.
  $ECFF,$01 Return.

c $ED00 Strike With Club
@ $ED00 label=StrikeWithClub
D $ED00 An attack used by Club, with #R$E9FD@bank3(this frame).
E $ED00 View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $ED00,$03 Call #R$E0B4.
  $ED03,$05 Jump to #R$E92E with attack #N$24 if the attack has already started.
N $ED08 Get ready to attack.
  $ED08,$06 Set the frame to #R$E9FD@bank3(this one).
  $ED0E,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $ED13 Strike Low With Club
@ $ED13 label=StrikeLowWithClub
D $ED13 An attack used by Club, with #R$EB80@bank3(this frame).
E $ED13 View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $ED13,$03 Call #R$E0B4.
  $ED16,$05 Jump to #R$E92E with attack #N$25 if the attack has already started.
N $ED1B Get ready to attack.
  $ED1B,$06 Set the frame to #R$EB80@bank3(this one).
  $ED21,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $ED26 Hold Shield
@ $ED26 label=HoldShield
D $ED26 Club holds #R$ECC3@bank3(this frame) for a while. This isn't an attack,
. so nothing is passed to #R$E17E.
E $ED26 View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $ED26,$06 Jump to #R$E931 if the shield is already up.
  $ED2C,$06 Set the frame to #R$ECC3@bank3(this one).
  $ED32,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $ED37 Kick High With Fan
@ $ED37 label=KickHighWithFan
D $ED37 An attack used by Fan, with #R$F175@bank3(this frame).
E $ED37 View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $ED37,$03 Call #R$E0B4.
  $ED3A,$05 Jump to #R$E92E with attack #N$26 if the attack has already started.
N $ED3F Get ready to attack.
  $ED3F,$06 Set the frame to #R$F175@bank3(this one).
  $ED45,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $ED4A Walk Forwards With Fan
@ $ED4A label=WalkForwardsWithFan
D $ED4A Fan uses #R$E39E as it is.
  $ED4A,$03 Jump to #R$E39E.

c $ED4D Kick With Fan
@ $ED4D label=KickWithFan
D $ED4D An attack for Fan with #R$F2EA@bank3(this frame), which isn't in their
. list of actions in #R$BAFC@main(Table_OpponentActions).
E $ED4D View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $ED4D,$03 Call #R$E0B4.
  $ED50,$05 Jump to #R$E92E with attack #N$27 if the attack has already started.
N $ED55 Get ready to attack.
  $ED55,$06 Set the frame to #R$F2EA@bank3(this one).
  $ED5B,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $ED60 Throw Fan
@ $ED60 label=ThrowFan
D $ED60 The special attack used by Fan. They draw back with #R$EF5D@bank3(this
. frame), then throw with #R$F45F@bank3(this frame). This ends early if there
. are already #N$03 fans.
E $ED60 View the equivalent code in;
. #LIST
. { #YAKF$F139 }
. { #YAKFTWO$B89A }
. LIST#
  $ED60,$05 Jump to #R$ED81 if the attack has already started.
N $ED65 Draw back, ready to throw.
  $ED65,$04 Write #N$FF to *#R$BADF@main(Throw_Flag).
  $ED69,$08 Jump to #R$E309 if *#R$B9D0@main(Projectile_Count) shows that there
. are already #N$03 fans.
  $ED71,$06 Set the frame to #R$EF5D@bank3(this one).
  $ED77,$03 Fetch *#R$B9E2@main(Random_Number).
  $ED7A,$02,b$01 Keep only bits 0-2.
  $ED7C,$02,b$01 Set bit 0, so that the time is never zero.
  $ED7E,$03 Set the timer to this, using #R$E0F2.
N $ED81 Test which part of the throw this is.
@ $ED81 label=ThrowFan_TestStage
  $ED81,$06 Jump to #R$EDB1 if *#R$BADF@main(Throw_Flag) shows that the fan has
. been thrown.
  $ED87,$03 Call #R$E0FB.
  $ED8A,$01 Return if there is time left.
N $ED8B Throw the fan.
  $ED8B,$06 Set the frame to #R$F45F@bank3(this one).
  $ED91,$04 Write #N$00 to *#R$BADF@main(Throw_Flag).
  $ED95,$03 Fetch *#R$B9E2@main(Random_Number).
  $ED98,$02,b$01 Keep only bits 0-2.
  $ED9A,$02,b$01 Set bits 0-1, which leaves either #N$03 or #N$07.
  $ED9C,$03 Set the timer to this, using #R$E0F2.
  $ED9F,$07 Throw a fan from a height of #N($1B), with attack #N($2F), using
. #R$F2A2.
N $EDA6 #R$F2A2 sets the flag for the stars, so move this to the flag for the
. fans.
  $EDA6,$06 Copy *#R$BD8B@main(Stars_Flag) to *#R$BD8C@main(Fans_Flag).
  $EDAC,$04 Write #N$00 to *#R$BD8B@main(Stars_Flag).
  $EDB0,$01 Return.
N $EDB1 The fan has been thrown, so hold this frame until the time is up.
@ $EDB1 label=ThrowFan_Hold
  $EDB1,$03 Call #R$E0FB.
  $EDB4,$01 Return if there is time left.
  $EDB5,$03 Jump to #R$E309.

c $EDB8 Swing High With Sword
@ $EDB8 label=SwingHighWithSword
D $EDB8 An attack used by Sword, with #R$F9A7@bank3(this frame).
E $EDB8 View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $EDB8,$03 Call #R$E0B4.
  $EDBB,$05 Jump to #R$E92E with attack #N$29 if the attack has already started.
N $EDC0 Get ready to attack.
  $EDC0,$06 Set the frame to #R$F9A7@bank3(this one).
  $EDC6,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $EDCB Swing With Sword
@ $EDCB label=SwingWithSword
D $EDCB An attack used by Sword, with #R$FB4E@bank3(this frame).
E $EDCB View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $EDCB,$03 Call #R$E0B4.
  $EDCE,$05 Jump to #R$E92E with attack #N$2A if the attack has already started.
N $EDD3 Get ready to attack.
  $EDD3,$06 Set the frame to #R$FB4E@bank3(this one).
  $EDD9,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $EDDE Swing Low With Sword
@ $EDDE label=SwingLowWithSword
D $EDDE An attack used by Sword, with #R$FCD1@bank3(this frame).
E $EDDE View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $EDDE,$03 Call #R$E0B4.
  $EDE1,$05 Jump to #R$E92E with attack #N$2B if the attack has already started.
N $EDE6 Get ready to attack.
  $EDE6,$06 Set the frame to #R$FCD1@bank3(this one).
  $EDEC,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $EDF1 Kick High With Tonfun
@ $EDF1 label=KickHighWithTonfun
D $EDF1 An attack used by Tonfun, with #R$D6C0@bank4(this frame).
E $EDF1 View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $EDF1,$03 Call #R$E0B4.
  $EDF4,$05 Jump to #R$E92E with attack #N$2C if the attack has already started.
N $EDF9 Get ready to attack.
  $EDF9,$06 Set the frame to #R$D6C0@bank4(this one).
  $EDFF,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $EE04 Strike With Tonfun
@ $EE04 label=StrikeWithTonfun
D $EE04 An attack used by Tonfun, with #R$D849@bank4(this frame).
E $EE04 View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $EE04,$03 Call #R$E0B4.
  $EE07,$05 Jump to #R$E92E with attack #N$2D if the attack has already started.
N $EE0C Get ready to attack.
  $EE0C,$06 Set the frame to #R$D849@bank4(this one).
  $EE12,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $EE17 Strike Low With Tonfun
@ $EE17 label=StrikeLowWithTonfun
D $EE17 An attack used by Tonfun, with #R$D9E4@bank4(this frame).
E $EE17 View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. LIST#
  $EE17,$03 Call #R$E0B4.
  $EE1A,$05 Jump to #R$E92E with attack #N$2E if the attack has already started.
N $EE1F Get ready to attack.
  $EE1F,$06 Set the frame to #R$D9E4@bank4(this one).
  $EE25,$05 Set the timer to #N$14 steps, using #R$E0F2.

c $EE2A Throw Out Chain
@ $EE2A label=ThrowOutChain
D $EE2A Finds where on the screen the chain starts and removes the last one
. drawn there, then makes a chain going to the right one step longer. Everything
. else is passed on to #R$EEA1.
  $EE2A,$04 Write #N$00 to *#R$B9D7@main(Chain_PulledBack).
  $EE2E,$0E Look up the height of the chain, from *#R$BDB2@main(Chain_Height),
. in #R$6B00@main(Table_ScreenRows).
  $EE3C,$0A Divide the position of the opponent by #N$08 to make a column.
  $EE46,$06 Jump to #R$EE50 if the opponent is facing right.
  $EE4C,$04 Move #N$05 columns to the right.
N $EE50 Add the column to the address of the row.
@ $EE50 label=ThrowOutChain_FindAddress
  $EE50,$08 Add *#R$B89E@main(Chain_ColumnOffset) as well.
  $EE58,$03 Fetch *#R$BDCF@main(Current_Bank).
  $EE5B,$02,b$01 Keep only bit 3.
  $EE5D,$02 Jump to #R$EE64 if the second screen is showing.
  $EE5F,$05 Move the address to the first screen.
N $EE64 Store the address, and remove the last chain.
@ $EE64 label=ThrowOutChain_StoreAddress
  $EE64,$03 Write the address to *#R$BDE1@main(Chain_StartAddress).
  $EE67,$03 Call #R$EFAB.
  $EE6A,$06 Jump to #R$EECB if *#R$BDDF@main(Chain_Direction) shows that the
. chain is going to the left.
  $EE70,$06 Jump to #R$EEA1 if the chain is being pulled back.
N $EE76 The chain is going out to the right.
  $EE76,$0C Make the chain one step longer, in *#R$BDDE@main(Chain_Length). Keep
. the new length in #REGc, and fetch the full length into #REGb.
  $EE82,$08 If the chain has reached its full length, write #N$01 to *#R$EE9E to
. start pulling it back.
N $EE8A Work out where the end of the chain is.
@ $EE8A label=ThrowOutChain_SetEnd
  $EE8A,$05 Multiply the length by #N$08 to turn it into pixels, and store it in
. #REGb.
  $EE8F,$09 Add this to the position of the opponent, plus #N$29 pixels for
. where the chain starts, and write it to *#R$BDB1@main(Chain_EndPosition).
  $EE98,$03 Fetch the screen address where the chain starts from
. *#R$BDE1@main(Chain_StartAddress).
  $EE9B,$03 Jump to #R$EF1E.

g $EE9E Chain Variables
@ $EE9E label=Chain_PullingBack
D $EE9E What the chain is doing at the moment.
  $EE9E,$01 #N$00 while the chain is on its way out, or #N$01 while it is being
. pulled back.
  $EE9F,$01 Unused.
@ $EEA0 label=Chain_DrawnDirection
  $EEA0,$01 The direction of the chain which was drawn last.

c $EEA1 Pull Back Chain
@ $EEA1 label=PullBackChain
D $EEA1 Makes a chain going to the right one step shorter, or moves a chain
. going to the left.
  $EEA1,$08 Make the chain one step shorter, in *#R$BDDE@main(Chain_Length), and
. keep the new length in #REGc.
  $EEA9,$02 Jump to #R$EEB7 if there is some of the chain left.
N $EEAB The chain is all the way back. It goes out to the other side next time,
. so between throws it swings from side to side.
  $EEAB,$03 Write #N$00 to *#R$EE9E.
  $EEAE,$04 Write #N$01 to *#R$BDDF@main(Chain_Direction), for the left.
  $EEB2,$05 Write #N$FF to *#R$B9D7@main(Chain_PulledBack).
N $EEB7 Work out where the end of the chain is.
@ $EEB7 label=PullBackChain_SetEnd
  $EEB7,$05 Multiply the length by #N$08 to turn it into pixels, and store it in
. #REGb.
  $EEBC,$09 Add this to the position of the opponent, plus #N$29 pixels for
. where the chain starts, and write it to *#R$BDB1@main(Chain_EndPosition).
  $EEC5,$03 Fetch the screen address where the chain starts from
. *#R$BDE1@main(Chain_StartAddress).
  $EEC8,$03 Jump to #R$EF1E.
N $EECB The chain is going to the left.
@ $EECB label=MoveChainLeft
  $EECB,$06 Jump to #R$EEF7 if the chain is being pulled back.
  $EED1,$0C Make the chain one step longer, in *#R$BDDE@main(Chain_Length). Keep
. the new length in #REGc, and fetch the full length into #REGb.
  $EEDD,$08 If the chain has reached its full length, write #N$01 to *#R$EE9E to
. start pulling it back.
N $EEE5 Work out where the end of the chain is.
@ $EEE5 label=MoveChainLeft_SetEnd
  $EEE5,$05 Multiply the length by #N$08 to turn it into pixels, and store it in
. #REGb.
  $EEEA,$07 Take this away from the position of the opponent, and write it to
. *#R$BDB1@main(Chain_EndPosition).
  $EEF1,$03 Fetch the screen address where the chain starts from
. *#R$BDE1@main(Chain_StartAddress).
  $EEF4,$03 Jump to #R$EF1E.
N $EEF7 The chain is being pulled back from the left.
@ $EEF7 label=MoveChainLeft_PullBack
  $EEF7,$08 Make the chain one step shorter, in *#R$BDDE@main(Chain_Length), and
. keep the new length in #REGc.
  $EEFF,$02 Jump to #R$EF0C if there is some of the chain left.
N $EF01 The chain is all the way back, so go out to the right next time.
  $EF01,$06 Write #N$00 to *#R$EE9E and *#R$BDDF@main(Chain_Direction).
  $EF07,$05 Write #N$FF to *#R$B9D7@main(Chain_PulledBack).
N $EF0C Work out where the end of the chain is.
@ $EF0C label=MoveChainLeft_SetPullBackEnd
  $EF0C,$05 Multiply the length by #N$08 to turn it into pixels, and store it in
. #REGb.
  $EF11,$07 Take this away from the position of the opponent, and write it to
. *#R$BDB1@main(Chain_EndPosition).
  $EF18,$03 Fetch the screen address where the chain starts from
. *#R$BDE1@main(Chain_StartAddress).
  $EF1B,$03 Jump to #R$EF1E.
N $EF1E Draw the chain with XOR, making a buzz as it goes, then test if the end
. of it has hit the player.
@ $EF1E label=DrawChain
  $EF1E,$01 Fetch the length of the chain.
  $EF1F,$02,b$01 Keep only bits 0-4.
  $EF21,$03 Write this to *#R$B899@main(Chain_DrawnLength).
  $EF24,$01 Return if there is nothing to draw.
  $EF25,$03 Write the address to *#R$BDE3@main(Chain_DrawnAddress), so that the
. chain can be removed later.
  $EF28,$06 Copy the direction to *#R$EEA0, for the same reason.
  $EF2E,$03 Jump to #R$EF6E if the chain is going to the left.
N $EF31 Draw the chain from left to right.
@ $EF31 label=DrawChain_Right
  $EF31,$03 Point #REGde at #R$BD9C@main(Chain_Pattern).
  $EF34,$02 Set a counter for #N$05 rows of pixels.
  $EF36,$01 Stash the screen address on the stack.
N $EF37 Draw one column of the chain.
@ $EF37 label=DrawChain_Right_Row
  $EF37,$03 Merge this row of the pattern with the screen.
  $EF3A,$01 Move on to the next row of the pattern.
  $EF3B,$03 Call #R$AB9B@main(NextPixelRow).
  $EF3E,$02 Decrease the row counter and loop back to #R$EF37 until the column
. is done.
  $EF40,$02 Restore the screen address from the stack, and move one column to
. the right.
N $EF42 Make a buzz. It gets shorter as there are fewer columns left to draw.
N $EF42 #HTML(#AUDIO0(chain-swing.wav)(#INCLUDE(ChainSwing)))
  $EF42,$01 Fetch the number of columns left.
  $EF43,$02,b$01 Keep only bits 0-3.
  $EF45,$02 Double this, and use it as the length of the buzz.
  $EF47,$01 Start with the speaker off, and a border of #INK$00.
N $EF48 Flip the speaker, and wait a moment.
@ $EF48 label=DrawChain_Right_Buzz
  $EF48,$02,b$01 Flip the speaker bit.
  $EF4A,$02 Send this to the speaker.
  $EF4C,$05 Do nothing, to set the pitch.
  $EF51,$02 Decrease the length and loop back to #R$EF48 until the buzz is over.
  $EF53,$03 Decrease the number of columns and loop back to #R$EF31 until the
. chain is drawn.
N $EF56 The chain is drawn.
  $EF56,$05 Return if *#R$B9D8@main(Chain_Thrown) shows that the chain is only
. swinging, as it can't hit anything.
  $EF5B,$07 Jump to #R$EF64 if *#R$F67D is zero.
  $EF62,$01 Take one off the delay.
  $EF63,$01 Return.
N $EF64 Test if the end of the chain has hit the player.
@ $EF64 label=DrawChain_Right_TestHit
  $EF64,$04 Write #N$00 to *#R$B9CD@main(Projectile_Number).
  $EF68,$03 Point #REGhl at *#R$BDB1@main(Chain_EndPosition).
  $EF6B,$03 Jump to #R$F5D7.
N $EF6E Draw the chain from right to left.
@ $EF6E label=DrawChain_Left
  $EF6E,$03 Point #REGde at #R$BD9C@main(Chain_Pattern).
  $EF71,$02 Set a counter for #N$05 rows of pixels.
  $EF73,$01 Stash the screen address on the stack.
N $EF74 Draw one column of the chain.
@ $EF74 label=DrawChain_Left_Row
  $EF74,$03 Merge this row of the pattern with the screen.
  $EF77,$01 Move on to the next row of the pattern.
  $EF78,$03 Call #R$AB9B@main(NextPixelRow).
  $EF7B,$02 Decrease the row counter and loop back to #R$EF74 until the column
. is done.
  $EF7D,$02 Restore the screen address from the stack, and move one column to
. the left.
N $EF7F Make a buzz. It gets shorter as there are fewer columns left to draw.
N $EF7F #HTML(#AUDIO0(chain-swing.wav)(#INCLUDE(ChainSwing)))
  $EF7F,$01 Fetch the number of columns left.
  $EF80,$02,b$01 Keep only bits 0-3.
  $EF82,$02 Double this, and use it as the length of the buzz.
  $EF84,$01 Start with the speaker off, and a border of #INK$00.
N $EF85 Flip the speaker, and wait a moment.
@ $EF85 label=DrawChain_Left_Buzz
  $EF85,$02,b$01 Flip the speaker bit.
  $EF87,$02 Send this to the speaker.
  $EF89,$05 Do nothing, to set the pitch.
  $EF8E,$02 Decrease the length and loop back to #R$EF85 until the buzz is over.
  $EF90,$03 Decrease the number of columns and loop back to #R$EF6E until the
. chain is drawn.
N $EF93 The chain is drawn.
  $EF93,$05 Return if *#R$B9D8@main(Chain_Thrown) shows that the chain is only
. swinging, as it can't hit anything.
  $EF98,$07 Jump to #R$EFA1 if *#R$F67D is zero.
  $EF9F,$01 Take one off the delay.
  $EFA0,$01 Return.
N $EFA1 Test if the end of the chain has hit the player.
@ $EFA1 label=DrawChain_Left_TestHit
  $EFA1,$04 Write #N$00 to *#R$B9CD@main(Projectile_Number).
  $EFA5,$03 Point #REGhl at *#R$BDB1@main(Chain_EndPosition).
  $EFA8,$03 Jump to #R$F5D7.

c $EFAB Erase Chain
@ $EFAB label=EraseChain
D $EFAB Puts back the backdrop behind the chain.
  $EFAB,$06 Return if *#R$BDE3@main(Chain_DrawnAddress) is zero, as no chain has
. been drawn.
  $EFB1,$05 Return if *#R$B899@main(Chain_DrawnLength) shows that the chain had
. no length.
  $EFB6,$02 Copy one more column than the length of the chain.
  $EFB8,$02 Set a counter for #N$05 rows of pixels.
N $EFBA The screens have been swapped since the chain was drawn, so it is on the
. one which isn't showing.
  $EFBA,$03 Fetch *#R$BDCF@main(Current_Bank).
  $EFBD,$02,b$01 Keep only bit 3.
  $EFBF,$07 Write #N$1300 to *#R$BE35@main(Temporary_Value), which is the
. distance from the first screen to #R$5B00@main(BackdropBuffer).
  $EFC6,$02 Jump to #R$EFCF if the second screen is showing.
  $EFC8,$07 Write #N$9300 to *#R$BE35@main(Temporary_Value) instead, which is
. the distance from the second screen.
N $EFCF Test which way the chain was going.
@ $EFCF label=EraseChain_TestDirection
  $EFCF,$06 Jump to #R$EFF0 if *#R$EEA0 shows that it was going to the left.
  $EFD5,$01 Point #REGhl at the backdrop.
  $EFD6,$04 Fetch the screen address from *#R$BDE3@main(Chain_DrawnAddress).
N $EFDA Put back one row.
@ $EFDA label=EraseChain_Right_Loop
  $EFDA,$02 Stash the counters and the screen address on the stack.
  $EFDC,$04 Copy the row, from left to right.
  $EFE0,$05 Restore the screen address from the stack, and move down one row
. using #R$AB9B@main(NextPixelRow).
  $EFE5,$01 Stash the screen address on the stack.
  $EFE6,$05 Point #REGhl at the backdrop for this row.
  $EFEB,$02 Restore the screen address and the counters from the stack.
  $EFED,$02 Decrease the row counter and loop back to #R$EFDA until the chain is
. gone.
  $EFEF,$01 Return.
N $EFF0 The chain was going to the left.
@ $EFF0 label=EraseChain_Left
  $EFF0,$01 Point #REGhl at the backdrop.
  $EFF1,$04 Fetch the screen address from *#R$BDE3@main(Chain_DrawnAddress).
N $EFF5 Put back one row.
@ $EFF5 label=EraseChain_Left_Loop
  $EFF5,$02 Stash the counters and the screen address on the stack.
  $EFF7,$04 Copy the row, from right to left.
  $EFFB,$05 Restore the screen address from the stack, and move down one row
. using #R$AB9B@main(NextPixelRow).
  $F000,$01 Stash the screen address on the stack.
  $F001,$05 Point #REGhl at the backdrop for this row.
  $F006,$02 Restore the screen address and the counters from the stack.
  $F008,$02 Decrease the row counter and loop back to #R$EFF5 until the chain is
. gone.
  $F00A,$01 Return.

c $F00B Choose Opponent Actions
@ $F00B label=ChooseOpponentActions
D $F00B Picks a random action for each opponent who has finished their last one,
. then runs the actions for everybody. Feedle is a group of #N$03 attackers, and
. there is only one of anybody else. The actions come from the first half of the
. list for the opponent if they are close to the player, or the second half if
. not.
E $F00B View the equivalent code in;
. #LIST
. { #YAKF$E4FA }
. { #YAKFTWO$B2A6 }
. { #YAKFTWO$C294 }
. LIST#
  $F00B,$03 Call #R$F148.
  $F00E,$03 Start with #N$02 fighters.
  $F011,$05 Jump to #R$F019 if the opponent isn't Feedle.
  $F016,$03 Use #N$04 fighters for Feedle.
N $F019 The fighters are counted down from the last one.
@ $F019 label=ChooseOpponentActions_Start
  $F019,$01 Stash the number of fighters on the stack.
N $F01A Test if this opponent needs an action.
@ $F01A label=ChooseOpponentActions_Loop
  $F01A,$05 Stash the counter on the stack, and write one less than it to
. *#R$BDBA@main(Current_Fighter).
  $F01F,$09 Jump to #R$F0A8 if *#R$BAB7@main(Fighters_ActionFlag) shows that
. this opponent is part of the way through an action.
  $F028,$03 Call #R$B9AB@main(GetRandomNumber).
  $F02B,$0D Clear the action for this opponent, in
. *#R$B9D9@main(Fighters_Action).
  $F038,$06 Call #R$F160, and jump to #R$F0A8 if the opponent is still waiting.
N $F03E The opponent is ready. Test if there is a certain action to use.
  $F03E,$07 Jump to #R$F055 if *#R$AD93@main(Opponent_NextAction) is empty.
  $F045,$03 Fetch *#R$B9E2@main(Random_Number).
  $F048,$02,b$01 Keep only bits 0-3.
  $F04A,$02 Jump to #R$F055 if they are all clear, which ignores the action one
. time in #N$10.
  $F04C,$07 Clear *#R$AD93@main(Opponent_NextAction), so that it is only used
. once.
  $F053,$02 Jump to #R$F072.
N $F055 Choose an action at random.
@ $F055 label=ChooseOpponentActions_Random
  $F055,$05 Call #R$F07D, and jump to #R$F078 if the opponent is close to the
. player.
  $F05A,$03 Point #REGde at #R$B9FB@main(Opponent_FarActions).
N $F05D Pick one of the #N$10 actions in the list.
@ $F05D label=ChooseOpponentActions_Pick
  $F05D,$03 Fetch *#R$B9E2@main(Random_Number).
  $F060,$02,b$01 Keep only bits 0-3.
  $F062,$04 Point #REGhl at this entry in the list.
  $F066,$01 Fetch the number of the action.
  $F067,$0B Fetch the address of the action from
. #R$BA11@main(Table_FighterRoutines).
N $F072 Use this action.
@ $F072 label=ChooseOpponentActions_SetAction
  $F072,$03 Call #R$F151.
  $F075,$03 Jump to #R$F0A8.
N $F078 The opponent is close to the player.
@ $F078 label=ChooseOpponentActions_Close
  $F078,$03 Point #REGde at #R$B9EB@main(Opponent_CloseActions).
  $F07B,$02 Jump to #R$F05D.

c $F07D Measure Distance
@ $F07D label=MeasureDistance
D $F07D Works out how far apart the player and an opponent are, and notes which
. side of the player the opponent is on.
R $F07D O:A Distance
R $F07D O:F Carry flag set if the opponent is close enough to hit the player
E $F07D View the equivalent code in;
. #LIST
. { #YAKF$E67C }
. LIST#
  $F07D,$04 Write #N$00 to *#R$BDB3@main(Opponent_Side), for the left.
  $F081,$04 Call #R$B94A@main(GetHorizontalPosition), and keep the position of
. the opponent in #REGb.
  $F085,$06 Jump to #R$F0A5 if the player is to the right of the opponent, or
. level with them.
  $F08B,$06 Keep the position of the player in #REGc, and write #N$01 to
. *#R$BDB3@main(Opponent_Side), for the right.
  $F091,$02 Take the position of the player away from the position of the
. opponent.
N $F093 Work out how close they need to be.
@ $F093 label=MeasureDistance_TestReach
  $F093,$04 Fetch the width in columns of the frame at *#R$BDA3@main.
  $F097,$06 Multiply this by #N$08 to turn it into pixels.
  $F09D,$01 Switch to the shadow #REGaf register.
  $F09E,$04 Add #N$08 pixels.
  $F0A2,$01 Switch back to the distance.
  $F0A3,$01 Set the carry flag if the distance is less than this.
  $F0A4,$01 Return.
N $F0A5 The opponent is on the left.
@ $F0A5 label=MeasureDistance_Left
  $F0A5,$01 Take the position of the opponent away from the position of the
. player.
  $F0A6,$02 Jump to #R$F093.

c $F0A8 Run Actions
@ $F0A8 label=RunActions
D $F0A8 The end of the loop in #R$F00B. When every opponent has an action, this
. jumps to the action for each fighter in turn, or calls #R$E3DA for one who has
. been hit.
  $F0A8,$01 Restore the counter from the stack.
  $F0A9,$07 Move on to the next fighter, and loop back to #R$F01A until only the
. player is left.
  $F0B0,$01 Restore the number of fighters from the stack.
N $F0B1 Run the action for the next fighter, finishing with the player.
@ $F0B1 label=RunActions_Loop
  $F0B1,$05 Stash the counter on the stack, and write one less than it to
. *#R$BDBA@main(Current_Fighter).
  $F0B6,$08 Jump to #R$F0C3 if *#R$BD98@main(Fighters_ShakeTimer) shows that
. this fighter isn't shaking.
N $F0BE This fighter has just been hit. Nobody after them does anything until
. they stop shaking.
  $F0BE,$03 Call #R$E3DA.
  $F0C1,$01 Restore the counter from the stack.
  $F0C2,$01 Return.
N $F0C3 Jump to the action.
@ $F0C3 label=RunActions_Action
  $F0C3,$03 Call #R$F13A.
  $F0C6,$03 Fetch *#R$BDBA@main(Current_Fighter).
  $F0C9,$04 Stash #R$F0DE on the stack, so that the action returns there.
  $F0CD,$09 Fetch the address of the action from *#R$B9D9@main(Fighters_Action).
  $F0D6,$07 Use #R$E342 instead if there is no action.
N $F0DD Every fighter has something to do by now.
@ $F0DD label=RunActions_Jump
  $F0DD,$01 Jump to the action.

c $F0DE Run Next Action
@ $F0DE label=RunNextAction
D $F0DE Each action returns to here, as #R$F0A8 leaves this address on the
. stack.
  $F0DE,$01 Restore the counter from the stack.
  $F0DF,$03 Move on to the next fighter, and loop back to #R$F0B1 until they
. have all been done.
  $F0E2,$01 Return.

c $F0E3 Face Fighters
@ $F0E3 label=FaceFighters
D $F0E3 Turns the fighters to face each other, unless they are part of the way
. through an action. The player can turn freely when fighting Feedle, who comes
. from both sides.
E $F0E3 View the equivalent code in;
. #LIST
. { #YAKF$E67C }
. LIST#
  $F0E3,$07 Call #R$F148, and jump to #R$F133 if the opponent is Feedle.
  $F0EA,$09 Jump to #R$F111 if the opponent is to the left of the player.
N $F0F3 The opponent is on the right.
  $F0F3,$06 Jump to #R$F0FF if the player is part of the way through an action.
  $F0F9,$06 Write #N$00 to *#R$BD8E@main(Fighters_FrameDirection) and
. *#R$BD86@main(Fighters_Direction), so that the player faces right.
N $F0FF Turn the opponent to the left.
@ $F0FF label=FaceFighters_OpponentLeft
  $F0FF,$05 Return if the opponent is part of the way through an action.
  $F104,$08 Write #N$01 to *#R$BD8F@main and *#R$BD87@main, so that the opponent
. faces left.
  $F10C,$04 Write #N$00 to *#R$B89E@main(Chain_ColumnOffset).
  $F110,$01 Return.
N $F111 The opponent is on the left.
@ $F111 label=FaceFighters_PlayerLeft
  $F111,$06 Jump to #R$F11F if the player is part of the way through an action.
  $F117,$08 Write #N$01 to *#R$BD8E@main(Fighters_FrameDirection) and
. *#R$BD86@main(Fighters_Direction), so that the player faces left.
N $F11F Turn the opponent to the right.
@ $F11F label=FaceFighters_OpponentRight
  $F11F,$05 Return if the opponent is part of the way through an action.
  $F124,$07 Write #N$00 to *#R$BD8F@main and *#R$BD87@main, so that the opponent
. faces right.
  $F12B,$03 Write the same thing to *#R$BD87@main again, which does nothing.
  $F12E,$04 Write #N$01 to *#R$B89E@main(Chain_ColumnOffset).
  $F132,$01 Return.
N $F133 The opponent is Feedle, so the player faces whichever way they last
. moved.
@ $F133 label=FaceFighters_Feedle
  $F133,$06 Copy *#R$BD86@main(Fighters_Direction) to
. *#R$BD8E@main(Fighters_FrameDirection).
  $F139,$01 Return.

c $F13A Get Fighter Position
@ $F13A label=GetFighterPosition
D $F13A Fetches the position stored by #R$E090.
R $F13A O:B Horizontal position
R $F13A O:C Height
  $F13A,$01 Stash #REGhl on the stack.
  $F13B,$08 Point #REGhl at the entry for this fighter, starting from
. *#R$BDA9@main(Fighters_Position).
  $F143,$03 Fetch the horizontal position into #REGb and the height into #REGc.
  $F146,$01 Restore #REGhl from the stack.
  $F147,$01 Return.

c $F148 Get Opponent Number
@ $F148 label=GetOpponentNumber
D $F148 Fetches the number of the opponent which the current player is fighting.
. Buchu is #N($00), and Feedle, who is often treated differently, is #N$04.
R $F148 O:A Opponent number
  $F148,$08 Fetch the opponent for the current player, from
. *#R$BD92@main(Players_Opponent).
  $F150,$01 Return.

c $F151 Set Fighter Action
@ $F151 label=SetFighterAction
D $F151 Sets the action which a fighter is performing.
R $F151 HL Address of the action
  $F151,$01 Stash the address of the action on the stack.
  $F152,$08 Point #REGhl at the entry for this fighter, starting from
. *#R$B9D9@main(Fighters_Action).
  $F15A,$01 Restore the address of the action from the stack.
  $F15B,$03 Store the address.
  $F15E,$01 Return the address in #REGhl.
  $F15F,$01 Return.

c $F160 Count Down Opponent Delay
@ $F160 label=CountDownOpponentDelay
D $F160 Makes an opponent wait before they choose another action. The delay gets
. shorter with each opponent and as time runs out, and Feedle hardly waits at
. all.
R $F160 O:F Zero flag set when the opponent can choose an action
E $F160 View the equivalent code in;
. #LIST
. { #YAKFTWO$B37A }
. LIST#
  $F160,$08 Point #REGhl at the delay for this fighter, starting from
. *#R$B9E5@main(Fighters_ActionDelay).
  $F168,$01 Take one off the delay.
  $F169,$01 Return if the opponent is still waiting.
N $F16A The wait is over, so work out how long the next one will be.
  $F16A,$01 Stash the address of the delay on the stack.
  $F16B,$06 Write #N$00 to *#R$B9D2@main(Fighters_OffScreen) for this fighter,
. so that they can be hit.
  $F171,$04 Fetch the high byte of the time left, from *#R$A98E@main, and add
. one to it.
  $F175,$04 Divide this by #N$04.
  $F179,$08 Take away the number of the opponent, from
. *#R$BD92@main(Players_Opponent).
  $F181,$02 Jump to #R$F184 if the result isn't negative.
  $F183,$01 Use #N$00 instead.
N $F184 Store the delay.
@ $F184 label=CountDownOpponentDelay_SetDelay
  $F184,$02,b$01 Set bit 0, so that the delay is never zero.
  $F186,$02 Restore the address from the stack, and store the delay there.
  $F188,$05 Call #R$F148, keeping the address on the stack.
  $F18D,$04 Jump to #R$F193 if the opponent isn't Feedle.
  $F191,$02 Set the delay for Feedle to #N$01.
N $F193 Show that the wait is over.
@ $F193 label=CountDownOpponentDelay_Ready
  $F193,$01 Set the zero flag.
  $F194,$01 Return.

c $F195 Read Controls
@ $F195 label=ReadControls
D $F195 Reads the direction and the fire button from the keyboard or a joystick,
. and swaps between punching and kicking when SPACE is pressed.
E $F195 View the equivalent code in;
. #LIST
. { #YAKF$E459 }
. { #YAKF$ED0A }
. { #YAKFTWO$D452 }
. LIST#
  $F195,$06 Jump to #R$F19D if *#R$BD98@main(Fighters_ShakeTimer) shows that the
. player isn't shaking.
  $F19B,$01 Set #REGa to #N$00.
  $F19C,$01 Return.
N $F19D The player can move. Test if they want to swap between punching and
. kicking.
@ $F19D label=ReadControls_TestAttack
  $F19D,$06 Jump to #R$F205 if *#R$B9D6@main(Controls_NameEntry) shows that a
. name is being entered.
  $F1A3,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$7F | SPACE | SYMBOL SHIFT | M | N | B }
. TABLE#
  $F1A7,$03 Jump to #R$F205 if SPACE isn't pressed.
  $F1AA,$06 Jump to #R$F205 if *#R$F6A0 shows that it is too soon to swap again.
N $F1B0 Swap between punching and kicking.
  $F1B0,$05 Write #N$05 to *#R$F6A0.
  $F1B5,$03 Fetch *#R$BD85@main(Attack_Type).
  $F1B8,$02,b$01 Flip bit 0.
  $F1BA,$03 Write this back to *#R$BD85@main(Attack_Type).
N $F1BD Draw the icon for this attack on both screens.
  $F1BD,$0D Point #REGhl at the icon, by multiplying the type of attack by #N$40
. and adding #R$FBDB.
  $F1CA,$03 Point #REGde at #N$404E (screen buffer).
  $F1CD,$04 Set counters for #N$10 rows of #N$04 bytes.
  $F1D1,$02 Stash the counters and the address of the icon on the stack.
N $F1D3 Draw one row on the first screen.
@ $F1D3 label=ReadControls_DrawFirst
  $F1D3,$01 Stash the counters on the stack.
  $F1D4,$06 Copy the row to the screen, keeping the screen address on the stack.
  $F1DA,$05 Move down one row, using #R$AB9B@main(NextPixelRow).
  $F1DF,$01 Restore the counters from the stack.
  $F1E0,$02 Decrease the row counter and loop back to #R$F1D3 until the icon is
. drawn.
  $F1E2,$02 Restore the address of the icon and the counters from the stack.
  $F1E4,$03 Point #REGde at the same place on the second screen.
N $F1E7 Draw one row on the second screen.
@ $F1E7 label=ReadControls_DrawSecond
  $F1E7,$01 Stash the counters on the stack.
  $F1E8,$06 Copy the row to the screen, keeping the screen address on the stack.
  $F1EE,$05 Move down one row, using #R$AB9B@main(NextPixelRow).
  $F1F3,$01 Restore the counters from the stack.
  $F1F4,$02 Decrease the row counter and loop back to #R$F1E7 until the icon is
. drawn.
N $F1F6 Make a short buzz.
N $F1F6 #HTML(#AUDIO0(swap-attack.wav)(#INCLUDE(SwapAttack)))
  $F1F6,$02 Set the length of the sound to #N$C8.
N $F1F8 Make one click.
@ $F1F8 label=ReadControls_Sound
  $F1F8,$04 Turn the speaker on. The same number sets how long to wait.
N $F1FC Wait for a moment.
@ $F1FC label=ReadControls_SoundWait
  $F1FC,$03 Decrease #REGa and loop back to #R$F1FC until it is zero.
  $F1FF,$02 Turn the speaker off.
  $F201,$02 Decrease the length and loop back to #R$F1F8 until the sound is
. over.
  $F203,$02 Jump to #R$F20D.
N $F205 The attack isn't being swapped.
@ $F205 label=ReadControls_CountDown
  $F205,$08 Take one off *#R$F6A0, unless it is already zero.
N $F20D Now read the direction and the fire button.
@ $F20D label=ReadControls_TestType
  $F20D,$04 Write #N$00 to *#R$BD83@main(Controls_Fire).
  $F211,$06 Jump to #R$F245 if *#R$BD84@main(Controls_Selected) shows that the
. keyboard is being used.
N $F217 A joystick is being used.
  $F217,$09 Point #REGhl at the entry for this joystick in #R$DF7B.
@ $F220 label=ReadControls_Joystick
  $F220,$04 Fetch the address of its list of controls.
  $F224,$03 Call #R$F26A(#N$F270), which reads #N$05 controls.
  $F227,$03 Fetch *#R$BD82@main(Controls_Direction).
  $F22A,$02,b$01 Keep only bit 4, which is the fire button.
  $F22C,$02 Jump to #R$F233 if it isn't pressed.
  $F22E,$05 Write #N$01 to *#R$BD83@main(Controls_Fire).
N $F233 Turn the other four controls into a direction.
@ $F233 label=ReadControls_JoystickDirection
  $F233,$03 Fetch *#R$BD82@main(Controls_Direction).
  $F236,$02,b$01 Keep only bits 0-3.
  $F238,$08 Point #REGhl at the entry for these in #R$DFBB.
@ $F240 label=ReadControls_SetDirection
  $F240,$04 Copy the direction to *#R$BD82@main(Controls_Direction).
  $F244,$01 Return.
N $F245 The keyboard is being used.
@ $F245 label=ReadControls_Keyboard
  $F245,$03 Point #REGhl at the fire key, in #R$DF95.
  $F248,$05 Read from the keyboard, and test this key.
  $F24D,$02 Jump to #R$F254 if it isn't pressed.
  $F24F,$05 Write #N$01 to *#R$BD83@main(Controls_Fire).
N $F254 Read the eight direction keys.
@ $F254 label=ReadControls_Directions
  $F254,$03 Call #R$F26A.
  $F257,$05 Return if *#R$BD82@main(Controls_Direction) shows that none of them
. are pressed.
  $F25C,$02 Start with direction #N$08.
N $F25E Turn the bit for the key into a direction, from #N$01 to #N$08.
@ $F25E label=ReadControls_FindDirection
  $F25E,$04 Jump to #R$F265 if this is the key.
  $F262,$03 Move on to the next direction, and jump back to #R$F25E.
N $F265 The key has been found.
@ $F265 label=ReadControls_KeyDirection
  $F265,$04 Write the direction to *#R$BD82@main(Controls_Direction).
  $F269,$01 Return.

c $F26A Read Direction Keys
@ $F26A label=ReadDirectionKeys
D $F26A Reads the keys listed at #R$DF83. The number of controls, and the type
. of jump which tests them, are written into the code.
R $F26A O:A One bit for each direction
  $F26A,$02 Read #N$08 controls.
  $F26C,$03 Point #REGhl at #R$DF83.
N $F26F #R$F195 enters this at #R$F26A(#N$F270) to read the #N$05 controls on a
. joystick. That address is inside this instruction, where the two bytes of the
. number load #N$05 into #REGa instead.
  $F26F,$03 Do nothing, other than hide the other instruction.
  $F272,$03 Write the number of controls into the instruction at #R$F280.
  $F275,$02 Start with nothing pressed.
  $F277,$04 Fetch the port for the first control.
  $F27B,$04 Write the type of jump into the instruction at #R$F285. Keys give a
. reset bit when they are pressed, but a Kempston joystick gives a set bit.
  $F27F,$01 Move on to the bit for the first control.
@ $F280 label=ReadDirectionKeys_Count
  $F280,$02 Set a counter for the number of controls, which is written here by
. the instruction at #R$F272.
N $F282 Test one control.
@ $F282 label=ReadDirectionKeys_Loop
  $F282,$03 Read the port, and test the bit for this control.
@ $F285 label=ReadDirectionKeys_Test
  $F285,$02 Jump to #R$F294 if it is pressed. This is altered by the instruction
. at #R$F27B.
  $F287,$02 Add a reset bit to the result.
  $F289,$03 Fetch the high byte of the next port, and move on to its bit.
  $F28C,$03 Decrease the counter and loop back to #R$F282 until every control
. has been tested.
  $F28F,$04 Write the result to *#R$BD82@main(Controls_Direction).
  $F293,$01 Return.
N $F294 This control is pressed.
@ $F294 label=ReadDirectionKeys_Pressed
  $F294,$03 Add a set bit to the result.
  $F297,$03 Fetch the high byte of the next port, and move on to its bit.
  $F29A,$03 Decrease the counter and loop back to #R$F282 until every control
. has been tested.
  $F29D,$04 Write the result to *#R$BD82@main(Controls_Direction).
  $F2A1,$01 Return.

c $F2A2 Throw Projectile
@ $F2A2 label=ThrowProjectile
D $F2A2 Launches a star or a fan from the current fighter, if there are fewer
. than #N$03 of them already.
R $F2A2 A Height
R $F2A2 C Attack number
  $F2A2,$03 Point #REGhl at the last flag in *#R$BDDA@main(Projectiles_Flag).
  $F2A5,$02 Set a counter for #N$03 projectiles.
N $F2A7 Look for one which isn't in use.
@ $F2A7 label=ThrowProjectile_FindLoop
  $F2A7,$04 Jump to #R$F2B4 if this one is free.
  $F2AB,$03 Move on to the next one and loop back to #R$F2A7 until they have all
. been tested.
  $F2AE,$05 Write #N$03 to *#R$B9D0@main(Projectile_Count).
  $F2B3,$01 Return.
N $F2B4 This one is free.
@ $F2B4 label=ThrowProjectile_Launch
  $F2B4,$02 Mark it as in use.
  $F2B6,$01 Turn the counter into the number of the projectile.
  $F2B7,$08 Store the attack number, starting from *#R$B897@main. Nothing uses
. this.
  $F2BF,$09 Start from the beginning of the path for a fan, in *#R$F3AD.
  $F2C8,$08 Point #REGhl at the height of this projectile, starting from
. *#R$BDB5@main.
  $F2D0,$01 Stash the number of the projectile on the stack.
  $F2D1,$01 Store the height.
  $F2D2,$02 Move back to the horizontal position, and stash the address on the
. stack.
  $F2D4,$04 Add one to *#R$B9D0@main(Projectile_Count).
  $F2D8,$03 Call #R$F13A.
  $F2DB,$05 Call #R$B958@main(GetFighterDirection), and jump to #R$F2E4 if the
. fighter is facing left.
  $F2E0,$04 Start #N$20 pixels further to the right.
N $F2E4 Store the position and the direction.
@ $F2E4 label=ThrowProjectile_SetPosition
  $F2E4,$02 Restore the address from the stack, and store the position there.
  $F2E6,$05 Write #N$FF to *#R$BD8B@main(Stars_Flag).
  $F2EB,$03 Fetch *#R$BDB3@main(Opponent_Side).
  $F2EE,$01 Restore the number of the projectile from the stack.
  $F2EF,$08 Store the direction in #R$F2F8, so that the projectile goes towards
. the player.
  $F2F7,$01 Return.

g $F2F8 Projectile Directions
@ $F2F8 label=Projectile_Directions
D $F2F8 One for each projectile, which is #N$00 if it is going to the right, or
. #N$01 for the left.
  $F2F8,$03,$01
  $F2FB,$02 Unused.

c $F2FD Move Fans
@ $F2FD label=MoveFans
D $F2FD Moves each fan along the path at #R$F3AD, then draws them. A fan has
. #N$05 frames, but the last one is past the end of the graphics at #R$DF4B, so
. the start of #R$DF7B is drawn instead.
E $F2FD View the equivalent code in;
. #LIST
. { #YAKF$E6CF }
. { #YAKFTWO$B9DB }
. LIST#
  $F2FD,$02 Set a counter for #N$03 fans.
  $F2FF,$03 Point #REGhl at the last flag in *#R$BDDA@main(Projectiles_Flag).
N $F302 Test the next fan.
@ $F302 label=MoveFans_Loop
  $F302,$02 Stash the counter on the stack, and turn it into the number of the
. fan.
  $F304,$01 Stash the address of the flag on the stack.
  $F305,$05 Jump to #R$F396 if this fan isn't in use.
  $F30A,$0B Jump to #R$F361 if this fan is going to the left.
N $F315 The fan is going to the right.
  $F315,$08 Fetch the place of this fan in the path from *#R$F3AD.
  $F31D,$01 Move on to the next place for the next step.
  $F31E,$04 Jump to #R$F324 if this isn't the last place in the path.
  $F322,$02 Go back to the beginning of the path.
N $F324 Move the fan by one step.
@ $F324 label=MoveFans_Right
  $F324,$08 Point #REGhl at this step in #R$F3B0.
  $F32C,$01 Stash the address of the step on the stack.
  $F32D,$02 Fetch the height.
  $F32F,$08 Point #REGhl at the height of this fan, starting from *#R$BDB5@main.
  $F337,$01 Store the height.
  $F338,$02 Fetch the horizontal position.
  $F33A,$01 Restore the address of the step from the stack.
  $F33B,$04 Jump to #R$F345 if bit 7 of the distance is reset, as this step goes
. forwards.
  $F33F,$04 Move back to the left.
  $F343,$02 Jump to #R$F356.
N $F345 This step goes to the right.
@ $F345 label=MoveFans_RightForwards
  $F345,$01 Add the distance.
  $F346,$02 Jump to #R$F34A if the fan is exactly at the edge of the screen.
  $F348,$02 Jump to #R$F356 if it hasn't gone off the edge.
N $F34A The fan has gone off the edge of the screen.
@ $F34A label=MoveFans_Remove
  $F34A,$01 Set the position to #N$00.
  $F34B,$07 Clear the flag for this fan, in *#R$BDDA@main(Projectiles_Flag).
  $F352,$04 Take one off *#R$B9D0@main(Projectile_Count).
N $F356 Store the new position.
@ $F356 label=MoveFans_SetPosition
  $F356,$08 Point #REGhl at the horizontal position of this fan, starting from
. *#R$BDB4@main(Projectiles_Position).
  $F35E,$01 Store the position.
  $F35F,$02 Jump to #R$F396.
N $F361 The fan is going to the left.
@ $F361 label=MoveFans_TestLeft
  $F361,$08 Fetch the place of this fan in the path from *#R$F3AD.
  $F369,$01 Move on to the next place for the next step.
  $F36A,$04 Jump to #R$F370 if this isn't the last place in the path.
  $F36E,$02 Go back to the beginning of the path.
N $F370 Move the fan by one step.
@ $F370 label=MoveFans_Left
  $F370,$08 Point #REGhl at this step in #R$F3B0.
  $F378,$01 Stash the address of the step on the stack.
  $F379,$02 Fetch the height.
  $F37B,$08 Point #REGhl at the height of this fan, starting from *#R$BDB5@main.
  $F383,$01 Store the height.
  $F384,$02 Fetch the horizontal position.
  $F386,$01 Restore the address of the step from the stack.
  $F387,$04 Jump to #R$F390 if bit 7 of the distance is set, as this step goes
. backwards.
  $F38B,$01 Take away the distance.
  $F38C,$02 Jump to #R$F34A if the fan has gone off the edge of the screen.
  $F38E,$02 Jump to #R$F356.
N $F390 This step goes back to the right.
@ $F390 label=MoveFans_LeftBackwards
  $F390,$04 Move back to the right.
  $F394,$02 Jump to #R$F356.
N $F396 Move on to the next fan.
@ $F396 label=MoveFans_Next
  $F396,$03 Restore the address of the flag and the counter from the stack, and
. move on to the next flag.
  $F399,$04 Decrease the counter and loop back to #R$F302 until all of the fans
. have been moved.
N $F39D Choose the next frame, so that the fans spin.
  $F39D,$0A Add one to *#R$F680, and go back to #N$02 if it has reached #N$07.
. This should be #N($06), as frame #N$06 is past the end of the graphics. See
. #LINK(GraphicGlitches#the_broken_fan)(The Broken Fan).
N $F3A7 Draw the fans.
@ $F3A7 label=MoveFans_SetFrame
  $F3A7,$03 Write the frame to *#R$F680.
  $F3AA,$03 Jump to #R$F506.

b $F3AD Table: Fan Path
@ $F3AD label=Table_FanPath
D $F3AD The path which #R$F2FD moves each fan along.
E $F3AD View the equivalent data in;
. #LIST
. { #YAKF$F1FC }
. LIST#
  $F3AD,$03,$01 The position of each fan in the path.
N $F3B0 Each step is the distance to move and then the height. Bit 7 of the
. distance is set if the fan moves backwards.
  $F3B0,$36,$02
N $F3E6 The path starts again before it gets this far.
  $F3E6,$0A,$02

c $F3F0 Print Game Over
@ $F3F0 label=PrintGameOver
D $F3F0 Prints #R$DCC1 on the screen which is showing, then makes it flash.
E $F3F0 View the equivalent code in;
. #LIST
. { #YAKF$731C }
. { #YAKFTWO$B203 }
. LIST#
N $F3F0 #UDGTABLE
. { #BOOT#SIM(start=$B34C,stop=$B377)#SIM(start=$ABAA,stop=$ABB2,execint=$01)#SIM(start=$ABB2,stop=$AC4D,execint=$01)#SIM(start=$AC9A,stop=$AC9D)#SCR$02,$00,$00,$20,$18,$C000,$D800(game-over)#POPS }
. UDGTABLE#
  $F3F0,$03 Fetch *#R$BDCF@main(Current_Bank).
  $F3F3,$03 Use the second screen.
  $F3F6,$02,b$01 Keep only bit 3.
  $F3F8,$02 Jump to #R$F3FD if the second screen is showing.
  $F3FA,$03 Use the first screen instead.
N $F3FD Print the message.
@ $F3FD label=PrintGameOver_Print
  $F3FD,$03 Write this into #R$AB40@main(PrintText), to choose the screen.
  $F400,$06 Print #R$DCC1 using #R$AB40@main(PrintText).
N $F406 The time out message uses this as well. Make both lines of the message
. flash, on both screens.
@ $F406 label=Flash_Message
  $F406,$02 Set #REGa to #COLOUR$87.
  $F408,$0D Write this to all #N$0A columns of the first line, from #N$590B
. (attribute buffer), keeping the length on the stack.
  $F415,$0A Do the same on the second screen, from #R$C000(#N$D90B).
  $F41F,$0D Write this to all #N$08 columns of the second line, from #N$594C
. (attribute buffer), keeping the length on the stack.
  $F42C,$0A Do the same on the second screen, from #R$C000(#N$D94C).
  $F436,$01 Return.

c $F437 Approach Player
@ $F437 label=ApproachPlayer
D $F437 Walks an opponent forwards until they are close to the player or run out
. of time. They turn around if they reach the edge of the screen.
R $F437 B Horizontal position
  $F437,$05 Jump to #R$F444 if the opponent is already walking.
N $F43C Choose how long to walk for.
  $F43C,$03 Fetch *#R$B9E2@main(Random_Number).
  $F43F,$02,b$01 Keep only bits 0-3.
  $F441,$03 Jump to #R$E0F2.
N $F444 Keep walking.
@ $F444 label=ApproachPlayer_Walk
  $F444,$08 Call #R$F07D, and jump to #R$E309 if the opponent is within #N$1E
. pixels of the player.
  $F44C,$06 Call #R$E0FB, and jump to #R$E309 if the time is up.
  $F452,$0B Jump to #R$F467 if *#R$BD86@main(Fighters_Direction) shows that this
. fighter is moving to the left.
  $F45D,$03 Call #R$E48D.
  $F460,$05 Return if *#R$BAE0@main(Edge_Flag) shows that they aren't at the
. edge of the screen.
  $F465,$02 Jump to #R$F475.
N $F467 The opponent is moving to the left. They never turn around at this edge,
. as they would need to be within #N$14 pixels of the player, and the test for
. #N$1E pixels above stops them first.
@ $F467 label=ApproachPlayer_Left
  $F467,$03 Call #R$E455.
  $F46A,$05 Return if *#R$BAE0@main(Edge_Flag) shows that they aren't at the
. edge of the screen.
  $F46F,$06 Call #R$F07D, and return if the opponent is #N$14 pixels or more
. from the player.
N $F475 Turn the fighter around, and walk them the other way using #R$E39E.
@ $F475 label=TurnAround
  $F475,$03 Call #R$E309.
  $F478,$08 Fetch the direction of this fighter from
. *#R$BD86@main(Fighters_Direction).
  $F480,$02,b$01 Flip the direction.
  $F482,$01 Store the new direction.
  $F483,$06 Set the action to #R$E39E, using #R$F151.
  $F489,$04 Call #R$E10E to show that the action hasn't started.
  $F48D,$03 Jump to #R$E39E.

c $F490 Erase Hit Mark
@ $F490 label=EraseHitMark
D $F490 Puts back the backdrop where a hit was marked, on both screens.
  $F490,$04 Fetch the screen address of the mark from
. *#R$B9CE@main(HitMark_ScreenAddress).
  $F494,$01 Stash the screen address on the stack.
  $F495,$04 Point #REGhl at the same place in #R$5B00@main(BackdropBuffer).
  $F499,$03 Set a counter for #N$08 rows of pixels, and stash it on the stack.
N $F49C Put back one row on the first screen.
@ $F49C label=EraseHitMark_FirstScreen
  $F49C,$02 Copy one byte of the backdrop to the screen.
  $F49E,$02 Move down one row on both.
  $F4A0,$02 Decrease the row counter and loop back to #R$F49C until the mark is
. gone.
  $F4A2,$02 Restore the row counter and the screen address from the stack.
  $F4A4,$05 Point #REGde at the same place on the second screen.
  $F4A9,$04 Point #REGhl at the same place in #R$5B00@main(BackdropBuffer)
. again.
N $F4AD Put back one row on the second screen.
@ $F4AD label=EraseHitMark_SecondScreen
  $F4AD,$02 Copy one byte of the backdrop to the screen.
  $F4AF,$02 Move down one row on both.
  $F4B1,$02 Decrease the row counter and loop back to #R$F4AD until the mark is
. gone.
  $F4B3,$01 Return.

c $F4B4 Move Stars
@ $F4B4 label=MoveStars
D $F4B4 Moves each star in a straight line by #N$08 pixels, then draws them.
E $F4B4 View the equivalent code in;
. #LIST
. { #YAKF$E6CF }
. LIST#
  $F4B4,$02 Set a counter for #N$03 stars.
  $F4B6,$03 Point #REGhl at the last flag in *#R$BDDA@main(Projectiles_Flag).
N $F4B9 Test the next star.
@ $F4B9 label=MoveStars_Loop
  $F4B9,$03 Stash the counter and the address of the flag on the stack, and turn
. the counter into the number of the star.
  $F4BC,$04 Jump to #R$F4F8 if this star isn't in use.
  $F4C0,$0B Jump to #R$F4EB if this star is going to the left.
N $F4CB The star is going to the right.
  $F4CB,$08 Point #REGhl at the horizontal position of this star, starting from
. *#R$BDB4@main(Projectiles_Position).
  $F4D3,$03 Move #N$08 pixels to the right.
  $F4D6,$02 Jump to #R$F4DA if the star is exactly at the edge of the screen.
  $F4D8,$02 Jump to #R$F4F8 if it hasn't gone off the edge.
N $F4DA The star has gone off the edge of the screen.
@ $F4DA label=MoveStars_Remove
  $F4DA,$02 Set the position to #N$00.
  $F4DC,$09 Clear the flag for this star, in *#R$BDDA@main(Projectiles_Flag).
  $F4E5,$04 Take one off *#R$B9D0@main(Projectile_Count).
  $F4E9,$02 Jump to #R$F4F8. This is a mistake, as #REGhl still points at
. *#R$B9D0@main(Projectile_Count), so the number of stars is replaced with the
. position of this one.
N $F4EB The star is going to the left.
@ $F4EB label=MoveStars_Left
  $F4EB,$08 Point #REGhl at the horizontal position of this star, starting from
. *#R$BDB4@main(Projectiles_Position).
  $F4F3,$03 Move #N$08 pixels to the left.
  $F4F6,$02 Jump to #R$F4DA if the star has gone off the edge of the screen.
N $F4F8 Move on to the next star.
@ $F4F8 label=MoveStars_Next
  $F4F8,$01 Store the new position.
  $F4F9,$03 Restore the address of the flag and the counter from the stack, and
. move on to the next flag.
  $F4FC,$02 Decrease the counter and loop back to #R$F4B9 until all of the stars
. have been moved.
N $F4FE Swap between the two frames, so that the stars spin.
  $F4FE,$03 Fetch *#R$F680.
  $F501,$02,b$01 Flip bit 0.
  $F503,$03 Write this back to *#R$F680.
N $F506 Draw all of the stars or fans, and test if they have hit the player.
@ $F506 label=DrawProjectiles
  $F506,$02 Set a counter for #N$03 projectiles.
  $F508,$03 Point #REGhl at the last flag in *#R$BDDA@main(Projectiles_Flag).
N $F50B Draw the next projectile.
@ $F50B label=DrawProjectiles_Loop
  $F50B,$02 Stash the counter and the address of the flag on the stack.
  $F50D,$05 Write the number of the projectile to
. *#R$B9CD@main(Projectile_Number).
  $F512,$04 Jump to #R$F566 if it isn't in use.
  $F516,$08 Point #REGhl at the horizontal position of this projectile, starting
. from *#R$BDB4@main(Projectiles_Position).
  $F51E,$01 Stash the address of the position on the stack.
  $F51F,$04 Write #N$00 to *#R$BE37@main(Projectile_HitFlag).
  $F523,$03 Call #R$F5D7.
  $F526,$01 Restore the address of the position from the stack.
  $F527,$06 Jump to #R$F566 if *#R$BE37@main(Projectile_HitFlag) shows that it
. has hit the player, as it isn't drawn again.
  $F52D,$07 Divide the horizontal position by #N$08 to make a column.
  $F534,$0C Look up the height in #R$6B00@main(Table_ScreenRows).
  $F540,$06 Add the column to the address of the row.
  $F546,$03 Fetch *#R$BDCF@main(Current_Bank).
  $F549,$03 Use the first screen.
  $F54C,$02,b$01 Keep only bit 3.
  $F54E,$02 Jump to #R$F553 if the first screen is showing.
  $F550,$03 Use the second screen instead.
N $F553 The screen has been chosen.
@ $F553 label=DrawProjectiles_Draw
  $F553,$02 Work out the screen address.
  $F555,$01 Stash the screen address on the stack.
  $F556,$0C Point #REGhl at the frame, by multiplying *#R$F680 by #N$08 and
. adding #R$DF4B.
  $F562,$01 Restore the screen address from the stack.
  $F563,$03 Call #R$F56C.
N $F566 Move on to the next projectile.
@ $F566 label=DrawProjectiles_Next
  $F566,$03 Restore the address of the flag and the counter from the stack, and
. move on to the next flag.
  $F569,$02 Decrease the counter and loop back to #R$F50B until they have all
. been drawn.
  $F56B,$01 Return.

c $F56C Draw Projectile
@ $F56C label=DrawProjectile
D $F56C Merges one of the frames at #R$DF4B with the screen.
R $F56C DE Screen address
R $F56C HL Address of the frame
E $F56C View the equivalent code in;
. #LIST
. { #YAKF$F19A }
. LIST#
  $F56C,$02 Set a counter for #N$08 rows of pixels.
N $F56E Draw one row.
@ $F56E label=DrawProjectile_Loop
  $F56E,$02 Merge the row with the screen.
  $F570,$01 Move on to the next row of the frame.
  $F571,$01 Write the result to the screen.
  $F572,$05 Move the screen address down one row, using
. #R$AB9B@main(NextPixelRow).
  $F577,$02 Decrease the row counter and loop back to #R$F56E until the
. projectile is drawn.
  $F579,$01 Return.

c $F57A Erase Projectiles
@ $F57A label=EraseProjectiles
D $F57A Puts back the backdrop behind each of the stars or fans.
  $F57A,$03 Point #REGhl at the last flag in *#R$BDDA@main(Projectiles_Flag).
  $F57D,$02 Set a counter for #N$03 projectiles.
N $F57F Erase the next projectile.
@ $F57F label=EraseProjectiles_Loop
  $F57F,$03 Stash the counter and the address of the flag on the stack, and turn
. the counter into the number of the projectile.
  $F582,$04 Jump to #R$F5D1 if it isn't in use.
  $F586,$08 Point #REGhl at the horizontal position of this projectile, starting
. from *#R$BDB4@main(Projectiles_Position).
  $F58E,$07 Divide the horizontal position by #N$08 to make a column.
  $F595,$0C Look up the height in #R$6B00@main(Table_ScreenRows).
  $F5A1,$06 Add the column to the address of the row.
  $F5A7,$03 Fetch *#R$BDCF@main(Current_Bank).
  $F5AA,$02,b$01 Keep only bit 3.
  $F5AC,$06 Use the first screen, which is #N$1300 bytes before the backdrop at
. #R$5B00@main(BackdropBuffer).
  $F5B2,$02 Jump to #R$F5BA if the first screen is showing.
  $F5B4,$06 Use the second screen instead, which is #N$9300 bytes before it.
N $F5BA The screen has been chosen.
@ $F5BA label=EraseProjectiles_Erase
  $F5BA,$04 Write the distance to *#R$BE35@main(Temporary_Value).
  $F5BE,$02 Work out the screen address.
  $F5C0,$02 Set a counter for #N$08 rows of pixels.
N $F5C2 Put back one row.
@ $F5C2 label=EraseProjectiles_Row
  $F5C2,$01 Stash the screen address on the stack.
  $F5C3,$06 Point #REGde at the same place in the backdrop.
  $F5C9,$01 Restore the screen address from the stack.
  $F5CA,$02 Copy one byte of the backdrop to the screen.
  $F5CC,$03 Call #R$AB9B@main(NextPixelRow).
  $F5CF,$02 Decrease the row counter and loop back to #R$F5C2 until the
. projectile is gone.
N $F5D1 Move on to the next projectile.
@ $F5D1 label=EraseProjectiles_Next
  $F5D1,$03 Restore the address of the flag and the counter from the stack, and
. move on to the next flag.
  $F5D4,$02 Decrease the counter and loop back to #R$F57F until they have all
. been erased.
  $F5D6,$01 Return.

c $F5D7 Test Projectile Hit
@ $F5D7 label=TestProjectileHit
D $F5D7 A projectile, or the end of a chain, has hit something if the screen
. there doesn't match the copy of the backdrop. The test is meant to add up
. #N$08 rows, but it adds the first one #N$08 times instead. That loses the top
. three bits of the byte, so it only notices a difference in the other five.
R $F5D7 HL Address of the position of the projectile
E $F5D7 View the equivalent code in;
. #LIST
. { #YAKF$EDD3 }
. { #YAKFTWO$BC7A }
. LIST#
  $F5D7,$05 Return if *#R$B9BF@main(Hit_Landed) shows that a hit has already
. landed.
  $F5DC,$05 Return if *#R$BDCB@main(Player_Energy) shows that the player has no
. energy left.
  $F5E1,$05 Return if *#R$BDCC@main(Opponent_Energy) shows that the opponent has
. no energy left.
  $F5E6,$03 Fetch the horizontal position into #REGc and the height into #REGa.
  $F5E9,$05 Write two less than the height to *#R$B9C2@main(HitMark_Height).
  $F5EE,$05 Copy the height to #REGhl.
  $F5F3,$04 Write the horizontal position to *#R$B9C1@main(HitMark_Position).
  $F5F7,$08 Divide the horizontal position by #N$08 to make a column.
  $F5FF,$0A Look up the height in #R$6B00@main(Table_ScreenRows), and add the
. column.
  $F609,$03 Fetch *#R$BDCF@main(Current_Bank).
  $F60C,$02,b$01 Keep only bit 3.
  $F60E,$06 Use the first screen, which is #N$1300 bytes before the backdrop at
. #R$5B00@main(BackdropBuffer).
  $F614,$02 Jump to #R$F61C if the first screen is showing.
  $F616,$06 Use the second screen instead, which is #N$9300 bytes before it.
N $F61C The screen has been chosen.
@ $F61C label=TestProjectileHit_AddUp
  $F61C,$04 Write the distance to *#R$BE35@main(Temporary_Value).
  $F620,$02 Work out the screen address.
  $F622,$07 Clear *#R$F67E and *#R$F67F.
  $F629,$02 Set a counter for #N$08 rows.
N $F62B Add up the bytes. This never moves down the screen, so it reads the same
. byte #N$08 times.
@ $F62B label=TestProjectileHit_AddUp_Loop
  $F62B,$01 Stash the screen address on the stack.
  $F62C,$07 Add the byte on the screen to *#R$F67E.
  $F633,$05 Point #REGhl at the same place in the backdrop.
  $F638,$07 Add the byte in the backdrop to *#R$F67F.
  $F63F,$01 Restore the screen address from the stack.
  $F640,$02 Decrease the counter and loop back to #R$F62B until it is zero.
  $F642,$05 Return if both totals are the same, as there is nothing there.
N $F647 Something is in the way, so the player has been hit.
  $F647,$05 Write #COLOUR$2F to *#R$B9C8@main(HitMark_Colour).
  $F64C,$06 Set *#R$BD94@main(Fighters_Hit) for the player, and
. *#R$B9BF@main(Hit_Landed).
  $F652,$04 Clear *#R$BD95@main for the opponent.
  $F656,$0B Clear the flag for this projectile, in
. *#R$BDDA@main(Projectiles_Flag).
  $F661,$08 Write #N$01 to *#R$EE9E, to pull back the chain, and
. *#R$BE37@main(Projectile_HitFlag).
  $F669,$04 Take one off *#R$B9D0@main(Projectile_Count).
  $F66D,$05 Write #N$0A to *#R$F67D.
  $F672,$03 Fetch *#R$B9E2@main(Random_Number).
  $F675,$02,b$01 Keep only bits 0-2.
  $F677,$02,b$01 Set bits 0-1, which leaves either #N$03 or #N$07.
  $F679,$03 Write this to *#R$BD98@main(Fighters_ShakeTimer), to make the player
. shake.
  $F67C,$01 Return.

g $F67D Projectile Variables
@ $F67D label=Chain_HitDelay
D $F67D These are used to draw the stars and fans, and to test if they or the
. chain have hit the player.
  $F67D,$01 How long to wait before the chain can hit the player again.
@ $F67E label=Projectile_ScreenTotal
  $F67E,$01 Total of the bytes on the screen.
@ $F67F label=Projectile_BackdropTotal
  $F67F,$01 Total of the bytes in the backdrop.
@ $F680 label=Projectile_Frame
  $F680,$01 The frame to draw from #R$DF4B.
  $F681,$06 Unused.

c $F687 Wait For Key Press
@ $F687 label=WaitForKeyPress
D $F687 Checks each key in turn until one is pressed.
R $F687 O:D Bit for the key
R $F687 O:E Keyboard row
E $F687 View the equivalent code in;
. #LIST
. { #YAKF$B8A7 }
. LIST#
  $F687,$02 Start with the row for the keys from SPACE to B.
  $F689,$02 Set a counter for #N$08 rows.
N $F68B Test the next row.
@ $F68B label=WaitForKeyPress_Row
  $F68B,$02 Start with bit 0.
  $F68D,$02 Set a counter for #N$05 keys.
N $F68F Test the next key.
@ $F68F label=WaitForKeyPress_Key
  $F68F,$03 Read this row of the keyboard.
  $F692,$02 Return if this key is pressed.
  $F694,$01 Clear the carry flag, which makes no difference.
  $F695,$02 Move on to the bit for the next key.
  $F697,$03 Decrease the key counter and loop back to #R$F68F until the row is
. done.
  $F69A,$02 Move on to the next row.
  $F69C,$02 Decrease the row counter and loop back to #R$F68B until every row is
. done.
  $F69E,$02 Jump to #R$F687, to start again.

g $F6A0 Attack Swap Delay
@ $F6A0 label=Attack_SwapDelay
D $F6A0 How long to wait before SPACE can swap between punching and kicking
. again.
  $F6A0,$01

c $F6A1 Get Pressed Key
@ $F6A1 label=GetPressedKey
D $F6A1 Finds the first key which is pressed, and looks it up in #R$F6CC.
R $F6A1 O:A Character, or #N$00 if nothing is pressed
E $F6A1 View the equivalent code in;
. #LIST
. { #YAKF$B8A7 }
. LIST#
  $F6A1,$02 Start with the row for the keys from SPACE to B.
  $F6A3,$02 Start from the beginning of the table.
N $F6A5 Test the next row.
@ $F6A5 label=GetPressedKey_Row
  $F6A5,$01 Stash the row on the stack.
  $F6A6,$02 Read this row of the keyboard.
  $F6A8,$02,b$01 Keep only bits 0-4.
  $F6AA,$04 Jump to #R$F6B8 if any of the keys are pressed.
  $F6AE,$04 Move on by #N$05 entries in the table.
  $F6B2,$04 Restore the row from the stack, and loop back to #R$F6A5 until every
. row is done.
  $F6B6,$01 Return #N($00), as nothing is pressed.
  $F6B7,$01 Return.
N $F6B8 A key is pressed, so find out which one it is.
@ $F6B8 label=GetPressedKey_FindKey
  $F6B8,$02 Start one before the first key in the row.
N $F6BA Look for the first reset bit.
@ $F6BA label=GetPressedKey_FindKey_Loop
  $F6BA,$01 Count this key.
  $F6BB,$04 Loop back to #R$F6BA if this isn't the key.
  $F6BF,$02 Add the first entry for this row.
  $F6C1,$01 Take the row off the stack, as it isn't needed.
  $F6C2,$07 Point #REGhl at the entry in #R$F6CC.
  $F6C9,$02 Fetch the character, and reset the zero flag.
  $F6CB,$01 Return.

t $F6CC Table: Key Names
@ $F6CC label=Table_KeyNames
D $F6CC The character for each key, with #N$05 keys in each row of the
. keyboard. The rows start with the one from SPACE to B. The keys which can't
. be chosen have a number from #N$01 to #N$04 instead.
B $F6CC,$01 SPACE.
B $F6CD,$01 SYMBOL SHIFT.
  $F6CE,$03 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$03)))(key-names-1)
B $F6D1,$01 ENTER.
  $F6D2,$04 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$04)))(key-names-2)
  $F6D6,$05 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$05)))(key-names-3)
  $F6DB,$05 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$05)))(key-names-4)
  $F6E0,$05 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$05)))(key-names-5)
  $F6E5,$05 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$05)))(key-names-6)
  $F6EA,$05 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$05)))(key-names-7)
B $F6EF,$01 CAPS SHIFT.
  $F6F0,$04 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$04)))(key-names-8)

g $F6F4 Chosen Keys
@ $F6F4 label=Chosen_Keys
D $F6F4 The keys chosen so far in #R$F7F8, starting with fire. This is used to
. stop the same key being chosen twice.
  $F6F4,$09

w $F6FD Table: Direction Names
@ $F6FD label=Table_DirectionNames
D $F6FD The address of the name of each control in #R$F70F, starting with
. fire.
  $F6FD,$12,$02

t $F70F Messages: Redefine Keys
@ $F70F label=Messages_RedefineKeys
D $F70F Everything which is printed while the keys are being redefined.
E $F70F View the equivalent data in;
. #LIST
. { #YAKF$AD42 }
. LIST#
B $F70F,$02 Row and column.
  $F711,$0E #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0E)))(redefine-1)
B $F71F,$01 Terminator.
B $F720,$02 Row and column.
  $F722,$0A #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0A)))(redefine-2)
B $F72C,$01 Terminator.
B $F72D,$02 Row and column.
  $F72F,$0A #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0A)))(redefine-3)
B $F739,$01 Terminator.
B $F73A,$02 Row and column.
  $F73C,$0A #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0A)))(redefine-4)
B $F746,$01 Terminator.
B $F747,$02 Row and column.
  $F749,$0A #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0A)))(redefine-5)
B $F753,$01 Terminator.
B $F754,$02 Row and column.
  $F756,$0A #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0A)))(redefine-6)
B $F760,$01 Terminator.
B $F761,$02 Row and column.
  $F763,$0A #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0A)))(redefine-7)
B $F76D,$01 Terminator.
B $F76E,$02 Row and column.
  $F770,$0A #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0A)))(redefine-8)
B $F77A,$01 Terminator.
B $F77B,$02 Row and column.
  $F77D,$0A #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0A)))(redefine-9)
B $F787,$01 Terminator.
B $F788,$02 Row and column.
  $F78A,$0A #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0A)))(redefine-10)
B $F794,$01 Terminator.
B $F795,$02 Row and column.
  $F797,$0E #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0E)))(redefine-11)
B $F7A5,$01 Terminator.
B $F7A6,$02 Row and column.
  $F7A8,$0E #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0E)))(redefine-12)
B $F7B6,$01 Terminator.
B $F7B7,$02 Row and column.
  $F7B9,$0E #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0E)))(redefine-13)
B $F7C7,$01 Terminator.
B $F7C8,$02 Row and column.
  $F7CA,$0E #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0E)))(redefine-14)
B $F7D8,$01 Terminator.
B $F7D9,$02 Row and column.
  $F7DB,$0E #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$0E)))(redefine-15)
B $F7E9,$01 Terminator.

t $F7EA Message: Chosen Key
@ $F7EA label=Message_ChosenKey
D $F7EA Prints a key next to the name of its control. #R$F7F8 writes the row and
. the character here.
B $F7EA,$02 Row and column.
@ $F7EC label=Message_ChosenKey_Character
  $F7EC,$01 #FONT#($F9FB,attr=$47,chars=$00(#STR(#PC,$04,$01)))(key-1)
B $F7ED,$01 Terminator.

w $F7EE Table: Key Errors
@ $F7EE label=Table_KeyErrors
D $F7EE Addresses of messages in #R$F70F. The first four are for SPACE, SYMBOL
. SHIFT, ENTER and CAPS SHIFT.
  $F7EE,$0A,$02

c $F7F8 Redefine Keys
@ $F7F8 label=RedefineKeys
D $F7F8 Asks for a key for each of the eight directions and then for the fire
. button, and changes #R$DF83 to use them.
E $F7F8 View the equivalent code in;
. #LIST
. { #YAKF$B822 }
. LIST#
N $F7F8 #UDGTABLE
. { #BOOT#SIM(start=$F7F8,stop=$F828,execint=$01)#SCR$02(redefine-keys)#POPS }
. UDGTABLE#
  $F7F8,$03 Call #R$AAAF@main(WipeScreen).
  $F7FB,$05 Write row #N$14 to *#R$F7EA, which is two rows above the first key.
  $F800,$06 Alter #R$AB53@main(PrintText_Screen) so that
. #R$AB40@main(PrintText) prints on the first screen.
  $F806,$0D Clear all #N$09 keys at #R$F6F4.
  $F813,$06 Print "PRESS KEY FOR" from #R$F70F, using #R$AB40@main(PrintText).
  $F819,$02 Set a counter for #N$09 controls, starting with up left.
N $F81B Ask for the next key.
@ $F81B label=RedefineKeys_NextControl
  $F81B,$01 Stash the control counter on the stack.
  $F81C,$05 Move the row at *#R$F7EA to the next line, which is two rows lower.
N $F821 Wait for a key.
@ $F821 label=RedefineKeys_GetKey
  $F821,$04 Keep the number of the control in *#R$BE37@main(Projectile_HitFlag).
  $F825,$03 Call #R$F8A1.
  $F828,$03 Call #R$F687.
  $F82B,$04 Keep the bit and the keyboard row in *#R$BE35@main(Temporary_Value).
  $F82F,$05 Call #R$F6A1, and jump back to #R$F821 if the key has already been
. let go.
  $F834,$04 Jump to #R$F841 if this isn't SPACE, SYMBOL SHIFT, ENTER or CAPS
. SHIFT.
N $F838 These keys have other jobs, so they can't be used.
  $F838,$03 Call #R$F8B1.
  $F83B,$04 Fetch the number of the control from
. *#R$BE37@main(Projectile_HitFlag).
  $F83F,$02 Jump to #R$F821, to ask for a key again.
N $F841 Test if the key has already been chosen for another control.
@ $F841 label=RedefineKeys_TestUsed
  $F841,$0A Jump to #R$F856 if the key isn't at #R$F6F4.
  $F84B,$05 Call #R$F8B1 with reason #N$05.
  $F850,$04 Fetch the number of the control from
. *#R$BE37@main(Projectile_HitFlag).
  $F854,$02 Jump to #R$F821, to ask for a key again.
N $F856 The key can be used, so keep it and print it.
@ $F856 label=RedefineKeys_UseKey
  $F856,$01 Switch to the shadow #REGaf register, to keep the character.
  $F857,$04 Fetch the number of the control from
. *#R$BE37@main(Projectile_HitFlag).
  $F85B,$01 Switch back to the character.
  $F85C,$08 Point #REGhl at the entry for this control in #R$F6F4.
  $F864,$01 Store the character.
  $F865,$03 Write the character to *#R$F7EC.
  $F868,$06 Print it with #R$F7EA, using #R$AB40@main(PrintText).
N $F86E Change the control.
  $F86E,$04 Fetch the number of the control from
. *#R$BE37@main(Projectile_HitFlag).
  $F872,$0B Point #REGhl at #R$DF83, plus two bytes for each control which has
. already been done.
  $F87D,$01 Test if this is the first control.
  $F87E,$04 Fetch the bit and the keyboard row from
. *#R$BE35@main(Temporary_Value).
  $F882,$02 Jump to #R$F88B if this is the first control.
N $F884 Every control after the first has its row and then its bit.
  $F884,$02 Skip the type of jump and the bit for the first control.
  $F886,$01 Store the row.
  $F887,$02 Store the bit.
  $F889,$02 Jump to #R$F890.
N $F88B The first control has the type of jump between its row and its bit.
@ $F88B label=RedefineKeys_FirstControl
  $F88B,$02 Store the row.
  $F88D,$03 Store the bit.
N $F890 Wait for a moment, so that the same key isn't read again straight away.
@ $F890 label=RedefineKeys_Pause
  $F890,$02 Set a counter for #N$1E frames.
N $F892 Wait for the next frame.
@ $F892 label=RedefineKeys_Pause_Loop
  $F892,$03 Decrease the counter and loop back to #R$F892 until the time is up.
  $F895,$03 Restore the control counter from the stack, and loop back to #R$F81B
. until every control has a key.
N $F898 All of the keys have been chosen, so leave them on the screen for about
. two seconds.
  $F898,$02 Set a counter for #N$64 frames.
N $F89A Wait for the next frame.
@ $F89A label=RedefineKeys_Finish_Loop
  $F89A,$03 Decrease the counter and loop back to #R$F89A until the time is up.
  $F89D,$03 Call #R$AAAF@main(WipeScreen).
  $F8A0,$01 Return.

c $F8A1 Print Direction Name
@ $F8A1 label=PrintDirectionName
D $F8A1 Prints the name of the control which is being redefined.
R $F8A1 B Number of the control, from #N$01 for fire to #N$09 for up left
  $F8A1,$0D Fetch the address of the name from #R$F6FD.
  $F8AE,$03 Jump to #R$AB40@main(PrintText) to print it.

c $F8B1 Print Key Error
@ $F8B1 label=PrintKeyError
D $F8B1 Tells the player why they can't use a key, makes a buzz and then asks
. for a key again.
R $F8B1 A Reason, which is #N$01 to #N$04 for a key with another job or #N$05 for one which has already been chosen
N $F8B1 #UDGTABLE
. { #BOOT#SIM(start=$F7F8,stop=$F828,execint=$01)#SIM(start=$F8B1,stop=$F8C1,a=$05)#SCR$02(key-error)#POPS }
. UDGTABLE#
  $F8B1,$0D Fetch the address of the message from #R$F7EE.
  $F8BE,$03 Call #R$AB40@main(PrintText).
N $F8C1 Make a low buzz, which also leaves the message on the screen for a
. moment.
N $F8C1 #HTML(#AUDIO0(key-error.wav)(#INCLUDE(KeyError)))
  $F8C1,$03 Set #REGc to flip the speaker #N$0E times, and #REGb to do this
. once.
  $F8C4,$02 Start with the speaker on.
N $F8C6 Flip the speaker.
@ $F8C6 label=PrintKeyError_Buzz
  $F8C6,$01 Fetch the last value sent to the speaker.
  $F8C7,$02,b$01 Flip the speaker bit.
  $F8C9,$01 Keep the new value.
  $F8CA,$02 Send it to the speaker.
  $F8CC,$01 Stash the counters on the stack.
  $F8CD,$02 Set #REGb to #N($FA), but nothing uses this.
  $F8CF,$03 Set the length of the wait, which sets the pitch.
N $F8D2 Wait for a moment.
@ $F8D2 label=PrintKeyError_Wait
  $F8D2,$03 Decrease #REGe and loop back to #R$F8D2 until it is zero.
  $F8D5,$03 Decrease #REGd and loop back to #R$F8D2 until it is zero.
  $F8D8,$01 Restore the counters from the stack.
  $F8D9,$03 Decrease the counter and loop back to #R$F8C6 until the buzz is
. over.
  $F8DC,$02 Decrease #REGb, which ends the loop.
N $F8DE Put back the usual message.
  $F8DE,$06 Print "PRESS KEY FOR" from #R$F70F, using #R$AB40@main(PrintText).

c $F8E4 Update High Score
@ $F8E4 label=UpdateHighScore
D $F8E4 Copies the score of the current player to the high score if it is
. higher.
E $F8E4 View the equivalent code in;
. #LIST
. { #YAKF$7635 }
. { #YAKFTWO$D06D }
. LIST#
  $F8E4,$09 Point #REGhl at the score for player one, in
. #R$BE39@main(Messages_Scores), and jump to #R$F8F0 if
. *#R$BDBC@main(Current_Player) shows that they are playing.
  $F8ED,$03 Point #REGhl at the score for player two.
N $F8F0 Test if this is a new high score.
@ $F8F0 label=UpdateHighScore_Test
  $F8F0,$03 Point #REGde at the high score, which is also in
. #R$BE39@main(Messages_Scores).
  $F8F3,$01 Stash the address of the player's score on the stack.
  $F8F4,$03 Call #R$F902.
  $F8F7,$01 Restore the address of the player's score from the stack.
  $F8F8,$01 Return if the high score isn't lower than the player's score.
N $F8F9 The player has beaten it.
  $F8F9,$03 Point #REGde at the high score.
  $F8FC,$05 Copy the #N$08 digits of the player's score to it.
  $F901,$01 Return.

c $F902 Compare Scores
@ $F902 label=CompareScores
D $F902 Compares two scores, which are stored as #N$08 digits of text.
R $F902 DE Address of the first score
R $F902 HL Address of the second score
R $F902 O:F Carry flag set if the first score is lower than the second
  $F902,$02 Set a counter for #N$08 digits.
N $F904 Compare the next digit, starting with the highest.
@ $F904 label=CompareScores_Loop
  $F904,$03 Return if the digits are different. The carry flag is set if the
. score at #REGde is lower.
  $F907,$02 Move on to the next digit of both scores.
  $F909,$02 Decrease the counter and loop back to #R$F904 until every digit has
. been compared.
N $F90B The scores are the same.
  $F90B,$01 Reset the carry flag.
  $F90C,$01 Return.

c $F90D Enter High Scores
@ $F90D label=EnterHighScores
D $F90D Gives each player a chance to enter their name in the high score table.
  $F90D,$03 Fetch *#R$BDCF@main(Current_Bank).
  $F910,$02,b$01 Keep only bit 3.
  $F912,$02 Jump to #R$F91C if the first screen is showing.
  $F914,$03 Call #R$AAE9@main(WipeSecondScreen).
  $F917,$03 Call #R$AACE@main(ClearScreen).
  $F91A,$02 Jump to #R$F91F.
N $F91C The first screen is showing.
@ $F91C label=EnterHighScores_WipeFirst
  $F91C,$03 Call #R$AAAF@main(WipeScreen).
N $F91F Test the score for each player.
@ $F91F label=EnterHighScores_Players
  $F91F,$05 Write #N$01 to *#R$B9D6@main(Controls_NameEntry), so that SPACE
. doesn't draw the attack icon.
  $F924,$06 Write the address of the score for player one, in
. #R$BE39@main(Messages_Scores), to *#R$FA79.
  $F92A,$03 Call #R$F940.
  $F92D,$06 Do the same with the score for player two.
  $F933,$03 Call #R$F940.
N $F936 Leave the table on the screen for about four seconds.
  $F936,$02 Set a counter for #N$C8 frames.
N $F938 Wait for the next frame.
@ $F938 label=EnterHighScores_Wait
  $F938,$03 Decrease the counter and loop back to #R$F938 until the time is up.
  $F93B,$04 Write #N$00 to *#R$B9D6@main(Controls_NameEntry).
  $F93F,$01 Return.

c $F940 Enter High Score
@ $F940 label=EnterHighScore
D $F940 Puts a score in the high score table if it is high enough, then lets the
. player enter their name. The lowest entry has a score of #N($01), so a score
. of zero never gets in.
N $F940 #UDGTABLE
. { #BOOT#SIM(start=$B34C,stop=$B377)#POKES$BE41,$33;$BE42,$32#SIM(start=$F91F,stop=$F9D6,execint=$01)#SCR$02(enter-high-score)#POPS }
. UDGTABLE#
  $F940,$02 Set a counter for #N$08 entries in the table.
N $F942 Compare the score with the next entry, starting at the bottom of the
. table.
@ $F942 label=EnterHighScore_TestEntry
  $F942,$01 Stash the entry counter on the stack.
  $F943,$0C Point #REGhl at this entry in #R$DE1C.
  $F94F,$01 Stash this address on the stack.
  $F950,$03 Fetch the address of the name.
  $F953,$04 Write it to *#R$FA77.
  $F957,$07 Write the address of the score, which is #N$10 bytes further on, to
. *#R$FA75. Nothing reads this.
  $F95E,$01 Move the address of the score to #REGde.
  $F95F,$03 Fetch the address of the player's score from *#R$FA79.
  $F962,$03 Call #R$F902.
  $F965,$01 Restore the address from the stack.
  $F966,$02 Jump to #R$F989 if the player hasn't beaten this entry.
N $F968 The player has beaten this entry, so move it down one place. The bottom
. entry goes to #R$DDFF, which drops it from the table.
  $F968,$05 Fetch the address of the entry below this one.
  $F96D,$08 Copy the #N$0D letters of the name.
  $F975,$04 Skip the new position after the name.
  $F979,$03 Skip it in the entry below as well.
  $F97C,$05 Copy the #N$08 digits of the score.
  $F981,$03 Restore the entry counter from the stack, and loop back to #R$F942
. until every entry has been compared.
N $F984 The player has beaten everybody.
  $F984,$03 Point #REGde at the name at the top of the table.
  $F987,$02 Jump to #R$F993.
N $F989 The player goes in the place below this entry.
@ $F989 label=EnterHighScore_FindPlace
  $F989,$01 Take the entry counter off the stack, as it isn't needed.
  $F98A,$06 Fetch the address of the entry below, which is the entry before this
. one in #R$DE1C.
  $F990,$03 Return if there isn't one, as the score is too low for the table.
. The bytes before the first entry are zero for this test.
N $F993 Put the score in the table, with a blank name.
@ $F993 label=EnterHighScore_NewEntry
  $F993,$02 Set a counter for #N$0D letters.
  $F995,$02 Set #REGa to "=", which is drawn as a space.
  $F997,$01 Stash the address of the name on the stack.
N $F998 Clear the next letter.
@ $F998 label=EnterHighScore_ClearName
  $F998,$04 Write the space, and loop back to #R$F998 until the name is blank.
  $F99C,$03 Skip the new position after the name.
  $F99F,$03 Fetch the address of the player's score from *#R$FA79.
  $F9A2,$05 Copy the #N$08 digits of the score.
  $F9A7,$04 Restore the address of the name from the stack, and write it to
. *#R$FA77.
  $F9AB,$07 Write the address of the score to *#R$FA75. Nothing reads this.
  $F9B2,$03 Point #REGhl back at the name.
  $F9B5,$05 Copy the column of the name to *#R$FA72.
  $F9BA,$05 Copy the row of the name to *#R$FA71.
  $F9BF,$05 Write "<" to *#R$FA73, which is drawn as "END".
N $F9C4 Show the table.
  $F9C4,$03 Call #R$AACE@main(ClearScreen).
  $F9C7,$03 Call #R$B009@main(ShowMainScreen).
  $F9CA,$03 Call #R$AA54@main(PrintHighScoreTable).
  $F9CD,$02 Set a counter for #N$0D letters.
N $F9CF Choose the next letter.
@ $F9CF label=EnterHighScore_NextLetter
  $F9CF,$01 Stash the letter counter on the stack.
N $F9D0 Left and right change the letter, and the fire button picks it.
@ $F9D0 label=EnterHighScore_Loop
  $F9D0,$06 Print the letter at #R$FA71, using #R$AB40@main(PrintText).
  $F9D6,$03 Call #R$FA60.
  $F9D9,$03 Call #R$F195.
  $F9DC,$05 Call #R$FA55 if right is pressed.
  $F9E1,$05 Call #R$FA66 if left is pressed.
  $F9E6,$06 Jump to #R$F9D0 if *#R$BD83@main(Controls_Fire) shows that the fire
. button isn't pressed.
  $F9EC,$03 Fetch the address of this letter in the table from *#R$FA77.
  $F9EF,$07 Jump to #R$FA27 if the letter at *#R$FA73 isn't "?", which is drawn
. as an arrow pointing back.
N $F9F6 Go back to the last letter.
  $F9F6,$05 Write "=" to *#R$FA73.
  $F9FB,$06 Print this at #R$FA71 to clear the arrow, using
. #R$AB40@main(PrintText).
  $FA01,$03 Fetch the letter counter, but leave it on the stack.
  $FA04,$04 Jump to #R$FA12 if there is a letter to go back to.
N $FA08 This is the first letter, so there is nothing to go back to.
  $FA08,$03 Call #R$FA60.
  $FA0B,$05 Write "<" to *#R$FA73, which is drawn as "END".
  $FA10,$02 Jump to #R$F9D0.
N $FA12 Take back one letter. It isn't cleared from the table, so if the player
. chooses "END" now it comes back the next time that the table is printed.
@ $FA12 label=EnterHighScore_GoBack
  $FA12,$03 Add one to the letter counter on the stack.
  $FA15,$07 Move *#R$FA77 back to the last letter.
  $FA1C,$04 Move the column at *#R$FA72 back as well.
  $FA20,$05 Write "<" to *#R$FA73, which is drawn as "END".
  $FA25,$02 Jump to #R$F9D0.
N $FA27 Test if the player has finished.
@ $FA27 label=EnterHighScore_TestEnd
  $FA27,$04 Jump to #R$FA39 if the letter isn't "END".
  $FA2B,$01 Take the letter counter off the stack, as it isn't needed.
  $FA2C,$05 Write "=" to *#R$FA73.
  $FA31,$06 Print this at #R$FA71 to clear "END", using #R$AB40@main(PrintText).
  $FA37,$02 Jump to #R$FA4F.
N $FA39 The player has picked a letter.
@ $FA39 label=EnterHighScore_StoreLetter
  $FA39,$01 Store it in the table.
  $FA3A,$04 Move *#R$FA77 on to the next letter.
  $FA3E,$04 Move the column at *#R$FA72 on as well.
  $FA42,$05 Write "<" to *#R$FA73, which is drawn as "END".
  $FA47,$03 Call #R$FA4F, so that the fire button isn't read again straight
. away.
  $FA4A,$05 Restore the letter counter from the stack, and loop back to #R$F9CF
. until the name is full.
N $FA4F Wait for about a second.
@ $FA4F label=EnterHighScore_Wait
  $FA4F,$02 Set a counter for #N$32 frames.
N $FA51 Wait for the next frame.
@ $FA51 label=EnterHighScore_Wait_Loop
  $FA51,$03 Decrease the counter and loop back to #R$FA51 until the time is up.
  $FA54,$01 Return.

c $FA55 Next Letter
@ $FA55 label=NextLetter
D $FA55 Changes the letter when right is pressed in #R$F940.
  $FA55,$04 Add one to the letter at *#R$FA73.
  $FA59,$04 Return if it isn't past "Z".
  $FA5D,$02 Go back to the first one, which is "<".
  $FA5F,$01 Return.

c $FA60 Pause Name Entry
@ $FA60 label=PauseNameEntry
D $FA60 Slows down #R$F940, so that the letters don't change too quickly.
  $FA60,$02 Set a counter for #N$05 frames.
N $FA62 Wait for the next frame.
@ $FA62 label=PauseNameEntry_Loop
  $FA62,$03 Decrease the counter and loop back to #R$FA62 until the time is up.
  $FA65,$01 Return.

c $FA66 Previous Letter
@ $FA66 label=PreviousLetter
D $FA66 Changes the letter when left is pressed in #R$F940.
  $FA66,$04 Take one off the letter at *#R$FA73.
  $FA6A,$04 Return if it isn't before "<".
  $FA6E,$02 Go on to the last one, which is "Z".
  $FA70,$01 Return.

g $FA71 Name Entry Variables
@ $FA71 label=NameEntry_Cursor
D $FA71 The first #N$04 bytes are a message, which #R$F940 prints to show the
. letter being chosen.
  $FA71,$01 Row.
@ $FA72 label=NameEntry_Column
  $FA72,$01 Column.
@ $FA73 label=NameEntry_Letter
  $FA73,$01 The letter, from "<" to "Z". Four of these are drawn as something
. else: "<" is "END", ">" is a full stop, "?" is an arrow pointing back and "@"
. is a dash.
  $FA74,$01 Terminator.
@ $FA75 label=NameEntry_ScoreAddress
W $FA75,$02 Address of the score in the table, but nothing reads this.
@ $FA77 label=NameEntry_LetterAddress
W $FA77,$02 Address of the letter in the table.
@ $FA79 label=NameEntry_PlayerScore
W $FA79,$02 Address of the score for this player.

b $FA7B Font
@ $FA7B label=Font
D $FA7B The characters run from "0" to "[", which is drawn as a registered
. trademark sign.
  $FA7B,$08 #N((#PC-$FA7B)/$08+$30): #UDG(#PC)
L $FA7B,$08,$2C

b $FBDB Graphics: Attack Icons
@ $FBDB label=Graphics_AttackIcons
D $FBDB Shows whether the fire button will punch or kick.
E $FBDB View the equivalent data in;
. #LIST
. { #YAKF$7B90 }
. LIST#
  $FBDB,$40,$04 #UDGARRAY$04,$47,,$04($FBDB-$FBFE-$01-$20)(attack-1)
  $FC1B,$40,$04 #UDGARRAY$04,$47,,$04($FC1B-$FC3E-$01-$20)(attack-2)

u $FC5B
B $FC5B,$03A5,$10
