; Copyright Imagine Software 1986, Konami, 2027 ArcadeGeek LTD.
; This is RAM bank 0, which is paged in at $C000.

> $C000 @org=$C000
> $C000 @writer=:linking.YieArKungFuAsmWriter
> $C000 @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK:#MAP({ink})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER:#MAP({paper})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $C000 @expand=#DEF(#POKE()(anchor,text) #YAKFPOKE($anchor)($text))
> $C000 @remote=main:$AA99
> $C000 @remote=main:$B88C
> $C000 @remote=main:$B8C2
> $C000 @remote=main:$B94A
> $C000 @remote=main:$B958
> $C000 @remote=main:$B9AB
> $C000 @remote=main:$B9BB,$B9BC,$B9BD,$B9BE,$B9BF,$B9C0,$B9C1,$B9C2,$B9C3,$B9C7,$B9C8,$B9CB
> $C000 @remote=main:$B9D2,$B9E2,$B9E5,$BA0C
> $C000 @remote=main:$BAB7,$BACC
> $C000 @remote=main:$BD82,$BD8E,$BD92,$BD94,$BD98,$BDA1,$BDA9,$BDAA,$BDBA,$BDBC,$BDC6,$BDCB,$BDCC,$BDCD
> $C000 @remote=main:$BDD8,$BE35
> $C000 @remote=bank7:$E4C5
> $C000 @remote=bank7:$E4F1
> $C000 @remote=bank7:$E524
> $C000 @remote=bank7:$E540
> $C000 @remote=bank7:$E55C
> $C000 @remote=bank7:$E578
> $C000 @remote=bank7:$E5C2
> $C000 @remote=bank7:$E5FA
> $C000 @remote=bank7:$E64C
> $C000 @remote=bank7:$E677
> $C000 @remote=bank7:$E6A2
> $C000 @remote=bank7:$E747
> $C000 @remote=bank7:$E772
> $C000 @remote=bank7:$E7AA
> $C000 @remote=bank7:$E7D5
> $C000 @remote=bank7:$E879
> $C000 @remote=bank7:$E91C
> $C000 @remote=bank7:$E939
> $C000 @remote=bank7:$E94B
> $C000 @remote=bank7:$E9A7
> $C000 @remote=bank7:$EA03
> $C000 @remote=bank7:$EAD3
> $C000 @remote=bank7:$EAE9
> $C000 @remote=bank7:$EAFC
> $C000 @remote=bank7:$EB0F
> $C000 @remote=bank7:$EB22
> $C000 @remote=bank7:$EB38
> $C000 @remote=bank7:$EB4B
> $C000 @remote=bank7:$EB5E
> $C000 @remote=bank7:$EBE3
> $C000 @remote=bank7:$EC00
> $C000 @remote=bank7:$EC13
> $C000 @remote=bank7:$ED00
> $C000 @remote=bank7:$ED13
> $C000 @remote=bank7:$ED37
> $C000 @remote=bank7:$ED4D
> $C000 @remote=bank7:$EDB8
> $C000 @remote=bank7:$EDCB
> $C000 @remote=bank7:$EDDE
> $C000 @remote=bank7:$EDF1
> $C000 @remote=bank7:$EE04
> $C000 @remote=bank7:$EE17

c $C000 Test Hits
@ $C000 label=TestHits
D $C000 Tests if any of the attacks in this step have landed. An attack is a
. single point, and it has to touch a solid part of the other fighter.
E $C000 View the equivalent code in;
. #LIST
. { #YAKF$EDD3 }
. LIST#
  $C000,$07 Jump to #R$B8C2@main(ShowHitMark) if *#R$B9BF@main(Hit_Landed) shows
. that a star, a fan or the chain has just hit the player.
  $C007,$03 Point #REGhl at the flag for the last fighter in
. *#R$BA0C@main(Fighters_AttackFlag).
  $C00A,$05 Return if *#R$AFC1@main(Fighter_Defeated) shows that the fight has
. been won.
  $C00F,$02 Set a counter for #N$04 fighters, finishing with the player.
N $C011 Test the next fighter.
@ $C011 label=TestHits_Loop
  $C011,$02 Stash the fighter counter and the address of the flag on the stack.
  $C013,$07 Clear the flag, and call #R$C027 if it shows that this fighter is
. attacking.
  $C01A,$03 Restore the address of the flag and the counter from the stack, and
. move on to the flag before.
  $C01D,$02 Decrease the counter and loop back to #R$C011 until all of the
. fighters have been tested.
  $C01F,$07 Jump to #R$B8C2@main(ShowHitMark) if *#R$B9BF@main(Hit_Landed) shows
. that a hit has landed.
  $C026,$01 Return.

c $C027 Test Opponent Attack
@ $C027 label=TestOpponentAttack
D $C027 Tests if an attack by an opponent hits the player.
R $C027 B One more than the number of the fighter
E $C027 View the equivalent code in;
. #LIST
. { #YAKF$EDD3 }
. { #YAKFTWO$C428 }
. LIST#
  $C027,$05 Jump to #R$C1D9 if this is the player.
  $C02C,$01 Switch to the shadow #REGaf register, to keep the number of the
. fighter.
  $C02D,$05 Return if *#R$BDCB@main(Player_Energy) shows that the player has no
. energy left.
  $C032,$01 Switch back to the number of the fighter.
  $C033,$03 Copy the number of the fighter to #REGhl.
  $C036,$03 Write it to *#R$BDBA@main(Current_Fighter).
  $C039,$08 Jump to #R$C043 if *#R$B9C3@main(Fighters_HitDelay) shows that this
. fighter doesn't have to wait.
N $C041 The fighter has landed a hit recently, so they can't land another one
. yet.
  $C041,$01 Take one off the delay.
  $C042,$01 Return.
N $C043 Work out where the attack lands.
@ $C043 label=TestOpponentAttack_FindAttack
  $C043,$05 Return if *#R$B9BF@main(Hit_Landed) shows that somebody else has
. just hit the player.
  $C048,$03 Call #R$C18B.
  $C04B,$10 Point #REGhl at the entry in #R$C3C6 for this attack, from
. *#R$B895@main(Fighters_AttackNumber).
  $C05B,$01 Stash this address on the stack.
  $C05C,$03 Call #R$B958@main(GetFighterDirection).
  $C05F,$01 Restore the address from the stack.
  $C060,$02 Jump to #R$C064 if the attacker is facing right.
  $C062,$02 Move on to the second half of the entry, for facing left.
N $C064 Test if the attack is level with the player from side to side.
@ $C064 label=TestOpponentAttack_TestAcross
  $C064,$03 Keep the address of the entry in *#R$BE35@main(Temporary_Value).
  $C067,$08 Add the distance from the entry to the position in
. *#R$B9BC@main(Opponent_HitPosition), and write it to *#R$C3C4.
  $C06F,$03 Point #REGhl at the frame for the player, from
. *#R$BDA1@main(Fighters_Frame).
  $C072,$03 Fetch the position of the player from
. *#R$B9BB@main(Player_HitPosition).
  $C075,$07 Fetch the width of the frame, and multiply it by #N$08 to turn it
. into pixels.
  $C07C,$01 Keep the position of the player in #REGe.
  $C07D,$04 Write the width to *#R$B9C0@main(Hit_FrameWidth).
  $C081,$03 Test a single pixel, at the position of the attack.
  $C084,$04 Call #R$B88C@main(TestOverlap), and return if the attack doesn't
. reach the player.
  $C088,$04 Work out how far across the frame the attack is, and return if it is
. before the start.
N $C08C Find the column and the pixel in the frame.
  $C08C,$02,b$01 Keep only bits 0-2, for the pixel.
  $C08E,$03 Write this to *#R$B9BD@main(Hit_Pixel).
  $C091,$06 Jump to #R$C0A3 if *#R$BD8E@main(Fighters_FrameDirection) shows that
. the player is facing right.
  $C097,$05 Count from the other side of the frame, as it is flipped.
  $C09C,$02,b$01 Keep only bits 0-2, for the pixel.
  $C09E,$02,b$01 Count this from the other side as well.
  $C0A0,$03 Write this to *#R$B9BD@main(Hit_Pixel).
N $C0A3 Each column has a mask byte and a graphic byte, so there are two bytes
. for every #N$08 pixels.
@ $C0A3 label=TestOpponentAttack_FindColumn
  $C0A3,$01 Fetch the distance across the frame.
  $C0A4,$02,b$01 Keep only bits 3-7, for the column.
  $C0A6,$04 Divide this by #N($04), to make an offset in the row.
  $C0AA,$03 Write this to *#R$B9BE@main(Hit_Column).
  $C0AD,$03 Fetch *#R$B9BD@main(Hit_Pixel).
  $C0B0,$02,b$01 Flip the pixel number to make a bit number, as bit 7 is on the
. left.
  $C0B2,$03 Write this back to *#R$B9BD@main(Hit_Pixel).
N $C0B5 Test if the attack is level with the player from top to bottom.
  $C0B5,$05 Fetch the height of the frame for the player.
  $C0BA,$04 Fetch the height of the player from *#R$BDAA@main.
  $C0BE,$01 Stash both on the stack.
  $C0BF,$09 Fetch the height of the attack from the entry, and write it to
. *#R$C3C5.
  $C0C8,$02 Test a single row, at the height of the attack.
  $C0CA,$01 Restore both heights from the stack.
  $C0CB,$04 Call #R$B88C@main(TestOverlap), and return if the attack goes over
. or under the player.
  $C0CF,$03 Work out how far up the frame the attack is, and return if it is at
. the bottom.
  $C0D2,$03 Return if it is less than #N$04 rows up.
N $C0D5 Find this place in the frame, and test if the player is really there.
  $C0D5,$01 Keep the number of rows in #REGc.
  $C0D6,$09 Take this away from the height of the frame, to count the rows down
. from the top.
  $C0DF,$07 Double the width of the frame to find the length of a row, and write
. it to *#R$BE35@main(Temporary_Value).
  $C0E6,$04 Clear the high byte of this.
  $C0EA,$02 Skip the width and the height.
N $C0EC Move down one row.
@ $C0EC label=TestOpponentAttack_FindRow
  $C0EC,$03 Add the length of a row, and loop back to #R$C0EC until this is the
. right one.
  $C0EF,$07 Add the offset for the column, from *#R$B9BE@main(Hit_Column).
  $C0F6,$07 Move the bit number at *#R$B9BD@main(Hit_Pixel) into bits 3-5, where
. it goes in the instruction.
  $C0FD,$03 Fetch the second byte of the instruction at #R$C10C.
  $C100,$02,b$01 Clear the bit number.
  $C102,$01 Put in the new bit number.
  $C103,$03 Write this back to the instruction.
  $C106,$02 Set a counter for #N$03 rows.
  $C108,$04 Fetch the length of a row from *#R$BE35@main(Temporary_Value).
N $C10C The mask has a reset bit wherever the fighter is solid. The instruction
. which tests it is altered above to test the right bit.
@ $C10C label=TestOpponentAttack_TestPixel
  $C10C,$04 Jump to #R$C11A if the player is solid here.
  $C110,$03 Move down one row and loop back to #R$C10C until #N$03 rows have
. been tested.
N $C113 The attack has missed.
  $C113,$06 Write #R$F437@bank7(ApproachPlayer) to
. *#R$AD93@main(Opponent_NextAction), so that the opponent moves closer.
  $C119,$01 Return.
N $C11A The attack has hit the player.
@ $C11A label=TestOpponentAttack_Hit
  $C11A,$0F Clear all #N$04 flags at *#R$BDC6@main(Fighters_OnTop), keeping the
. address on the stack.
  $C129,$08 Set the flag for this fighter, so that they are drawn in front.
  $C131,$06 Write #N$02 to *#R$B9E5@main(Fighters_ActionDelay) for this fighter.
. This is replaced below.
  $C137,$08 Write #N$FF to *#R$BD94@main(Fighters_Hit) for the player, and
. *#R$B9BF@main(Hit_Landed).
  $C13F,$0A Clear the same flag for each of the opponents.
  $C149,$03 Clear *#R$B9C7@main(Buchu_Flying).
  $C14C,$06 Write #N$0F to *#R$B9C3@main(Fighters_HitDelay) for this fighter, so
. that they can't hit again straight away.
  $C152,$05 Write #N$07 to *#R$BD98@main(Fighters_ShakeTimer), to make the
. player shake.
N $C157 Choose how long this fighter waits before their next action.
  $C157,$03 Call #R$B9AB@main(GetRandomNumber).
  $C15A,$02,b$01 Keep only bits 0-1.
  $C15C,$02,b$01 Set bit 0, which leaves either #N$01 or #N$03.
  $C15E,$05 Write this to *#R$B9E5@main(Fighters_ActionDelay) for this fighter.
  $C163,$0E Jump to #R$C173 if *#R$BD92@main(Players_Opponent) shows that the
. opponent isn't Feedle.
  $C171,$02 Always use #N$01 for Feedle.
N $C173 Get ready to mark the hit.
@ $C173 label=TestOpponentAttack_SetMark
  $C173,$06 Copy *#R$BACC@main(Fighters_ActionTimer) to
. *#R$B9C3@main(Fighters_HitDelay) for the player, so that the attack which they
. were making can't land.
  $C179,$05 Write #COLOUR$2F to *#R$B9C8@main(HitMark_Colour).
  $C17E,$06 Copy *#R$C3C4 to *#R$B9C1@main(HitMark_Position).
  $C184,$06 Copy *#R$C3C5 to *#R$B9C2@main(HitMark_Height).
  $C18A,$01 Return.

c $C18B Find Drawn Positions
@ $C18B label=FindDrawnPositions
D $C18B Works out where the player and the current opponent are drawn, as a
. fighter who is facing left isn't drawn exactly at their position. This goes
. wrong for one who is facing left and part of the way across a column, as the
. result is #N$08 pixels too far to the left. A fighter at #N$64 is drawn from
. #N($68), but this gives #N$60.
  $C18B,$04 Call #R$B94A@main(GetHorizontalPosition), and keep the position in
. #REGb.
  $C18F,$05 Call #R$B958@main(GetFighterDirection), and jump to #R$C1AB if the
. opponent is facing right.
N $C194 The opponent is facing left.
  $C194,$01 Fetch the position.
  $C195,$02,b$01 Keep only bits 0-2.
  $C197,$02 Jump to #R$C1A1 if this is part of the way across a column. This is
. a mistake, as #R$B5D8@main(DrawFighter) draws the frame at the next column and
. not this one.
N $C199 Move to the middle of the column.
@ $C199 label=FindDrawnPositions_OpponentMiddle
  $C199,$01 Fetch the position.
  $C19A,$02,b$01 Move to the start of the column.
  $C19C,$02 Add #N$04 pixels.
  $C19E,$01 Keep the new position in #REGb.
  $C19F,$02 Jump to #R$C1A5.
N $C1A1 Move to the start of the column.
@ $C1A1 label=FindDrawnPositions_OpponentStart
  $C1A1,$01 Fetch the position.
  $C1A2,$02,b$01 Move to the start of the column.
  $C1A4,$01 Keep the new position in #REGb.
N $C1A5 Store the position of the opponent.
@ $C1A5 label=FindDrawnPositions_SetOpponent
  $C1A5,$04 Write the position to *#R$B9BC@main(Opponent_HitPosition).
  $C1A9,$02 Jump to #R$C1B2.
N $C1AB The opponent is facing right.
@ $C1AB label=FindDrawnPositions_OpponentRight
  $C1AB,$01 Fetch the position.
  $C1AC,$02,b$01 Keep only bits 0-2.
  $C1AE,$02 Jump to #R$C199 if this is part of the way across a column.
  $C1B0,$02 Jump to #R$C1A1.
N $C1B2 Now do the same for the player.
@ $C1B2 label=FindDrawnPositions_Player
  $C1B2,$04 Fetch the position of the player from
. *#R$BDA9@main(Fighters_Position), and keep it in #REGb.
  $C1B6,$06 Jump to #R$C1D2 if *#R$BD8E@main(Fighters_FrameDirection) shows that
. the player is facing right.
N $C1BC The player is facing left.
  $C1BC,$01 Fetch the position.
  $C1BD,$02,b$01 Keep only bits 0-2.
  $C1BF,$02 Jump to #R$C1C9 if this is part of the way across a column, which is
. the same mistake as above.
N $C1C1 Move to the middle of the column.
@ $C1C1 label=FindDrawnPositions_PlayerMiddle
  $C1C1,$01 Fetch the position.
  $C1C2,$02,b$01 Move to the start of the column.
  $C1C4,$02 Add #N$04 pixels.
  $C1C6,$01 Keep the new position in #REGb.
  $C1C7,$02 Jump to #R$C1CD.
N $C1C9 Move to the start of the column.
@ $C1C9 label=FindDrawnPositions_PlayerStart
  $C1C9,$01 Fetch the position.
  $C1CA,$02,b$01 Move to the start of the column.
  $C1CC,$01 Keep the new position in #REGb.
N $C1CD Store the position of the player.
@ $C1CD label=FindDrawnPositions_SetPlayer
  $C1CD,$04 Write the position to *#R$B9BB@main(Player_HitPosition).
  $C1D1,$01 Return.
N $C1D2 The player is facing right.
@ $C1D2 label=FindDrawnPositions_PlayerRight
  $C1D2,$01 Fetch the position.
  $C1D3,$02,b$01 Keep only bits 0-2.
  $C1D5,$02 Jump to #R$C1C1 if this is part of the way across a column.
  $C1D7,$02 Jump to #R$C1C9.

c $C1D9 Test Player Attack
@ $C1D9 label=TestPlayerAttack
D $C1D9 Tests if an attack by the player hits any of the opponents, and adds the
. points to their score.
E $C1D9 View the equivalent code in;
. #LIST
. { #YAKF$EDD3 }
. { #YAKF$F321 }
. { #YAKFTWO$BF6F }
. LIST#
  $C1D9,$05 Return if *#R$BDCC@main(Opponent_Energy) shows that the opponent has
. no energy left.
  $C1DE,$07 Jump to #R$C1E7 if *#R$B9C3@main(Fighters_HitDelay) shows that the
. player doesn't have to wait.
N $C1E5 The player has landed a hit recently, so they can't land another one
. yet.
  $C1E5,$01 Take one off the delay.
  $C1E6,$01 Return.
N $C1E7 Find out how many opponents to test.
@ $C1E7 label=TestPlayerAttack_Start
  $C1E7,$08 Fetch the opponent for the current player, from
. *#R$BD92@main(Players_Opponent).
  $C1EF,$08 Start with #N$03 opponents for Feedle, or #N$01 for everybody else.
N $C1F7 Test the next opponent.
@ $C1F7 label=TestPlayerAttack_Loop
  $C1F7,$01 Stash the opponent counter on the stack.
  $C1F8,$03 Write the number of this opponent to *#R$BDBA@main(Current_Fighter).
  $C1FB,$03 Call #R$C18B.
  $C1FE,$0C Point #REGhl at the entry in #R$C3C6 for this attack, from
. *#R$B895@main(Fighters_AttackNumber).
  $C20A,$06 Jump to #R$C212 if *#R$BD8E@main(Fighters_FrameDirection) shows that
. the player is facing right.
  $C210,$02 Move on to the second half of the entry, for facing left.
N $C212 Test if the attack is level with the opponent from side to side.
@ $C212 label=TestPlayerAttack_TestAcross
  $C212,$03 Keep the address of the entry in *#R$BE35@main(Temporary_Value).
  $C215,$08 Add the distance from the entry to the position in
. *#R$B9BB@main(Player_HitPosition), and write it to *#R$C3C4.
  $C21D,$0C Point #REGhl at the frame for this opponent, from
. *#R$BDA1@main(Fighters_Frame).
  $C229,$03 Fetch the position of the opponent from
. *#R$B9BC@main(Opponent_HitPosition).
  $C22C,$07 Fetch the width of the frame, and multiply it by #N$08 to turn it
. into pixels.
  $C233,$01 Keep the position of the opponent in #REGe.
  $C234,$04 Write the width to *#R$B9C0@main(Hit_FrameWidth).
  $C238,$03 Test a single pixel, at the position of the attack.
  $C23B,$06 Call #R$B88C@main(TestOverlap), and jump to #R$C3BE if the attack
. doesn't reach the opponent.
  $C241,$06 Work out how far across the frame the attack is, and jump to #R$C3BE
. if it is before the start.
N $C247 Find the column and the pixel in the frame.
  $C247,$02,b$01 Keep only bits 0-2, for the pixel.
  $C249,$03 Write this to *#R$B9BD@main(Hit_Pixel).
  $C24C,$05 Call #R$B958@main(GetFighterDirection), and jump to #R$C25D if the
. opponent is facing right.
  $C251,$05 Count from the other side of the frame, as it is flipped.
  $C256,$02,b$01 Keep only bits 0-2, for the pixel.
  $C258,$02,b$01 Count this from the other side as well.
  $C25A,$03 Write this to *#R$B9BD@main(Hit_Pixel).
N $C25D Each column has a mask byte and a graphic byte, so there are two bytes
. for every #N$08 pixels.
@ $C25D label=TestPlayerAttack_FindColumn
  $C25D,$01 Fetch the distance across the frame.
  $C25E,$02,b$01 Keep only bits 3-7, for the column.
  $C260,$04 Divide this by #N($04), to make an offset in the row.
  $C264,$03 Write this to *#R$B9BE@main(Hit_Column).
  $C267,$03 Fetch *#R$B9BD@main(Hit_Pixel).
  $C26A,$02,b$01 Flip the pixel number to make a bit number, as bit 7 is on the
. left.
  $C26C,$03 Write this back to *#R$B9BD@main(Hit_Pixel).
N $C26F Test if the attack is level with the opponent from top to bottom.
  $C26F,$0C Point #REGhl at the frame for this opponent, from
. *#R$BDA1@main(Fighters_Frame).
  $C27B,$02 Fetch the height of the frame.
  $C27D,$01 Stash this on the stack.
  $C27E,$09 Fetch the height of the opponent from *#R$BDAA@main.
  $C287,$03 Put both heights together in #REGhl, and stash them on the stack.
  $C28A,$09 Fetch the height of the attack from the entry, and write it to
. *#R$C3C5.
  $C293,$02 Test a single row, at the height of the attack.
  $C295,$01 Restore both heights from the stack.
  $C296,$06 Call #R$B88C@main(TestOverlap), and jump to #R$C3BE if the attack
. goes over or under the opponent.
  $C29C,$05 Work out how far up the frame the attack is, and jump to #R$C3BE if
. it is at the bottom.
  $C2A1,$05 Jump to #R$C3BE if it is less than #N$04 rows up.
N $C2A6 Find this place in the frame, and test if the opponent is really there.
  $C2A6,$01 Keep the number of rows in #REGc.
  $C2A7,$0C Point #REGhl at the frame for this opponent, from
. *#R$BDA1@main(Fighters_Frame).
  $C2B3,$06 Take the number of rows away from the height of the frame, to count
. them down from the top.
  $C2B9,$07 Double the width of the frame to find the length of a row, and write
. it to *#R$BE35@main(Temporary_Value).
  $C2C0,$04 Clear the high byte of this.
  $C2C4,$02 Skip the width and the height.
N $C2C6 Move down one row.
@ $C2C6 label=TestPlayerAttack_FindRow
  $C2C6,$03 Add the length of a row, and loop back to #R$C2C6 until this is the
. right one.
  $C2C9,$05 Add the offset for the column, from *#R$B9BE@main(Hit_Column). This
. also fetches *#R$B9BF@main(Hit_Landed), so if an opponent landed a hit in this
. step then the wrong part of memory is tested.
  $C2CE,$07 Move the bit number at *#R$B9BD@main(Hit_Pixel) into bits 3-5, where
. it goes in the instruction.
  $C2D5,$03 Fetch the second byte of the instruction at #R$C2E4.
  $C2D8,$02,b$01 Clear the bit number.
  $C2DA,$01 Put in the new bit number.
  $C2DB,$03 Write this back to the instruction.
  $C2DE,$02 Set a counter for #N$03 rows.
  $C2E0,$04 Fetch the length of a row from *#R$BE35@main(Temporary_Value).
N $C2E4 The mask has a reset bit wherever the fighter is solid. The instruction
. which tests it is altered above to test the right bit.
@ $C2E4 label=TestPlayerAttack_TestPixel
  $C2E4,$04 Jump to #R$C2EE if the opponent is solid here.
  $C2E8,$03 Move down one row and loop back to #R$C2E4 until #N$03 rows have
. been tested.
  $C2EB,$03 Jump to #R$C3BE, as the attack has missed.
N $C2EE The attack has hit something.
@ $C2EE label=TestPlayerAttack_Hit
  $C2EE,$08 Fetch the opponent for the current player, from
. *#R$BD92@main(Players_Opponent).
  $C2F6,$04 Jump to #R$C307 if the opponent isn't Feedle.
  $C2FA,$0D Jump to #R$C3BE if *#R$B9D2@main(Fighters_OffScreen) shows that this
. attacker is waiting to come back in, as they can't be hit.
N $C307 The opponent has been hit.
@ $C307 label=TestPlayerAttack_SetMark
  $C307,$04 Fetch the number of this opponent.
  $C30B,$06 Copy *#R$C3C4 to *#R$B9C1@main(HitMark_Position).
  $C311,$06 Copy *#R$C3C5 to *#R$B9C2@main(HitMark_Height).
  $C317,$03 Fetch *#R$BACC@main(Fighters_ActionTimer).
  $C31A,$02,b$01 Set bit 0, so that this is never zero.
  $C31C,$03 Write this to *#R$B9C3@main(Fighters_HitDelay) for the player, so
. that one attack can't hit twice.
  $C31F,$04 Point #REGhl at the entry for this opponent in
. *#R$BD94@main(Fighters_Hit).
  $C323,$06 Write #N$FF there, and to *#R$B9BF@main(Hit_Landed).
  $C329,$06 Write #N$01 to *#R$B9E5@main(Fighters_ActionDelay) for this
. opponent.
  $C32F,$04 Clear *#R$BD94@main(Fighters_Hit) for the player, so if both of them
. land a hit in the same step then only the opponent loses any energy.
  $C333,$03 Clear *#R$B9C7@main(Buchu_Flying).
  $C336,$05 Write #COLOUR$2A to *#R$B9C8@main(HitMark_Colour).
  $C33B,$0E Set *#R$BDC6@main(Fighters_OnTop) for the player, so that they are
. drawn in front, and clear it for all of the opponents.
N $C349 Add the points for this attack to the score.
  $C349,$0C Point #REGhl at the entry in #R$C482 for this attack, from
. *#R$B895@main(Fighters_AttackNumber).
  $C355,$03 Fetch the amount to add and the digit to add it to.
  $C358,$02 Move on to the other half of the entry, and stash the address on the
. stack.
  $C35A,$09 Point #REGhl at the score for player one, in
. #R$BE39@main(Messages_Scores), and jump to #R$C366 if
. *#R$BDBC@main(Current_Player) shows that they are playing.
  $C363,$03 Point #REGhl at the score for player two.
N $C366 There are two digits to add to for each attack.
@ $C366 label=TestPlayerAttack_AddPoints
  $C366,$04 Call #R$AA99@main(AddToScore), keeping the address of the score on
. the stack.
  $C36A,$01 Restore the address of the score from the stack.
  $C36B,$01 Restore the address of the entry from the stack.
  $C36C,$03 Fetch the second amount and digit.
  $C36F,$05 Call #R$AA99@main(AddToScore) again.
N $C374 Make the opponent shake.
  $C374,$04 Fetch the number of this opponent.
  $C378,$03 Fetch *#R$B9E2@main(Random_Number).
  $C37B,$02,b$01 Keep only bits 0-2.
  $C37D,$02,b$01 Set bits 0-1, which leaves either #N$03 or #N$07.
  $C37F,$05 Write this to *#R$BD98@main(Fighters_ShakeTimer) for this opponent.
  $C384,$08 Fetch the opponent for the current player, from
. *#R$BD92@main(Players_Opponent).
  $C38C,$04 Jump to #R$C396 if it isn't Feedle.
  $C390,$06 Clear *#R$BD98@main(Fighters_ShakeTimer) for this attacker, as
. Feedle slides away instead.
N $C396 Work towards an extra life.
@ $C396 label=TestPlayerAttack_ExtraLife
  $C396,$06 Write #N$1E to *#R$B9C3@main(Fighters_HitDelay) for this opponent,
. so that they can't hit back straight away.
  $C39C,$0A Fetch the number of points for this attack from #R$C4C2, in
. hundreds.
  $C3A6,$07 Point #REGhl at the entry for the current player in
. *#R$B9CB@main(Players_ExtraLifeCountdown).
  $C3AD,$03 Take away the points.
  $C3B0,$04 Jump to #R$C3BE if there are still some points to go.
N $C3B4 The player has earned an extra life.
@ $C3B4 label=TestPlayerAttack_NewLife
  $C3B4,$02 Start again from #N($FA), which is an extra life every 25,000
. points.
N $C3B6 See #POKE(don't_add_extra_lives_128k,Don't Add Extra Lives (128K)).
  $C3B6,$08 Add one to *#R$BDCD@main(Players_Lives) for the current player.
N $C3BE Move on to the next opponent.
@ $C3BE label=TestPlayerAttack_Next
  $C3BE,$05 Restore the opponent counter from the stack, and loop back to
. #R$C1F7 until all of the opponents have been tested.
  $C3C3,$01 Return.

g $C3C4 Attack Variables
@ $C3C4 label=Attack_Position
D $C3C4 The point which is being tested, and where the hit mark goes if the
. attack lands.
  $C3C4,$01 Horizontal position.
@ $C3C5 label=Attack_Height
  $C3C5,$01 Height.

b $C3C6 Table: Hit Points
@ $C3C6 label=Table_HitPoints
D $C3C6 Where each attack lands: the distance from the left of the fighter in
. pixels, and the height above their feet. There are two of each, for facing
. right and then facing left.
E $C3C6 View the equivalent data in;
. #LIST
. { #YAKF$7940 }
. { #YAKFTWO$BE51 }
. { #YAKFTWO$C81C }
. LIST#
N $C3C6 These are for the player.
  $C3C6,$04 #N$00: #R$E5FA@bank7(Perform Up Left Punch).
  $C3CA,$04 #N$01: #R$E4F1@bank7(Perform Up Punch).
  $C3CE,$04 #N$02: #R$E6A2@bank7(Perform Up Right Punch).
  $C3D2,$04 #N$03: #R$E772@bank7(Perform Left Punch).
  $C3D6,$04 #N$04: #R$E540@bank7(Perform Right Punch).
  $C3DA,$04 #N$05: #R$E747@bank7(Perform Down Right Punch).
  $C3DE,$04 #N$06: #R$E64C@bank7(Perform Down Punch).
  $C3E2,$04 #N$07: #R$E677@bank7(Perform Down Left Punch).
  $C3E6,$04 #N$08: #R$E7D5@bank7(Perform Up Left Kick).
  $C3EA,$04 #N$09: #R$E4C5@bank7(Perform Up Kick).
  $C3EE,$04 #N$0A: #R$E524@bank7(Perform Right Kick).
  $C3F2,$04 #N$0B: #R$E7AA@bank7(Perform Down Right Kick).
  $C3F6,$04 #N$0C: #R$E55C@bank7(Perform Down Kick).
  $C3FA,$04 #N$0D: #R$E578@bank7(Perform Down Left Kick).
  $C3FE,$04 #N$0E: #R$E5C2@bank7(Perform Left Kick).
  $C402,$04 #N$0F: #R$E879@bank7(Perform Up Right Kick).
N $C406 The rest are for the opponents, starting with Buchu.
  $C406,$04 #N$10: #R$E91C@bank7(Kick With Buchu).
  $C40A,$04 #N$11: #R$E939@bank7(Punch Low With Buchu).
  $C40E,$04 #N$12: Unused.
  $C412,$04 #N$13: #R$E94B@bank7(Fly High With Buchu).
  $C416,$04 #N$14: #R$EA03@bank7(Fly Middle With Buchu).
  $C41A,$04 #N$15: #R$E9A7@bank7(Fly Low With Buchu).
N $C41E These are for Star.
  $C41E,$04 #N$16: #R$EAD3@bank7(Kick High With Star).
  $C422,$04 #N$17: Unused.
  $C426,$04 #N$18: #R$EAE9@bank7(Kick With Star).
N $C42A These are for Nuncha.
  $C42A,$04 #N$19: #R$EAFC@bank7(Strike High With Nuncha).
  $C42E,$04 #N$1A: #R$EB0F@bank7(Strike With Nuncha).
  $C432,$04 #N$1B: #R$EB22@bank7(Strike Low With Nuncha).
N $C436 These are for Pole.
  $C436,$04 #N$1C: #R$EB38@bank7(Strike High With Pole).
  $C43A,$04 #N$1D: #R$EB4B@bank7(Strike With Pole).
  $C43E,$04 #N$1E: #R$EB5E@bank7(Strike Low With Pole).
N $C442 These are for Feedle.
  $C442,$04 #N$1F: #R$EBE3@bank7(Punch High With Feedle).
  $C446,$04 #N$20: #R$EC00@bank7(Punch Low With Feedle).
  $C44A,$04 #N$21: #R$EC13@bank7(Punch With Feedle).
N $C44E No attack uses these two entries.
  $C44E,$04 #N$22: Unused.
  $C452,$04 #N$23: Unused.
N $C456 These are for Club.
  $C456,$04 #N$24: #R$ED00@bank7(Strike With Club).
  $C45A,$04 #N$25: #R$ED13@bank7(Strike Low With Club).
N $C45E These are for Fan.
  $C45E,$04 #N$26: #R$ED37@bank7(Kick High With Fan).
  $C462,$04 #N$27: #R$ED4D@bank7(Kick With Fan).
  $C466,$04 #N$28: Unused.
N $C46A These are for Sword.
  $C46A,$04 #N$29: #R$EDB8@bank7(Swing High With Sword).
  $C46E,$04 #N$2A: #R$EDCB@bank7(Swing With Sword).
  $C472,$04 #N$2B: #R$EDDE@bank7(Swing Low With Sword).
N $C476 These are for Tonfun.
  $C476,$04 #N$2C: #R$EDF1@bank7(Kick High With Tonfun).
  $C47A,$04 #N$2D: #R$EE04@bank7(Strike With Tonfun).
  $C47E,$04 #N$2E: #R$EE17@bank7(Strike Low With Tonfun).

b $C482 Table: Points
@ $C482 label=Table_Points
D $C482 The points for each attack by the player. There are two amounts to add,
. and each one is followed by the digit of the score to add it to.
E $C482 View the equivalent data in;
. #LIST
. { #YAKF$AE6C }
. LIST#
  $C482,$04 Up left punch: 1,500 points.
  $C486,$04 Up punch: 2,000 points.
  $C48A,$04 Up right punch: 1,500 points.
  $C48E,$04 Left punch: 500 points.
  $C492,$04 Right punch: 500 points.
  $C496,$04 Down right punch: 1,000 points.
  $C49A,$04 Down punch: 1,000 points.
  $C49E,$04 Down left punch: 1,500 points.
  $C4A2,$04 Up left kick: 1,000 points.
  $C4A6,$04 Up kick: 2,000 points.
  $C4AA,$04 Right kick: 500 points.
  $C4AE,$04 Down right kick: 1,000 points.
  $C4B2,$04 Down kick: 500 points.
  $C4B6,$04 Down left kick: 1,000 points.
  $C4BA,$04 Left kick: 1,500 points.
  $C4BE,$04 Up right kick: 1,000 points.

b $C4C2 Table: Extra Life Points
@ $C4C2 label=Table_ExtraLifePoints
D $C4C2 The same points as #R$C482, in hundreds. #R$C1D9 uses these to count
. down to an extra life.
  $C4C2,$01 Up left punch: 1,500 points.
  $C4C3,$01 Up punch: 2,000 points.
  $C4C4,$01 Up right punch: 1,500 points.
  $C4C5,$01 Left punch: 500 points.
  $C4C6,$01 Right punch: 500 points.
  $C4C7,$01 Down right punch: 1,000 points.
  $C4C8,$01 Down punch: 1,000 points.
  $C4C9,$01 Down left punch: 1,500 points.
  $C4CA,$01 Up left kick: 1,000 points.
  $C4CB,$01 Up kick: 2,000 points.
  $C4CC,$01 Right kick: 500 points.
  $C4CD,$01 Down right kick: 1,000 points.
  $C4CE,$01 Down kick: 500 points.
  $C4CF,$01 Down left kick: 1,000 points.
  $C4D0,$01 Left kick: 1,500 points.
  $C4D1,$01 Up right kick: 1,000 points.

u $C4D2
B $C4D2,$3B2E,$10
