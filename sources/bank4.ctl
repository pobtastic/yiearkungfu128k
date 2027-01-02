; Copyright Imagine Software 1986, Konami, 2027 ArcadeGeek LTD.
; This is RAM bank 4, which is paged in at $C000.

> $C000 @org=$C000
> $C000 @writer=:linking.YieArKungFuAsmWriter

b $C000 Graphics: Feedle
@ $C000 label=Graphics_Feedle
D $C000 Each row of a frame has a mask byte and then a graphic byte for every
. column.
N $C000 Frame #N$00.
  $C000,$01 Width in bytes.
  $C001,$01 Height.
  $C002,$0140,$08
. #UDGARRAY$04,$47,,$08($C003-$C109-$02-$40){,,$40,$50}(feedle-1)
N $C142 Frame #N$01.
@ $C142 label=Graphics_Feedle_FrameOne
  $C142,$01 Width in bytes.
  $C143,$01 Height.
  $C144,$0140,$08
. #UDGARRAY$04,$47,,$08($C145-$C24B-$02-$40){,,$40,$50}(feedle-2)
N $C284 Frame #N$02.
@ $C284 label=Graphics_Feedle_FrameTwo
  $C284,$01 Width in bytes.
  $C285,$01 Height.
  $C286,$0140,$08
. #UDGARRAY$04,$47,,$08($C287-$C38D-$02-$40){,,$40,$50}(feedle-3)
N $C3C6 Frame #N$03.
@ $C3C6 label=Graphics_Feedle_FrameThree
  $C3C6,$01 Width in bytes.
  $C3C7,$01 Height.
  $C3C8,$0140,$08
. #UDGARRAY$04,$47,,$08($C3C9-$C4CF-$02-$40){,,$40,$50}(feedle-4)
N $C508 Frame #N$04.
@ $C508 label=Graphics_Feedle_FrameFour
  $C508,$01 Width in bytes.
  $C509,$01 Height.
  $C50A,$0140,$08
. #UDGARRAY$04,$47,,$08($C50B-$C611-$02-$40){,,$40,$50}(feedle-5)
N $C64A Frame #N$05.
@ $C64A label=Graphics_Feedle_FrameFive
  $C64A,$01 Width in bytes.
  $C64B,$01 Height.
  $C64C,$0140,$08
. #UDGARRAY$04,$47,,$08($C64D-$C753-$02-$40){,,$40,$50}(feedle-6)
  $C78C,$01 Unused.

b $C78D Graphics: Chain
@ $C78D label=Graphics_Chain
D $C78D Each row of a frame has a mask byte and then a graphic byte for every
. column.
N $C78D Frame #N$00.
  $C78D,$01 Width in bytes.
  $C78E,$01 Height.
  $C78F,$01E0,$0A #UDGARRAY$05,$47,,$0A($C790-$C928-$02-$50){,,$50,$60}(chain-1)
N $C96F Frame #N$01.
@ $C96F label=Graphics_Chain_FrameOne
  $C96F,$01 Width in bytes.
  $C970,$01 Height.
  $C971,$01E0,$0A #UDGARRAY$05,$47,,$0A($C972-$CB0A-$02-$50){,,$50,$60}(chain-2)
N $CB51 Frame #N$02.
@ $CB51 label=Graphics_Chain_FrameTwo
  $CB51,$01 Width in bytes.
  $CB52,$01 Height.
  $CB53,$01E0,$0A #UDGARRAY$05,$47,,$0A($CB54-$CCEC-$02-$50){,,$50,$60}(chain-3)
N $CD33 Frame #N$03.
@ $CD33 label=Graphics_Chain_FrameThree
  $CD33,$01 Width in bytes.
  $CD34,$01 Height.
  $CD35,$01E0,$0A #UDGARRAY$05,$47,,$0A($CD36-$CECE-$02-$50){,,$50,$60}(chain-4)
N $CF15 Frame #N$04.
@ $CF15 label=Graphics_Chain_FrameFour
  $CF15,$01 Width in bytes.
  $CF16,$01 Height.
  $CF17,$01E0,$0A #UDGARRAY$05,$47,,$0A($CF18-$D0B0-$02-$50){,,$50,$60}(chain-5)
N $D0F7 Frame #N$05.
@ $D0F7 label=Graphics_Chain_FrameFive
  $D0F7,$01 Width in bytes.
  $D0F8,$01 Height.
  $D0F9,$01E0,$0A #UDGARRAY$05,$47,,$0A($D0FA-$D292-$02-$50){,,$50,$60}(chain-6)

b $D2D9 Graphics: Tonfun
@ $D2D9 label=Graphics_Tonfun
D $D2D9 Each row of a frame has a mask byte and then a graphic byte for every
. column.
E $D2D9 View the equivalent data in;
. #LIST
. { #YAKF$DAFE }
. LIST#
N $D2D9 Frame #N$00.
  $D2D9,$01 Width in bytes.
  $D2DA,$01 Height.
  $D2DB,$0186,$0A
. #UDGARRAY$05,$47,,$0A($D2DC-$D424-$02-$50){,,$50,$4E}(tonfun-1)
  $D461,$01 Unused.
N $D462 Frame #N$01.
@ $D462 label=Graphics_Tonfun_FrameOne
  $D462,$01 Width in bytes.
  $D463,$01 Height.
  $D464,$0186,$0A
. #UDGARRAY$05,$47,,$0A($D465-$D5AD-$02-$50){,,$50,$4E}(tonfun-2)
  $D5EA,$01 Unused.
N $D5EB Frame #N$02.
@ $D5EB label=Graphics_Tonfun_FrameTwo
  $D5EB,$01 Width in bytes.
  $D5EC,$01 Height.
  $D5ED,$D2,$0A #UDGARRAY$05,$47,,$0A($D5EE-$D696-$02-$50){,,$50,$2A}(tonfun-3)
  $D6BF,$01 Unused.
N $D6C0 Frame #N$03.
@ $D6C0 label=Graphics_Tonfun_FrameThree
  $D6C0,$01 Width in bytes.
  $D6C1,$01 Height.
  $D6C2,$0186,$0A
. #UDGARRAY$05,$47,,$0A($D6C3-$D80B-$02-$50){,,$50,$4E}(tonfun-4)
  $D848,$01 Unused.
N $D849 Frame #N$04.
@ $D849 label=Graphics_Tonfun_FrameFour
  $D849,$01 Width in bytes.
  $D84A,$01 Height.
  $D84B,$0198,$0C
. #UDGARRAY$06,$47,,$0C($D84C-$D9D6-$02-$60){,,$60,$44}(tonfun-5)
  $D9E3,$01 Unused.
N $D9E4 Frame #N$05.
@ $D9E4 label=Graphics_Tonfun_FrameFive
  $D9E4,$01 Width in bytes.
  $D9E5,$01 Height.
  $D9E6,$0180,$0C
. #UDGARRAY$06,$47,,$0C($D9E7-$DB11-$02-$60){,,$60,$40}(tonfun-6)
  $DB66,$01 Unused.

s $DB67
  $DB67,$2499
