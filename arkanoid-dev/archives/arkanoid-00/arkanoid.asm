; Compiled with 1.32.273.0
--------------------------------------------------------------------
startup: ; startup
0801 : 0b __ __ INV
0802 : 08 __ __ PHP
0803 : 0a __ __ ASL
0804 : 00 __ __ BRK
0805 : 9e __ __ INV
0806 : 32 __ __ INV
0807 : 30 36 __ BMI $083f ; (startup + 62)
0809 : 31 00 __ AND ($00),y 
080b : 00 __ __ BRK
080c : 00 __ __ BRK
080d : ba __ __ TSX
080e : 8e 2c 0f STX $0f2c ; (spentry + 0)
0811 : a2 0f __ LDX #$0f
0813 : a0 32 __ LDY #$32
0815 : a9 00 __ LDA #$00
0817 : 85 19 __ STA IP + 0 
0819 : 86 1a __ STX IP + 1 
081b : e0 0f __ CPX #$0f
081d : f0 0b __ BEQ $082a ; (startup + 41)
081f : 91 19 __ STA (IP + 0),y 
0821 : c8 __ __ INY
0822 : d0 fb __ BNE $081f ; (startup + 30)
0824 : e8 __ __ INX
0825 : d0 f2 __ BNE $0819 ; (startup + 24)
0827 : 91 19 __ STA (IP + 0),y 
0829 : c8 __ __ INY
082a : c0 74 __ CPY #$74
082c : d0 f9 __ BNE $0827 ; (startup + 38)
082e : a9 00 __ LDA #$00
0830 : a2 f7 __ LDX #$f7
0832 : d0 03 __ BNE $0837 ; (startup + 54)
0834 : 95 00 __ STA $00,x 
0836 : e8 __ __ INX
0837 : e0 f7 __ CPX #$f7
0839 : d0 f9 __ BNE $0834 ; (startup + 51)
083b : a9 f6 __ LDA #$f6
083d : 85 23 __ STA SP + 0 
083f : a9 9f __ LDA #$9f
0841 : 85 24 __ STA SP + 1 
0843 : 20 80 08 JSR $0880 ; (main.s1 + 0)
0846 : a9 4c __ LDA #$4c
0848 : 85 54 __ STA $54 
084a : a9 00 __ LDA #$00
084c : 85 13 __ STA P6 
084e : a9 19 __ LDA #$19
0850 : 85 16 __ STA P9 
0852 : 60 __ __ RTS
--------------------------------------------------------------------
main: ; main()->i16
; 127, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s1:
0880 : a5 53 __ LDA T8 + 0 
0882 : 8d f8 9f STA $9ff8 ; (main@stack + 0)
0885 : a5 54 __ LDA T8 + 1 
0887 : 8d f9 9f STA $9ff9 ; (main@stack + 1)
.s4:
088a : a9 00 __ LDA #$00
088c : 85 4d __ STA T3 + 0 
088e : 8d 20 d0 STA $d020 
0891 : 8d 21 d0 STA $d021 
0894 : 8d 32 0f STA $0f32 ; (score + 0)
0897 : 8d 33 0f STA $0f33 ; (score + 1)
089a : 8d 35 0f STA $0f35 ; (lives + 1)
089d : a9 03 __ LDA #$03
089f : 8d 34 0f STA $0f34 ; (lives + 0)
08a2 : 20 b5 0b JSR $0bb5 ; (draw_arena.s4 + 0)
08a5 : 20 16 0d JSR $0d16 ; (init_bricks.s4 + 0)
08a8 : 20 83 0d JSR $0d83 ; (reset_ball.s4 + 0)
08ab : 20 5a 0c JSR $0c5a ; (update_hud.s4 + 0)
.l5:
08ae : ad 34 0f LDA $0f34 ; (lives + 0)
08b1 : 85 4e __ STA T4 + 0 
08b3 : ad 35 0f LDA $0f35 ; (lives + 1)
08b6 : 30 16 __ BMI $08ce ; (main.s6 + 0)
.s73:
08b8 : 85 4f __ STA T4 + 1 
08ba : 05 4e __ ORA T4 + 0 
08bc : f0 10 __ BEQ $08ce ; (main.s6 + 0)
.s11:
08be : ad 36 0f LDA $0f36 ; (bricks_left + 0)
08c1 : 85 50 __ STA T5 + 0 
08c3 : ad 37 0f LDA $0f37 ; (bricks_left + 1)
08c6 : 30 06 __ BMI $08ce ; (main.s6 + 0)
.s72:
08c8 : 85 51 __ STA T5 + 1 
08ca : 05 50 __ ORA T5 + 0 
08cc : d0 4a __ BNE $0918 ; (main.s12 + 0)
.s6:
08ce : ad 37 0f LDA $0f37 ; (bricks_left + 1)
08d1 : 0d 36 0f ORA $0f36 ; (bricks_left + 0)
08d4 : f0 0b __ BEQ $08e1 ; (main.s10 + 0)
.s7:
08d6 : a9 e3 __ LDA #$e3
08d8 : 85 49 __ STA T1 + 0 
08da : a9 09 __ LDA #$09
08dc : a2 0d __ LDX #$0d
08de : 4c e9 08 JMP $08e9 ; (main.s8 + 0)
.s10:
08e1 : a9 da __ LDA #$da
08e3 : 85 49 __ STA T1 + 0 
08e5 : a9 08 __ LDA #$08
08e7 : a2 0d __ LDX #$0d
.s8:
08e9 : 86 4a __ STX T1 + 1 
08eb : 85 4b __ STA T2 + 0 
08ed : a9 00 __ LDA #$00
08ef : 85 4d __ STA T3 + 0 
08f1 : 85 0e __ STA P1 
08f3 : 85 10 __ STA P3 
08f5 : a9 0c __ LDA #$0c
08f7 : 85 0f __ STA P2 
08f9 : a9 07 __ LDA #$07
08fb : 85 12 __ STA P5 
08fd : a9 10 __ LDA #$10
08ff : 85 0d __ STA P0 
0901 : a0 00 __ LDY #$00
.l76:
0903 : b1 49 __ LDA (T1 + 0),y 
0905 : 29 3f __ AND #$3f
0907 : 85 11 __ STA P4 
0909 : 20 c9 0c JSR $0cc9 ; (plot.s4 + 0)
090c : e6 0d __ INC P0 
090e : e6 4d __ INC T3 + 0 
0910 : a4 4d __ LDY T3 + 0 
0912 : c4 4b __ CPY T2 + 0 
0914 : 90 ed __ BCC $0903 ; (main.l76 + 0)
.l9:
0916 : b0 fe __ BCS $0916 ; (main.l9 + 0)
.s12:
0918 : a9 fa __ LDA #$fa
.l74:
091a : cd 12 d0 CMP $d012 
091d : d0 fb __ BNE $091a ; (main.l74 + 0)
.l75:
091f : cd 12 d0 CMP $d012 
0922 : f0 fb __ BEQ $091f ; (main.l75 + 0)
.s13:
0924 : a9 20 __ LDA #$20
0926 : 85 11 __ STA P4 
0928 : a9 00 __ LDA #$00
092a : 85 12 __ STA P5 
092c : 20 ae 0d JSR $0dae ; (draw_paddle.s4 + 0)
092f : 20 15 0f JSR $0f15 ; (plot@proxy + 0)
0932 : e6 4d __ INC T3 + 0 
0934 : a5 4d __ LDA T3 + 0 
0936 : 4a __ __ LSR
0937 : b0 41 __ BCS $097a ; (main.s14 + 0)
.s62:
0939 : ad 00 dc LDA $dc00 
093c : 49 ff __ EOR #$ff
093e : aa __ __ TAX
093f : 29 04 __ AND #$04
0941 : f0 1c __ BEQ $095f ; (main.s63 + 0)
.s68:
0943 : ad 6b 0f LDA $0f6b ; (paddle_x + 1)
0946 : 30 17 __ BMI $095f ; (main.s63 + 0)
.s71:
0948 : d0 07 __ BNE $0951 ; (main.s69 + 0)
.s70:
094a : ad 6a 0f LDA $0f6a ; (paddle_x + 0)
094d : c9 0b __ CMP #$0b
094f : 90 0e __ BCC $095f ; (main.s63 + 0)
.s69:
0951 : ad 6a 0f LDA $0f6a ; (paddle_x + 0)
0954 : 18 __ __ CLC
0955 : 69 ff __ ADC #$ff
0957 : 8d 6a 0f STA $0f6a ; (paddle_x + 0)
095a : b0 03 __ BCS $095f ; (main.s63 + 0)
.s78:
095c : ce 6b 0f DEC $0f6b ; (paddle_x + 1)
.s63:
095f : 8a __ __ TXA
0960 : 29 08 __ AND #$08
0962 : f0 16 __ BEQ $097a ; (main.s14 + 0)
.s64:
0964 : ad 6b 0f LDA $0f6b ; (paddle_x + 1)
0967 : 30 09 __ BMI $0972 ; (main.s65 + 0)
.s67:
0969 : d0 0f __ BNE $097a ; (main.s14 + 0)
.s66:
096b : ad 6a 0f LDA $0f6a ; (paddle_x + 0)
096e : c9 1a __ CMP #$1a
0970 : b0 08 __ BCS $097a ; (main.s14 + 0)
.s65:
0972 : ee 6a 0f INC $0f6a ; (paddle_x + 0)
0975 : d0 03 __ BNE $097a ; (main.s14 + 0)
.s79:
0977 : ee 6b 0f INC $0f6b ; (paddle_x + 1)
.s14:
097a : a5 4d __ LDA T3 + 0 
097c : 29 03 __ AND #$03
097e : f0 26 __ BEQ $09a6 ; (main.s18 + 0)
.s15:
0980 : ad 35 0f LDA $0f35 ; (lives + 1)
0983 : 10 03 __ BPL $0988 ; (main.s17 + 0)
0985 : 4c ae 08 JMP $08ae ; (main.l5 + 0)
.s17:
0988 : 0d 34 0f ORA $0f34 ; (lives + 0)
098b : f0 f8 __ BEQ $0985 ; (main.s15 + 5)
.s16:
098d : a9 a0 __ LDA #$a0
098f : 85 11 __ STA P4 
0991 : a9 03 __ LDA #$03
0993 : 85 12 __ STA P5 
0995 : 20 ae 0d JSR $0dae ; (draw_paddle.s4 + 0)
0998 : a9 51 __ LDA #$51
099a : 85 11 __ STA P4 
099c : a9 01 __ LDA #$01
099e : 85 12 __ STA P5 
09a0 : 20 15 0f JSR $0f15 ; (plot@proxy + 0)
09a3 : 4c ae 08 JMP $08ae ; (main.l5 + 0)
.s18:
09a6 : ad 72 0f LDA $0f72 ; (ball_dy + 0)
09a9 : 18 __ __ CLC
09aa : 65 0f __ ADC P2 
09ac : 85 53 __ STA T8 + 0 
09ae : ad 73 0f LDA $0f73 ; (ball_dy + 1)
09b1 : 65 10 __ ADC P3 
09b3 : 85 54 __ STA T8 + 1 
09b5 : ad 70 0f LDA $0f70 ; (ball_dx + 0)
09b8 : 18 __ __ CLC
09b9 : 65 0d __ ADC P0 
09bb : 85 4b __ STA T2 + 0 
09bd : ad 71 0f LDA $0f71 ; (ball_dx + 1)
09c0 : 65 0e __ ADC P1 
09c2 : 30 14 __ BMI $09d8 ; (main.s58 + 0)
.s61:
09c4 : 85 4c __ STA T2 + 1 
09c6 : d0 06 __ BNE $09ce ; (main.s19 + 0)
.s60:
09c8 : a5 4b __ LDA T2 + 0 
09ca : c9 0a __ CMP #$0a
09cc : 90 0a __ BCC $09d8 ; (main.s58 + 0)
.s19:
09ce : a5 4c __ LDA T2 + 1 
09d0 : d0 06 __ BNE $09d8 ; (main.s58 + 0)
.s59:
09d2 : a5 4b __ LDA T2 + 0 
09d4 : c9 1e __ CMP #$1e
09d6 : 90 20 __ BCC $09f8 ; (main.s20 + 0)
.s58:
09d8 : 38 __ __ SEC
09d9 : a9 00 __ LDA #$00
09db : ed 70 0f SBC $0f70 ; (ball_dx + 0)
09de : 8d 70 0f STA $0f70 ; (ball_dx + 0)
09e1 : a9 00 __ LDA #$00
09e3 : ed 71 0f SBC $0f71 ; (ball_dx + 1)
09e6 : 8d 71 0f STA $0f71 ; (ball_dx + 1)
09e9 : ad 70 0f LDA $0f70 ; (ball_dx + 0)
09ec : 18 __ __ CLC
09ed : 65 0d __ ADC P0 
09ef : 85 4b __ STA T2 + 0 
09f1 : ad 71 0f LDA $0f71 ; (ball_dx + 1)
09f4 : 65 0e __ ADC P1 
09f6 : 85 4c __ STA T2 + 1 
.s20:
09f8 : a5 54 __ LDA T8 + 1 
09fa : 30 04 __ BMI $0a00 ; (main.s56 + 0)
.s57:
09fc : 05 53 __ ORA T8 + 0 
09fe : d0 20 __ BNE $0a20 ; (main.s21 + 0)
.s56:
0a00 : 38 __ __ SEC
0a01 : a9 00 __ LDA #$00
0a03 : ed 72 0f SBC $0f72 ; (ball_dy + 0)
0a06 : 8d 72 0f STA $0f72 ; (ball_dy + 0)
0a09 : a9 00 __ LDA #$00
0a0b : ed 73 0f SBC $0f73 ; (ball_dy + 1)
0a0e : 8d 73 0f STA $0f73 ; (ball_dy + 1)
0a11 : 18 __ __ CLC
0a12 : a5 0f __ LDA P2 
0a14 : 6d 72 0f ADC $0f72 ; (ball_dy + 0)
0a17 : 85 53 __ STA T8 + 0 
0a19 : a5 10 __ LDA P3 
0a1b : 6d 73 0f ADC $0f73 ; (ball_dy + 1)
0a1e : 85 54 __ STA T8 + 1 
.s21:
0a20 : a5 54 __ LDA T8 + 1 
0a22 : d0 41 __ BNE $0a65 ; (main.s22 + 0)
.s55:
0a24 : a5 53 __ LDA T8 + 0 
0a26 : c9 16 __ CMP #$16
0a28 : d0 3b __ BNE $0a65 ; (main.s22 + 0)
.s36:
0a2a : a5 4c __ LDA T2 + 1 
0a2c : cd 6b 0f CMP $0f6b ; (paddle_x + 1)
0a2f : d0 09 __ BNE $0a3a ; (main.s54 + 0)
.s51:
0a31 : a5 4b __ LDA T2 + 0 
0a33 : cd 6a 0f CMP $0f6a ; (paddle_x + 0)
.s52:
0a36 : b0 09 __ BCS $0a41 ; (main.s37 + 0)
0a38 : 90 2b __ BCC $0a65 ; (main.s22 + 0)
.s54:
0a3a : 4d 6b 0f EOR $0f6b ; (paddle_x + 1)
0a3d : 10 f7 __ BPL $0a36 ; (main.s52 + 0)
.s53:
0a3f : b0 24 __ BCS $0a65 ; (main.s22 + 0)
.s37:
0a41 : ad 6a 0f LDA $0f6a ; (paddle_x + 0)
0a44 : 18 __ __ CLC
0a45 : 69 04 __ ADC #$04
0a47 : 85 49 __ STA T1 + 0 
0a49 : ad 6b 0f LDA $0f6b ; (paddle_x + 1)
0a4c : 69 00 __ ADC #$00
0a4e : 85 4a __ STA T1 + 1 
0a50 : a5 4c __ LDA T2 + 1 
0a52 : c5 4a __ CMP T1 + 1 
0a54 : d0 09 __ BNE $0a5f ; (main.s50 + 0)
.s47:
0a56 : a5 4b __ LDA T2 + 0 
0a58 : c5 49 __ CMP T1 + 0 
.s48:
0a5a : b0 09 __ BCS $0a65 ; (main.s22 + 0)
0a5c : 4c 53 0b JMP $0b53 ; (main.s38 + 0)
.s50:
0a5f : 45 4a __ EOR T1 + 1 
0a61 : 10 f7 __ BPL $0a5a ; (main.s48 + 0)
.s49:
0a63 : b0 f7 __ BCS $0a5c ; (main.s48 + 2)
.s22:
0a65 : a5 54 __ LDA T8 + 1 
0a67 : 10 03 __ BPL $0a6c ; (main.s35 + 0)
0a69 : 4c 10 0b JMP $0b10 ; (main.s23 + 0)
.s35:
0a6c : d0 06 __ BNE $0a74 ; (main.s28 + 0)
.s34:
0a6e : a5 53 __ LDA T8 + 0 
0a70 : c9 03 __ CMP #$03
0a72 : 90 f5 __ BCC $0a69 ; (main.s22 + 4)
.s28:
0a74 : a5 54 __ LDA T8 + 1 
0a76 : d0 f1 __ BNE $0a69 ; (main.s22 + 4)
.s33:
0a78 : a5 53 __ LDA T8 + 0 
0a7a : c9 08 __ CMP #$08
0a7c : b0 eb __ BCS $0a69 ; (main.s22 + 4)
.s29:
0a7e : 38 __ __ SEC
0a7f : a5 4b __ LDA T2 + 0 
0a81 : e9 0a __ SBC #$0a
0a83 : a8 __ __ TAY
0a84 : a5 4c __ LDA T2 + 1 
0a86 : e9 00 __ SBC #$00
0a88 : aa __ __ TAX
0a89 : 0a __ __ ASL
0a8a : 98 __ __ TYA
0a8b : 69 00 __ ADC #$00
0a8d : 85 49 __ STA T1 + 0 
0a8f : 8a __ __ TXA
0a90 : 69 00 __ ADC #$00
0a92 : c9 80 __ CMP #$80
0a94 : 6a __ __ ROR
0a95 : 66 49 __ ROR T1 + 0 
0a97 : aa __ __ TAX
0a98 : d0 76 __ BNE $0b10 ; (main.s23 + 0)
.s32:
0a9a : a5 49 __ LDA T1 + 0 
0a9c : c9 0a __ CMP #$0a
0a9e : b0 70 __ BCS $0b10 ; (main.s23 + 0)
.s30:
0aa0 : a6 53 __ LDX T8 + 0 
0aa2 : 7d 06 0f ADC $0f06,x ; (__multab10L + 0)
0aa5 : a8 __ __ TAY
0aa6 : b9 1a 0f LDA $0f1a,y ; (plot@proxy + 5)
0aa9 : f0 65 __ BEQ $0b10 ; (main.s23 + 0)
.s31:
0aab : a9 00 __ LDA #$00
0aad : 99 1a 0f STA $0f1a,y ; (plot@proxy + 5)
0ab0 : 18 __ __ CLC
0ab1 : a5 50 __ LDA T5 + 0 
0ab3 : 69 ff __ ADC #$ff
0ab5 : 8d 36 0f STA $0f36 ; (bricks_left + 0)
0ab8 : a5 51 __ LDA T5 + 1 
0aba : 69 ff __ ADC #$ff
0abc : 8d 37 0f STA $0f37 ; (bricks_left + 1)
0abf : ad 32 0f LDA $0f32 ; (score + 0)
0ac2 : 18 __ __ CLC
0ac3 : 69 0a __ ADC #$0a
0ac5 : 8d 32 0f STA $0f32 ; (score + 0)
0ac8 : 90 03 __ BCC $0acd ; (main.s81 + 0)
.s80:
0aca : ee 33 0f INC $0f33 ; (score + 1)
.s81:
0acd : 20 5a 0c JSR $0c5a ; (update_hud.s4 + 0)
0ad0 : a5 53 __ LDA T8 + 0 
0ad2 : 85 0f __ STA P2 
0ad4 : a9 00 __ LDA #$00
0ad6 : 85 0e __ STA P1 
0ad8 : 85 12 __ STA P5 
0ada : a9 20 __ LDA #$20
0adc : 85 11 __ STA P4 
0ade : 18 __ __ CLC
0adf : a5 49 __ LDA T1 + 0 
0ae1 : 69 05 __ ADC #$05
0ae3 : 0a __ __ ASL
0ae4 : 85 0d __ STA P0 
0ae6 : 20 0e 0f JSR $0f0e ; (plot@proxy + 0)
0ae9 : e6 0d __ INC P0 
0aeb : 20 c9 0c JSR $0cc9 ; (plot.s4 + 0)
0aee : 38 __ __ SEC
0aef : a9 00 __ LDA #$00
0af1 : ed 72 0f SBC $0f72 ; (ball_dy + 0)
0af4 : 8d 72 0f STA $0f72 ; (ball_dy + 0)
0af7 : a9 00 __ LDA #$00
0af9 : ed 73 0f SBC $0f73 ; (ball_dy + 1)
0afc : 8d 73 0f STA $0f73 ; (ball_dy + 1)
0aff : ad 72 0f LDA $0f72 ; (ball_dy + 0)
0b02 : 18 __ __ CLC
0b03 : 6d 6e 0f ADC $0f6e ; (ball_y + 0)
0b06 : 85 53 __ STA T8 + 0 
0b08 : ad 73 0f LDA $0f73 ; (ball_dy + 1)
0b0b : 6d 6f 0f ADC $0f6f ; (ball_y + 1)
0b0e : 85 54 __ STA T8 + 1 
.s23:
0b10 : a5 4b __ LDA T2 + 0 
0b12 : 8d 6c 0f STA $0f6c ; (ball_x + 0)
0b15 : a5 4c __ LDA T2 + 1 
0b17 : 8d 6d 0f STA $0f6d ; (ball_x + 1)
0b1a : a5 53 __ LDA T8 + 0 
0b1c : 8d 6e 0f STA $0f6e ; (ball_y + 0)
0b1f : a5 54 __ LDA T8 + 1 
0b21 : 8d 6f 0f STA $0f6f ; (ball_y + 1)
0b24 : 10 03 __ BPL $0b29 ; (main.s27 + 0)
0b26 : 4c 80 09 JMP $0980 ; (main.s15 + 0)
.s27:
0b29 : d0 06 __ BNE $0b31 ; (main.s24 + 0)
.s26:
0b2b : a5 53 __ LDA T8 + 0 
0b2d : c9 18 __ CMP #$18
0b2f : 90 f5 __ BCC $0b26 ; (main.s23 + 22)
.s24:
0b31 : 18 __ __ CLC
0b32 : a5 4e __ LDA T4 + 0 
0b34 : 69 ff __ ADC #$ff
0b36 : 85 4e __ STA T4 + 0 
0b38 : 8d 34 0f STA $0f34 ; (lives + 0)
0b3b : a5 4f __ LDA T4 + 1 
0b3d : 69 ff __ ADC #$ff
0b3f : 85 4f __ STA T4 + 1 
0b41 : 8d 35 0f STA $0f35 ; (lives + 1)
0b44 : 20 5a 0c JSR $0c5a ; (update_hud.s4 + 0)
0b47 : a5 4e __ LDA T4 + 0 
0b49 : 05 4f __ ORA T4 + 1 
0b4b : f0 d9 __ BEQ $0b26 ; (main.s23 + 22)
.s25:
0b4d : 20 83 0d JSR $0d83 ; (reset_ball.s4 + 0)
0b50 : 4c 8d 09 JMP $098d ; (main.s16 + 0)
.s38:
0b53 : a9 ff __ LDA #$ff
0b55 : 8d 72 0f STA $0f72 ; (ball_dy + 0)
0b58 : 8d 73 0f STA $0f73 ; (ball_dy + 1)
0b5b : 18 __ __ CLC
0b5c : a5 0f __ LDA P2 
0b5e : 69 ff __ ADC #$ff
0b60 : 85 53 __ STA T8 + 0 
0b62 : a5 10 __ LDA P3 
0b64 : 69 ff __ ADC #$ff
0b66 : 85 54 __ STA T8 + 1 
0b68 : a5 4c __ LDA T2 + 1 
0b6a : cd 6b 0f CMP $0f6b ; (paddle_x + 1)
0b6d : d0 12 __ BNE $0b81 ; (main.s39 + 0)
.s46:
0b6f : a5 4b __ LDA T2 + 0 
0b71 : cd 6a 0f CMP $0f6a ; (paddle_x + 0)
0b74 : d0 0b __ BNE $0b81 ; (main.s39 + 0)
.s45:
0b76 : a9 ff __ LDA #$ff
0b78 : 8d 70 0f STA $0f70 ; (ball_dx + 0)
.s77:
0b7b : 8d 71 0f STA $0f71 ; (ball_dx + 1)
0b7e : 4c a0 0b JMP $0ba0 ; (main.s40 + 0)
.s39:
0b81 : 38 __ __ SEC
0b82 : a5 49 __ LDA T1 + 0 
0b84 : e9 01 __ SBC #$01
0b86 : 85 49 __ STA T1 + 0 
0b88 : a5 4a __ LDA T1 + 1 
0b8a : e9 00 __ SBC #$00
0b8c : c5 4c __ CMP T2 + 1 
0b8e : d0 10 __ BNE $0ba0 ; (main.s40 + 0)
.s44:
0b90 : a5 4b __ LDA T2 + 0 
0b92 : c5 49 __ CMP T1 + 0 
0b94 : d0 0a __ BNE $0ba0 ; (main.s40 + 0)
.s43:
0b96 : a9 01 __ LDA #$01
0b98 : 8d 70 0f STA $0f70 ; (ball_dx + 0)
0b9b : a9 00 __ LDA #$00
0b9d : 8d 71 0f STA $0f71 ; (ball_dx + 1)
.s40:
0ba0 : a5 10 __ LDA P3 
0ba2 : 10 03 __ BPL $0ba7 ; (main.s42 + 0)
0ba4 : 4c 10 0b JMP $0b10 ; (main.s23 + 0)
.s42:
0ba7 : f0 03 __ BEQ $0bac ; (main.s41 + 0)
0ba9 : 4c 74 0a JMP $0a74 ; (main.s28 + 0)
.s41:
0bac : a5 0f __ LDA P2 
0bae : c9 04 __ CMP #$04
0bb0 : 90 f2 __ BCC $0ba4 ; (main.s40 + 4)
0bb2 : 4c 74 0a JMP $0a74 ; (main.s28 + 0)
--------------------------------------------------------------------
draw_arena: ; draw_arena()->void
;  53, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0bb5 : a9 20 __ LDA #$20
0bb7 : a2 fa __ LDX #$fa
.l6:
0bb9 : ca __ __ DEX
0bba : 9d 00 04 STA $0400,x 
0bbd : 9d fa 04 STA $04fa,x 
0bc0 : 9d f4 05 STA $05f4,x 
0bc3 : 9d ee 06 STA $06ee,x 
0bc6 : d0 f1 __ BNE $0bb9 ; (draw_arena.l6 + 0)
.s5:
0bc8 : a9 01 __ LDA #$01
0bca : a2 fa __ LDX #$fa
.l8:
0bcc : ca __ __ DEX
0bcd : 9d 00 d8 STA $d800,x 
0bd0 : 9d fa d8 STA $d8fa,x 
0bd3 : 9d f4 d9 STA $d9f4,x 
0bd6 : 9d ee da STA $daee,x 
0bd9 : d0 f1 __ BNE $0bcc ; (draw_arena.l8 + 0)
.s7:
0bdb : a9 00 __ LDA #$00
0bdd : 85 0e __ STA P1 
0bdf : 85 0f __ STA P2 
0be1 : 85 10 __ STA P3 
0be3 : a9 66 __ LDA #$66
0be5 : 85 11 __ STA P4 
0be7 : a9 0c __ LDA #$0c
0be9 : 85 12 __ STA P5 
.l11:
0beb : a9 09 __ LDA #$09
0bed : 85 0d __ STA P0 
0bef : 20 c9 0c JSR $0cc9 ; (plot.s4 + 0)
0bf2 : a9 1e __ LDA #$1e
0bf4 : 85 0d __ STA P0 
0bf6 : 20 c9 0c JSR $0cc9 ; (plot.s4 + 0)
0bf9 : e6 0f __ INC P2 
0bfb : a5 0f __ LDA P2 
0bfd : c9 19 __ CMP #$19
0bff : 90 ea __ BCC $0beb ; (draw_arena.l11 + 0)
.s10:
0c01 : a9 00 __ LDA #$00
0c03 : 85 0e __ STA P1 
0c05 : 85 0f __ STA P2 
0c07 : 85 10 __ STA P3 
0c09 : a9 66 __ LDA #$66
0c0b : 85 11 __ STA P4 
0c0d : a9 0c __ LDA #$0c
0c0f : 85 12 __ STA P5 
0c11 : a9 09 __ LDA #$09
.l12:
0c13 : 85 0d __ STA P0 
0c15 : 20 c9 0c JSR $0cc9 ; (plot.s4 + 0)
0c18 : 18 __ __ CLC
0c19 : a5 0d __ LDA P0 
0c1b : 69 01 __ ADC #$01
0c1d : c9 1f __ CMP #$1f
0c1f : 90 f2 __ BCC $0c13 ; (draw_arena.l12 + 0)
.s9:
0c21 : a9 00 __ LDA #$00
0c23 : 85 43 __ STA T1 + 0 
0c25 : 85 0e __ STA P1 
0c27 : a9 0f __ LDA #$0f
0c29 : 85 12 __ STA P5 
0c2b : a9 02 __ LDA #$02
0c2d : 85 0d __ STA P0 
0c2f : a2 00 __ LDX #$00
.l13:
0c31 : bd 0a 0d LDA $0d0a,x 
0c34 : 29 3f __ AND #$3f
0c36 : 85 11 __ STA P4 
0c38 : a9 03 __ LDA #$03
0c3a : 85 0f __ STA P2 
0c3c : 20 c9 0c JSR $0cc9 ; (plot.s4 + 0)
0c3f : a9 07 __ LDA #$07
0c41 : 85 0f __ STA P2 
0c43 : a6 43 __ LDX T1 + 0 
0c45 : bd 10 0d LDA $0d10,x 
0c48 : 29 3f __ AND #$3f
0c4a : 85 11 __ STA P4 
0c4c : 20 c9 0c JSR $0cc9 ; (plot.s4 + 0)
0c4f : e6 0d __ INC P0 
0c51 : e6 43 __ INC T1 + 0 
0c53 : a6 43 __ LDX T1 + 0 
0c55 : e0 05 __ CPX #$05
0c57 : 90 d8 __ BCC $0c31 ; (draw_arena.l13 + 0)
.s3:
0c59 : 60 __ __ RTS
--------------------------------------------------------------------
update_hud: ; update_hud()->void
;  77, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0c5a : a9 03 __ LDA #$03
0c5c : 85 43 __ STA T0 + 0 
0c5e : a9 01 __ LDA #$01
0c60 : 85 12 __ STA P5 
0c62 : a9 04 __ LDA #$04
0c64 : 85 0f __ STA P2 
0c66 : ad 33 0f LDA $0f33 ; (score + 1)
0c69 : a2 00 __ LDX #$00
0c6b : 86 10 __ STX P3 
0c6d : 86 0e __ STX P1 
0c6f : ac 32 0f LDY $0f32 ; (score + 0)
0c72 : 4c 8e 0c JMP $0c8e ; (update_hud.l5 + 0)
.s7:
0c75 : 85 43 __ STA T0 + 0 
0c77 : a5 44 __ LDA T1 + 0 
0c79 : 85 1b __ STA ACCU + 0 
0c7b : a5 45 __ LDA T1 + 1 
0c7d : 85 1c __ STA ACCU + 1 
0c7f : a9 0a __ LDA #$0a
0c81 : 85 03 __ STA WORK + 0 
0c83 : a9 00 __ LDA #$00
0c85 : 85 04 __ STA WORK + 1 
0c87 : 20 ed 0d JSR $0ded ; (divs16 + 0)
0c8a : a5 1c __ LDA ACCU + 1 
0c8c : a4 1b __ LDY ACCU + 0 
.l5:
0c8e : 84 44 __ STY T1 + 0 
0c90 : 84 1b __ STY ACCU + 0 
0c92 : 85 45 __ STA T1 + 1 
0c94 : 85 1c __ STA ACCU + 1 
0c96 : 18 __ __ CLC
0c97 : a5 43 __ LDA T0 + 0 
0c99 : 69 02 __ ADC #$02
0c9b : 85 0d __ STA P0 
0c9d : a9 00 __ LDA #$00
0c9f : 85 04 __ STA WORK + 1 
0ca1 : a9 0a __ LDA #$0a
0ca3 : 85 03 __ STA WORK + 0 
0ca5 : 20 af 0e JSR $0eaf ; (mods16 + 0)
0ca8 : 18 __ __ CLC
0ca9 : a5 05 __ LDA WORK + 2 
0cab : 69 30 __ ADC #$30
0cad : 85 11 __ STA P4 
0caf : 20 c9 0c JSR $0cc9 ; (plot.s4 + 0)
0cb2 : 18 __ __ CLC
0cb3 : a5 0d __ LDA P0 
0cb5 : 69 fd __ ADC #$fd
0cb7 : 10 bc __ BPL $0c75 ; (update_hud.s7 + 0)
.s6:
0cb9 : ad 34 0f LDA $0f34 ; (lives + 0)
0cbc : 18 __ __ CLC
0cbd : 69 30 __ ADC #$30
0cbf : 85 11 __ STA P4 
0cc1 : a9 04 __ LDA #$04
0cc3 : 85 0d __ STA P0 
0cc5 : a9 08 __ LDA #$08
0cc7 : 85 0f __ STA P2 
--------------------------------------------------------------------
plot: ; plot(i16,i16,u8,u8)->void
;  46, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0cc9 : a5 0f __ LDA P2 ; (y + 0)
0ccb : 0a __ __ ASL
0ccc : 85 07 __ STA WORK + 4 
0cce : a5 10 __ LDA P3 ; (y + 1)
0cd0 : 2a __ __ ROL
0cd1 : 06 07 __ ASL WORK + 4 
0cd3 : 2a __ __ ROL
0cd4 : aa __ __ TAX
0cd5 : 18 __ __ CLC
0cd6 : a5 07 __ LDA WORK + 4 
0cd8 : 65 0f __ ADC P2 ; (y + 0)
0cda : 85 1b __ STA ACCU + 0 
0cdc : 8a __ __ TXA
0cdd : 65 10 __ ADC P3 ; (y + 1)
0cdf : 06 1b __ ASL ACCU + 0 
0ce1 : 2a __ __ ROL
0ce2 : 06 1b __ ASL ACCU + 0 
0ce4 : 2a __ __ ROL
0ce5 : 06 1b __ ASL ACCU + 0 
0ce7 : 2a __ __ ROL
0ce8 : aa __ __ TAX
0ce9 : 18 __ __ CLC
0cea : a5 0d __ LDA P0 ; (x + 0)
0cec : 65 1b __ ADC ACCU + 0 
0cee : 85 1b __ STA ACCU + 0 
0cf0 : 8a __ __ TXA
0cf1 : 65 0e __ ADC P1 ; (x + 1)
0cf3 : 18 __ __ CLC
0cf4 : 69 04 __ ADC #$04
0cf6 : 85 1c __ STA ACCU + 1 
0cf8 : a5 11 __ LDA P4 ; (ch + 0)
0cfa : a0 00 __ LDY #$00
0cfc : 91 1b __ STA (ACCU + 0),y 
0cfe : 18 __ __ CLC
0cff : a5 1c __ LDA ACCU + 1 
0d01 : 69 d4 __ ADC #$d4
0d03 : 85 1c __ STA ACCU + 1 
0d05 : a5 12 __ LDA P5 ; (col + 0)
0d07 : 91 1b __ STA (ACCU + 0),y 
.s3:
0d09 : 60 __ __ RTS
--------------------------------------------------------------------
0d0a : __ __ __ BYT 53 43 4f 52 45 00                               : SCORE.
--------------------------------------------------------------------
0d10 : __ __ __ BYT 4c 49 56 45 53 00                               : LIVES.
--------------------------------------------------------------------
init_bricks: ; init_bricks()->void
;  94, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0d16 : a9 00 __ LDA #$00
0d18 : 85 45 __ STA T3 + 0 
0d1a : 8d 37 0f STA $0f37 ; (bricks_left + 1)
0d1d : 85 43 __ STA T1 + 0 
0d1f : 85 0e __ STA P1 
0d21 : 85 10 __ STA P3 
0d23 : a9 32 __ LDA #$32
0d25 : 8d 36 0f STA $0f36 ; (bricks_left + 0)
0d28 : a9 03 __ LDA #$03
0d2a : 85 44 __ STA T2 + 0 
0d2c : a9 a0 __ LDA #$a0
0d2e : 85 11 __ STA P4 
.l5:
0d30 : a5 44 __ LDA T2 + 0 
0d32 : 85 0f __ STA P2 
0d34 : a9 00 __ LDA #$00
0d36 : 85 46 __ STA T5 + 0 
0d38 : a9 0b __ LDA #$0b
0d3a : 85 47 __ STA T6 + 0 
0d3c : a9 0a __ LDA #$0a
0d3e : 18 __ __ CLC
0d3f : 90 02 __ BCC $0d43 ; (init_bricks.l8 + 0)
.s7:
0d41 : a5 48 __ LDA T7 + 0 
.l8:
0d43 : 85 0d __ STA P0 
0d45 : 69 02 __ ADC #$02
0d47 : 85 48 __ STA T7 + 0 
0d49 : 18 __ __ CLC
0d4a : a5 45 __ LDA T3 + 0 
0d4c : 65 46 __ ADC T5 + 0 
0d4e : aa __ __ TAX
0d4f : a9 01 __ LDA #$01
0d51 : 9d 38 0f STA $0f38,x ; (bricks[0][0] + 0)
0d54 : a6 43 __ LDX T1 + 0 
0d56 : bd 2d 0f LDA $0f2d,x ; (row_colors[0] + 0)
0d59 : 85 12 __ STA P5 
0d5b : 20 c9 0c JSR $0cc9 ; (plot.s4 + 0)
0d5e : a5 47 __ LDA T6 + 0 
0d60 : 85 0d __ STA P0 
0d62 : 18 __ __ CLC
0d63 : 69 02 __ ADC #$02
0d65 : 85 47 __ STA T6 + 0 
0d67 : 20 c9 0c JSR $0cc9 ; (plot.s4 + 0)
0d6a : e6 46 __ INC T5 + 0 
0d6c : a5 46 __ LDA T5 + 0 
0d6e : c9 0a __ CMP #$0a
0d70 : 90 cf __ BCC $0d41 ; (init_bricks.s7 + 0)
.s6:
0d72 : a5 45 __ LDA T3 + 0 
0d74 : 69 09 __ ADC #$09
0d76 : 85 45 __ STA T3 + 0 
0d78 : e6 44 __ INC T2 + 0 
0d7a : e6 43 __ INC T1 + 0 
0d7c : a5 43 __ LDA T1 + 0 
0d7e : c9 05 __ CMP #$05
0d80 : 90 ae __ BCC $0d30 ; (init_bricks.l5 + 0)
.s3:
0d82 : 60 __ __ RTS
--------------------------------------------------------------------
reset_ball: ; reset_ball()->void
; 107, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0d83 : a9 00 __ LDA #$00
0d85 : 8d 6b 0f STA $0f6b ; (paddle_x + 1)
0d88 : 8d 6d 0f STA $0f6d ; (ball_x + 1)
0d8b : 8d 6f 0f STA $0f6f ; (ball_y + 1)
0d8e : 8d 71 0f STA $0f71 ; (ball_dx + 1)
0d91 : a9 12 __ LDA #$12
0d93 : 8d 6a 0f STA $0f6a ; (paddle_x + 0)
0d96 : a9 ff __ LDA #$ff
0d98 : 8d 72 0f STA $0f72 ; (ball_dy + 0)
0d9b : 8d 73 0f STA $0f73 ; (ball_dy + 1)
0d9e : a9 13 __ LDA #$13
0da0 : 8d 6c 0f STA $0f6c ; (ball_x + 0)
0da3 : a9 15 __ LDA #$15
0da5 : 8d 6e 0f STA $0f6e ; (ball_y + 0)
0da8 : a9 01 __ LDA #$01
0daa : 8d 70 0f STA $0f70 ; (ball_dx + 0)
.s3:
0dad : 60 __ __ RTS
--------------------------------------------------------------------
draw_paddle: ; draw_paddle(u8,u8)->void
;  88, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0dae : ad 6a 0f LDA $0f6a ; (paddle_x + 0)
0db1 : 85 0d __ STA P0 
0db3 : a9 16 __ LDA #$16
0db5 : 85 0f __ STA P2 
0db7 : ad 6b 0f LDA $0f6b ; (paddle_x + 1)
0dba : 85 0e __ STA P1 
0dbc : 20 0e 0f JSR $0f0e ; (plot@proxy + 0)
0dbf : e6 0d __ INC P0 
0dc1 : d0 02 __ BNE $0dc5 ; (draw_paddle.s10 + 0)
.s9:
0dc3 : e6 0e __ INC P1 
.s10:
0dc5 : 20 c9 0c JSR $0cc9 ; (plot.s4 + 0)
0dc8 : e6 0d __ INC P0 
0dca : d0 02 __ BNE $0dce ; (draw_paddle.s6 + 0)
.s5:
0dcc : e6 0e __ INC P1 
.s6:
0dce : 20 c9 0c JSR $0cc9 ; (plot.s4 + 0)
0dd1 : e6 0d __ INC P0 
0dd3 : d0 02 __ BNE $0dd7 ; (draw_paddle.s8 + 0)
.s7:
0dd5 : e6 0e __ INC P1 
.s8:
0dd7 : 4c c9 0c JMP $0cc9 ; (plot.s4 + 0)
--------------------------------------------------------------------
0dda : __ __ __ BYT 59 4f 55 20 57 49 4e 21 00                      : YOU WIN!.
--------------------------------------------------------------------
0de3 : __ __ __ BYT 47 41 4d 45 20 4f 56 45 52 00                   : GAME OVER.
--------------------------------------------------------------------
divs16: ; divs16
0ded : 24 1c __ BIT ACCU + 1 
0def : 10 0d __ BPL $0dfe ; (divs16 + 17)
0df1 : 20 08 0e JSR $0e08 ; (negaccu + 0)
0df4 : 24 04 __ BIT WORK + 1 
0df6 : 10 0d __ BPL $0e05 ; (divs16 + 24)
0df8 : 20 16 0e JSR $0e16 ; (negtmp + 0)
0dfb : 4c 24 0e JMP $0e24 ; (divmod + 0)
0dfe : 24 04 __ BIT WORK + 1 
0e00 : 10 f9 __ BPL $0dfb ; (divs16 + 14)
0e02 : 20 16 0e JSR $0e16 ; (negtmp + 0)
0e05 : 20 24 0e JSR $0e24 ; (divmod + 0)
--------------------------------------------------------------------
negaccu: ; negaccu
0e08 : 38 __ __ SEC
0e09 : a9 00 __ LDA #$00
0e0b : e5 1b __ SBC ACCU + 0 
0e0d : 85 1b __ STA ACCU + 0 
0e0f : a9 00 __ LDA #$00
0e11 : e5 1c __ SBC ACCU + 1 
0e13 : 85 1c __ STA ACCU + 1 
0e15 : 60 __ __ RTS
--------------------------------------------------------------------
negtmp: ; negtmp
0e16 : 38 __ __ SEC
0e17 : a9 00 __ LDA #$00
0e19 : e5 03 __ SBC WORK + 0 
0e1b : 85 03 __ STA WORK + 0 
0e1d : a9 00 __ LDA #$00
0e1f : e5 04 __ SBC WORK + 1 
0e21 : 85 04 __ STA WORK + 1 
0e23 : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
0e24 : a5 1c __ LDA ACCU + 1 
0e26 : d0 3b __ BNE $0e63 ; (divmod + 63)
0e28 : a5 04 __ LDA WORK + 1 
0e2a : d0 1e __ BNE $0e4a ; (divmod + 38)
0e2c : 85 06 __ STA WORK + 3 
0e2e : a2 04 __ LDX #$04
0e30 : 06 1b __ ASL ACCU + 0 
0e32 : 2a __ __ ROL
0e33 : c5 03 __ CMP WORK + 0 
0e35 : 90 02 __ BCC $0e39 ; (divmod + 21)
0e37 : e5 03 __ SBC WORK + 0 
0e39 : 26 1b __ ROL ACCU + 0 
0e3b : 2a __ __ ROL
0e3c : c5 03 __ CMP WORK + 0 
0e3e : 90 02 __ BCC $0e42 ; (divmod + 30)
0e40 : e5 03 __ SBC WORK + 0 
0e42 : 26 1b __ ROL ACCU + 0 
0e44 : ca __ __ DEX
0e45 : d0 eb __ BNE $0e32 ; (divmod + 14)
0e47 : 85 05 __ STA WORK + 2 
0e49 : 60 __ __ RTS
0e4a : a5 1b __ LDA ACCU + 0 
0e4c : 85 05 __ STA WORK + 2 
0e4e : a5 1c __ LDA ACCU + 1 
0e50 : 85 06 __ STA WORK + 3 
0e52 : a9 00 __ LDA #$00
0e54 : 85 1b __ STA ACCU + 0 
0e56 : 85 1c __ STA ACCU + 1 
0e58 : 60 __ __ RTS
0e59 : 85 03 __ STA WORK + 0 
0e5b : a9 00 __ LDA #$00
0e5d : 85 04 __ STA WORK + 1 
0e5f : a5 1c __ LDA ACCU + 1 
0e61 : f0 c9 __ BEQ $0e2c ; (divmod + 8)
0e63 : a5 04 __ LDA WORK + 1 
0e65 : d0 1f __ BNE $0e86 ; (divmod + 98)
0e67 : a5 03 __ LDA WORK + 0 
0e69 : 30 1b __ BMI $0e86 ; (divmod + 98)
0e6b : a9 00 __ LDA #$00
0e6d : 85 06 __ STA WORK + 3 
0e6f : a2 10 __ LDX #$10
0e71 : 06 1b __ ASL ACCU + 0 
0e73 : 26 1c __ ROL ACCU + 1 
0e75 : 2a __ __ ROL
0e76 : c5 03 __ CMP WORK + 0 
0e78 : 90 02 __ BCC $0e7c ; (divmod + 88)
0e7a : e5 03 __ SBC WORK + 0 
0e7c : 26 1b __ ROL ACCU + 0 
0e7e : 26 1c __ ROL ACCU + 1 
0e80 : ca __ __ DEX
0e81 : d0 f2 __ BNE $0e75 ; (divmod + 81)
0e83 : 85 05 __ STA WORK + 2 
0e85 : 60 __ __ RTS
0e86 : a9 00 __ LDA #$00
0e88 : 85 05 __ STA WORK + 2 
0e8a : 85 06 __ STA WORK + 3 
0e8c : a0 10 __ LDY #$10
0e8e : 18 __ __ CLC
0e8f : 26 1b __ ROL ACCU + 0 
0e91 : 26 1c __ ROL ACCU + 1 
0e93 : 26 05 __ ROL WORK + 2 
0e95 : 26 06 __ ROL WORK + 3 
0e97 : 38 __ __ SEC
0e98 : a5 05 __ LDA WORK + 2 
0e9a : e5 03 __ SBC WORK + 0 
0e9c : aa __ __ TAX
0e9d : a5 06 __ LDA WORK + 3 
0e9f : e5 04 __ SBC WORK + 1 
0ea1 : 90 04 __ BCC $0ea7 ; (divmod + 131)
0ea3 : 86 05 __ STX WORK + 2 
0ea5 : 85 06 __ STA WORK + 3 
0ea7 : 88 __ __ DEY
0ea8 : d0 e5 __ BNE $0e8f ; (divmod + 107)
0eaa : 26 1b __ ROL ACCU + 0 
0eac : 26 1c __ ROL ACCU + 1 
0eae : 60 __ __ RTS
--------------------------------------------------------------------
mods16: ; mods16
0eaf : 24 1c __ BIT ACCU + 1 
0eb1 : 10 10 __ BPL $0ec3 ; (mods16 + 20)
0eb3 : 20 08 0e JSR $0e08 ; (negaccu + 0)
0eb6 : 24 04 __ BIT WORK + 1 
0eb8 : 10 03 __ BPL $0ebd ; (mods16 + 14)
0eba : 20 16 0e JSR $0e16 ; (negtmp + 0)
0ebd : 20 24 0e JSR $0e24 ; (divmod + 0)
0ec0 : 4c f8 0e JMP $0ef8 ; (negtmpb + 0)
0ec3 : 24 04 __ BIT WORK + 1 
0ec5 : 10 03 __ BPL $0eca ; (mods16 + 27)
0ec7 : 20 16 0e JSR $0e16 ; (negtmp + 0)
0eca : 4c 24 0e JMP $0e24 ; (divmod + 0)
0ecd : 60 __ __ RTS
--------------------------------------------------------------------
negtmpb: ; negtmpb
0ef8 : 38 __ __ SEC
0ef9 : a9 00 __ LDA #$00
0efb : e5 05 __ SBC WORK + 2 
0efd : 85 05 __ STA WORK + 2 
0eff : a9 00 __ LDA #$00
0f01 : e5 06 __ SBC WORK + 3 
0f03 : 85 06 __ STA WORK + 3 
0f05 : 60 __ __ RTS
--------------------------------------------------------------------
__multab10L:
0f06 : __ __ __ BYT 00 0a 14 1e 28 32 3c 46                         : ....(2<F
--------------------------------------------------------------------
plot@proxy: ; plot@proxy
0f0e : a9 00 __ LDA #$00
0f10 : 85 10 __ STA P3 
0f12 : 4c c9 0c JMP $0cc9 ; (plot.s4 + 0)
--------------------------------------------------------------------
plot@proxy: ; plot@proxy
0f15 : ad 6c 0f LDA $0f6c ; (ball_x + 0)
0f18 : 85 0d __ STA P0 
0f1a : ad 6d 0f LDA $0f6d ; (ball_x + 1)
0f1d : 85 0e __ STA P1 
0f1f : ad 6e 0f LDA $0f6e ; (ball_y + 0)
0f22 : 85 0f __ STA P2 
0f24 : ad 6f 0f LDA $0f6f ; (ball_y + 1)
0f27 : 85 10 __ STA P3 
0f29 : 4c c9 0c JMP $0cc9 ; (plot.s4 + 0)
--------------------------------------------------------------------
spentry:
0f2c : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
row_colors:
0f2d : __ __ __ BYT 02 08 07 05 0e                                  : .....
--------------------------------------------------------------------
score:
0f32 : __ __ __ BSS	2
--------------------------------------------------------------------
lives:
0f34 : __ __ __ BSS	2
--------------------------------------------------------------------
bricks_left:
0f36 : __ __ __ BSS	2
--------------------------------------------------------------------
bricks:
0f38 : __ __ __ BSS	50
--------------------------------------------------------------------
paddle_x:
0f6a : __ __ __ BSS	2
--------------------------------------------------------------------
ball_x:
0f6c : __ __ __ BSS	2
--------------------------------------------------------------------
ball_y:
0f6e : __ __ __ BSS	2
--------------------------------------------------------------------
ball_dx:
0f70 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_dy:
0f72 : __ __ __ BSS	2
