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
080e : 8e 76 12 STX $1276 ; (spentry + 0)
0811 : a2 13 __ LDX #$13
0813 : a0 38 __ LDY #$38
0815 : a9 00 __ LDA #$00
0817 : 85 19 __ STA IP + 0 
0819 : 86 1a __ STX IP + 1 
081b : e0 13 __ CPX #$13
081d : f0 0b __ BEQ $082a ; (startup + 41)
081f : 91 19 __ STA (IP + 0),y 
0821 : c8 __ __ INY
0822 : d0 fb __ BNE $081f ; (startup + 30)
0824 : e8 __ __ INX
0825 : d0 f2 __ BNE $0819 ; (startup + 24)
0827 : 91 19 __ STA (IP + 0),y 
0829 : c8 __ __ INY
082a : c0 9f __ CPY #$9f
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
; 339, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s1:
0880 : a5 53 __ LDA T6 + 0 
0882 : 8d fc 9f STA $9ffc ; (main@stack + 0)
0885 : a5 54 __ LDA T6 + 1 
0887 : 8d fd 9f STA $9ffd ; (main@stack + 1)
.s4:
088a : a9 00 __ LDA #$00
088c : 8d 20 d0 STA $d020 
088f : 8d 21 d0 STA $d021 
0892 : 8d fc 12 STA $12fc ; (score + 0)
0895 : 8d fd 12 STA $12fd ; (score + 1)
0898 : 8d ff 12 STA $12ff ; (lives + 1)
089b : 8d 38 13 STA $1338 ; (sfx_paddle_frames + 0)
089e : 8d 39 13 STA $1339 ; (sfx_paddle_frames + 1)
08a1 : 8d 3a 13 STA $133a ; (sfx_brick_frames + 0)
08a4 : 8d 3b 13 STA $133b ; (sfx_brick_frames + 1)
08a7 : 8d 3c 13 STA $133c ; (sfx_lose_frames + 0)
08aa : 8d 3d 13 STA $133d ; (sfx_lose_frames + 1)
08ad : 8d 3e 13 STA $133e ; (music_active + 0)
08b0 : 8d 3f 13 STA $133f ; (music_active + 1)
08b3 : a9 03 __ LDA #$03
08b5 : 8d fe 12 STA $12fe ; (lives + 0)
08b8 : 20 f6 0b JSR $0bf6 ; (init_sid.s4 + 0)
08bb : 20 4c 0c JSR $0c4c ; (draw_arena.s4 + 0)
08be : 20 ad 0d JSR $0dad ; (init_bricks.s4 + 0)
08c1 : 20 1a 0e JSR $0e1a ; (init_sprites.s4 + 0)
08c4 : 20 56 0e JSR $0e56 ; (reset_ball.s4 + 0)
08c7 : 20 f1 0c JSR $0cf1 ; (update_hud.s4 + 0)
.l5:
08ca : ad fe 12 LDA $12fe ; (lives + 0)
08cd : 85 4c __ STA T2 + 0 
08cf : ad ff 12 LDA $12ff ; (lives + 1)
08d2 : 30 19 __ BMI $08ed ; (main.s6 + 0)
.s74:
08d4 : 85 4d __ STA T2 + 1 
08d6 : 05 4c __ ORA T2 + 0 
08d8 : f0 13 __ BEQ $08ed ; (main.s6 + 0)
.s16:
08da : ad 40 13 LDA $1340 ; (bricks_left + 0)
08dd : 85 4e __ STA T3 + 0 
08df : ad 41 13 LDA $1341 ; (bricks_left + 1)
08e2 : 30 09 __ BMI $08ed ; (main.s6 + 0)
.s73:
08e4 : 85 4f __ STA T3 + 1 
08e6 : 05 4e __ ORA T3 + 0 
08e8 : f0 03 __ BEQ $08ed ; (main.s6 + 0)
08ea : 4c 6d 09 JMP $096d ; (main.s17 + 0)
.s6:
08ed : ad 3d 13 LDA $133d ; (sfx_lose_frames + 1)
08f0 : 30 10 __ BMI $0902 ; (main.s7 + 0)
.l15:
08f2 : 0d 3c 13 ORA $133c ; (sfx_lose_frames + 0)
08f5 : f0 0b __ BEQ $0902 ; (main.s7 + 0)
.s14:
08f7 : 20 bb 0e JSR $0ebb ; (wait_vblank.s4 + 0)
08fa : 20 c8 0e JSR $0ec8 ; (sfx_tick.s4 + 0)
08fd : ad 3d 13 LDA $133d ; (sfx_lose_frames + 1)
0900 : 10 f0 __ BPL $08f2 ; (main.l15 + 0)
.s7:
0902 : ad 41 13 LDA $1341 ; (bricks_left + 1)
0905 : 0d 40 13 ORA $1340 ; (bricks_left + 0)
0908 : c9 01 __ CMP #$01
090a : a9 00 __ LDA #$00
090c : 8d 15 d0 STA $d015 
090f : 69 ff __ ADC #$ff
0911 : 29 01 __ AND #$01
0913 : 85 49 __ STA T0 + 0 
0915 : d0 0b __ BNE $0922 ; (main.s13 + 0)
.s8:
0917 : a9 cc __ LDA #$cc
0919 : 85 4a __ STA T1 + 0 
091b : a9 09 __ LDA #$09
091d : a2 0f __ LDX #$0f
091f : 4c 2a 09 JMP $092a ; (main.s9 + 0)
.s13:
0922 : a9 c3 __ LDA #$c3
0924 : 85 4a __ STA T1 + 0 
0926 : a9 08 __ LDA #$08
0928 : a2 0f __ LDX #$0f
.s9:
092a : 86 4b __ STX T1 + 1 
092c : 85 4c __ STA T2 + 0 
092e : a9 00 __ LDA #$00
0930 : 85 50 __ STA T4 + 0 
0932 : 85 0e __ STA P1 
0934 : 85 10 __ STA P3 
0936 : a9 0c __ LDA #$0c
0938 : 85 0f __ STA P2 
093a : a9 07 __ LDA #$07
093c : 85 12 __ STA P5 
093e : a9 10 __ LDA #$10
0940 : 85 0d __ STA P0 
0942 : a0 00 __ LDY #$00
.l76:
0944 : b1 4a __ LDA (T1 + 0),y 
0946 : 29 3f __ AND #$3f
0948 : 85 11 __ STA P4 
094a : 20 60 0d JSR $0d60 ; (plot.s4 + 0)
094d : e6 0d __ INC P0 
094f : e6 50 __ INC T4 + 0 
0951 : a4 50 __ LDY T4 + 0 
0953 : c4 4c __ CPY T2 + 0 
0955 : 90 ed __ BCC $0944 ; (main.l76 + 0)
.s75:
0957 : a5 49 __ LDA T0 + 0 
0959 : d0 06 __ BNE $0961 ; (main.s12 + 0)
.s10:
095b : 20 66 10 JSR $1066 ; (play_gameover_music.s4 + 0)
095e : 4c 64 09 JMP $0964 ; (main.l11 + 0)
.s12:
0961 : 20 d6 0f JSR $0fd6 ; (play_win_music.s4 + 0)
.l11:
0964 : 20 bb 0e JSR $0ebb ; (wait_vblank.s4 + 0)
0967 : 20 d3 10 JSR $10d3 ; (music_tick.s4 + 0)
096a : 4c 64 09 JMP $0964 ; (main.l11 + 0)
.s17:
096d : 20 bb 0e JSR $0ebb ; (wait_vblank.s4 + 0)
0970 : 20 c8 0e JSR $0ec8 ; (sfx_tick.s4 + 0)
0973 : ad 00 dc LDA $dc00 
0976 : 49 ff __ EOR #$ff
0978 : aa __ __ TAX
0979 : 29 04 __ AND #$04
097b : f0 1c __ BEQ $0999 ; (main.s18 + 0)
.s69:
097d : ad 75 13 LDA $1375 ; (paddle_x + 1)
0980 : 30 17 __ BMI $0999 ; (main.s18 + 0)
.s72:
0982 : d0 07 __ BNE $098b ; (main.s70 + 0)
.s71:
0984 : ad 74 13 LDA $1374 ; (paddle_x + 0)
0987 : c9 69 __ CMP #$69
0989 : 90 0e __ BCC $0999 ; (main.s18 + 0)
.s70:
098b : ad 74 13 LDA $1374 ; (paddle_x + 0)
098e : 18 __ __ CLC
098f : 69 ff __ ADC #$ff
0991 : 8d 74 13 STA $1374 ; (paddle_x + 0)
0994 : b0 03 __ BCS $0999 ; (main.s18 + 0)
.s79:
0996 : ce 75 13 DEC $1375 ; (paddle_x + 1)
.s18:
0999 : 8a __ __ TXA
099a : 29 08 __ AND #$08
099c : f0 16 __ BEQ $09b4 ; (main.s19 + 0)
.s65:
099e : ad 75 13 LDA $1375 ; (paddle_x + 1)
09a1 : 30 09 __ BMI $09ac ; (main.s66 + 0)
.s68:
09a3 : d0 0f __ BNE $09b4 ; (main.s19 + 0)
.s67:
09a5 : ad 74 13 LDA $1374 ; (paddle_x + 0)
09a8 : c9 d8 __ CMP #$d8
09aa : b0 08 __ BCS $09b4 ; (main.s19 + 0)
.s66:
09ac : ee 74 13 INC $1374 ; (paddle_x + 0)
09af : d0 03 __ BNE $09b4 ; (main.s19 + 0)
.s80:
09b1 : ee 75 13 INC $1375 ; (paddle_x + 1)
.s19:
09b4 : ad 7c 13 LDA $137c ; (ball_dy + 0)
09b7 : 18 __ __ CLC
09b8 : 6d 78 13 ADC $1378 ; (ball_y + 0)
09bb : 85 51 __ STA T5 + 0 
09bd : ad 7d 13 LDA $137d ; (ball_dy + 1)
09c0 : a8 __ __ TAY
09c1 : 6d 79 13 ADC $1379 ; (ball_y + 1)
09c4 : 85 52 __ STA T5 + 1 
09c6 : ad 7a 13 LDA $137a ; (ball_dx + 0)
09c9 : 0a __ __ ASL
09ca : 85 49 __ STA T0 + 0 
09cc : ad 7b 13 LDA $137b ; (ball_dx + 1)
09cf : 2a __ __ ROL
09d0 : aa __ __ TAX
09d1 : ad 76 13 LDA $1376 ; (ball_x + 0)
09d4 : 18 __ __ CLC
09d5 : 65 49 __ ADC T0 + 0 
09d7 : 85 53 __ STA T6 + 0 
09d9 : 8a __ __ TXA
09da : 6d 77 13 ADC $1377 ; (ball_x + 1)
09dd : 30 0a __ BMI $09e9 ; (main.s62 + 0)
.s64:
09df : 85 54 __ STA T6 + 1 
09e1 : d0 1e __ BNE $0a01 ; (main.s20 + 0)
.s63:
09e3 : a5 53 __ LDA T6 + 0 
09e5 : c9 68 __ CMP #$68
09e7 : b0 18 __ BCS $0a01 ; (main.s20 + 0)
.s62:
09e9 : a9 01 __ LDA #$01
09eb : 8d 7a 13 STA $137a ; (ball_dx + 0)
09ee : a9 00 __ LDA #$00
09f0 : 8d 7b 13 STA $137b ; (ball_dx + 1)
09f3 : 20 5d 0f JSR $0f5d ; (sfx_paddle_hit.s4 + 0)
09f6 : a9 00 __ LDA #$00
09f8 : a2 68 __ LDX #$68
.s77:
09fa : 86 53 __ STX T6 + 0 
09fc : 85 54 __ STA T6 + 1 
09fe : 4c 20 0a JMP $0a20 ; (main.s21 + 0)
.s20:
0a01 : a9 01 __ LDA #$01
0a03 : c5 54 __ CMP T6 + 1 
0a05 : f0 04 __ BEQ $0a0b ; (main.s60 + 0)
.s61:
0a07 : 90 06 __ BCC $0a0f ; (main.s59 + 0)
0a09 : b0 15 __ BCS $0a20 ; (main.s21 + 0)
.s60:
0a0b : a5 53 __ LDA T6 + 0 
0a0d : f0 11 __ BEQ $0a20 ; (main.s21 + 0)
.s59:
0a0f : a9 ff __ LDA #$ff
0a11 : 8d 7a 13 STA $137a ; (ball_dx + 0)
0a14 : 8d 7b 13 STA $137b ; (ball_dx + 1)
0a17 : 20 5d 0f JSR $0f5d ; (sfx_paddle_hit.s4 + 0)
0a1a : a9 01 __ LDA #$01
0a1c : a2 00 __ LDX #$00
0a1e : f0 da __ BEQ $09fa ; (main.s77 + 0)
.s21:
0a20 : a5 52 __ LDA T5 + 1 
0a22 : 30 08 __ BMI $0a2c ; (main.s56 + 0)
.s58:
0a24 : d0 1c __ BNE $0a42 ; (main.s22 + 0)
.s57:
0a26 : a5 51 __ LDA T5 + 0 
0a28 : c9 3a __ CMP #$3a
0a2a : b0 16 __ BCS $0a42 ; (main.s22 + 0)
.s56:
0a2c : a9 00 __ LDA #$00
0a2e : 85 52 __ STA T5 + 1 
0a30 : 8d 7d 13 STA $137d ; (ball_dy + 1)
0a33 : a9 01 __ LDA #$01
0a35 : 8d 7c 13 STA $137c ; (ball_dy + 0)
0a38 : 20 5d 0f JSR $0f5d ; (sfx_paddle_hit.s4 + 0)
0a3b : a9 3a __ LDA #$3a
0a3d : 85 51 __ STA T5 + 0 
0a3f : 4c ee 0a JMP $0aee ; (main.s23 + 0)
.s22:
0a42 : 98 __ __ TYA
0a43 : 10 03 __ BPL $0a48 ; (main.s55 + 0)
0a45 : 4c cc 0a JMP $0acc ; (main.s83 + 0)
.s55:
0a48 : 0d 7c 13 ORA $137c ; (ball_dy + 0)
0a4b : f0 7f __ BEQ $0acc ; (main.s83 + 0)
.s32:
0a4d : a5 52 __ LDA T5 + 1 
0a4f : f0 05 __ BEQ $0a56 ; (main.s54 + 0)
.s84:
0a51 : a5 51 __ LDA T5 + 0 
0a53 : 4c 5c 0a JMP $0a5c ; (main.s33 + 0)
.s54:
0a56 : a5 51 __ LDA T5 + 0 
0a58 : c9 da __ CMP #$da
0a5a : 90 e3 __ BCC $0a3f ; (main.s56 + 19)
.s33:
0a5c : 18 __ __ CLC
0a5d : 69 08 __ ADC #$08
0a5f : aa __ __ TAX
0a60 : a5 52 __ LDA T5 + 1 
0a62 : 69 00 __ ADC #$00
0a64 : d0 66 __ BNE $0acc ; (main.s83 + 0)
.s53:
0a66 : e0 e9 __ CPX #$e9
0a68 : b0 62 __ BCS $0acc ; (main.s83 + 0)
.s34:
0a6a : 2c 75 13 BIT $1375 ; (paddle_x + 1)
0a6d : 30 13 __ BMI $0a82 ; (main.s35 + 0)
.s52:
0a6f : a5 53 __ LDA T6 + 0 
0a71 : 69 08 __ ADC #$08
0a73 : aa __ __ TAX
0a74 : a5 54 __ LDA T6 + 1 
0a76 : 69 00 __ ADC #$00
0a78 : cd 75 13 CMP $1375 ; (paddle_x + 1)
0a7b : d0 03 __ BNE $0a80 ; (main.s51 + 0)
.s50:
0a7d : ec 74 13 CPX $1374 ; (paddle_x + 0)
.s51:
0a80 : 90 4a __ BCC $0acc ; (main.s83 + 0)
.s35:
0a82 : ad 74 13 LDA $1374 ; (paddle_x + 0)
0a85 : 18 __ __ CLC
0a86 : 69 30 __ ADC #$30
0a88 : aa __ __ TAX
0a89 : ad 75 13 LDA $1375 ; (paddle_x + 1)
0a8c : 69 00 __ ADC #$00
0a8e : 30 3c __ BMI $0acc ; (main.s83 + 0)
.s49:
0a90 : a8 __ __ TAY
0a91 : c4 54 __ CPY T6 + 1 
0a93 : d0 02 __ BNE $0a97 ; (main.s48 + 0)
.s47:
0a95 : e4 53 __ CPX T6 + 0 
.s48:
0a97 : 90 33 __ BCC $0acc ; (main.s83 + 0)
.s36:
0a99 : a9 ff __ LDA #$ff
0a9b : 8d 7c 13 STA $137c ; (ball_dy + 0)
0a9e : 8d 7d 13 STA $137d ; (ball_dy + 1)
0aa1 : a9 da __ LDA #$da
0aa3 : 85 51 __ STA T5 + 0 
0aa5 : a9 00 __ LDA #$00
0aa7 : 85 52 __ STA T5 + 1 
0aa9 : 8a __ __ TXA
0aaa : 69 db __ ADC #$db
0aac : 85 4a __ STA T1 + 0 
0aae : 98 __ __ TYA
0aaf : 69 ff __ ADC #$ff
0ab1 : 85 4b __ STA T1 + 1 
0ab3 : 30 1c __ BMI $0ad1 ; (main.s37 + 0)
.s46:
0ab5 : a5 54 __ LDA T6 + 1 
0ab7 : c5 4b __ CMP T1 + 1 
0ab9 : d0 04 __ BNE $0abf ; (main.s45 + 0)
.s44:
0abb : a5 53 __ LDA T6 + 0 
0abd : c5 4a __ CMP T1 + 0 
.s45:
0abf : b0 10 __ BCS $0ad1 ; (main.s37 + 0)
.s43:
0ac1 : a9 ff __ LDA #$ff
0ac3 : 8d 7a 13 STA $137a ; (ball_dx + 0)
.s78:
0ac6 : 8d 7b 13 STA $137b ; (ball_dx + 1)
.s38:
0ac9 : 20 5d 0f JSR $0f5d ; (sfx_paddle_hit.s4 + 0)
.s83:
0acc : a5 51 __ LDA T5 + 0 
0ace : 4c ee 0a JMP $0aee ; (main.s23 + 0)
.s37:
0ad1 : 18 __ __ CLC
0ad2 : a5 4a __ LDA T1 + 0 
0ad4 : 69 10 __ ADC #$10
0ad6 : aa __ __ TAX
0ad7 : a5 4b __ LDA T1 + 1 
0ad9 : 69 00 __ ADC #$00
0adb : 30 08 __ BMI $0ae5 ; (main.s39 + 0)
.s42:
0add : c5 54 __ CMP T6 + 1 
0adf : d0 02 __ BNE $0ae3 ; (main.s41 + 0)
.s40:
0ae1 : e4 53 __ CPX T6 + 0 
.s41:
0ae3 : b0 e4 __ BCS $0ac9 ; (main.s38 + 0)
.s39:
0ae5 : a9 01 __ LDA #$01
0ae7 : 8d 7a 13 STA $137a ; (ball_dx + 0)
0aea : a9 00 __ LDA #$00
0aec : f0 d8 __ BEQ $0ac6 ; (main.s78 + 0)
.s23:
0aee : 38 __ __ SEC
0aef : e9 2e __ SBC #$2e
0af1 : aa __ __ TAX
0af2 : a5 52 __ LDA T5 + 1 
0af4 : e9 00 __ SBC #$00
0af6 : 4a __ __ LSR
0af7 : 85 4b __ STA T1 + 1 
0af9 : 8a __ __ TXA
0afa : 6a __ __ ROR
0afb : 46 4b __ LSR T1 + 1 
0afd : 6a __ __ ROR
0afe : 46 4b __ LSR T1 + 1 
0b00 : 6a __ __ ROR
0b01 : 85 4a __ STA T1 + 0 
0b03 : a5 4b __ LDA T1 + 1 
0b05 : f0 03 __ BEQ $0b0a ; (main.s31 + 0)
0b07 : 4c 8e 0b JMP $0b8e ; (main.s24 + 0)
.s31:
0b0a : a5 4a __ LDA T1 + 0 
0b0c : c9 03 __ CMP #$03
0b0e : 90 7e __ BCC $0b8e ; (main.s24 + 0)
.s30:
0b10 : c9 08 __ CMP #$08
0b12 : b0 7a __ BCS $0b8e ; (main.s24 + 0)
.s28:
0b14 : 38 __ __ SEC
0b15 : a5 53 __ LDA T6 + 0 
0b17 : e9 14 __ SBC #$14
0b19 : 4a __ __ LSR
0b1a : 4a __ __ LSR
0b1b : 4a __ __ LSR
0b1c : 38 __ __ SEC
0b1d : e9 0a __ SBC #$0a
0b1f : 4a __ __ LSR
0b20 : 85 50 __ STA T4 + 0 
0b22 : a6 4a __ LDX T1 + 0 
0b24 : 18 __ __ CLC
0b25 : 7d 5f 12 ADC $125f,x ; (__multab10L + 0)
0b28 : a8 __ __ TAY
0b29 : b9 24 13 LDA $1324,y ; (bitshift[0] + 36)
0b2c : f0 60 __ BEQ $0b8e ; (main.s24 + 0)
.s29:
0b2e : a9 00 __ LDA #$00
0b30 : 99 24 13 STA $1324,y ; (bitshift[0] + 36)
0b33 : 18 __ __ CLC
0b34 : a5 4e __ LDA T3 + 0 
0b36 : 69 ff __ ADC #$ff
0b38 : 8d 40 13 STA $1340 ; (bricks_left + 0)
0b3b : a5 4f __ LDA T3 + 1 
0b3d : 69 ff __ ADC #$ff
0b3f : 8d 41 13 STA $1341 ; (bricks_left + 1)
0b42 : ad fc 12 LDA $12fc ; (score + 0)
0b45 : 18 __ __ CLC
0b46 : 69 0a __ ADC #$0a
0b48 : 8d fc 12 STA $12fc ; (score + 0)
0b4b : 90 03 __ BCC $0b50 ; (main.s82 + 0)
.s81:
0b4d : ee fd 12 INC $12fd ; (score + 1)
.s82:
0b50 : 20 f1 0c JSR $0cf1 ; (update_hud.s4 + 0)
0b53 : a5 4a __ LDA T1 + 0 
0b55 : 85 0f __ STA P2 
0b57 : a9 00 __ LDA #$00
0b59 : 85 0e __ STA P1 
0b5b : 85 10 __ STA P3 
0b5d : 85 12 __ STA P5 
0b5f : a9 20 __ LDA #$20
0b61 : 85 11 __ STA P4 
0b63 : 18 __ __ CLC
0b64 : a5 50 __ LDA T4 + 0 
0b66 : 69 05 __ ADC #$05
0b68 : 0a __ __ ASL
0b69 : 85 0d __ STA P0 
0b6b : 20 60 0d JSR $0d60 ; (plot.s4 + 0)
0b6e : e6 0d __ INC P0 
0b70 : 20 60 0d JSR $0d60 ; (plot.s4 + 0)
0b73 : 38 __ __ SEC
0b74 : a9 00 __ LDA #$00
0b76 : ed 7c 13 SBC $137c ; (ball_dy + 0)
0b79 : 8d 7c 13 STA $137c ; (ball_dy + 0)
0b7c : a9 00 __ LDA #$00
0b7e : ed 7d 13 SBC $137d ; (ball_dy + 1)
0b81 : 8d 7d 13 STA $137d ; (ball_dy + 1)
0b84 : 38 __ __ SEC
0b85 : a5 0f __ LDA P2 
0b87 : e9 03 __ SBC #$03
0b89 : a2 00 __ LDX #$00
0b8b : 20 7a 0f JSR $0f7a ; (sfx_brick_hit.s4 + 0)
.s24:
0b8e : a5 53 __ LDA T6 + 0 
0b90 : 8d 76 13 STA $1376 ; (ball_x + 0)
0b93 : a5 54 __ LDA T6 + 1 
0b95 : 8d 77 13 STA $1377 ; (ball_x + 1)
0b98 : a5 51 __ LDA T5 + 0 
0b9a : 8d 78 13 STA $1378 ; (ball_y + 0)
0b9d : a5 52 __ LDA T5 + 1 
0b9f : 8d 79 13 STA $1379 ; (ball_y + 1)
0ba2 : ad 74 13 LDA $1374 ; (paddle_x + 0)
0ba5 : 85 0e __ STA P1 
0ba7 : ad 75 13 LDA $1375 ; (paddle_x + 1)
0baa : 85 0f __ STA P2 
0bac : 20 67 12 JSR $1267 ; (set_sprite_pos@proxy + 0)
0baf : e6 0d __ INC P0 
0bb1 : a5 53 __ LDA T6 + 0 
0bb3 : 85 0e __ STA P1 
0bb5 : a5 54 __ LDA T6 + 1 
0bb7 : 85 0f __ STA P2 
0bb9 : a5 51 __ LDA T5 + 0 
0bbb : 85 10 __ STA P3 
0bbd : a5 52 __ LDA T5 + 1 
0bbf : 85 11 __ STA P4 
0bc1 : 20 93 0e JSR $0e93 ; (set_sprite_pos.s4 + 0)
0bc4 : a5 11 __ LDA P4 
0bc6 : d0 09 __ BNE $0bd1 ; (main.s25 + 0)
.s27:
0bc8 : a5 10 __ LDA P3 
0bca : c9 f2 __ CMP #$f2
0bcc : b0 03 __ BCS $0bd1 ; (main.s25 + 0)
0bce : 4c ca 08 JMP $08ca ; (main.l5 + 0)
.s25:
0bd1 : 18 __ __ CLC
0bd2 : a5 4c __ LDA T2 + 0 
0bd4 : 69 ff __ ADC #$ff
0bd6 : 85 4c __ STA T2 + 0 
0bd8 : 8d fe 12 STA $12fe ; (lives + 0)
0bdb : a5 4d __ LDA T2 + 1 
0bdd : 69 ff __ ADC #$ff
0bdf : 85 4d __ STA T2 + 1 
0be1 : 8d ff 12 STA $12ff ; (lives + 1)
0be4 : 20 f1 0c JSR $0cf1 ; (update_hud.s4 + 0)
0be7 : 20 a0 0f JSR $0fa0 ; (sfx_lose_life.s4 + 0)
0bea : a5 4c __ LDA T2 + 0 
0bec : 05 4d __ ORA T2 + 1 
0bee : f0 de __ BEQ $0bce ; (main.s27 + 6)
.s26:
0bf0 : 20 56 0e JSR $0e56 ; (reset_ball.s4 + 0)
0bf3 : 4c ca 08 JMP $08ca ; (main.l5 + 0)
--------------------------------------------------------------------
init_sid: ; init_sid()->void
; 121, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0bf6 : a9 00 __ LDA #$00
0bf8 : 8d 15 d4 STA $d415 
0bfb : 8d 16 d4 STA $d416 
0bfe : 8d 17 d4 STA $d417 
0c01 : a2 0f __ LDX #$0f
0c03 : 8e 18 d4 STX $d418 
0c06 : 8d 00 d4 STA $d400 
0c09 : a2 18 __ LDX #$18
0c0b : 8e 01 d4 STX $d401 
0c0e : 8d 02 d4 STA $d402 
0c11 : a2 08 __ LDX #$08
0c13 : 8e 03 d4 STX $d403 
0c16 : 8d 05 d4 STA $d405 
0c19 : a2 65 __ LDX #$65
0c1b : 8e 06 d4 STX $d406 
0c1e : 8d 04 d4 STA $d404 
0c21 : 8d 07 d4 STA $d407 
0c24 : a2 20 __ LDX #$20
0c26 : 8e 08 d4 STX $d408 
0c29 : 8d 0c d4 STA $d40c 
0c2c : a2 76 __ LDX #$76
0c2e : 8e 0d d4 STX $d40d 
0c31 : 8d 0b d4 STA $d40b 
0c34 : 8d 0e d4 STA $d40e 
0c37 : a9 1a __ LDA #$1a
0c39 : 8d 0f d4 STA $d40f 
0c3c : a9 00 __ LDA #$00
0c3e : 8d 13 d4 STA $d413 
0c41 : a9 88 __ LDA #$88
0c43 : 8d 14 d4 STA $d414 
0c46 : a9 00 __ LDA #$00
0c48 : 8d 12 d4 STA $d412 
.s3:
0c4b : 60 __ __ RTS
--------------------------------------------------------------------
draw_arena: ; draw_arena()->void
; 278, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0c4c : a9 20 __ LDA #$20
0c4e : a2 fa __ LDX #$fa
.l6:
0c50 : ca __ __ DEX
0c51 : 9d 00 04 STA $0400,x 
0c54 : 9d fa 04 STA $04fa,x 
0c57 : 9d f4 05 STA $05f4,x 
0c5a : 9d ee 06 STA $06ee,x 
0c5d : d0 f1 __ BNE $0c50 ; (draw_arena.l6 + 0)
.s5:
0c5f : a9 01 __ LDA #$01
0c61 : a2 fa __ LDX #$fa
.l8:
0c63 : ca __ __ DEX
0c64 : 9d 00 d8 STA $d800,x 
0c67 : 9d fa d8 STA $d8fa,x 
0c6a : 9d f4 d9 STA $d9f4,x 
0c6d : 9d ee da STA $daee,x 
0c70 : d0 f1 __ BNE $0c63 ; (draw_arena.l8 + 0)
.s7:
0c72 : a9 00 __ LDA #$00
0c74 : 85 0e __ STA P1 
0c76 : 85 0f __ STA P2 
0c78 : 85 10 __ STA P3 
0c7a : a9 66 __ LDA #$66
0c7c : 85 11 __ STA P4 
0c7e : a9 0c __ LDA #$0c
0c80 : 85 12 __ STA P5 
.l11:
0c82 : a9 09 __ LDA #$09
0c84 : 85 0d __ STA P0 
0c86 : 20 60 0d JSR $0d60 ; (plot.s4 + 0)
0c89 : a9 1e __ LDA #$1e
0c8b : 85 0d __ STA P0 
0c8d : 20 60 0d JSR $0d60 ; (plot.s4 + 0)
0c90 : e6 0f __ INC P2 
0c92 : a5 0f __ LDA P2 
0c94 : c9 19 __ CMP #$19
0c96 : 90 ea __ BCC $0c82 ; (draw_arena.l11 + 0)
.s10:
0c98 : a9 00 __ LDA #$00
0c9a : 85 0e __ STA P1 
0c9c : 85 0f __ STA P2 
0c9e : 85 10 __ STA P3 
0ca0 : a9 66 __ LDA #$66
0ca2 : 85 11 __ STA P4 
0ca4 : a9 0c __ LDA #$0c
0ca6 : 85 12 __ STA P5 
0ca8 : a9 09 __ LDA #$09
.l12:
0caa : 85 0d __ STA P0 
0cac : 20 60 0d JSR $0d60 ; (plot.s4 + 0)
0caf : 18 __ __ CLC
0cb0 : a5 0d __ LDA P0 
0cb2 : 69 01 __ ADC #$01
0cb4 : c9 1f __ CMP #$1f
0cb6 : 90 f2 __ BCC $0caa ; (draw_arena.l12 + 0)
.s9:
0cb8 : a9 00 __ LDA #$00
0cba : 85 43 __ STA T1 + 0 
0cbc : 85 0e __ STA P1 
0cbe : a9 0f __ LDA #$0f
0cc0 : 85 12 __ STA P5 
0cc2 : a9 02 __ LDA #$02
0cc4 : 85 0d __ STA P0 
0cc6 : a2 00 __ LDX #$00
.l13:
0cc8 : bd a1 0d LDA $0da1,x 
0ccb : 29 3f __ AND #$3f
0ccd : 85 11 __ STA P4 
0ccf : a9 03 __ LDA #$03
0cd1 : 85 0f __ STA P2 
0cd3 : 20 60 0d JSR $0d60 ; (plot.s4 + 0)
0cd6 : a9 07 __ LDA #$07
0cd8 : 85 0f __ STA P2 
0cda : a6 43 __ LDX T1 + 0 
0cdc : bd a7 0d LDA $0da7,x 
0cdf : 29 3f __ AND #$3f
0ce1 : 85 11 __ STA P4 
0ce3 : 20 60 0d JSR $0d60 ; (plot.s4 + 0)
0ce6 : e6 0d __ INC P0 
0ce8 : e6 43 __ INC T1 + 0 
0cea : a6 43 __ LDX T1 + 0 
0cec : e0 05 __ CPX #$05
0cee : 90 d8 __ BCC $0cc8 ; (draw_arena.l13 + 0)
.s3:
0cf0 : 60 __ __ RTS
--------------------------------------------------------------------
update_hud: ; update_hud()->void
; 298, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0cf1 : a9 03 __ LDA #$03
0cf3 : 85 43 __ STA T0 + 0 
0cf5 : a9 01 __ LDA #$01
0cf7 : 85 12 __ STA P5 
0cf9 : a9 04 __ LDA #$04
0cfb : 85 0f __ STA P2 
0cfd : ad fd 12 LDA $12fd ; (score + 1)
0d00 : a2 00 __ LDX #$00
0d02 : 86 10 __ STX P3 
0d04 : 86 0e __ STX P1 
0d06 : ac fc 12 LDY $12fc ; (score + 0)
0d09 : 4c 25 0d JMP $0d25 ; (update_hud.l5 + 0)
.s7:
0d0c : 85 43 __ STA T0 + 0 
0d0e : a5 44 __ LDA T1 + 0 
0d10 : 85 1b __ STA ACCU + 0 
0d12 : a5 45 __ LDA T1 + 1 
0d14 : 85 1c __ STA ACCU + 1 
0d16 : a9 0a __ LDA #$0a
0d18 : 85 03 __ STA WORK + 0 
0d1a : a9 00 __ LDA #$00
0d1c : 85 04 __ STA WORK + 1 
0d1e : 20 46 11 JSR $1146 ; (divs16 + 0)
0d21 : a5 1c __ LDA ACCU + 1 
0d23 : a4 1b __ LDY ACCU + 0 
.l5:
0d25 : 84 44 __ STY T1 + 0 
0d27 : 84 1b __ STY ACCU + 0 
0d29 : 85 45 __ STA T1 + 1 
0d2b : 85 1c __ STA ACCU + 1 
0d2d : 18 __ __ CLC
0d2e : a5 43 __ LDA T0 + 0 
0d30 : 69 02 __ ADC #$02
0d32 : 85 0d __ STA P0 
0d34 : a9 00 __ LDA #$00
0d36 : 85 04 __ STA WORK + 1 
0d38 : a9 0a __ LDA #$0a
0d3a : 85 03 __ STA WORK + 0 
0d3c : 20 08 12 JSR $1208 ; (mods16 + 0)
0d3f : 18 __ __ CLC
0d40 : a5 05 __ LDA WORK + 2 
0d42 : 69 30 __ ADC #$30
0d44 : 85 11 __ STA P4 
0d46 : 20 60 0d JSR $0d60 ; (plot.s4 + 0)
0d49 : 18 __ __ CLC
0d4a : a5 0d __ LDA P0 
0d4c : 69 fd __ ADC #$fd
0d4e : 10 bc __ BPL $0d0c ; (update_hud.s7 + 0)
.s6:
0d50 : ad fe 12 LDA $12fe ; (lives + 0)
0d53 : 18 __ __ CLC
0d54 : 69 30 __ ADC #$30
0d56 : 85 11 __ STA P4 
0d58 : a9 04 __ LDA #$04
0d5a : 85 0d __ STA P0 
0d5c : a9 08 __ LDA #$08
0d5e : 85 0f __ STA P2 
--------------------------------------------------------------------
plot: ; plot(i16,i16,u8,u8)->void
; 115, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0d60 : a5 0f __ LDA P2 ; (y + 0)
0d62 : 0a __ __ ASL
0d63 : 85 07 __ STA WORK + 4 
0d65 : a5 10 __ LDA P3 ; (y + 1)
0d67 : 2a __ __ ROL
0d68 : 06 07 __ ASL WORK + 4 
0d6a : 2a __ __ ROL
0d6b : aa __ __ TAX
0d6c : 18 __ __ CLC
0d6d : a5 07 __ LDA WORK + 4 
0d6f : 65 0f __ ADC P2 ; (y + 0)
0d71 : 85 1b __ STA ACCU + 0 
0d73 : 8a __ __ TXA
0d74 : 65 10 __ ADC P3 ; (y + 1)
0d76 : 06 1b __ ASL ACCU + 0 
0d78 : 2a __ __ ROL
0d79 : 06 1b __ ASL ACCU + 0 
0d7b : 2a __ __ ROL
0d7c : 06 1b __ ASL ACCU + 0 
0d7e : 2a __ __ ROL
0d7f : aa __ __ TAX
0d80 : 18 __ __ CLC
0d81 : a5 0d __ LDA P0 ; (x + 0)
0d83 : 65 1b __ ADC ACCU + 0 
0d85 : 85 1b __ STA ACCU + 0 
0d87 : 8a __ __ TXA
0d88 : 65 0e __ ADC P1 ; (x + 1)
0d8a : 18 __ __ CLC
0d8b : 69 04 __ ADC #$04
0d8d : 85 1c __ STA ACCU + 1 
0d8f : a5 11 __ LDA P4 ; (ch + 0)
0d91 : a0 00 __ LDY #$00
0d93 : 91 1b __ STA (ACCU + 0),y 
0d95 : 18 __ __ CLC
0d96 : a5 1c __ LDA ACCU + 1 
0d98 : 69 d4 __ ADC #$d4
0d9a : 85 1c __ STA ACCU + 1 
0d9c : a5 12 __ LDA P5 ; (col + 0)
0d9e : 91 1b __ STA (ACCU + 0),y 
.s3:
0da0 : 60 __ __ RTS
--------------------------------------------------------------------
0da1 : __ __ __ BYT 53 43 4f 52 45 00                               : SCORE.
--------------------------------------------------------------------
0da7 : __ __ __ BYT 4c 49 56 45 53 00                               : LIVES.
--------------------------------------------------------------------
init_bricks: ; init_bricks()->void
; 307, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0dad : a9 00 __ LDA #$00
0daf : 85 45 __ STA T3 + 0 
0db1 : 8d 41 13 STA $1341 ; (bricks_left + 1)
0db4 : 85 43 __ STA T1 + 0 
0db6 : 85 0e __ STA P1 
0db8 : 85 10 __ STA P3 
0dba : a9 32 __ LDA #$32
0dbc : 8d 40 13 STA $1340 ; (bricks_left + 0)
0dbf : a9 03 __ LDA #$03
0dc1 : 85 44 __ STA T2 + 0 
0dc3 : a9 a0 __ LDA #$a0
0dc5 : 85 11 __ STA P4 
.l5:
0dc7 : a5 44 __ LDA T2 + 0 
0dc9 : 85 0f __ STA P2 
0dcb : a9 00 __ LDA #$00
0dcd : 85 46 __ STA T5 + 0 
0dcf : a9 0b __ LDA #$0b
0dd1 : 85 47 __ STA T6 + 0 
0dd3 : a9 0a __ LDA #$0a
0dd5 : 18 __ __ CLC
0dd6 : 90 02 __ BCC $0dda ; (init_bricks.l8 + 0)
.s7:
0dd8 : a5 48 __ LDA T7 + 0 
.l8:
0dda : 85 0d __ STA P0 
0ddc : 69 02 __ ADC #$02
0dde : 85 48 __ STA T7 + 0 
0de0 : 18 __ __ CLC
0de1 : a5 45 __ LDA T3 + 0 
0de3 : 65 46 __ ADC T5 + 0 
0de5 : aa __ __ TAX
0de6 : a9 01 __ LDA #$01
0de8 : 9d 42 13 STA $1342,x ; (bricks[0][0] + 0)
0deb : a6 43 __ LDX T1 + 0 
0ded : bd 77 12 LDA $1277,x ; (row_colors[0] + 0)
0df0 : 85 12 __ STA P5 
0df2 : 20 60 0d JSR $0d60 ; (plot.s4 + 0)
0df5 : a5 47 __ LDA T6 + 0 
0df7 : 85 0d __ STA P0 
0df9 : 18 __ __ CLC
0dfa : 69 02 __ ADC #$02
0dfc : 85 47 __ STA T6 + 0 
0dfe : 20 60 0d JSR $0d60 ; (plot.s4 + 0)
0e01 : e6 46 __ INC T5 + 0 
0e03 : a5 46 __ LDA T5 + 0 
0e05 : c9 0a __ CMP #$0a
0e07 : 90 cf __ BCC $0dd8 ; (init_bricks.s7 + 0)
.s6:
0e09 : a5 45 __ LDA T3 + 0 
0e0b : 69 09 __ ADC #$09
0e0d : 85 45 __ STA T3 + 0 
0e0f : e6 44 __ INC T2 + 0 
0e11 : e6 43 __ INC T1 + 0 
0e13 : a5 43 __ LDA T1 + 0 
0e15 : c9 05 __ CMP #$05
0e17 : 90 ae __ BCC $0dc7 ; (init_bricks.l5 + 0)
.s3:
0e19 : 60 __ __ RTS
--------------------------------------------------------------------
init_sprites: ; init_sprites()->void
; 261, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0e1a : a9 80 __ LDA #$80
0e1c : 8d f8 07 STA $07f8 
0e1f : a9 81 __ LDA #$81
0e21 : 8d f9 07 STA $07f9 
0e24 : a2 03 __ LDX #$03
0e26 : 8e 27 d0 STX $d027 
0e29 : a9 01 __ LDA #$01
0e2b : 8d 28 d0 STA $d028 
0e2e : 8d 1d d0 STA $d01d 
0e31 : a9 00 __ LDA #$00
0e33 : 8d 17 d0 STA $d017 
0e36 : 8d 1b d0 STA $d01b 
0e39 : 8d 1c d0 STA $d01c 
0e3c : 8e 15 d0 STX $d015 
0e3f : a2 3f __ LDX #$3f
.l5:
0e41 : bd 7c 12 LDA $127c,x ; (paddle_shape[0] + 0)
0e44 : 9d 00 20 STA $2000,x 
0e47 : ca __ __ DEX
0e48 : 10 f7 __ BPL $0e41 ; (init_sprites.l5 + 0)
.s6:
0e4a : a2 3f __ LDX #$3f
.l7:
0e4c : bd bc 12 LDA $12bc,x ; (ball_shape[0] + 0)
0e4f : 9d 40 20 STA $2040,x 
0e52 : ca __ __ DEX
0e53 : 10 f7 __ BPL $0e4c ; (init_sprites.l7 + 0)
.s3:
0e55 : 60 __ __ RTS
--------------------------------------------------------------------
reset_ball: ; reset_ball()->void
; 320, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0e56 : a9 00 __ LDA #$00
0e58 : 8d 75 13 STA $1375 ; (paddle_x + 1)
0e5b : 8d 77 13 STA $1377 ; (ball_x + 1)
0e5e : 8d 79 13 STA $1379 ; (ball_y + 1)
0e61 : 8d 7b 13 STA $137b ; (ball_dx + 1)
0e64 : a9 ff __ LDA #$ff
0e66 : 8d 7c 13 STA $137c ; (ball_dy + 0)
0e69 : 8d 7d 13 STA $137d ; (ball_dy + 1)
0e6c : a9 b4 __ LDA #$b4
0e6e : 8d 76 13 STA $1376 ; (ball_x + 0)
0e71 : a9 da __ LDA #$da
0e73 : 8d 78 13 STA $1378 ; (ball_y + 0)
0e76 : a9 01 __ LDA #$01
0e78 : 8d 7a 13 STA $137a ; (ball_dx + 0)
0e7b : a9 00 __ LDA #$00
0e7d : 85 0f __ STA P2 
0e7f : a9 a0 __ LDA #$a0
0e81 : 8d 74 13 STA $1374 ; (paddle_x + 0)
0e84 : 85 0e __ STA P1 
0e86 : 20 67 12 JSR $1267 ; (set_sprite_pos@proxy + 0)
0e89 : e6 0d __ INC P0 
0e8b : a9 b4 __ LDA #$b4
0e8d : 85 0e __ STA P1 
0e8f : a9 da __ LDA #$da
0e91 : 85 10 __ STA P3 
--------------------------------------------------------------------
set_sprite_pos: ; set_sprite_pos(u8,i16,i16)->void
; 251, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0e93 : a6 0d __ LDX P0 ; (spr + 0)
0e95 : 8a __ __ TXA
0e96 : 0a __ __ ASL
0e97 : a8 __ __ TAY
0e98 : a5 0e __ LDA P1 ; (x + 0)
0e9a : 99 00 d0 STA $d000,y 
0e9d : a5 10 __ LDA P3 ; (y + 0)
0e9f : 99 01 d0 STA $d001,y 
0ea2 : a5 0f __ LDA P2 ; (x + 1)
0ea4 : 49 80 __ EOR #$80
0ea6 : c9 81 __ CMP #$81
0ea8 : bd 08 13 LDA $1308,x ; (bitshift[0] + 8)
0eab : b0 07 __ BCS $0eb4 ; (set_sprite_pos.s7 + 0)
.s5:
0ead : 49 ff __ EOR #$ff
0eaf : 2d 10 d0 AND $d010 
0eb2 : 90 03 __ BCC $0eb7 ; (set_sprite_pos.s6 + 0)
.s7:
0eb4 : 0d 10 d0 ORA $d010 
.s6:
0eb7 : 8d 10 d0 STA $d010 
.s3:
0eba : 60 __ __ RTS
--------------------------------------------------------------------
wait_vblank: ; wait_vblank()->void
; 334, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0ebb : a9 fa __ LDA #$fa
.l5:
0ebd : cd 12 d0 CMP $d012 
0ec0 : d0 fb __ BNE $0ebd ; (wait_vblank.l5 + 0)
.l6:
0ec2 : cd 12 d0 CMP $d012 
0ec5 : f0 fb __ BEQ $0ec2 ; (wait_vblank.l6 + 0)
.s3:
0ec7 : 60 __ __ RTS
--------------------------------------------------------------------
sfx_tick: ; sfx_tick()->void
; 168, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0ec8 : ad 39 13 LDA $1339 ; (sfx_paddle_frames + 1)
0ecb : 30 1c __ BMI $0ee9 ; (sfx_tick.s5 + 0)
.s17:
0ecd : 0d 38 13 ORA $1338 ; (sfx_paddle_frames + 0)
0ed0 : f0 17 __ BEQ $0ee9 ; (sfx_tick.s5 + 0)
.s15:
0ed2 : ad 38 13 LDA $1338 ; (sfx_paddle_frames + 0)
0ed5 : d0 03 __ BNE $0eda ; (sfx_tick.s19 + 0)
.s18:
0ed7 : ce 39 13 DEC $1339 ; (sfx_paddle_frames + 1)
.s19:
0eda : ce 38 13 DEC $1338 ; (sfx_paddle_frames + 0)
0edd : d0 0a __ BNE $0ee9 ; (sfx_tick.s5 + 0)
.s20:
0edf : ad 39 13 LDA $1339 ; (sfx_paddle_frames + 1)
0ee2 : d0 05 __ BNE $0ee9 ; (sfx_tick.s5 + 0)
.s16:
0ee4 : a9 40 __ LDA #$40
0ee6 : 8d 04 d4 STA $d404 
.s5:
0ee9 : ad 3b 13 LDA $133b ; (sfx_brick_frames + 1)
0eec : 30 1c __ BMI $0f0a ; (sfx_tick.s6 + 0)
.s14:
0eee : 0d 3a 13 ORA $133a ; (sfx_brick_frames + 0)
0ef1 : f0 17 __ BEQ $0f0a ; (sfx_tick.s6 + 0)
.s12:
0ef3 : ad 3a 13 LDA $133a ; (sfx_brick_frames + 0)
0ef6 : d0 03 __ BNE $0efb ; (sfx_tick.s22 + 0)
.s21:
0ef8 : ce 3b 13 DEC $133b ; (sfx_brick_frames + 1)
.s22:
0efb : ce 3a 13 DEC $133a ; (sfx_brick_frames + 0)
0efe : d0 0a __ BNE $0f0a ; (sfx_tick.s6 + 0)
.s23:
0f00 : ad 3b 13 LDA $133b ; (sfx_brick_frames + 1)
0f03 : d0 05 __ BNE $0f0a ; (sfx_tick.s6 + 0)
.s13:
0f05 : a9 10 __ LDA #$10
0f07 : 8d 0b d4 STA $d40b 
.s6:
0f0a : ad 3d 13 LDA $133d ; (sfx_lose_frames + 1)
0f0d : 30 4d __ BMI $0f5c ; (sfx_tick.s3 + 0)
.s11:
0f0f : 0d 3c 13 ORA $133c ; (sfx_lose_frames + 0)
0f12 : f0 48 __ BEQ $0f5c ; (sfx_tick.s3 + 0)
.s7:
0f14 : ad 3c 13 LDA $133c ; (sfx_lose_frames + 0)
0f17 : 18 __ __ CLC
0f18 : 69 ff __ ADC #$ff
0f1a : 8d 3c 13 STA $133c ; (sfx_lose_frames + 0)
0f1d : b0 03 __ BCS $0f22 ; (sfx_tick.s25 + 0)
.s24:
0f1f : ce 3d 13 DEC $133d ; (sfx_lose_frames + 1)
.s25:
0f22 : ad 7e 13 LDA $137e ; (lose_freq + 0)
0f25 : 38 __ __ SEC
0f26 : e9 40 __ SBC #$40
0f28 : 8d 7e 13 STA $137e ; (lose_freq + 0)
0f2b : ad 7f 13 LDA $137f ; (lose_freq + 1)
0f2e : e9 00 __ SBC #$00
0f30 : 8d 7f 13 STA $137f ; (lose_freq + 1)
0f33 : 30 04 __ BMI $0f39 ; (sfx_tick.s10 + 0)
.s26:
0f35 : c9 02 __ CMP #$02
0f37 : b0 0a __ BCS $0f43 ; (sfx_tick.s8 + 0)
.s10:
0f39 : a9 00 __ LDA #$00
0f3b : 8d 7e 13 STA $137e ; (lose_freq + 0)
0f3e : a9 02 __ LDA #$02
0f40 : 8d 7f 13 STA $137f ; (lose_freq + 1)
.s8:
0f43 : ad 7e 13 LDA $137e ; (lose_freq + 0)
0f46 : 8d 0e d4 STA $d40e 
0f49 : ad 7f 13 LDA $137f ; (lose_freq + 1)
0f4c : 8d 0f d4 STA $d40f 
0f4f : ad 3c 13 LDA $133c ; (sfx_lose_frames + 0)
0f52 : 0d 3d 13 ORA $133d ; (sfx_lose_frames + 1)
0f55 : d0 05 __ BNE $0f5c ; (sfx_tick.s3 + 0)
.s9:
0f57 : a9 20 __ LDA #$20
0f59 : 8d 12 d4 STA $d412 
.s3:
0f5c : 60 __ __ RTS
--------------------------------------------------------------------
sfx_paddle_hit: ; sfx_paddle_hit()->void
; 146, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0f5d : a9 40 __ LDA #$40
0f5f : 8d 04 d4 STA $d404 
0f62 : a9 00 __ LDA #$00
0f64 : 8d 00 d4 STA $d400 
0f67 : 8d 39 13 STA $1339 ; (sfx_paddle_frames + 1)
0f6a : a9 1c __ LDA #$1c
0f6c : 8d 01 d4 STA $d401 
0f6f : a9 41 __ LDA #$41
0f71 : 8d 04 d4 STA $d404 
0f74 : a9 08 __ LDA #$08
0f76 : 8d 38 13 STA $1338 ; (sfx_paddle_frames + 0)
.s3:
0f79 : 60 __ __ RTS
--------------------------------------------------------------------
sfx_brick_hit: ; sfx_brick_hit(i16)->void
; 153, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0f7a : 85 0d __ STA P0 ; (row + 0)
0f7c : 0a __ __ ASL
0f7d : 18 __ __ CLC
0f7e : 65 0d __ ADC P0 ; (row + 0)
0f80 : 49 ff __ EOR #$ff
0f82 : 18 __ __ CLC
0f83 : 69 29 __ ADC #$29
0f85 : 8d 08 d4 STA $d408 
0f88 : a9 10 __ LDA #$10
0f8a : 8d 0b d4 STA $d40b 
0f8d : a9 0a __ LDA #$0a
0f8f : 8d 3a 13 STA $133a ; (sfx_brick_frames + 0)
0f92 : a9 00 __ LDA #$00
0f94 : 8d 3b 13 STA $133b ; (sfx_brick_frames + 1)
0f97 : 8d 07 d4 STA $d407 
0f9a : a9 11 __ LDA #$11
0f9c : 8d 0b d4 STA $d40b 
.s3:
0f9f : 60 __ __ RTS
--------------------------------------------------------------------
sfx_lose_life: ; sfx_lose_life()->void
; 160, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0fa0 : a9 20 __ LDA #$20
0fa2 : 8d 12 d4 STA $d412 
0fa5 : a9 00 __ LDA #$00
0fa7 : 8d 7e 13 STA $137e ; (lose_freq + 0)
0faa : 8d 0e d4 STA $d40e 
0fad : 8d 3d 13 STA $133d ; (sfx_lose_frames + 1)
0fb0 : a9 1b __ LDA #$1b
0fb2 : 8d 7f 13 STA $137f ; (lose_freq + 1)
0fb5 : 8d 0f d4 STA $d40f 
0fb8 : a9 21 __ LDA #$21
0fba : 8d 12 d4 STA $d412 
0fbd : a9 2d __ LDA #$2d
0fbf : 8d 3c 13 STA $133c ; (sfx_lose_frames + 0)
.s3:
0fc2 : 60 __ __ RTS
--------------------------------------------------------------------
0fc3 : __ __ __ BYT 59 4f 55 20 57 49 4e 21 00                      : YOU WIN!.
--------------------------------------------------------------------
0fcc : __ __ __ BYT 47 41 4d 45 20 4f 56 45 52 00                   : GAME OVER.
--------------------------------------------------------------------
play_win_music: ; play_win_music()->void
; 202, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0fd6 : a9 08 __ LDA #$08
0fd8 : 8d 8c 13 STA $138c ; (music_frames[0] + 0)
0fdb : 8d 8e 13 STA $138e ; (music_frames[0] + 2)
0fde : 8d 90 13 STA $1390 ; (music_frames[0] + 4)
0fe1 : a9 3e __ LDA #$3e
0fe3 : 8d 80 13 STA $1380 ; (music_freqs[0] + 0)
0fe6 : a9 12 __ LDA #$12
0fe8 : 8d 81 13 STA $1381 ; (music_freqs[0] + 1)
0feb : a9 00 __ LDA #$00
0fed : 8d 13 d4 STA $d413 
0ff0 : 8d 8d 13 STA $138d ; (music_frames[0] + 1)
0ff3 : 8d 8f 13 STA $138f ; (music_frames[0] + 3)
0ff6 : 8d 91 13 STA $1391 ; (music_frames[0] + 5)
0ff9 : 8d 93 13 STA $1393 ; (music_frames[0] + 7)
0ffc : 8d 99 13 STA $1399 ; (music_count + 1)
0fff : 8d 9a 13 STA $139a ; (music_index + 0)
1002 : 8d 9b 13 STA $139b ; (music_index + 1)
1005 : 8d 3f 13 STA $133f ; (music_active + 1)
1008 : a2 06 __ LDX #$06
100a : 8e 82 13 STX $1382 ; (music_freqs[0] + 2)
100d : a2 17 __ LDX #$17
100f : 8e 83 13 STX $1383 ; (music_freqs[0] + 3)
1012 : a2 50 __ LDX #$50
1014 : 8e 84 13 STX $1384 ; (music_freqs[0] + 4)
1017 : a2 1b __ LDX #$1b
1019 : 8e 85 13 STX $1385 ; (music_freqs[0] + 5)
101c : a2 7c __ LDX #$7c
101e : 8e 86 13 STX $1386 ; (music_freqs[0] + 6)
1021 : a2 24 __ LDX #$24
1023 : 8e 87 13 STX $1387 ; (music_freqs[0] + 7)
1026 : a2 16 __ LDX #$16
1028 : 8e 92 13 STX $1392 ; (music_frames[0] + 6)
102b : a2 04 __ LDX #$04
102d : 8e 98 13 STX $1398 ; (music_count + 0)
1030 : a2 10 __ LDX #$10
1032 : 8e 9c 13 STX $139c ; (music_wave + 0)
1035 : a2 01 __ LDX #$01
1037 : 8e 3e 13 STX $133e ; (music_active + 0)
103a : a2 96 __ LDX #$96
103c : 8e 14 d4 STX $d414 
103f : aa __ __ TAX
--------------------------------------------------------------------
start_note: ; start_note(i16)->void
; 194, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
1040 : 0a __ __ ASL
1041 : aa __ __ TAX
1042 : bd 8c 13 LDA $138c,x ; (music_frames[0] + 0)
1045 : 8d 9d 13 STA $139d ; (music_timer + 0)
1048 : bd 8d 13 LDA $138d,x ; (music_frames[0] + 1)
104b : 8d 9e 13 STA $139e ; (music_timer + 1)
104e : ad 9c 13 LDA $139c ; (music_wave + 0)
1051 : 8d 12 d4 STA $d412 
1054 : 09 01 __ ORA #$01
1056 : 8d 12 d4 STA $d412 
1059 : bd 80 13 LDA $1380,x ; (music_freqs[0] + 0)
105c : 8d 0e d4 STA $d40e 
105f : bd 81 13 LDA $1381,x ; (music_freqs[0] + 1)
1062 : 8d 0f d4 STA $d40f 
.s3:
1065 : 60 __ __ RTS
--------------------------------------------------------------------
play_gameover_music: ; play_gameover_music()->void
; 216, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
1066 : a9 0a __ LDA #$0a
1068 : 8d 8c 13 STA $138c ; (music_frames[0] + 0)
106b : 8d 8e 13 STA $138e ; (music_frames[0] + 2)
106e : 8d 90 13 STA $1390 ; (music_frames[0] + 4)
1071 : a9 a8 __ LDA #$a8
1073 : 8d 80 13 STA $1380 ; (music_freqs[0] + 0)
1076 : a9 0d __ LDA #$0d
1078 : 8d 81 13 STA $1381 ; (music_freqs[0] + 1)
107b : a9 00 __ LDA #$00
107d : 8d 13 d4 STA $d413 
1080 : 8d 8d 13 STA $138d ; (music_frames[0] + 1)
1083 : 8d 8f 13 STA $138f ; (music_frames[0] + 3)
1086 : 8d 91 13 STA $1391 ; (music_frames[0] + 5)
1089 : 8d 93 13 STA $1393 ; (music_frames[0] + 7)
108c : 8d 99 13 STA $1399 ; (music_count + 1)
108f : 8d 9a 13 STA $139a ; (music_index + 0)
1092 : 8d 9b 13 STA $139b ; (music_index + 1)
1095 : 8d 3f 13 STA $133f ; (music_active + 1)
1098 : a9 0c __ LDA #$0c
109a : 8d 83 13 STA $1383 ; (music_freqs[0] + 3)
109d : 8d 85 13 STA $1385 ; (music_freqs[0] + 5)
10a0 : a9 e0 __ LDA #$e0
10a2 : 8d 82 13 STA $1382 ; (music_freqs[0] + 2)
10a5 : a9 24 __ LDA #$24
10a7 : 8d 84 13 STA $1384 ; (music_freqs[0] + 4)
10aa : a9 73 __ LDA #$73
10ac : 8d 86 13 STA $1386 ; (music_freqs[0] + 6)
10af : a9 0b __ LDA #$0b
10b1 : 8d 87 13 STA $1387 ; (music_freqs[0] + 7)
10b4 : a9 1a __ LDA #$1a
10b6 : 8d 92 13 STA $1392 ; (music_frames[0] + 6)
10b9 : a9 04 __ LDA #$04
10bb : 8d 98 13 STA $1398 ; (music_count + 0)
10be : a9 20 __ LDA #$20
10c0 : 8d 9c 13 STA $139c ; (music_wave + 0)
10c3 : a9 01 __ LDA #$01
10c5 : 8d 3e 13 STA $133e ; (music_active + 0)
10c8 : a9 87 __ LDA #$87
10ca : 8d 14 d4 STA $d414 
10cd : a9 00 __ LDA #$00
10cf : aa __ __ TAX
10d0 : 4c 40 10 JMP $1040 ; (start_note.s4 + 0)
--------------------------------------------------------------------
music_tick: ; music_tick()->void
; 230, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
10d3 : ad 3f 13 LDA $133f ; (music_active + 1)
10d6 : 0d 3e 13 ORA $133e ; (music_active + 0)
10d9 : f0 61 __ BEQ $113c ; (music_tick.s3 + 0)
.s5:
10db : ad 9e 13 LDA $139e ; (music_timer + 1)
10de : 30 5c __ BMI $113c ; (music_tick.s3 + 0)
.s17:
10e0 : 0d 9d 13 ORA $139d ; (music_timer + 0)
10e3 : f0 57 __ BEQ $113c ; (music_tick.s3 + 0)
.s6:
10e5 : ad 9d 13 LDA $139d ; (music_timer + 0)
10e8 : 18 __ __ CLC
10e9 : 69 ff __ ADC #$ff
10eb : 8d 9d 13 STA $139d ; (music_timer + 0)
10ee : ad 9e 13 LDA $139e ; (music_timer + 1)
10f1 : 69 ff __ ADC #$ff
10f3 : 8d 9e 13 STA $139e ; (music_timer + 1)
10f6 : d0 07 __ BNE $10ff ; (music_tick.s7 + 0)
.s16:
10f8 : ad 9d 13 LDA $139d ; (music_timer + 0)
10fb : c9 02 __ CMP #$02
10fd : f0 37 __ BEQ $1136 ; (music_tick.s10 + 0)
.s7:
10ff : ad 9d 13 LDA $139d ; (music_timer + 0)
1102 : 0d 9e 13 ORA $139e ; (music_timer + 1)
1105 : d0 35 __ BNE $113c ; (music_tick.s3 + 0)
.s8:
1107 : ad 9a 13 LDA $139a ; (music_index + 0)
110a : 18 __ __ CLC
110b : 69 01 __ ADC #$01
110d : 8d 9a 13 STA $139a ; (music_index + 0)
1110 : ad 9b 13 LDA $139b ; (music_index + 1)
1113 : 69 00 __ ADC #$00
1115 : 8d 9b 13 STA $139b ; (music_index + 1)
1118 : cd 99 13 CMP $1399 ; (music_count + 1)
111b : d0 0a __ BNE $1127 ; (music_tick.s15 + 0)
.s12:
111d : ad 9a 13 LDA $139a ; (music_index + 0)
1120 : cd 98 13 CMP $1398 ; (music_count + 0)
.s13:
1123 : b0 09 __ BCS $112e ; (music_tick.s9 + 0)
1125 : 90 16 __ BCC $113d ; (music_tick.s11 + 0)
.s15:
1127 : 4d 99 13 EOR $1399 ; (music_count + 1)
112a : 10 f7 __ BPL $1123 ; (music_tick.s13 + 0)
.s14:
112c : b0 0f __ BCS $113d ; (music_tick.s11 + 0)
.s9:
112e : a9 00 __ LDA #$00
1130 : 8d 3e 13 STA $133e ; (music_active + 0)
1133 : 8d 3f 13 STA $133f ; (music_active + 1)
.s10:
1136 : ad 9c 13 LDA $139c ; (music_wave + 0)
1139 : 8d 12 d4 STA $d412 
.s3:
113c : 60 __ __ RTS
.s11:
113d : ad 9a 13 LDA $139a ; (music_index + 0)
1140 : ae 9b 13 LDX $139b ; (music_index + 1)
1143 : 4c 40 10 JMP $1040 ; (start_note.s4 + 0)
--------------------------------------------------------------------
divs16: ; divs16
1146 : 24 1c __ BIT ACCU + 1 
1148 : 10 0d __ BPL $1157 ; (divs16 + 17)
114a : 20 61 11 JSR $1161 ; (negaccu + 0)
114d : 24 04 __ BIT WORK + 1 
114f : 10 0d __ BPL $115e ; (divs16 + 24)
1151 : 20 6f 11 JSR $116f ; (negtmp + 0)
1154 : 4c 7d 11 JMP $117d ; (divmod + 0)
1157 : 24 04 __ BIT WORK + 1 
1159 : 10 f9 __ BPL $1154 ; (divs16 + 14)
115b : 20 6f 11 JSR $116f ; (negtmp + 0)
115e : 20 7d 11 JSR $117d ; (divmod + 0)
--------------------------------------------------------------------
negaccu: ; negaccu
1161 : 38 __ __ SEC
1162 : a9 00 __ LDA #$00
1164 : e5 1b __ SBC ACCU + 0 
1166 : 85 1b __ STA ACCU + 0 
1168 : a9 00 __ LDA #$00
116a : e5 1c __ SBC ACCU + 1 
116c : 85 1c __ STA ACCU + 1 
116e : 60 __ __ RTS
--------------------------------------------------------------------
negtmp: ; negtmp
116f : 38 __ __ SEC
1170 : a9 00 __ LDA #$00
1172 : e5 03 __ SBC WORK + 0 
1174 : 85 03 __ STA WORK + 0 
1176 : a9 00 __ LDA #$00
1178 : e5 04 __ SBC WORK + 1 
117a : 85 04 __ STA WORK + 1 
117c : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
117d : a5 1c __ LDA ACCU + 1 
117f : d0 3b __ BNE $11bc ; (divmod + 63)
1181 : a5 04 __ LDA WORK + 1 
1183 : d0 1e __ BNE $11a3 ; (divmod + 38)
1185 : 85 06 __ STA WORK + 3 
1187 : a2 04 __ LDX #$04
1189 : 06 1b __ ASL ACCU + 0 
118b : 2a __ __ ROL
118c : c5 03 __ CMP WORK + 0 
118e : 90 02 __ BCC $1192 ; (divmod + 21)
1190 : e5 03 __ SBC WORK + 0 
1192 : 26 1b __ ROL ACCU + 0 
1194 : 2a __ __ ROL
1195 : c5 03 __ CMP WORK + 0 
1197 : 90 02 __ BCC $119b ; (divmod + 30)
1199 : e5 03 __ SBC WORK + 0 
119b : 26 1b __ ROL ACCU + 0 
119d : ca __ __ DEX
119e : d0 eb __ BNE $118b ; (divmod + 14)
11a0 : 85 05 __ STA WORK + 2 
11a2 : 60 __ __ RTS
11a3 : a5 1b __ LDA ACCU + 0 
11a5 : 85 05 __ STA WORK + 2 
11a7 : a5 1c __ LDA ACCU + 1 
11a9 : 85 06 __ STA WORK + 3 
11ab : a9 00 __ LDA #$00
11ad : 85 1b __ STA ACCU + 0 
11af : 85 1c __ STA ACCU + 1 
11b1 : 60 __ __ RTS
11b2 : 85 03 __ STA WORK + 0 
11b4 : a9 00 __ LDA #$00
11b6 : 85 04 __ STA WORK + 1 
11b8 : a5 1c __ LDA ACCU + 1 
11ba : f0 c9 __ BEQ $1185 ; (divmod + 8)
11bc : a5 04 __ LDA WORK + 1 
11be : d0 1f __ BNE $11df ; (divmod + 98)
11c0 : a5 03 __ LDA WORK + 0 
11c2 : 30 1b __ BMI $11df ; (divmod + 98)
11c4 : a9 00 __ LDA #$00
11c6 : 85 06 __ STA WORK + 3 
11c8 : a2 10 __ LDX #$10
11ca : 06 1b __ ASL ACCU + 0 
11cc : 26 1c __ ROL ACCU + 1 
11ce : 2a __ __ ROL
11cf : c5 03 __ CMP WORK + 0 
11d1 : 90 02 __ BCC $11d5 ; (divmod + 88)
11d3 : e5 03 __ SBC WORK + 0 
11d5 : 26 1b __ ROL ACCU + 0 
11d7 : 26 1c __ ROL ACCU + 1 
11d9 : ca __ __ DEX
11da : d0 f2 __ BNE $11ce ; (divmod + 81)
11dc : 85 05 __ STA WORK + 2 
11de : 60 __ __ RTS
11df : a9 00 __ LDA #$00
11e1 : 85 05 __ STA WORK + 2 
11e3 : 85 06 __ STA WORK + 3 
11e5 : a0 10 __ LDY #$10
11e7 : 18 __ __ CLC
11e8 : 26 1b __ ROL ACCU + 0 
11ea : 26 1c __ ROL ACCU + 1 
11ec : 26 05 __ ROL WORK + 2 
11ee : 26 06 __ ROL WORK + 3 
11f0 : 38 __ __ SEC
11f1 : a5 05 __ LDA WORK + 2 
11f3 : e5 03 __ SBC WORK + 0 
11f5 : aa __ __ TAX
11f6 : a5 06 __ LDA WORK + 3 
11f8 : e5 04 __ SBC WORK + 1 
11fa : 90 04 __ BCC $1200 ; (divmod + 131)
11fc : 86 05 __ STX WORK + 2 
11fe : 85 06 __ STA WORK + 3 
1200 : 88 __ __ DEY
1201 : d0 e5 __ BNE $11e8 ; (divmod + 107)
1203 : 26 1b __ ROL ACCU + 0 
1205 : 26 1c __ ROL ACCU + 1 
1207 : 60 __ __ RTS
--------------------------------------------------------------------
mods16: ; mods16
1208 : 24 1c __ BIT ACCU + 1 
120a : 10 10 __ BPL $121c ; (mods16 + 20)
120c : 20 61 11 JSR $1161 ; (negaccu + 0)
120f : 24 04 __ BIT WORK + 1 
1211 : 10 03 __ BPL $1216 ; (mods16 + 14)
1213 : 20 6f 11 JSR $116f ; (negtmp + 0)
1216 : 20 7d 11 JSR $117d ; (divmod + 0)
1219 : 4c 51 12 JMP $1251 ; (negtmpb + 0)
121c : 24 04 __ BIT WORK + 1 
121e : 10 03 __ BPL $1223 ; (mods16 + 27)
1220 : 20 6f 11 JSR $116f ; (negtmp + 0)
1223 : 4c 7d 11 JMP $117d ; (divmod + 0)
1226 : 60 __ __ RTS
--------------------------------------------------------------------
negtmpb: ; negtmpb
1251 : 38 __ __ SEC
1252 : a9 00 __ LDA #$00
1254 : e5 05 __ SBC WORK + 2 
1256 : 85 05 __ STA WORK + 2 
1258 : a9 00 __ LDA #$00
125a : e5 06 __ SBC WORK + 3 
125c : 85 06 __ STA WORK + 3 
125e : 60 __ __ RTS
--------------------------------------------------------------------
__multab10L:
125f : __ __ __ BYT 00 0a 14 1e 28 32 3c 46                         : ....(2<F
--------------------------------------------------------------------
set_sprite_pos@proxy: ; set_sprite_pos@proxy
1267 : a9 00 __ LDA #$00
1269 : 85 0d __ STA P0 
126b : a9 e2 __ LDA #$e2
126d : 85 10 __ STA P3 
126f : a9 00 __ LDA #$00
1271 : 85 11 __ STA P4 
1273 : 4c 93 0e JMP $0e93 ; (set_sprite_pos.s4 + 0)
--------------------------------------------------------------------
spentry:
1276 : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
row_colors:
1277 : __ __ __ BYT 02 08 07 05 0e                                  : .....
--------------------------------------------------------------------
paddle_shape:
127c : __ __ __ BYT ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff : ................
128c : __ __ __ BYT ff ff 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
129c : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
12ac : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
--------------------------------------------------------------------
ball_shape:
12bc : __ __ __ BYT 3c 00 00 7e 00 00 ff 00 00 ff 00 00 ff 00 00 ff : <..~............
12cc : __ __ __ BYT 00 00 7e 00 00 3c 00 00 00 00 00 00 00 00 00 00 : ..~..<..........
12dc : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
12ec : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
--------------------------------------------------------------------
score:
12fc : __ __ __ BSS	2
--------------------------------------------------------------------
lives:
12fe : __ __ __ BSS	2
--------------------------------------------------------------------
bitshift:
1300 : __ __ __ BYT 00 00 00 00 00 00 00 00 01 02 04 08 10 20 40 80 : ............. @.
1310 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
1320 : __ __ __ BYT 80 40 20 10 08 04 02 01 00 00 00 00 00 00 00 00 : .@ .............
1330 : __ __ __ BYT 00 00 00 00 00 00 00 00                         : ........
--------------------------------------------------------------------
sfx_paddle_frames:
1338 : __ __ __ BSS	2
--------------------------------------------------------------------
sfx_brick_frames:
133a : __ __ __ BSS	2
--------------------------------------------------------------------
sfx_lose_frames:
133c : __ __ __ BSS	2
--------------------------------------------------------------------
music_active:
133e : __ __ __ BSS	2
--------------------------------------------------------------------
bricks_left:
1340 : __ __ __ BSS	2
--------------------------------------------------------------------
bricks:
1342 : __ __ __ BSS	50
--------------------------------------------------------------------
paddle_x:
1374 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_x:
1376 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_y:
1378 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_dx:
137a : __ __ __ BSS	2
--------------------------------------------------------------------
ball_dy:
137c : __ __ __ BSS	2
--------------------------------------------------------------------
lose_freq:
137e : __ __ __ BSS	2
--------------------------------------------------------------------
music_freqs:
1380 : __ __ __ BSS	12
--------------------------------------------------------------------
music_frames:
138c : __ __ __ BSS	12
--------------------------------------------------------------------
music_count:
1398 : __ __ __ BSS	2
--------------------------------------------------------------------
music_index:
139a : __ __ __ BSS	2
--------------------------------------------------------------------
music_wave:
139c : __ __ __ BSS	1
--------------------------------------------------------------------
music_timer:
139d : __ __ __ BSS	2
