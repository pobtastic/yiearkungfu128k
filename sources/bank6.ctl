; Copyright Imagine Software 1986, Konami, 2026 ArcadeGeek LTD.
; This is RAM bank 6, which is paged in at $C000.

> $C000 @org=$C000
> $C000 @writer=:linking.YieArKungFuAsmWriter

b $C000 Graphics: Waterfall Backdrop
@ $C000 label=Graphics_WaterfallBackdrop
D $C000 The bottom #N$98 rows of the screen, stored upside down. The attributes
. are at #R$E600.
E $C000 View the equivalent data in;
. #LIST
. { #YAKF$5D00 }
. LIST#
N $C000 #UDGARRAY#($20,,,$20,,$02($C000-$D21F-$01-$0100)[#FOR$00,$12(n,(
. $E8E0-n*$20)-($E8FF-n*$20),;)])(waterfall)
  $C000,$1300,$20

b $D300 Graphics: Temple Backdrop
@ $D300 label=Graphics_TempleBackdrop
D $D300 The bottom #N$98 rows of the screen, stored upside down. The attributes
. are at #R$E900.
E $D300 View the equivalent data in;
. #LIST
. { #YAKF$6B00 }
. LIST#
N $D300 #UDGARRAY#($20,,,$20,,$02($D300-$E51F-$01-$0100)[#FOR$00,$12(n,(
. $EBE0-n*$20)-($EBFF-n*$20),;)])(temple)
  $D300,$1300,$20

b $E600 Waterfall Backdrop Attributes
@ $E600 label=WaterfallBackdrop_Attributes
D $E600 The attributes for the whole screen, used with #R$C000.
E $E600 View the equivalent data in;
. #LIST
. { #YAKF$5D00 }
. LIST#
  $E600,$0300,$20

b $E900 Temple Backdrop Attributes
@ $E900 label=TempleBackdrop_Attributes
D $E900 The attributes for the whole screen, used with #R$D300.
E $E900 View the equivalent data in;
. #LIST
. { #YAKF$7160 }
. LIST#
  $E900,$0300,$20

s $EC00
  $EC00,$1400
