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
080e : 8e fa 0d STX $0dfa ; (spentry + 0)
0811 : a2 0f __ LDX #$0f
0813 : a0 fb __ LDY #$fb
0815 : a9 00 __ LDA #$00
0817 : 85 19 __ STA IP + 0 
0819 : 86 1a __ STX IP + 1 
081b : e0 10 __ CPX #$10
081d : f0 0b __ BEQ $082a ; (startup + 41)
081f : 91 19 __ STA (IP + 0),y 
0821 : c8 __ __ INY
0822 : d0 fb __ BNE $081f ; (startup + 30)
0824 : e8 __ __ INX
0825 : d0 f2 __ BNE $0819 ; (startup + 24)
0827 : 91 19 __ STA (IP + 0),y 
0829 : c8 __ __ INY
082a : c0 3d __ CPY #$3d
082c : d0 f9 __ BNE $0827 ; (startup + 38)
082e : a9 00 __ LDA #$00
0830 : a2 f7 __ LDX #$f7
0832 : d0 03 __ BNE $0837 ; (startup + 54)
0834 : 95 00 __ STA $00,x 
0836 : e8 __ __ INX
0837 : e0 f7 __ CPX #$f7
0839 : d0 f9 __ BNE $0834 ; (startup + 51)
083b : a9 fa __ LDA #$fa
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
; 182, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s1:
0880 : a5 53 __ LDA T6 + 0 
0882 : 8d fc 9f STA $9ffc ; (main@stack + 0)
.s4:
0885 : a9 00 __ LDA #$00
0887 : 8d 20 d0 STA $d020 
088a : 8d 21 d0 STA $d021 
088d : 8d fb 0f STA $0ffb ; (score + 0)
0890 : 8d fc 0f STA $0ffc ; (score + 1)
0893 : 8d fe 0f STA $0ffe ; (lives + 1)
0896 : a9 03 __ LDA #$03
0898 : 8d fd 0f STA $0ffd ; (lives + 0)
089b : 20 8b 0b JSR $0b8b ; (draw_arena.s4 + 0)
089e : 20 ec 0c JSR $0cec ; (init_bricks.s4 + 0)
08a1 : 20 59 0d JSR $0d59 ; (init_sprites.s4 + 0)
08a4 : 20 95 0d JSR $0d95 ; (reset_ball.s4 + 0)
08a7 : 20 30 0c JSR $0c30 ; (update_hud.s4 + 0)
.l5:
08aa : ad fd 0f LDA $0ffd ; (lives + 0)
08ad : 85 4f __ STA T4 + 0 
08af : ad fe 0f LDA $0ffe ; (lives + 1)
08b2 : 30 16 __ BMI $08ca ; (main.s6 + 0)
.s69:
08b4 : 85 50 __ STA T4 + 1 
08b6 : 05 4f __ ORA T4 + 0 
08b8 : f0 10 __ BEQ $08ca ; (main.s6 + 0)
.s11:
08ba : ad ff 0f LDA $0fff ; (bricks_left + 0)
08bd : 85 1b __ STA ACCU + 0 
08bf : ad 00 10 LDA $1000 ; (bricks_left + 1)
08c2 : 30 06 __ BMI $08ca ; (main.s6 + 0)
.s68:
08c4 : 85 1c __ STA ACCU + 1 
08c6 : 05 1b __ ORA ACCU + 0 
08c8 : d0 4f __ BNE $0919 ; (main.s12 + 0)
.s6:
08ca : a9 00 __ LDA #$00
08cc : 8d 15 d0 STA $d015 
08cf : ad 00 10 LDA $1000 ; (bricks_left + 1)
08d2 : 0d ff 0f ORA $0fff ; (bricks_left + 0)
08d5 : f0 0b __ BEQ $08e2 ; (main.s10 + 0)
.s7:
08d7 : a9 09 __ LDA #$09
08d9 : 85 49 __ STA T1 + 0 
08db : a9 09 __ LDA #$09
08dd : a2 0e __ LDX #$0e
08df : 4c ea 08 JMP $08ea ; (main.s8 + 0)
.s10:
08e2 : a9 00 __ LDA #$00
08e4 : 85 49 __ STA T1 + 0 
08e6 : a9 08 __ LDA #$08
08e8 : a2 0e __ LDX #$0e
.s8:
08ea : 86 4a __ STX T1 + 1 
08ec : 85 4b __ STA T2 + 0 
08ee : a9 00 __ LDA #$00
08f0 : 85 4d __ STA T3 + 0 
08f2 : 85 0e __ STA P1 
08f4 : 85 10 __ STA P3 
08f6 : a9 0c __ LDA #$0c
08f8 : 85 0f __ STA P2 
08fa : a9 07 __ LDA #$07
08fc : 85 12 __ STA P5 
08fe : a9 10 __ LDA #$10
0900 : 85 0d __ STA P0 
0902 : a0 00 __ LDY #$00
.l72:
0904 : b1 49 __ LDA (T1 + 0),y 
0906 : 29 3f __ AND #$3f
0908 : 85 11 __ STA P4 
090a : 20 9f 0c JSR $0c9f ; (plot.s4 + 0)
090d : e6 0d __ INC P0 
090f : e6 4d __ INC T3 + 0 
0911 : a4 4d __ LDY T3 + 0 
0913 : c4 4b __ CPY T2 + 0 
0915 : 90 ed __ BCC $0904 ; (main.l72 + 0)
.l9:
0917 : b0 fe __ BCS $0917 ; (main.l9 + 0)
.s12:
0919 : a9 fa __ LDA #$fa
.l70:
091b : cd 12 d0 CMP $d012 
091e : d0 fb __ BNE $091b ; (main.l70 + 0)
.l71:
0920 : cd 12 d0 CMP $d012 
0923 : f0 fb __ BEQ $0920 ; (main.l71 + 0)
.s13:
0925 : ad 00 dc LDA $dc00 
0928 : 49 ff __ EOR #$ff
092a : aa __ __ TAX
092b : 29 04 __ AND #$04
092d : f0 1c __ BEQ $094b ; (main.s14 + 0)
.s64:
092f : ad 34 10 LDA $1034 ; (paddle_x + 1)
0932 : 30 17 __ BMI $094b ; (main.s14 + 0)
.s67:
0934 : d0 07 __ BNE $093d ; (main.s65 + 0)
.s66:
0936 : ad 33 10 LDA $1033 ; (paddle_x + 0)
0939 : c9 69 __ CMP #$69
093b : 90 0e __ BCC $094b ; (main.s14 + 0)
.s65:
093d : ad 33 10 LDA $1033 ; (paddle_x + 0)
0940 : 18 __ __ CLC
0941 : 69 ff __ ADC #$ff
0943 : 8d 33 10 STA $1033 ; (paddle_x + 0)
0946 : b0 03 __ BCS $094b ; (main.s14 + 0)
.s75:
0948 : ce 34 10 DEC $1034 ; (paddle_x + 1)
.s14:
094b : 8a __ __ TXA
094c : 29 08 __ AND #$08
094e : f0 16 __ BEQ $0966 ; (main.s15 + 0)
.s60:
0950 : ad 34 10 LDA $1034 ; (paddle_x + 1)
0953 : 30 09 __ BMI $095e ; (main.s61 + 0)
.s63:
0955 : d0 0f __ BNE $0966 ; (main.s15 + 0)
.s62:
0957 : ad 33 10 LDA $1033 ; (paddle_x + 0)
095a : c9 d8 __ CMP #$d8
095c : b0 08 __ BCS $0966 ; (main.s15 + 0)
.s61:
095e : ee 33 10 INC $1033 ; (paddle_x + 0)
0961 : d0 03 __ BNE $0966 ; (main.s15 + 0)
.s76:
0963 : ee 34 10 INC $1034 ; (paddle_x + 1)
.s15:
0966 : ad 3b 10 LDA $103b ; (ball_dy + 0)
0969 : 18 __ __ CLC
096a : 6d 37 10 ADC $1037 ; (ball_y + 0)
096d : 85 51 __ STA T5 + 0 
096f : ad 3c 10 LDA $103c ; (ball_dy + 1)
0972 : 6d 38 10 ADC $1038 ; (ball_y + 1)
0975 : 85 52 __ STA T5 + 1 
0977 : ad 39 10 LDA $1039 ; (ball_dx + 0)
097a : 0a __ __ ASL
097b : 85 49 __ STA T1 + 0 
097d : ad 3a 10 LDA $103a ; (ball_dx + 1)
0980 : 2a __ __ ROL
0981 : aa __ __ TAX
0982 : ad 35 10 LDA $1035 ; (ball_x + 0)
0985 : 18 __ __ CLC
0986 : 65 49 __ ADC T1 + 0 
0988 : 85 4d __ STA T3 + 0 
098a : 8a __ __ TXA
098b : 6d 36 10 ADC $1036 ; (ball_x + 1)
098e : 30 0a __ BMI $099a ; (main.s57 + 0)
.s59:
0990 : 85 4e __ STA T3 + 1 
0992 : d0 19 __ BNE $09ad ; (main.s16 + 0)
.s58:
0994 : a5 4d __ LDA T3 + 0 
0996 : c9 68 __ CMP #$68
0998 : b0 13 __ BCS $09ad ; (main.s16 + 0)
.s57:
099a : a9 01 __ LDA #$01
099c : 8d 39 10 STA $1039 ; (ball_dx + 0)
099f : a9 00 __ LDA #$00
09a1 : 8d 3a 10 STA $103a ; (ball_dx + 1)
09a4 : a2 68 __ LDX #$68
.s73:
09a6 : 86 4d __ STX T3 + 0 
09a8 : 85 4e __ STA T3 + 1 
09aa : 4c c9 09 JMP $09c9 ; (main.s17 + 0)
.s16:
09ad : a9 01 __ LDA #$01
09af : c5 4e __ CMP T3 + 1 
09b1 : f0 04 __ BEQ $09b7 ; (main.s55 + 0)
.s56:
09b3 : 90 06 __ BCC $09bb ; (main.s54 + 0)
09b5 : b0 12 __ BCS $09c9 ; (main.s17 + 0)
.s55:
09b7 : a5 4d __ LDA T3 + 0 
09b9 : f0 0e __ BEQ $09c9 ; (main.s17 + 0)
.s54:
09bb : a9 ff __ LDA #$ff
09bd : 8d 39 10 STA $1039 ; (ball_dx + 0)
09c0 : 8d 3a 10 STA $103a ; (ball_dx + 1)
09c3 : a9 01 __ LDA #$01
09c5 : a2 00 __ LDX #$00
09c7 : f0 dd __ BEQ $09a6 ; (main.s73 + 0)
.s17:
09c9 : a5 52 __ LDA T5 + 1 
09cb : 30 08 __ BMI $09d5 ; (main.s51 + 0)
.s53:
09cd : d0 19 __ BNE $09e8 ; (main.s18 + 0)
.s52:
09cf : a5 51 __ LDA T5 + 0 
09d1 : c9 3a __ CMP #$3a
09d3 : b0 13 __ BCS $09e8 ; (main.s18 + 0)
.s51:
09d5 : a9 00 __ LDA #$00
09d7 : 8d 3c 10 STA $103c ; (ball_dy + 1)
09da : 85 52 __ STA T5 + 1 
09dc : a9 01 __ LDA #$01
09de : 8d 3b 10 STA $103b ; (ball_dy + 0)
09e1 : a9 3a __ LDA #$3a
09e3 : 85 51 __ STA T5 + 0 
09e5 : 4c 93 0a JMP $0a93 ; (main.s19 + 0)
.s18:
09e8 : ad 3c 10 LDA $103c ; (ball_dy + 1)
09eb : 10 03 __ BPL $09f0 ; (main.s50 + 0)
09ed : 4c 71 0a JMP $0a71 ; (main.s79 + 0)
.s50:
09f0 : 0d 3b 10 ORA $103b ; (ball_dy + 0)
09f3 : f0 7c __ BEQ $0a71 ; (main.s79 + 0)
.s28:
09f5 : a5 52 __ LDA T5 + 1 
09f7 : f0 05 __ BEQ $09fe ; (main.s49 + 0)
.s80:
09f9 : a5 51 __ LDA T5 + 0 
09fb : 4c 04 0a JMP $0a04 ; (main.s29 + 0)
.s49:
09fe : a5 51 __ LDA T5 + 0 
0a00 : c9 da __ CMP #$da
0a02 : 90 e1 __ BCC $09e5 ; (main.s51 + 16)
.s29:
0a04 : 18 __ __ CLC
0a05 : 69 08 __ ADC #$08
0a07 : aa __ __ TAX
0a08 : a5 52 __ LDA T5 + 1 
0a0a : 69 00 __ ADC #$00
0a0c : d0 63 __ BNE $0a71 ; (main.s79 + 0)
.s48:
0a0e : e0 e9 __ CPX #$e9
0a10 : b0 5f __ BCS $0a71 ; (main.s79 + 0)
.s30:
0a12 : 2c 34 10 BIT $1034 ; (paddle_x + 1)
0a15 : 30 13 __ BMI $0a2a ; (main.s31 + 0)
.s47:
0a17 : a5 4d __ LDA T3 + 0 
0a19 : 69 08 __ ADC #$08
0a1b : aa __ __ TAX
0a1c : a5 4e __ LDA T3 + 1 
0a1e : 69 00 __ ADC #$00
0a20 : cd 34 10 CMP $1034 ; (paddle_x + 1)
0a23 : d0 03 __ BNE $0a28 ; (main.s46 + 0)
.s45:
0a25 : ec 33 10 CPX $1033 ; (paddle_x + 0)
.s46:
0a28 : 90 47 __ BCC $0a71 ; (main.s79 + 0)
.s31:
0a2a : ad 33 10 LDA $1033 ; (paddle_x + 0)
0a2d : 18 __ __ CLC
0a2e : 69 30 __ ADC #$30
0a30 : aa __ __ TAX
0a31 : ad 34 10 LDA $1034 ; (paddle_x + 1)
0a34 : 69 00 __ ADC #$00
0a36 : 30 39 __ BMI $0a71 ; (main.s79 + 0)
.s44:
0a38 : a8 __ __ TAY
0a39 : c4 4e __ CPY T3 + 1 
0a3b : d0 02 __ BNE $0a3f ; (main.s43 + 0)
.s42:
0a3d : e4 4d __ CPX T3 + 0 
.s43:
0a3f : 90 30 __ BCC $0a71 ; (main.s79 + 0)
.s32:
0a41 : a9 ff __ LDA #$ff
0a43 : 8d 3b 10 STA $103b ; (ball_dy + 0)
0a46 : 8d 3c 10 STA $103c ; (ball_dy + 1)
0a49 : a9 da __ LDA #$da
0a4b : 85 51 __ STA T5 + 0 
0a4d : a9 00 __ LDA #$00
0a4f : 85 52 __ STA T5 + 1 
0a51 : 8a __ __ TXA
0a52 : 69 db __ ADC #$db
0a54 : 85 4b __ STA T2 + 0 
0a56 : 98 __ __ TYA
0a57 : 69 ff __ ADC #$ff
0a59 : 85 4c __ STA T2 + 1 
0a5b : 30 19 __ BMI $0a76 ; (main.s33 + 0)
.s41:
0a5d : a5 4e __ LDA T3 + 1 
0a5f : c5 4c __ CMP T2 + 1 
0a61 : d0 04 __ BNE $0a67 ; (main.s40 + 0)
.s39:
0a63 : a5 4d __ LDA T3 + 0 
0a65 : c5 4b __ CMP T2 + 0 
.s40:
0a67 : b0 0d __ BCS $0a76 ; (main.s33 + 0)
.s38:
0a69 : a9 ff __ LDA #$ff
0a6b : 8d 39 10 STA $1039 ; (ball_dx + 0)
.s74:
0a6e : 8d 3a 10 STA $103a ; (ball_dx + 1)
.s79:
0a71 : a5 51 __ LDA T5 + 0 
0a73 : 4c 93 0a JMP $0a93 ; (main.s19 + 0)
.s33:
0a76 : 18 __ __ CLC
0a77 : a5 4b __ LDA T2 + 0 
0a79 : 69 10 __ ADC #$10
0a7b : aa __ __ TAX
0a7c : a5 4c __ LDA T2 + 1 
0a7e : 69 00 __ ADC #$00
0a80 : 30 08 __ BMI $0a8a ; (main.s34 + 0)
.s37:
0a82 : c5 4e __ CMP T3 + 1 
0a84 : d0 02 __ BNE $0a88 ; (main.s36 + 0)
.s35:
0a86 : e4 4d __ CPX T3 + 0 
.s36:
0a88 : b0 e7 __ BCS $0a71 ; (main.s79 + 0)
.s34:
0a8a : a9 01 __ LDA #$01
0a8c : 8d 39 10 STA $1039 ; (ball_dx + 0)
0a8f : a9 00 __ LDA #$00
0a91 : f0 db __ BEQ $0a6e ; (main.s74 + 0)
.s19:
0a93 : 38 __ __ SEC
0a94 : e9 2e __ SBC #$2e
0a96 : aa __ __ TAX
0a97 : a5 52 __ LDA T5 + 1 
0a99 : e9 00 __ SBC #$00
0a9b : 4a __ __ LSR
0a9c : 85 4c __ STA T2 + 1 
0a9e : 8a __ __ TXA
0a9f : 6a __ __ ROR
0aa0 : 46 4c __ LSR T2 + 1 
0aa2 : 6a __ __ ROR
0aa3 : 46 4c __ LSR T2 + 1 
0aa5 : 6a __ __ ROR
0aa6 : 85 4b __ STA T2 + 0 
0aa8 : a5 4c __ LDA T2 + 1 
0aaa : d0 7a __ BNE $0b26 ; (main.s20 + 0)
.s27:
0aac : a5 4b __ LDA T2 + 0 
0aae : c9 03 __ CMP #$03
0ab0 : 90 74 __ BCC $0b26 ; (main.s20 + 0)
.s26:
0ab2 : c9 08 __ CMP #$08
0ab4 : b0 70 __ BCS $0b26 ; (main.s20 + 0)
.s24:
0ab6 : 38 __ __ SEC
0ab7 : a5 4d __ LDA T3 + 0 
0ab9 : e9 14 __ SBC #$14
0abb : 4a __ __ LSR
0abc : 4a __ __ LSR
0abd : 4a __ __ LSR
0abe : 38 __ __ SEC
0abf : e9 0a __ SBC #$0a
0ac1 : 4a __ __ LSR
0ac2 : 85 53 __ STA T6 + 0 
0ac4 : a6 4b __ LDX T2 + 0 
0ac6 : 18 __ __ CLC
0ac7 : 7d 2c 0f ADC $0f2c,x ; (__multab10L + 0)
0aca : a8 __ __ TAY
0acb : b9 e3 0f LDA $0fe3,y ; (bitshift[0] + 32)
0ace : f0 56 __ BEQ $0b26 ; (main.s20 + 0)
.s25:
0ad0 : a9 00 __ LDA #$00
0ad2 : 99 e3 0f STA $0fe3,y ; (bitshift[0] + 32)
0ad5 : 18 __ __ CLC
0ad6 : a5 1b __ LDA ACCU + 0 
0ad8 : 69 ff __ ADC #$ff
0ada : 8d ff 0f STA $0fff ; (bricks_left + 0)
0add : a5 1c __ LDA ACCU + 1 
0adf : 69 ff __ ADC #$ff
0ae1 : 8d 00 10 STA $1000 ; (bricks_left + 1)
0ae4 : ad fb 0f LDA $0ffb ; (score + 0)
0ae7 : 18 __ __ CLC
0ae8 : 69 0a __ ADC #$0a
0aea : 8d fb 0f STA $0ffb ; (score + 0)
0aed : 90 03 __ BCC $0af2 ; (main.s78 + 0)
.s77:
0aef : ee fc 0f INC $0ffc ; (score + 1)
.s78:
0af2 : 20 30 0c JSR $0c30 ; (update_hud.s4 + 0)
0af5 : a5 4b __ LDA T2 + 0 
0af7 : 85 0f __ STA P2 
0af9 : a9 00 __ LDA #$00
0afb : 85 0e __ STA P1 
0afd : 85 10 __ STA P3 
0aff : 85 12 __ STA P5 
0b01 : a9 20 __ LDA #$20
0b03 : 85 11 __ STA P4 
0b05 : 18 __ __ CLC
0b06 : a5 53 __ LDA T6 + 0 
0b08 : 69 05 __ ADC #$05
0b0a : 0a __ __ ASL
0b0b : 85 0d __ STA P0 
0b0d : 20 9f 0c JSR $0c9f ; (plot.s4 + 0)
0b10 : e6 0d __ INC P0 
0b12 : 20 9f 0c JSR $0c9f ; (plot.s4 + 0)
0b15 : 38 __ __ SEC
0b16 : a9 00 __ LDA #$00
0b18 : ed 3b 10 SBC $103b ; (ball_dy + 0)
0b1b : 8d 3b 10 STA $103b ; (ball_dy + 0)
0b1e : a9 00 __ LDA #$00
0b20 : ed 3c 10 SBC $103c ; (ball_dy + 1)
0b23 : 8d 3c 10 STA $103c ; (ball_dy + 1)
.s20:
0b26 : a5 4d __ LDA T3 + 0 
0b28 : 8d 35 10 STA $1035 ; (ball_x + 0)
0b2b : a5 4e __ LDA T3 + 1 
0b2d : 8d 36 10 STA $1036 ; (ball_x + 1)
0b30 : a5 51 __ LDA T5 + 0 
0b32 : 8d 37 10 STA $1037 ; (ball_y + 0)
0b35 : a5 52 __ LDA T5 + 1 
0b37 : 8d 38 10 STA $1038 ; (ball_y + 1)
0b3a : ad 33 10 LDA $1033 ; (paddle_x + 0)
0b3d : 85 0e __ STA P1 
0b3f : ad 34 10 LDA $1034 ; (paddle_x + 1)
0b42 : 85 0f __ STA P2 
0b44 : 20 34 0f JSR $0f34 ; (set_sprite_pos@proxy + 0)
0b47 : e6 0d __ INC P0 
0b49 : a5 4d __ LDA T3 + 0 
0b4b : 85 0e __ STA P1 
0b4d : a5 4e __ LDA T3 + 1 
0b4f : 85 0f __ STA P2 
0b51 : a5 51 __ LDA T5 + 0 
0b53 : 85 10 __ STA P3 
0b55 : a5 52 __ LDA T5 + 1 
0b57 : 85 11 __ STA P4 
0b59 : 20 d2 0d JSR $0dd2 ; (set_sprite_pos.s4 + 0)
0b5c : a5 11 __ LDA P4 
0b5e : d0 09 __ BNE $0b69 ; (main.s21 + 0)
.s23:
0b60 : a5 10 __ LDA P3 
0b62 : c9 f2 __ CMP #$f2
0b64 : b0 03 __ BCS $0b69 ; (main.s21 + 0)
0b66 : 4c aa 08 JMP $08aa ; (main.l5 + 0)
.s21:
0b69 : 18 __ __ CLC
0b6a : a5 4f __ LDA T4 + 0 
0b6c : 69 ff __ ADC #$ff
0b6e : 85 4f __ STA T4 + 0 
0b70 : 8d fd 0f STA $0ffd ; (lives + 0)
0b73 : a5 50 __ LDA T4 + 1 
0b75 : 69 ff __ ADC #$ff
0b77 : 85 50 __ STA T4 + 1 
0b79 : 8d fe 0f STA $0ffe ; (lives + 1)
0b7c : 20 30 0c JSR $0c30 ; (update_hud.s4 + 0)
0b7f : a5 4f __ LDA T4 + 0 
0b81 : 05 50 __ ORA T4 + 1 
0b83 : f0 e1 __ BEQ $0b66 ; (main.s23 + 6)
.s22:
0b85 : 20 95 0d JSR $0d95 ; (reset_ball.s4 + 0)
0b88 : 4c aa 08 JMP $08aa ; (main.l5 + 0)
--------------------------------------------------------------------
draw_arena: ; draw_arena()->void
; 121, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0b8b : a9 20 __ LDA #$20
0b8d : a2 fa __ LDX #$fa
.l6:
0b8f : ca __ __ DEX
0b90 : 9d 00 04 STA $0400,x 
0b93 : 9d fa 04 STA $04fa,x 
0b96 : 9d f4 05 STA $05f4,x 
0b99 : 9d ee 06 STA $06ee,x 
0b9c : d0 f1 __ BNE $0b8f ; (draw_arena.l6 + 0)
.s5:
0b9e : a9 01 __ LDA #$01
0ba0 : a2 fa __ LDX #$fa
.l8:
0ba2 : ca __ __ DEX
0ba3 : 9d 00 d8 STA $d800,x 
0ba6 : 9d fa d8 STA $d8fa,x 
0ba9 : 9d f4 d9 STA $d9f4,x 
0bac : 9d ee da STA $daee,x 
0baf : d0 f1 __ BNE $0ba2 ; (draw_arena.l8 + 0)
.s7:
0bb1 : a9 00 __ LDA #$00
0bb3 : 85 0e __ STA P1 
0bb5 : 85 0f __ STA P2 
0bb7 : 85 10 __ STA P3 
0bb9 : a9 66 __ LDA #$66
0bbb : 85 11 __ STA P4 
0bbd : a9 0c __ LDA #$0c
0bbf : 85 12 __ STA P5 
.l11:
0bc1 : a9 09 __ LDA #$09
0bc3 : 85 0d __ STA P0 
0bc5 : 20 9f 0c JSR $0c9f ; (plot.s4 + 0)
0bc8 : a9 1e __ LDA #$1e
0bca : 85 0d __ STA P0 
0bcc : 20 9f 0c JSR $0c9f ; (plot.s4 + 0)
0bcf : e6 0f __ INC P2 
0bd1 : a5 0f __ LDA P2 
0bd3 : c9 19 __ CMP #$19
0bd5 : 90 ea __ BCC $0bc1 ; (draw_arena.l11 + 0)
.s10:
0bd7 : a9 00 __ LDA #$00
0bd9 : 85 0e __ STA P1 
0bdb : 85 0f __ STA P2 
0bdd : 85 10 __ STA P3 
0bdf : a9 66 __ LDA #$66
0be1 : 85 11 __ STA P4 
0be3 : a9 0c __ LDA #$0c
0be5 : 85 12 __ STA P5 
0be7 : a9 09 __ LDA #$09
.l12:
0be9 : 85 0d __ STA P0 
0beb : 20 9f 0c JSR $0c9f ; (plot.s4 + 0)
0bee : 18 __ __ CLC
0bef : a5 0d __ LDA P0 
0bf1 : 69 01 __ ADC #$01
0bf3 : c9 1f __ CMP #$1f
0bf5 : 90 f2 __ BCC $0be9 ; (draw_arena.l12 + 0)
.s9:
0bf7 : a9 00 __ LDA #$00
0bf9 : 85 43 __ STA T1 + 0 
0bfb : 85 0e __ STA P1 
0bfd : a9 0f __ LDA #$0f
0bff : 85 12 __ STA P5 
0c01 : a9 02 __ LDA #$02
0c03 : 85 0d __ STA P0 
0c05 : a2 00 __ LDX #$00
.l13:
0c07 : bd e0 0c LDA $0ce0,x 
0c0a : 29 3f __ AND #$3f
0c0c : 85 11 __ STA P4 
0c0e : a9 03 __ LDA #$03
0c10 : 85 0f __ STA P2 
0c12 : 20 9f 0c JSR $0c9f ; (plot.s4 + 0)
0c15 : a9 07 __ LDA #$07
0c17 : 85 0f __ STA P2 
0c19 : a6 43 __ LDX T1 + 0 
0c1b : bd e6 0c LDA $0ce6,x 
0c1e : 29 3f __ AND #$3f
0c20 : 85 11 __ STA P4 
0c22 : 20 9f 0c JSR $0c9f ; (plot.s4 + 0)
0c25 : e6 0d __ INC P0 
0c27 : e6 43 __ INC T1 + 0 
0c29 : a6 43 __ LDX T1 + 0 
0c2b : e0 05 __ CPX #$05
0c2d : 90 d8 __ BCC $0c07 ; (draw_arena.l13 + 0)
.s3:
0c2f : 60 __ __ RTS
--------------------------------------------------------------------
update_hud: ; update_hud()->void
; 141, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0c30 : a9 03 __ LDA #$03
0c32 : 85 43 __ STA T0 + 0 
0c34 : a9 01 __ LDA #$01
0c36 : 85 12 __ STA P5 
0c38 : a9 04 __ LDA #$04
0c3a : 85 0f __ STA P2 
0c3c : ad fc 0f LDA $0ffc ; (score + 1)
0c3f : a2 00 __ LDX #$00
0c41 : 86 10 __ STX P3 
0c43 : 86 0e __ STX P1 
0c45 : ac fb 0f LDY $0ffb ; (score + 0)
0c48 : 4c 64 0c JMP $0c64 ; (update_hud.l5 + 0)
.s7:
0c4b : 85 43 __ STA T0 + 0 
0c4d : a5 44 __ LDA T1 + 0 
0c4f : 85 1b __ STA ACCU + 0 
0c51 : a5 45 __ LDA T1 + 1 
0c53 : 85 1c __ STA ACCU + 1 
0c55 : a9 0a __ LDA #$0a
0c57 : 85 03 __ STA WORK + 0 
0c59 : a9 00 __ LDA #$00
0c5b : 85 04 __ STA WORK + 1 
0c5d : 20 13 0e JSR $0e13 ; (divs16 + 0)
0c60 : a5 1c __ LDA ACCU + 1 
0c62 : a4 1b __ LDY ACCU + 0 
.l5:
0c64 : 84 44 __ STY T1 + 0 
0c66 : 84 1b __ STY ACCU + 0 
0c68 : 85 45 __ STA T1 + 1 
0c6a : 85 1c __ STA ACCU + 1 
0c6c : 18 __ __ CLC
0c6d : a5 43 __ LDA T0 + 0 
0c6f : 69 02 __ ADC #$02
0c71 : 85 0d __ STA P0 
0c73 : a9 00 __ LDA #$00
0c75 : 85 04 __ STA WORK + 1 
0c77 : a9 0a __ LDA #$0a
0c79 : 85 03 __ STA WORK + 0 
0c7b : 20 d5 0e JSR $0ed5 ; (mods16 + 0)
0c7e : 18 __ __ CLC
0c7f : a5 05 __ LDA WORK + 2 
0c81 : 69 30 __ ADC #$30
0c83 : 85 11 __ STA P4 
0c85 : 20 9f 0c JSR $0c9f ; (plot.s4 + 0)
0c88 : 18 __ __ CLC
0c89 : a5 0d __ LDA P0 
0c8b : 69 fd __ ADC #$fd
0c8d : 10 bc __ BPL $0c4b ; (update_hud.s7 + 0)
.s6:
0c8f : ad fd 0f LDA $0ffd ; (lives + 0)
0c92 : 18 __ __ CLC
0c93 : 69 30 __ ADC #$30
0c95 : 85 11 __ STA P4 
0c97 : a9 04 __ LDA #$04
0c99 : 85 0d __ STA P0 
0c9b : a9 08 __ LDA #$08
0c9d : 85 0f __ STA P2 
--------------------------------------------------------------------
plot: ; plot(i16,i16,u8,u8)->void
;  86, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0c9f : a5 0f __ LDA P2 ; (y + 0)
0ca1 : 0a __ __ ASL
0ca2 : 85 07 __ STA WORK + 4 
0ca4 : a5 10 __ LDA P3 ; (y + 1)
0ca6 : 2a __ __ ROL
0ca7 : 06 07 __ ASL WORK + 4 
0ca9 : 2a __ __ ROL
0caa : aa __ __ TAX
0cab : 18 __ __ CLC
0cac : a5 07 __ LDA WORK + 4 
0cae : 65 0f __ ADC P2 ; (y + 0)
0cb0 : 85 1b __ STA ACCU + 0 
0cb2 : 8a __ __ TXA
0cb3 : 65 10 __ ADC P3 ; (y + 1)
0cb5 : 06 1b __ ASL ACCU + 0 
0cb7 : 2a __ __ ROL
0cb8 : 06 1b __ ASL ACCU + 0 
0cba : 2a __ __ ROL
0cbb : 06 1b __ ASL ACCU + 0 
0cbd : 2a __ __ ROL
0cbe : aa __ __ TAX
0cbf : 18 __ __ CLC
0cc0 : a5 0d __ LDA P0 ; (x + 0)
0cc2 : 65 1b __ ADC ACCU + 0 
0cc4 : 85 1b __ STA ACCU + 0 
0cc6 : 8a __ __ TXA
0cc7 : 65 0e __ ADC P1 ; (x + 1)
0cc9 : 18 __ __ CLC
0cca : 69 04 __ ADC #$04
0ccc : 85 1c __ STA ACCU + 1 
0cce : a5 11 __ LDA P4 ; (ch + 0)
0cd0 : a0 00 __ LDY #$00
0cd2 : 91 1b __ STA (ACCU + 0),y 
0cd4 : 18 __ __ CLC
0cd5 : a5 1c __ LDA ACCU + 1 
0cd7 : 69 d4 __ ADC #$d4
0cd9 : 85 1c __ STA ACCU + 1 
0cdb : a5 12 __ LDA P5 ; (col + 0)
0cdd : 91 1b __ STA (ACCU + 0),y 
.s3:
0cdf : 60 __ __ RTS
--------------------------------------------------------------------
0ce0 : __ __ __ BYT 53 43 4f 52 45 00                               : SCORE.
--------------------------------------------------------------------
0ce6 : __ __ __ BYT 4c 49 56 45 53 00                               : LIVES.
--------------------------------------------------------------------
init_bricks: ; init_bricks()->void
; 150, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0cec : a9 00 __ LDA #$00
0cee : 85 45 __ STA T3 + 0 
0cf0 : 8d 00 10 STA $1000 ; (bricks_left + 1)
0cf3 : 85 43 __ STA T1 + 0 
0cf5 : 85 0e __ STA P1 
0cf7 : 85 10 __ STA P3 
0cf9 : a9 32 __ LDA #$32
0cfb : 8d ff 0f STA $0fff ; (bricks_left + 0)
0cfe : a9 03 __ LDA #$03
0d00 : 85 44 __ STA T2 + 0 
0d02 : a9 a0 __ LDA #$a0
0d04 : 85 11 __ STA P4 
.l5:
0d06 : a5 44 __ LDA T2 + 0 
0d08 : 85 0f __ STA P2 
0d0a : a9 00 __ LDA #$00
0d0c : 85 46 __ STA T5 + 0 
0d0e : a9 0b __ LDA #$0b
0d10 : 85 47 __ STA T6 + 0 
0d12 : a9 0a __ LDA #$0a
0d14 : 18 __ __ CLC
0d15 : 90 02 __ BCC $0d19 ; (init_bricks.l8 + 0)
.s7:
0d17 : a5 48 __ LDA T7 + 0 
.l8:
0d19 : 85 0d __ STA P0 
0d1b : 69 02 __ ADC #$02
0d1d : 85 48 __ STA T7 + 0 
0d1f : 18 __ __ CLC
0d20 : a5 45 __ LDA T3 + 0 
0d22 : 65 46 __ ADC T5 + 0 
0d24 : aa __ __ TAX
0d25 : a9 01 __ LDA #$01
0d27 : 9d 01 10 STA $1001,x ; (bricks[0][0] + 0)
0d2a : a6 43 __ LDX T1 + 0 
0d2c : bd fb 0d LDA $0dfb,x ; (row_colors[0] + 0)
0d2f : 85 12 __ STA P5 
0d31 : 20 9f 0c JSR $0c9f ; (plot.s4 + 0)
0d34 : a5 47 __ LDA T6 + 0 
0d36 : 85 0d __ STA P0 
0d38 : 18 __ __ CLC
0d39 : 69 02 __ ADC #$02
0d3b : 85 47 __ STA T6 + 0 
0d3d : 20 9f 0c JSR $0c9f ; (plot.s4 + 0)
0d40 : e6 46 __ INC T5 + 0 
0d42 : a5 46 __ LDA T5 + 0 
0d44 : c9 0a __ CMP #$0a
0d46 : 90 cf __ BCC $0d17 ; (init_bricks.s7 + 0)
.s6:
0d48 : a5 45 __ LDA T3 + 0 
0d4a : 69 09 __ ADC #$09
0d4c : 85 45 __ STA T3 + 0 
0d4e : e6 44 __ INC T2 + 0 
0d50 : e6 43 __ INC T1 + 0 
0d52 : a5 43 __ LDA T1 + 0 
0d54 : c9 05 __ CMP #$05
0d56 : 90 ae __ BCC $0d06 ; (init_bricks.l5 + 0)
.s3:
0d58 : 60 __ __ RTS
--------------------------------------------------------------------
init_sprites: ; init_sprites()->void
; 102, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0d59 : a9 80 __ LDA #$80
0d5b : 8d f8 07 STA $07f8 
0d5e : a9 81 __ LDA #$81
0d60 : 8d f9 07 STA $07f9 
0d63 : a2 03 __ LDX #$03
0d65 : 8e 27 d0 STX $d027 
0d68 : a9 01 __ LDA #$01
0d6a : 8d 28 d0 STA $d028 
0d6d : 8d 1d d0 STA $d01d 
0d70 : a9 00 __ LDA #$00
0d72 : 8d 17 d0 STA $d017 
0d75 : 8d 1b d0 STA $d01b 
0d78 : 8d 1c d0 STA $d01c 
0d7b : 8e 15 d0 STX $d015 
0d7e : a2 3f __ LDX #$3f
.l5:
0d80 : bd 43 0f LDA $0f43,x ; (paddle_shape[0] + 0)
0d83 : 9d 00 20 STA $2000,x 
0d86 : ca __ __ DEX
0d87 : 10 f7 __ BPL $0d80 ; (init_sprites.l5 + 0)
.s6:
0d89 : a2 3f __ LDX #$3f
.l7:
0d8b : bd 83 0f LDA $0f83,x ; (ball_shape[0] + 0)
0d8e : 9d 40 20 STA $2040,x 
0d91 : ca __ __ DEX
0d92 : 10 f7 __ BPL $0d8b ; (init_sprites.l7 + 0)
.s3:
0d94 : 60 __ __ RTS
--------------------------------------------------------------------
reset_ball: ; reset_ball()->void
; 163, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0d95 : a9 00 __ LDA #$00
0d97 : 8d 34 10 STA $1034 ; (paddle_x + 1)
0d9a : 8d 36 10 STA $1036 ; (ball_x + 1)
0d9d : 8d 38 10 STA $1038 ; (ball_y + 1)
0da0 : 8d 3a 10 STA $103a ; (ball_dx + 1)
0da3 : a9 ff __ LDA #$ff
0da5 : 8d 3b 10 STA $103b ; (ball_dy + 0)
0da8 : 8d 3c 10 STA $103c ; (ball_dy + 1)
0dab : a9 b4 __ LDA #$b4
0dad : 8d 35 10 STA $1035 ; (ball_x + 0)
0db0 : a9 da __ LDA #$da
0db2 : 8d 37 10 STA $1037 ; (ball_y + 0)
0db5 : a9 01 __ LDA #$01
0db7 : 8d 39 10 STA $1039 ; (ball_dx + 0)
0dba : a9 00 __ LDA #$00
0dbc : 85 0f __ STA P2 
0dbe : a9 a0 __ LDA #$a0
0dc0 : 8d 33 10 STA $1033 ; (paddle_x + 0)
0dc3 : 85 0e __ STA P1 
0dc5 : 20 34 0f JSR $0f34 ; (set_sprite_pos@proxy + 0)
0dc8 : e6 0d __ INC P0 
0dca : a9 b4 __ LDA #$b4
0dcc : 85 0e __ STA P1 
0dce : a9 da __ LDA #$da
0dd0 : 85 10 __ STA P3 
--------------------------------------------------------------------
set_sprite_pos: ; set_sprite_pos(u8,i16,i16)->void
;  92, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0dd2 : a6 0d __ LDX P0 ; (spr + 0)
0dd4 : 8a __ __ TXA
0dd5 : 0a __ __ ASL
0dd6 : a8 __ __ TAY
0dd7 : a5 0e __ LDA P1 ; (x + 0)
0dd9 : 99 00 d0 STA $d000,y 
0ddc : a5 10 __ LDA P3 ; (y + 0)
0dde : 99 01 d0 STA $d001,y 
0de1 : a5 0f __ LDA P2 ; (x + 1)
0de3 : 49 80 __ EOR #$80
0de5 : c9 81 __ CMP #$81
0de7 : bd cb 0f LDA $0fcb,x ; (bitshift[0] + 8)
0dea : b0 07 __ BCS $0df3 ; (set_sprite_pos.s7 + 0)
.s5:
0dec : 49 ff __ EOR #$ff
0dee : 2d 10 d0 AND $d010 
0df1 : 90 03 __ BCC $0df6 ; (set_sprite_pos.s6 + 0)
.s7:
0df3 : 0d 10 d0 ORA $d010 
.s6:
0df6 : 8d 10 d0 STA $d010 
.s3:
0df9 : 60 __ __ RTS
--------------------------------------------------------------------
spentry:
0dfa : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
row_colors:
0dfb : __ __ __ BYT 02 08 07 05 0e                                  : .....
--------------------------------------------------------------------
0e00 : __ __ __ BYT 59 4f 55 20 57 49 4e 21 00                      : YOU WIN!.
--------------------------------------------------------------------
0e09 : __ __ __ BYT 47 41 4d 45 20 4f 56 45 52 00                   : GAME OVER.
--------------------------------------------------------------------
divs16: ; divs16
0e13 : 24 1c __ BIT ACCU + 1 
0e15 : 10 0d __ BPL $0e24 ; (divs16 + 17)
0e17 : 20 2e 0e JSR $0e2e ; (negaccu + 0)
0e1a : 24 04 __ BIT WORK + 1 
0e1c : 10 0d __ BPL $0e2b ; (divs16 + 24)
0e1e : 20 3c 0e JSR $0e3c ; (negtmp + 0)
0e21 : 4c 4a 0e JMP $0e4a ; (divmod + 0)
0e24 : 24 04 __ BIT WORK + 1 
0e26 : 10 f9 __ BPL $0e21 ; (divs16 + 14)
0e28 : 20 3c 0e JSR $0e3c ; (negtmp + 0)
0e2b : 20 4a 0e JSR $0e4a ; (divmod + 0)
--------------------------------------------------------------------
negaccu: ; negaccu
0e2e : 38 __ __ SEC
0e2f : a9 00 __ LDA #$00
0e31 : e5 1b __ SBC ACCU + 0 
0e33 : 85 1b __ STA ACCU + 0 
0e35 : a9 00 __ LDA #$00
0e37 : e5 1c __ SBC ACCU + 1 
0e39 : 85 1c __ STA ACCU + 1 
0e3b : 60 __ __ RTS
--------------------------------------------------------------------
negtmp: ; negtmp
0e3c : 38 __ __ SEC
0e3d : a9 00 __ LDA #$00
0e3f : e5 03 __ SBC WORK + 0 
0e41 : 85 03 __ STA WORK + 0 
0e43 : a9 00 __ LDA #$00
0e45 : e5 04 __ SBC WORK + 1 
0e47 : 85 04 __ STA WORK + 1 
0e49 : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
0e4a : a5 1c __ LDA ACCU + 1 
0e4c : d0 3b __ BNE $0e89 ; (divmod + 63)
0e4e : a5 04 __ LDA WORK + 1 
0e50 : d0 1e __ BNE $0e70 ; (divmod + 38)
0e52 : 85 06 __ STA WORK + 3 
0e54 : a2 04 __ LDX #$04
0e56 : 06 1b __ ASL ACCU + 0 
0e58 : 2a __ __ ROL
0e59 : c5 03 __ CMP WORK + 0 
0e5b : 90 02 __ BCC $0e5f ; (divmod + 21)
0e5d : e5 03 __ SBC WORK + 0 
0e5f : 26 1b __ ROL ACCU + 0 
0e61 : 2a __ __ ROL
0e62 : c5 03 __ CMP WORK + 0 
0e64 : 90 02 __ BCC $0e68 ; (divmod + 30)
0e66 : e5 03 __ SBC WORK + 0 
0e68 : 26 1b __ ROL ACCU + 0 
0e6a : ca __ __ DEX
0e6b : d0 eb __ BNE $0e58 ; (divmod + 14)
0e6d : 85 05 __ STA WORK + 2 
0e6f : 60 __ __ RTS
0e70 : a5 1b __ LDA ACCU + 0 
0e72 : 85 05 __ STA WORK + 2 
0e74 : a5 1c __ LDA ACCU + 1 
0e76 : 85 06 __ STA WORK + 3 
0e78 : a9 00 __ LDA #$00
0e7a : 85 1b __ STA ACCU + 0 
0e7c : 85 1c __ STA ACCU + 1 
0e7e : 60 __ __ RTS
0e7f : 85 03 __ STA WORK + 0 
0e81 : a9 00 __ LDA #$00
0e83 : 85 04 __ STA WORK + 1 
0e85 : a5 1c __ LDA ACCU + 1 
0e87 : f0 c9 __ BEQ $0e52 ; (divmod + 8)
0e89 : a5 04 __ LDA WORK + 1 
0e8b : d0 1f __ BNE $0eac ; (divmod + 98)
0e8d : a5 03 __ LDA WORK + 0 
0e8f : 30 1b __ BMI $0eac ; (divmod + 98)
0e91 : a9 00 __ LDA #$00
0e93 : 85 06 __ STA WORK + 3 
0e95 : a2 10 __ LDX #$10
0e97 : 06 1b __ ASL ACCU + 0 
0e99 : 26 1c __ ROL ACCU + 1 
0e9b : 2a __ __ ROL
0e9c : c5 03 __ CMP WORK + 0 
0e9e : 90 02 __ BCC $0ea2 ; (divmod + 88)
0ea0 : e5 03 __ SBC WORK + 0 
0ea2 : 26 1b __ ROL ACCU + 0 
0ea4 : 26 1c __ ROL ACCU + 1 
0ea6 : ca __ __ DEX
0ea7 : d0 f2 __ BNE $0e9b ; (divmod + 81)
0ea9 : 85 05 __ STA WORK + 2 
0eab : 60 __ __ RTS
0eac : a9 00 __ LDA #$00
0eae : 85 05 __ STA WORK + 2 
0eb0 : 85 06 __ STA WORK + 3 
0eb2 : a0 10 __ LDY #$10
0eb4 : 18 __ __ CLC
0eb5 : 26 1b __ ROL ACCU + 0 
0eb7 : 26 1c __ ROL ACCU + 1 
0eb9 : 26 05 __ ROL WORK + 2 
0ebb : 26 06 __ ROL WORK + 3 
0ebd : 38 __ __ SEC
0ebe : a5 05 __ LDA WORK + 2 
0ec0 : e5 03 __ SBC WORK + 0 
0ec2 : aa __ __ TAX
0ec3 : a5 06 __ LDA WORK + 3 
0ec5 : e5 04 __ SBC WORK + 1 
0ec7 : 90 04 __ BCC $0ecd ; (divmod + 131)
0ec9 : 86 05 __ STX WORK + 2 
0ecb : 85 06 __ STA WORK + 3 
0ecd : 88 __ __ DEY
0ece : d0 e5 __ BNE $0eb5 ; (divmod + 107)
0ed0 : 26 1b __ ROL ACCU + 0 
0ed2 : 26 1c __ ROL ACCU + 1 
0ed4 : 60 __ __ RTS
--------------------------------------------------------------------
mods16: ; mods16
0ed5 : 24 1c __ BIT ACCU + 1 
0ed7 : 10 10 __ BPL $0ee9 ; (mods16 + 20)
0ed9 : 20 2e 0e JSR $0e2e ; (negaccu + 0)
0edc : 24 04 __ BIT WORK + 1 
0ede : 10 03 __ BPL $0ee3 ; (mods16 + 14)
0ee0 : 20 3c 0e JSR $0e3c ; (negtmp + 0)
0ee3 : 20 4a 0e JSR $0e4a ; (divmod + 0)
0ee6 : 4c 1e 0f JMP $0f1e ; (negtmpb + 0)
0ee9 : 24 04 __ BIT WORK + 1 
0eeb : 10 03 __ BPL $0ef0 ; (mods16 + 27)
0eed : 20 3c 0e JSR $0e3c ; (negtmp + 0)
0ef0 : 4c 4a 0e JMP $0e4a ; (divmod + 0)
0ef3 : 60 __ __ RTS
--------------------------------------------------------------------
negtmpb: ; negtmpb
0f1e : 38 __ __ SEC
0f1f : a9 00 __ LDA #$00
0f21 : e5 05 __ SBC WORK + 2 
0f23 : 85 05 __ STA WORK + 2 
0f25 : a9 00 __ LDA #$00
0f27 : e5 06 __ SBC WORK + 3 
0f29 : 85 06 __ STA WORK + 3 
0f2b : 60 __ __ RTS
--------------------------------------------------------------------
__multab10L:
0f2c : __ __ __ BYT 00 0a 14 1e 28 32 3c 46                         : ....(2<F
--------------------------------------------------------------------
set_sprite_pos@proxy: ; set_sprite_pos@proxy
0f34 : a9 00 __ LDA #$00
0f36 : 85 0d __ STA P0 
0f38 : a9 e2 __ LDA #$e2
0f3a : 85 10 __ STA P3 
0f3c : a9 00 __ LDA #$00
0f3e : 85 11 __ STA P4 
0f40 : 4c d2 0d JMP $0dd2 ; (set_sprite_pos.s4 + 0)
--------------------------------------------------------------------
paddle_shape:
0f43 : __ __ __ BYT ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff : ................
0f53 : __ __ __ BYT ff ff 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
0f63 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
0f73 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
--------------------------------------------------------------------
ball_shape:
0f83 : __ __ __ BYT 3c 00 00 7e 00 00 ff 00 00 ff 00 00 ff 00 00 ff : <..~............
0f93 : __ __ __ BYT 00 00 7e 00 00 3c 00 00 00 00 00 00 00 00 00 00 : ..~..<..........
0fa3 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
0fb3 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
--------------------------------------------------------------------
bitshift:
0fc3 : __ __ __ BYT 00 00 00 00 00 00 00 00 01 02 04 08 10 20 40 80 : ............. @.
0fd3 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
0fe3 : __ __ __ BYT 80 40 20 10 08 04 02 01 00 00 00 00 00 00 00 00 : .@ .............
0ff3 : __ __ __ BYT 00 00 00 00 00 00 00 00                         : ........
--------------------------------------------------------------------
score:
0ffb : __ __ __ BSS	2
--------------------------------------------------------------------
lives:
0ffd : __ __ __ BSS	2
--------------------------------------------------------------------
bricks_left:
0fff : __ __ __ BSS	2
--------------------------------------------------------------------
bricks:
1001 : __ __ __ BSS	50
--------------------------------------------------------------------
paddle_x:
1033 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_x:
1035 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_y:
1037 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_dx:
1039 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_dy:
103b : __ __ __ BSS	2
