; Copyright Imagine Software 1986, Konami, 2027 ArcadeGeek LTD.
; This is RAM bank 3, which is paged in at $C000.

> $C000 @org=$C000
> $C000 @writer=:linking.YieArKungFuAsmWriter

b $C000 Graphics: Buchu
@ $C000 label=Graphics_Buchu
D $C000 Each row of a frame has a mask byte and then a graphic byte for every
. column.
E $C000 View the equivalent data in;
. #LIST
. { #YAKF$9CB6 }
. LIST#
N $C000 Frame #N$00.
  $C000,$01 Width in bytes.
  $C001,$01 Height.
  $C002,$01D6,$0A #UDGARRAY$05,$47,,$0A($C003-$C19B-$02-$50){,,$50,$5E}(buchu-1)
  $C1D8,$01 Unused.
N $C1D9 Frame #N$01.
@ $C1D9 label=Graphics_Buchu_FrameOne
  $C1D9,$01 Width in bytes.
  $C1DA,$01 Height.
  $C1DB,$01D6,$0A #UDGARRAY$05,$47,,$0A($C1DC-$C374-$02-$50){,,$50,$5E}(buchu-2)
  $C3B1,$01 Unused.
N $C3B2 Frame #N$02.
@ $C3B2 label=Graphics_Buchu_FrameTwo
  $C3B2,$01 Width in bytes.
  $C3B3,$01 Height.
  $C3B4,$E6,$0A #UDGARRAY$05,$47,,$0A($C3B5-$C45D-$02-$50){,,$50,$2E}(buchu-3)
  $C49A,$01 Unused.
N $C49B Frame #N$03.
@ $C49B label=Graphics_Buchu_FrameThree
  $C49B,$01 Width in bytes.
  $C49C,$01 Height.
  $C49D,$01D6,$0A #UDGARRAY$05,$47,,$0A($C49E-$C636-$02-$50){,,$50,$5E}(buchu-4)
  $C673,$01 Unused.
N $C674 Frame #N$04.
@ $C674 label=Graphics_Buchu_FrameFour
  $C674,$01 Width in bytes.
  $C675,$01 Height.
  $C676,$0140,$0A #UDGARRAY$05,$47,,$0A($C677-$C76F-$02-$50){,,$50,$40}(buchu-5)
  $C7B6,$01 Unused.
N $C7B7 Frame #N$05.
@ $C7B7 label=Graphics_Buchu_FrameFive
  $C7B7,$01 Width in bytes.
  $C7B8,$01 Height.
  $C7B9,$F0,$0C #UDGARRAY$06,$47,,$0C($C7BA-$C884-$02-$60){,,$60,$28}(buchu-6)
  $C8A9,$01 Unused.

b $C8AA Graphics: Star
@ $C8AA label=Graphics_Star
D $C8AA Each row of a frame has a mask byte and then a graphic byte for every
. column.
E $C8AA View the equivalent data in;
. #LIST
. { #YAKF$A560 }
. LIST#
N $C8AA Frame #N$00.
  $C8AA,$01 Width in bytes.
  $C8AB,$01 Height.
  $C8AC,$0172,$0A #UDGARRAY$05,$47,,$0A($C8AD-$C9F5-$02-$50){,,$50,$4A}(star-1)
  $CA1E,$01 Unused.
N $CA1F Frame #N$01.
@ $CA1F label=Graphics_Star_FrameOne
  $CA1F,$01 Width in bytes.
  $CA20,$01 Height.
  $CA21,$0172,$0A #UDGARRAY$05,$47,,$0A($CA22-$CB6A-$02-$50){,,$50,$4A}(star-2)
  $CB93,$01 Unused.
N $CB94 Frame #N$02.
@ $CB94 label=Graphics_Star_FrameTwo
  $CB94,$01 Width in bytes.
  $CB95,$01 Height.
  $CB96,$AA,$0A #UDGARRAY$05,$47,,$0A($CB97-$CC3F-$02-$50){,,$50,$22}(star-3)
  $CC40,$01 Unused.
N $CC41 Frame #N$03.
@ $CC41 label=Graphics_Star_FrameThree
  $CC41,$01 Width in bytes.
  $CC42,$01 Height.
  $CC43,$0172,$0A #UDGARRAY$05,$47,,$0A($CC44-$CD8C-$02-$50){,,$50,$4A}(star-4)
  $CDB5,$01 Unused.
N $CDB6 Frame #N$04.
@ $CDB6 label=Graphics_Star_FrameFour
  $CDB6,$01 Width in bytes.
  $CDB7,$01 Height.
  $CDB8,$015E,$0A #UDGARRAY$05,$47,,$0A($CDB9-$CF01-$02-$50){,,$50,$46}(star-5)
  $CF16,$01 Unused.
N $CF17 Frame #N$05.
@ $CF17 label=Graphics_Star_FrameFive
  $CF17,$01 Width in bytes.
  $CF18,$01 Height.
  $CF19,$0172,$0A #UDGARRAY$05,$47,,$0A($CF1A-$D062-$02-$50){,,$50,$4A}(star-6)
  $D08B,$01 Unused.

u $D08C Leftover 48K Code
D $D08C These are the tables of messages and points from the 48K version. They
. were copied along with the graphics on either side, and are never used here.
E $D08C View the equivalent data in;
. #LIST
. { #YAKF$AD42 }
. { #YAKF$AE6C }
. LIST#
B $D08C,$04
T $D090,$13
B $D0A3,$03
T $D0A6,$13
B $D0B9,$03
T $D0BC,$0B
B $D0C7,$03
T $D0CA,$14
B $D0DE,$03
T $D0E1,$14
B $D0F5,$03
T $D0F8,$10
B $D108,$03
T $D10B,$1E
T $D129,$07
T $D130,$08
T $D138,$09
T $D141,$0A
T $D14B,$02
T $D14D,$04
T $D151,$05
T $D156,$04
T $D15A,$03
B $D15D,$03
T $D160,$07
B $D167,$03
T $D16A,$06
B $D170,$03
T $D173,$03
B $D176,$03
T $D179,$08
B $D181,$03
T $D184,$03
B $D187,$03
T $D18A,$09
B $D193,$03
T $D196,$0E
B $D1A4,$03
T $D1A7,$0D
B $D1B4,$25,$10

b $D1D9 Graphics: Star Low Throw
@ $D1D9 label=Graphics_StarLowThrow
D $D1D9 The last frame for #R$C8AA(Star).
E $D1D9 View the equivalent data in;
. #LIST
. { #YAKF$AE8F }
. LIST#
N $D1D9 Frame #N$06.
  $D1D9,$01 Width in bytes.
  $D1DA,$01 Height.
  $D1DB,$0122,$0A #UDGARRAY$05,$47,,$0A($D1DC-$D2D4-$02-$50){,,$50,$3A}(star-7)
  $D2FD,$01 Unused.

b $D2FE Graphics: Nuncha
@ $D2FE label=Graphics_Nuncha
D $D2FE Each row of a frame has a mask byte and then a graphic byte for every
. column.
E $D2FE View the equivalent data in;
. #LIST
. { #YAKF$AFB4 }
. LIST#
N $D2FE Frame #N$00.
  $D2FE,$01 Width in bytes.
  $D2FF,$01 Height.
  $D300,$017C,$0A
. #UDGARRAY$05,$47,,$0A($D301-$D449-$02-$50){,,$50,$4C}(nuncha-1)
  $D47C,$01 Unused.
N $D47D Frame #N$01.
@ $D47D label=Graphics_Nuncha_FrameOne
  $D47D,$01 Width in bytes.
  $D47E,$01 Height.
  $D47F,$017C,$0A
. #UDGARRAY$05,$47,,$0A($D480-$D5C8-$02-$50){,,$50,$4C}(nuncha-2)
  $D5FB,$01 Unused.
N $D5FC Frame #N$02.
@ $D5FC label=Graphics_Nuncha_FrameTwo
  $D5FC,$01 Width in bytes.
  $D5FD,$01 Height.
  $D5FE,$DC,$0A #UDGARRAY$05,$47,,$0A($D5FF-$D6A7-$02-$50){,,$50,$2C}(nuncha-3)
  $D6DA,$01 Unused.
N $D6DB Frame #N$03.
@ $D6DB label=Graphics_Nuncha_FrameThree
  $D6DB,$01 Width in bytes.
  $D6DC,$01 Height.
  $D6DD,$01A4,$0C
. #UDGARRAY$06,$47,,$0C($D6DE-$D868-$02-$60){,,$60,$46}(nuncha-4)
  $D881,$01 Unused.
N $D882 Frame #N$04.
@ $D882 label=Graphics_Nuncha_FrameFour
  $D882,$01 Width in bytes.
  $D883,$01 Height.
  $D884,$0118,$0A
. #UDGARRAY$05,$47,,$0A($D885-$D97D-$02-$50){,,$50,$38}(nuncha-5)
  $D99C,$01 Unused.
N $D99D Frame #N$05.
@ $D99D label=Graphics_Nuncha_FrameFive
  $D99D,$01 Width in bytes.
  $D99E,$01 Height.
  $D99F,$0154,$0A
. #UDGARRAY$05,$47,,$0A($D9A0-$DAE8-$02-$50){,,$50,$44}(nuncha-6)
  $DAF3,$01 Unused.

u $DAF4 Leftover 48K Code
D $DAF4 This is code from the 48K version, starting with its title screen.
. Only the two bytes at #R$DAF4(#N$DB67) are different. It was copied along with
. the graphics on either side, and is never used here.
E $DAF4 View the equivalent code in;
. #LIST
. { #YAKF$B7AA }
. LIST#
C $DAF4,$014C
W $DC40,$04
B $DC44,$02
W $DC46,$02
B $DC48,$02
W $DC4A,$02
B $DC4C,$02
W $DC4E,$02
B $DC50,$02
W $DC52,$02
B $DC54,$02
W $DC56,$02
B $DC58,$02
W $DC5A,$02
B $DC5C,$02
W $DC5E,$02
B $DC60,$02
W $DC62,$02
B $DC64,$2C,$10
C $DC90,$9A
B $DD2A,$01
C $DD2B,$48
B $DD73,$03
C $DD76,$51
B $DDC7,$03

b $DDCA Graphics: Pole
@ $DDCA label=Graphics_Pole
D $DDCA Each row of a frame has a mask byte and then a graphic byte for every
. column.
E $DDCA View the equivalent data in;
. #LIST
. { #YAKF$BA80 }
. LIST#
N $DDCA Frame #N$00.
  $DDCA,$01 Width in bytes.
  $DDCB,$01 Height.
  $DDCC,$0172,$0A #UDGARRAY$05,$47,,$0A($DDCD-$DF15-$02-$50){,,$50,$4A}(pole-1)
  $DF3E,$01 Unused.
N $DF3F Frame #N$01.
@ $DF3F label=Graphics_Pole_FrameOne
  $DF3F,$01 Width in bytes.
  $DF40,$01 Height.
  $DF41,$0172,$0A #UDGARRAY$05,$47,,$0A($DF42-$E08A-$02-$50){,,$50,$4A}(pole-2)
  $E0B3,$01 Unused.
N $E0B4 Frame #N$02.
@ $E0B4 label=Graphics_Pole_FrameTwo
  $E0B4,$01 Width in bytes.
  $E0B5,$01 Height.
  $E0B6,$D2,$0A #UDGARRAY$05,$47,,$0A($E0B7-$E15F-$02-$50){,,$50,$2A}(pole-3)
  $E188,$01 Unused.
N $E189 Frame #N$03.
@ $E189 label=Graphics_Pole_FrameThree
  $E189,$01 Width in bytes.
  $E18A,$01 Height.
  $E18B,$0172,$0A #UDGARRAY$05,$47,,$0A($E18C-$E2D4-$02-$50){,,$50,$4A}(pole-4)
  $E2FD,$01 Unused.
N $E2FE Frame #N$04.
@ $E2FE label=Graphics_Pole_FrameFour
  $E2FE,$01 Width in bytes.
  $E2FF,$01 Height.
  $E300,$0174,$0C #UDGARRAY$06,$47,,$0C($E301-$E42B-$02-$60){,,$60,$3E}(pole-5)
  $E474,$01 Unused.
N $E475 Frame #N$05.
@ $E475 label=Graphics_Pole_FrameFive
  $E475,$01 Width in bytes.
  $E476,$01 Height.
  $E477,$01BC,$0C #UDGARRAY$06,$47,,$0C($E478-$E602-$02-$60){,,$60,$4A}(pole-6)
  $E633,$01 Unused.

b $E634 Graphics: Club
@ $E634 label=Graphics_Club
D $E634 Each row of a frame has a mask byte and then a graphic byte for every
. column.
E $E634 View the equivalent data in;
. #LIST
. { #YAKF$C2EA }
. LIST#
N $E634 Frame #N$00.
  $E634,$01 Width in bytes.
  $E635,$01 Height.
  $E636,$0172,$0A #UDGARRAY$05,$47,,$0A($E637-$E77F-$02-$50){,,$50,$4A}(club-1)
  $E7A8,$01 Unused.
N $E7A9 Frame #N$01.
@ $E7A9 label=Graphics_Club_FrameOne
  $E7A9,$01 Width in bytes.
  $E7AA,$01 Height.
  $E7AB,$0172,$0A #UDGARRAY$05,$47,,$0A($E7AC-$E8F4-$02-$50){,,$50,$4A}(club-2)
  $E91D,$01 Unused.
N $E91E Frame #N$02.
@ $E91E label=Graphics_Club_FrameTwo
  $E91E,$01 Width in bytes.
  $E91F,$01 Height.
  $E920,$DC,$0A #UDGARRAY$05,$47,,$0A($E921-$E9C9-$02-$50){,,$50,$2C}(club-3)
  $E9FC,$01 Unused.
N $E9FD Frame #N$03.
@ $E9FD label=Graphics_Club_FrameThree
  $E9FD,$01 Width in bytes.
  $E9FE,$01 Height.
  $E9FF,$0180,$0C #UDGARRAY$06,$47,,$0C($EA00-$EB2A-$02-$60){,,$60,$40}(club-4)
  $EB7F,$01 Unused.
N $EB80 Frame #N$04.
@ $EB80 label=Graphics_Club_FrameFour
  $EB80,$01 Width in bytes.
  $EB81,$01 Height.
  $EB82,$0140,$0A #UDGARRAY$05,$47,,$0A($EB83-$EC7B-$02-$50){,,$50,$40}(club-5)
  $ECC2,$01 Unused.
N $ECC3 Frame #N$05.
@ $ECC3 label=Graphics_Club_FrameFive
  $ECC3,$01 Width in bytes.
  $ECC4,$01 Height.
  $ECC5,$0122,$0A #UDGARRAY$05,$47,,$0A($ECC6-$EDBE-$02-$50){,,$50,$3A}(club-6)
  $EDE7,$01 Unused.

b $EDE8 Graphics: Fan
@ $EDE8 label=Graphics_Fan
D $EDE8 Each row of a frame has a mask byte and then a graphic byte for every
. column.
E $EDE8 View the equivalent data in;
. #LIST
. { #YAKF$CA9E }
. LIST#
N $EDE8 Frame #N$00.
  $EDE8,$01 Width in bytes.
  $EDE9,$01 Height.
  $EDEA,$0172,$0A #UDGARRAY$05,$47,,$0A($EDEB-$EF33-$02-$50){,,$50,$4A}(fan-1)
  $EF5C,$01 Unused.
N $EF5D Frame #N$01.
@ $EF5D label=Graphics_Fan_FrameOne
  $EF5D,$01 Width in bytes.
  $EF5E,$01 Height.
  $EF5F,$0172,$0A #UDGARRAY$05,$47,,$0A($EF60-$F0A8-$02-$50){,,$50,$4A}(fan-2)
  $F0D1,$01 Unused.
N $F0D2 Frame #N$02.
@ $F0D2 label=Graphics_Fan_FrameTwo
  $F0D2,$01 Width in bytes.
  $F0D3,$01 Height.
  $F0D4,$A0,$0A #UDGARRAY$05,$47,,$0A($F0D5-$F12D-$02-$50){,,$50,$20}(fan-3)
  $F174,$01 Unused.
N $F175 Frame #N$03.
@ $F175 label=Graphics_Fan_FrameThree
  $F175,$01 Width in bytes.
  $F176,$01 Height.
  $F177,$0172,$0A #UDGARRAY$05,$47,,$0A($F178-$F2C0-$02-$50){,,$50,$4A}(fan-4)
  $F2E9,$01 Unused.
N $F2EA Frame #N$04.
@ $F2EA label=Graphics_Fan_FrameFour
  $F2EA,$01 Width in bytes.
  $F2EB,$01 Height.
  $F2EC,$0172,$0A #UDGARRAY$05,$47,,$0A($F2ED-$F435-$02-$50){,,$50,$4A}(fan-5)
  $F45E,$01 Unused.
N $F45F Frame #N$05.
@ $F45F label=Graphics_Fan_FrameFive
  $F45F,$01 Width in bytes.
  $F460,$01 Height.
  $F461,$0172,$0A #UDGARRAY$05,$47,,$0A($F462-$F5AA-$02-$50){,,$50,$4A}(fan-6)
  $F5D3,$01 Unused.

b $F5D4 Graphics: Sword
@ $F5D4 label=Graphics_Sword
D $F5D4 Each row of a frame has a mask byte and then a graphic byte for every
. column.
E $F5D4 View the equivalent data in;
. #LIST
. { #YAKF$D28A }
. LIST#
N $F5D4 Frame #N$00.
  $F5D4,$01 Width in bytes.
  $F5D5,$01 Height.
  $F5D6,$017C,$0A #UDGARRAY$05,$47,,$0A($F5D7-$F71F-$02-$50){,,$50,$4C}(sword-1)
  $F752,$01 Unused.
N $F753 Frame #N$01.
@ $F753 label=Graphics_Sword_FrameOne
  $F753,$01 Width in bytes.
  $F754,$01 Height.
  $F755,$017C,$0A #UDGARRAY$05,$47,,$0A($F756-$F89E-$02-$50){,,$50,$4C}(sword-2)
  $F8D1,$01 Unused.
N $F8D2 Frame #N$02.
@ $F8D2 label=Graphics_Sword_FrameTwo
  $F8D2,$01 Width in bytes.
  $F8D3,$01 Height.
  $F8D4,$D2,$0A #UDGARRAY$05,$47,,$0A($F8D5-$F97D-$02-$50){,,$50,$2A}(sword-3)
  $F9A6,$01 Unused.
N $F9A7 Frame #N$03.
@ $F9A7 label=Graphics_Sword_FrameThree
  $F9A7,$01 Width in bytes.
  $F9A8,$01 Height.
  $F9A9,$01A4,$0C #UDGARRAY$06,$47,,$0C($F9AA-$FB34-$02-$60){,,$60,$46}(sword-4)
  $FB4D,$01 Unused.
N $FB4E Frame #N$04.
@ $FB4E label=Graphics_Sword_FrameFour
  $FB4E,$01 Width in bytes.
  $FB4F,$01 Height.
  $FB50,$0180,$0C #UDGARRAY$06,$47,,$0C($FB51-$FC7B-$02-$60){,,$60,$40}(sword-5)
  $FCD0,$01 Unused.
N $FCD1 Frame #N$05.
@ $FCD1 label=Graphics_Sword_FrameFive
  $FCD1,$01 Width in bytes.
  $FCD2,$01 Height.
  $FCD3,$0174,$0C #UDGARRAY$06,$47,,$0C($FCD4-$FDFE-$02-$60){,,$60,$3E}(sword-6)
  $FE47,$01 Unused.

s $FE48
  $FE48,$01B8
