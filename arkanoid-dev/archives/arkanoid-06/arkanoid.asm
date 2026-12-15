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
080e : 8e 40 14 STX $1440 ; (spentry + 0)
0811 : a2 14 __ LDX #$14
0813 : a0 fe __ LDY #$fe
0815 : a9 00 __ LDA #$00
0817 : 85 19 __ STA IP + 0 
0819 : 86 1a __ STX IP + 1 
081b : e0 15 __ CPX #$15
081d : f0 0b __ BEQ $082a ; (startup + 41)
081f : 91 19 __ STA (IP + 0),y 
0821 : c8 __ __ INY
0822 : d0 fb __ BNE $081f ; (startup + 30)
0824 : e8 __ __ INX
0825 : d0 f2 __ BNE $0819 ; (startup + 24)
0827 : 91 19 __ STA (IP + 0),y 
0829 : c8 __ __ INY
082a : c0 6f __ CPY #$6f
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
; 396, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s1:
0880 : a2 03 __ LDX #$03
0882 : b5 53 __ LDA T5 + 0,x 
0884 : 9d fc 9f STA $9ffc,x ; (main@stack + 0)
0887 : ca __ __ DEX
0888 : 10 f8 __ BPL $0882 ; (main.s1 + 2)
.s4:
088a : a9 00 __ LDA #$00
088c : 8d 20 d0 STA $d020 
088f : 8d 21 d0 STA $d021 
0892 : 20 a5 0c JSR $0ca5 ; (init_sid.s4 + 0)
.l5:
0895 : a9 00 __ LDA #$00
0897 : 8d 0a 15 STA $150a ; (music_gap + 0)
089a : 8d 0b 15 STA $150b ; (music_gap + 1)
089d : 8d 08 15 STA $1508 ; (music_active + 0)
08a0 : 8d 09 15 STA $1509 ; (music_active + 1)
08a3 : 8d 06 15 STA $1506 ; (sfx_lose_frames + 0)
08a6 : 8d 07 15 STA $1507 ; (sfx_lose_frames + 1)
08a9 : 8d 04 15 STA $1504 ; (sfx_brick_frames + 0)
08ac : 8d 05 15 STA $1505 ; (sfx_brick_frames + 1)
08af : 8d 02 15 STA $1502 ; (sfx_paddle_frames + 0)
08b2 : 8d 03 15 STA $1503 ; (sfx_paddle_frames + 1)
08b5 : 8d 01 15 STA $1501 ; (lives + 1)
08b8 : 8d fe 14 STA $14fe ; (score + 0)
08bb : 8d ff 14 STA $14ff ; (score + 1)
08be : a9 03 __ LDA #$03
08c0 : 8d 00 15 STA $1500 ; (lives + 0)
08c3 : 20 fb 0c JSR $0cfb ; (draw_arena.s4 + 0)
08c6 : 20 97 0e JSR $0e97 ; (init_bricks.s4 + 0)
08c9 : 20 04 0f JSR $0f04 ; (init_sprites.s4 + 0)
08cc : 20 40 0f JSR $0f40 ; (reset_ball.s4 + 0)
08cf : 20 db 0d JSR $0ddb ; (update_hud.s4 + 0)
.l6:
08d2 : ad 00 15 LDA $1500 ; (lives + 0)
08d5 : 85 4d __ STA T2 + 0 
08d7 : ad 01 15 LDA $1501 ; (lives + 1)
08da : 30 19 __ BMI $08f5 ; (main.s7 + 0)
.s86:
08dc : 85 4e __ STA T2 + 1 
08de : 05 4d __ ORA T2 + 0 
08e0 : f0 13 __ BEQ $08f5 ; (main.s7 + 0)
.s18:
08e2 : ad 0c 15 LDA $150c ; (bricks_left + 0)
08e5 : 85 4f __ STA T3 + 0 
08e7 : ad 0d 15 LDA $150d ; (bricks_left + 1)
08ea : 30 09 __ BMI $08f5 ; (main.s7 + 0)
.s85:
08ec : 85 50 __ STA T3 + 1 
08ee : 05 4f __ ORA T3 + 0 
08f0 : f0 03 __ BEQ $08f5 ; (main.s7 + 0)
08f2 : 4c 86 09 JMP $0986 ; (main.s19 + 0)
.s7:
08f5 : a9 07 __ LDA #$07
08f7 : 85 12 __ STA P5 
08f9 : a9 0f __ LDA #$0f
08fb : 85 13 __ STA P6 
08fd : a9 00 __ LDA #$00
08ff : 85 14 __ STA P7 
0901 : ad 07 15 LDA $1507 ; (sfx_lose_frames + 1)
0904 : 30 10 __ BMI $0916 ; (main.s8 + 0)
.l17:
0906 : 0d 06 15 ORA $1506 ; (sfx_lose_frames + 0)
0909 : f0 0b __ BEQ $0916 ; (main.s8 + 0)
.s16:
090b : 20 d4 0f JSR $0fd4 ; (wait_vblank.s4 + 0)
090e : 20 e1 0f JSR $0fe1 ; (sfx_tick.s4 + 0)
0911 : ad 07 15 LDA $1507 ; (sfx_lose_frames + 1)
0914 : 10 f0 __ BPL $0906 ; (main.l17 + 0)
.s8:
0916 : a9 00 __ LDA #$00
0918 : 85 10 __ STA P3 
091a : 8d 15 d0 STA $d015 
091d : a9 0b __ LDA #$0b
091f : 85 0f __ STA P2 
0921 : ad 0d 15 LDA $150d ; (bricks_left + 1)
0924 : 0d 0c 15 ORA $150c ; (bricks_left + 0)
0927 : f0 02 __ BEQ $092b ; (main.s95 + 0)
.s96:
0929 : a9 ff __ LDA #$ff
.s95:
092b : 49 ff __ EOR #$ff
092d : 85 4b __ STA T1 + 0 
092f : d0 07 __ BNE $0938 ; (main.s15 + 0)
.s9:
0931 : a9 11 __ LDA #$11
0933 : a2 26 __ LDX #$26
0935 : 4c 3c 09 JMP $093c ; (main.s10 + 0)
.s15:
0938 : a9 11 __ LDA #$11
093a : a2 1d __ LDX #$1d
.s10:
093c : 86 15 __ STX P8 
093e : 85 16 __ STA P9 
0940 : 20 92 0d JSR $0d92 ; (print_str.s4 + 0)
0943 : a9 00 __ LDA #$00
0945 : 85 10 __ STA P3 
0947 : a9 0d __ LDA #$0d
0949 : 85 0f __ STA P2 
094b : a9 01 __ LDA #$01
094d : 85 12 __ STA P5 
094f : a9 11 __ LDA #$11
0951 : 85 16 __ STA P9 
0953 : a9 0b __ LDA #$0b
0955 : 85 13 __ STA P6 
0957 : a9 30 __ LDA #$30
0959 : 85 15 __ STA P8 
095b : 20 39 14 JSR $1439 ; (print_str@proxy + 0)
095e : 24 4b __ BIT T1 + 0 
0960 : 30 06 __ BMI $0968 ; (main.s14 + 0)
.s11:
0962 : 20 e1 11 JSR $11e1 ; (play_gameover_music.s4 + 0)
0965 : 4c 6b 09 JMP $096b ; (main.s12 + 0)
.s14:
0968 : 20 43 11 JSR $1143 ; (play_win_music.s4 + 0)
.s12:
096b : a9 02 __ LDA #$02
096d : 85 0d __ STA P0 
096f : 85 0e __ STA P1 
.l87:
0971 : 20 d4 0f JSR $0fd4 ; (wait_vblank.s4 + 0)
0974 : 20 54 12 JSR $1254 ; (music_tick.s4 + 0)
0977 : 20 76 10 JSR $1076 ; (key_down.s4 + 0)
097a : a5 1b __ LDA ACCU + 0 
097c : 05 1c __ ORA ACCU + 1 
097e : f0 f1 __ BEQ $0971 ; (main.l87 + 0)
.s13:
0980 : 20 ee 12 JSR $12ee ; (silence_sid.s4 + 0)
0983 : 4c 95 08 JMP $0895 ; (main.l5 + 0)
.s19:
0986 : a9 01 __ LDA #$01
0988 : 85 0d __ STA P0 
098a : a9 04 __ LDA #$04
098c : 85 0e __ STA P1 
098e : 20 d4 0f JSR $0fd4 ; (wait_vblank.s4 + 0)
0991 : 20 e1 0f JSR $0fe1 ; (sfx_tick.s4 + 0)
0994 : 20 76 10 JSR $1076 ; (key_down.s4 + 0)
0997 : a5 1c __ LDA ACCU + 1 
0999 : 05 1b __ ORA ACCU + 0 
099b : 85 4a __ STA T0 + 1 
099d : e6 0d __ INC P0 
099f : 20 76 10 JSR $1076 ; (key_down.s4 + 0)
09a2 : a5 1b __ LDA ACCU + 0 
09a4 : 85 51 __ STA T4 + 0 
09a6 : a5 1c __ LDA ACCU + 1 
09a8 : 85 52 __ STA T4 + 1 
09aa : c6 0d __ DEC P0 
09ac : a9 02 __ LDA #$02
09ae : 85 0e __ STA P1 
09b0 : 20 76 10 JSR $1076 ; (key_down.s4 + 0)
09b3 : a5 1c __ LDA ACCU + 1 
09b5 : 85 54 __ STA T5 + 1 
09b7 : a6 1b __ LDX ACCU + 0 
09b9 : a5 4a __ LDA T0 + 1 
09bb : f0 2c __ BEQ $09e9 ; (main.s20 + 0)
.s79:
09bd : ad 49 15 LDA $1549 ; (ball_launched + 1)
09c0 : 0d 48 15 ORA $1548 ; (ball_launched + 0)
09c3 : d0 08 __ BNE $09cd ; (main.s81 + 0)
.s80:
09c5 : a9 ff __ LDA #$ff
09c7 : 8d 42 15 STA $1542 ; (aim_dir + 0)
09ca : 8d 43 15 STA $1543 ; (aim_dir + 1)
.s81:
09cd : ad 41 15 LDA $1541 ; (paddle_x + 1)
09d0 : 30 17 __ BMI $09e9 ; (main.s20 + 0)
.s84:
09d2 : d0 07 __ BNE $09db ; (main.s82 + 0)
.s83:
09d4 : ad 40 15 LDA $1540 ; (paddle_x + 0)
09d7 : c9 69 __ CMP #$69
09d9 : 90 0e __ BCC $09e9 ; (main.s20 + 0)
.s82:
09db : ad 40 15 LDA $1540 ; (paddle_x + 0)
09de : 18 __ __ CLC
09df : 69 ff __ ADC #$ff
09e1 : 8d 40 15 STA $1540 ; (paddle_x + 0)
09e4 : b0 03 __ BCS $09e9 ; (main.s20 + 0)
.s90:
09e6 : ce 41 15 DEC $1541 ; (paddle_x + 1)
.s20:
09e9 : a5 51 __ LDA T4 + 0 
09eb : 05 52 __ ORA T4 + 1 
09ed : f0 23 __ BEQ $0a12 ; (main.s21 + 0)
.s73:
09ef : ad 49 15 LDA $1549 ; (ball_launched + 1)
09f2 : 0d 48 15 ORA $1548 ; (ball_launched + 0)
09f5 : d0 0a __ BNE $0a01 ; (main.s75 + 0)
.s74:
09f7 : a9 01 __ LDA #$01
09f9 : 8d 42 15 STA $1542 ; (aim_dir + 0)
09fc : a9 00 __ LDA #$00
09fe : 8d 43 15 STA $1543 ; (aim_dir + 1)
.s75:
0a01 : ad 41 15 LDA $1541 ; (paddle_x + 1)
0a04 : 10 03 __ BPL $0a09 ; (main.s78 + 0)
0a06 : 4c 8f 0c JMP $0c8f ; (main.s76 + 0)
.s78:
0a09 : d0 07 __ BNE $0a12 ; (main.s21 + 0)
.s77:
0a0b : ad 40 15 LDA $1540 ; (paddle_x + 0)
0a0e : c9 d8 __ CMP #$d8
0a10 : 90 f4 __ BCC $0a06 ; (main.s75 + 5)
.s21:
0a12 : ad 49 15 LDA $1549 ; (ball_launched + 1)
0a15 : 0d 48 15 ORA $1548 ; (ball_launched + 0)
0a18 : f0 03 __ BEQ $0a1d ; (main.s22 + 0)
0a1a : 4c 9e 0a JMP $0a9e ; (main.s30 + 0)
.s22:
0a1d : 20 b8 0f JSR $0fb8 ; (sync_docked_ball.s4 + 0)
0a20 : 8a __ __ TXA
0a21 : 05 54 __ ORA T5 + 1 
0a23 : f0 21 __ BEQ $0a46 ; (main.s23 + 0)
.s29:
0a25 : a9 ff __ LDA #$ff
0a27 : 8d 46 15 STA $1546 ; (ball_dy + 0)
0a2a : 8d 47 15 STA $1547 ; (ball_dy + 1)
0a2d : a9 01 __ LDA #$01
0a2f : 8d 48 15 STA $1548 ; (ball_launched + 0)
0a32 : a9 00 __ LDA #$00
0a34 : 8d 49 15 STA $1549 ; (ball_launched + 1)
0a37 : ad 42 15 LDA $1542 ; (aim_dir + 0)
0a3a : 8d 44 15 STA $1544 ; (ball_dx + 0)
0a3d : ad 43 15 LDA $1543 ; (aim_dir + 1)
0a40 : 8d 45 15 STA $1545 ; (ball_dx + 1)
0a43 : 20 b7 10 JSR $10b7 ; (sfx_paddle_hit.s4 + 0)
.s23:
0a46 : a9 00 __ LDA #$00
0a48 : 85 0d __ STA P0 
0a4a : 85 11 __ STA P4 
0a4c : ad 40 15 LDA $1540 ; (paddle_x + 0)
0a4f : 85 0e __ STA P1 
0a51 : a9 e2 __ LDA #$e2
0a53 : 85 10 __ STA P3 
0a55 : ad 41 15 LDA $1541 ; (paddle_x + 1)
0a58 : 85 0f __ STA P2 
0a5a : 20 90 0f JSR $0f90 ; (set_sprite_pos.s4 + 0)
0a5d : e6 0d __ INC P0 
0a5f : 20 7c 0f JSR $0f7c ; (set_sprite_pos@proxy + 0)
0a62 : ad 49 15 LDA $1549 ; (ball_launched + 1)
0a65 : 0d 48 15 ORA $1548 ; (ball_launched + 0)
0a68 : d0 03 __ BNE $0a6d ; (main.s24 + 0)
0a6a : 4c d2 08 JMP $08d2 ; (main.l6 + 0)
.s24:
0a6d : a5 11 __ LDA P4 
0a6f : 30 f9 __ BMI $0a6a ; (main.s23 + 36)
.s28:
0a71 : d0 06 __ BNE $0a79 ; (main.s25 + 0)
.s27:
0a73 : a5 10 __ LDA P3 
0a75 : c9 f2 __ CMP #$f2
0a77 : 90 f1 __ BCC $0a6a ; (main.s23 + 36)
.s25:
0a79 : 18 __ __ CLC
0a7a : a5 4d __ LDA T2 + 0 
0a7c : 69 ff __ ADC #$ff
0a7e : 85 4d __ STA T2 + 0 
0a80 : 8d 00 15 STA $1500 ; (lives + 0)
0a83 : a5 4e __ LDA T2 + 1 
0a85 : 69 ff __ ADC #$ff
0a87 : 85 4e __ STA T2 + 1 
0a89 : 8d 01 15 STA $1501 ; (lives + 1)
0a8c : 20 db 0d JSR $0ddb ; (update_hud.s4 + 0)
0a8f : 20 fa 10 JSR $10fa ; (sfx_lose_life.s4 + 0)
0a92 : a5 4d __ LDA T2 + 0 
0a94 : 05 4e __ ORA T2 + 1 
0a96 : f0 d2 __ BEQ $0a6a ; (main.s23 + 36)
.s26:
0a98 : 20 40 0f JSR $0f40 ; (reset_ball.s4 + 0)
0a9b : 4c d2 08 JMP $08d2 ; (main.l6 + 0)
.s30:
0a9e : ad 46 15 LDA $1546 ; (ball_dy + 0)
0aa1 : 18 __ __ CLC
0aa2 : 6d 4c 15 ADC $154c ; (ball_y + 0)
0aa5 : 85 53 __ STA T5 + 0 
0aa7 : ad 47 15 LDA $1547 ; (ball_dy + 1)
0aaa : a8 __ __ TAY
0aab : 6d 4d 15 ADC $154d ; (ball_y + 1)
0aae : 85 54 __ STA T5 + 1 
0ab0 : ad 44 15 LDA $1544 ; (ball_dx + 0)
0ab3 : 0a __ __ ASL
0ab4 : 85 49 __ STA T0 + 0 
0ab6 : ad 45 15 LDA $1545 ; (ball_dx + 1)
0ab9 : 2a __ __ ROL
0aba : aa __ __ TAX
0abb : ad 4a 15 LDA $154a ; (ball_x + 0)
0abe : 18 __ __ CLC
0abf : 65 49 __ ADC T0 + 0 
0ac1 : 85 55 __ STA T6 + 0 
0ac3 : 8a __ __ TXA
0ac4 : 6d 4b 15 ADC $154b ; (ball_x + 1)
0ac7 : 30 0a __ BMI $0ad3 ; (main.s70 + 0)
.s72:
0ac9 : 85 56 __ STA T6 + 1 
0acb : d0 1e __ BNE $0aeb ; (main.s31 + 0)
.s71:
0acd : a5 55 __ LDA T6 + 0 
0acf : c9 68 __ CMP #$68
0ad1 : b0 18 __ BCS $0aeb ; (main.s31 + 0)
.s70:
0ad3 : a9 01 __ LDA #$01
0ad5 : 8d 44 15 STA $1544 ; (ball_dx + 0)
0ad8 : a9 00 __ LDA #$00
0ada : 8d 45 15 STA $1545 ; (ball_dx + 1)
0add : 20 b7 10 JSR $10b7 ; (sfx_paddle_hit.s4 + 0)
0ae0 : a9 00 __ LDA #$00
0ae2 : a2 68 __ LDX #$68
.s88:
0ae4 : 86 55 __ STX T6 + 0 
0ae6 : 85 56 __ STA T6 + 1 
0ae8 : 4c 0a 0b JMP $0b0a ; (main.s32 + 0)
.s31:
0aeb : a9 01 __ LDA #$01
0aed : c5 56 __ CMP T6 + 1 
0aef : f0 04 __ BEQ $0af5 ; (main.s68 + 0)
.s69:
0af1 : 90 06 __ BCC $0af9 ; (main.s67 + 0)
0af3 : b0 15 __ BCS $0b0a ; (main.s32 + 0)
.s68:
0af5 : a5 55 __ LDA T6 + 0 
0af7 : f0 11 __ BEQ $0b0a ; (main.s32 + 0)
.s67:
0af9 : a9 ff __ LDA #$ff
0afb : 8d 44 15 STA $1544 ; (ball_dx + 0)
0afe : 8d 45 15 STA $1545 ; (ball_dx + 1)
0b01 : 20 b7 10 JSR $10b7 ; (sfx_paddle_hit.s4 + 0)
0b04 : a9 01 __ LDA #$01
0b06 : a2 00 __ LDX #$00
0b08 : f0 da __ BEQ $0ae4 ; (main.s88 + 0)
.s32:
0b0a : a5 54 __ LDA T5 + 1 
0b0c : 30 08 __ BMI $0b16 ; (main.s64 + 0)
.s66:
0b0e : d0 1c __ BNE $0b2c ; (main.s33 + 0)
.s65:
0b10 : a5 53 __ LDA T5 + 0 
0b12 : c9 3a __ CMP #$3a
0b14 : b0 16 __ BCS $0b2c ; (main.s33 + 0)
.s64:
0b16 : a9 00 __ LDA #$00
0b18 : 85 54 __ STA T5 + 1 
0b1a : 8d 47 15 STA $1547 ; (ball_dy + 1)
0b1d : a9 01 __ LDA #$01
0b1f : 8d 46 15 STA $1546 ; (ball_dy + 0)
0b22 : 20 b7 10 JSR $10b7 ; (sfx_paddle_hit.s4 + 0)
0b25 : a9 3a __ LDA #$3a
0b27 : 85 53 __ STA T5 + 0 
0b29 : 4c d8 0b JMP $0bd8 ; (main.s34 + 0)
.s33:
0b2c : 98 __ __ TYA
0b2d : 10 03 __ BPL $0b32 ; (main.s63 + 0)
0b2f : 4c b6 0b JMP $0bb6 ; (main.s98 + 0)
.s63:
0b32 : 0d 46 15 ORA $1546 ; (ball_dy + 0)
0b35 : f0 7f __ BEQ $0bb6 ; (main.s98 + 0)
.s40:
0b37 : a5 54 __ LDA T5 + 1 
0b39 : f0 05 __ BEQ $0b40 ; (main.s62 + 0)
.s99:
0b3b : a5 53 __ LDA T5 + 0 
0b3d : 4c 46 0b JMP $0b46 ; (main.s41 + 0)
.s62:
0b40 : a5 53 __ LDA T5 + 0 
0b42 : c9 da __ CMP #$da
0b44 : 90 e3 __ BCC $0b29 ; (main.s64 + 19)
.s41:
0b46 : 18 __ __ CLC
0b47 : 69 08 __ ADC #$08
0b49 : aa __ __ TAX
0b4a : a5 54 __ LDA T5 + 1 
0b4c : 69 00 __ ADC #$00
0b4e : d0 66 __ BNE $0bb6 ; (main.s98 + 0)
.s61:
0b50 : e0 e9 __ CPX #$e9
0b52 : b0 62 __ BCS $0bb6 ; (main.s98 + 0)
.s42:
0b54 : 2c 41 15 BIT $1541 ; (paddle_x + 1)
0b57 : 30 13 __ BMI $0b6c ; (main.s43 + 0)
.s60:
0b59 : a5 55 __ LDA T6 + 0 
0b5b : 69 08 __ ADC #$08
0b5d : aa __ __ TAX
0b5e : a5 56 __ LDA T6 + 1 
0b60 : 69 00 __ ADC #$00
0b62 : cd 41 15 CMP $1541 ; (paddle_x + 1)
0b65 : d0 03 __ BNE $0b6a ; (main.s59 + 0)
.s58:
0b67 : ec 40 15 CPX $1540 ; (paddle_x + 0)
.s59:
0b6a : 90 4a __ BCC $0bb6 ; (main.s98 + 0)
.s43:
0b6c : ad 40 15 LDA $1540 ; (paddle_x + 0)
0b6f : 18 __ __ CLC
0b70 : 69 30 __ ADC #$30
0b72 : aa __ __ TAX
0b73 : ad 41 15 LDA $1541 ; (paddle_x + 1)
0b76 : 69 00 __ ADC #$00
0b78 : 30 3c __ BMI $0bb6 ; (main.s98 + 0)
.s57:
0b7a : a8 __ __ TAY
0b7b : c4 56 __ CPY T6 + 1 
0b7d : d0 02 __ BNE $0b81 ; (main.s56 + 0)
.s55:
0b7f : e4 55 __ CPX T6 + 0 
.s56:
0b81 : 90 33 __ BCC $0bb6 ; (main.s98 + 0)
.s44:
0b83 : a9 ff __ LDA #$ff
0b85 : 8d 46 15 STA $1546 ; (ball_dy + 0)
0b88 : 8d 47 15 STA $1547 ; (ball_dy + 1)
0b8b : a9 da __ LDA #$da
0b8d : 85 53 __ STA T5 + 0 
0b8f : a9 00 __ LDA #$00
0b91 : 85 54 __ STA T5 + 1 
0b93 : 8a __ __ TXA
0b94 : 69 db __ ADC #$db
0b96 : 85 4b __ STA T1 + 0 
0b98 : 98 __ __ TYA
0b99 : 69 ff __ ADC #$ff
0b9b : 85 4c __ STA T1 + 1 
0b9d : 30 1c __ BMI $0bbb ; (main.s45 + 0)
.s54:
0b9f : a5 56 __ LDA T6 + 1 
0ba1 : c5 4c __ CMP T1 + 1 
0ba3 : d0 04 __ BNE $0ba9 ; (main.s53 + 0)
.s52:
0ba5 : a5 55 __ LDA T6 + 0 
0ba7 : c5 4b __ CMP T1 + 0 
.s53:
0ba9 : b0 10 __ BCS $0bbb ; (main.s45 + 0)
.s51:
0bab : a9 ff __ LDA #$ff
0bad : 8d 44 15 STA $1544 ; (ball_dx + 0)
.s89:
0bb0 : 8d 45 15 STA $1545 ; (ball_dx + 1)
.s46:
0bb3 : 20 b7 10 JSR $10b7 ; (sfx_paddle_hit.s4 + 0)
.s98:
0bb6 : a5 53 __ LDA T5 + 0 
0bb8 : 4c d8 0b JMP $0bd8 ; (main.s34 + 0)
.s45:
0bbb : 18 __ __ CLC
0bbc : a5 4b __ LDA T1 + 0 
0bbe : 69 10 __ ADC #$10
0bc0 : aa __ __ TAX
0bc1 : a5 4c __ LDA T1 + 1 
0bc3 : 69 00 __ ADC #$00
0bc5 : 30 08 __ BMI $0bcf ; (main.s47 + 0)
.s50:
0bc7 : c5 56 __ CMP T6 + 1 
0bc9 : d0 02 __ BNE $0bcd ; (main.s49 + 0)
.s48:
0bcb : e4 55 __ CPX T6 + 0 
.s49:
0bcd : b0 e4 __ BCS $0bb3 ; (main.s46 + 0)
.s47:
0bcf : a9 01 __ LDA #$01
0bd1 : 8d 44 15 STA $1544 ; (ball_dx + 0)
0bd4 : a9 00 __ LDA #$00
0bd6 : f0 d8 __ BEQ $0bb0 ; (main.s89 + 0)
.s34:
0bd8 : 38 __ __ SEC
0bd9 : e9 2e __ SBC #$2e
0bdb : aa __ __ TAX
0bdc : a5 54 __ LDA T5 + 1 
0bde : e9 00 __ SBC #$00
0be0 : 4a __ __ LSR
0be1 : 85 4c __ STA T1 + 1 
0be3 : 8a __ __ TXA
0be4 : 6a __ __ ROR
0be5 : 46 4c __ LSR T1 + 1 
0be7 : 6a __ __ ROR
0be8 : 46 4c __ LSR T1 + 1 
0bea : 6a __ __ ROR
0beb : 85 4b __ STA T1 + 0 
0bed : a5 4c __ LDA T1 + 1 
0bef : f0 03 __ BEQ $0bf4 ; (main.s39 + 0)
0bf1 : 4c 78 0c JMP $0c78 ; (main.s35 + 0)
.s39:
0bf4 : a5 4b __ LDA T1 + 0 
0bf6 : c9 03 __ CMP #$03
0bf8 : 90 7e __ BCC $0c78 ; (main.s35 + 0)
.s38:
0bfa : c9 08 __ CMP #$08
0bfc : b0 7a __ BCS $0c78 ; (main.s35 + 0)
.s36:
0bfe : 38 __ __ SEC
0bff : a5 55 __ LDA T6 + 0 
0c01 : e9 14 __ SBC #$14
0c03 : 4a __ __ LSR
0c04 : 4a __ __ LSR
0c05 : 4a __ __ LSR
0c06 : 38 __ __ SEC
0c07 : e9 0a __ SBC #$0a
0c09 : 4a __ __ LSR
0c0a : 85 51 __ STA T4 + 0 
0c0c : a6 4b __ LDX T1 + 0 
0c0e : 18 __ __ CLC
0c0f : 7d 31 14 ADC $1431,x ; (__multab10L + 0)
0c12 : a8 __ __ TAY
0c13 : b9 f0 14 LDA $14f0,y ; (bitshift[0] + 42)
0c16 : f0 60 __ BEQ $0c78 ; (main.s35 + 0)
.s37:
0c18 : a9 00 __ LDA #$00
0c1a : 99 f0 14 STA $14f0,y ; (bitshift[0] + 42)
0c1d : 18 __ __ CLC
0c1e : a5 4f __ LDA T3 + 0 
0c20 : 69 ff __ ADC #$ff
0c22 : 8d 0c 15 STA $150c ; (bricks_left + 0)
0c25 : a5 50 __ LDA T3 + 1 
0c27 : 69 ff __ ADC #$ff
0c29 : 8d 0d 15 STA $150d ; (bricks_left + 1)
0c2c : ad fe 14 LDA $14fe ; (score + 0)
0c2f : 18 __ __ CLC
0c30 : 69 0a __ ADC #$0a
0c32 : 8d fe 14 STA $14fe ; (score + 0)
0c35 : 90 03 __ BCC $0c3a ; (main.s94 + 0)
.s93:
0c37 : ee ff 14 INC $14ff ; (score + 1)
.s94:
0c3a : 20 db 0d JSR $0ddb ; (update_hud.s4 + 0)
0c3d : a5 4b __ LDA T1 + 0 
0c3f : 85 0f __ STA P2 
0c41 : a9 00 __ LDA #$00
0c43 : 85 0e __ STA P1 
0c45 : 85 10 __ STA P3 
0c47 : 85 12 __ STA P5 
0c49 : a9 20 __ LDA #$20
0c4b : 85 11 __ STA P4 
0c4d : 18 __ __ CLC
0c4e : a5 51 __ LDA T4 + 0 
0c50 : 69 05 __ ADC #$05
0c52 : 0a __ __ ASL
0c53 : 85 0d __ STA P0 
0c55 : 20 4a 0e JSR $0e4a ; (plot.s4 + 0)
0c58 : e6 0d __ INC P0 
0c5a : 20 4a 0e JSR $0e4a ; (plot.s4 + 0)
0c5d : 38 __ __ SEC
0c5e : a9 00 __ LDA #$00
0c60 : ed 46 15 SBC $1546 ; (ball_dy + 0)
0c63 : 8d 46 15 STA $1546 ; (ball_dy + 0)
0c66 : a9 00 __ LDA #$00
0c68 : ed 47 15 SBC $1547 ; (ball_dy + 1)
0c6b : 8d 47 15 STA $1547 ; (ball_dy + 1)
0c6e : 38 __ __ SEC
0c6f : a5 0f __ LDA P2 
0c71 : e9 03 __ SBC #$03
0c73 : a2 00 __ LDX #$00
0c75 : 20 d4 10 JSR $10d4 ; (sfx_brick_hit.s4 + 0)
.s35:
0c78 : a5 53 __ LDA T5 + 0 
0c7a : 8d 4c 15 STA $154c ; (ball_y + 0)
0c7d : a5 54 __ LDA T5 + 1 
0c7f : 8d 4d 15 STA $154d ; (ball_y + 1)
0c82 : a5 55 __ LDA T6 + 0 
0c84 : 8d 4a 15 STA $154a ; (ball_x + 0)
0c87 : a5 56 __ LDA T6 + 1 
0c89 : 8d 4b 15 STA $154b ; (ball_x + 1)
0c8c : 4c 46 0a JMP $0a46 ; (main.s23 + 0)
.s76:
0c8f : ee 40 15 INC $1540 ; (paddle_x + 0)
0c92 : d0 03 __ BNE $0c97 ; (main.s92 + 0)
.s91:
0c94 : ee 41 15 INC $1541 ; (paddle_x + 1)
.s92:
0c97 : ad 48 15 LDA $1548 ; (ball_launched + 0)
0c9a : 0d 49 15 ORA $1549 ; (ball_launched + 1)
0c9d : f0 03 __ BEQ $0ca2 ; (main.s92 + 11)
0c9f : 4c 9e 0a JMP $0a9e ; (main.s30 + 0)
0ca2 : 4c 1d 0a JMP $0a1d ; (main.s22 + 0)
--------------------------------------------------------------------
init_sid: ; init_sid()->void
; 140, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0ca5 : a9 00 __ LDA #$00
0ca7 : 8d 15 d4 STA $d415 
0caa : 8d 16 d4 STA $d416 
0cad : 8d 17 d4 STA $d417 
0cb0 : a2 0f __ LDX #$0f
0cb2 : 8e 18 d4 STX $d418 
0cb5 : 8d 00 d4 STA $d400 
0cb8 : a2 18 __ LDX #$18
0cba : 8e 01 d4 STX $d401 
0cbd : 8d 02 d4 STA $d402 
0cc0 : a2 08 __ LDX #$08
0cc2 : 8e 03 d4 STX $d403 
0cc5 : 8d 05 d4 STA $d405 
0cc8 : a2 65 __ LDX #$65
0cca : 8e 06 d4 STX $d406 
0ccd : 8d 04 d4 STA $d404 
0cd0 : 8d 07 d4 STA $d407 
0cd3 : a2 20 __ LDX #$20
0cd5 : 8e 08 d4 STX $d408 
0cd8 : 8d 0c d4 STA $d40c 
0cdb : a2 76 __ LDX #$76
0cdd : 8e 0d d4 STX $d40d 
0ce0 : 8d 0b d4 STA $d40b 
0ce3 : 8d 0e d4 STA $d40e 
0ce6 : a9 1a __ LDA #$1a
0ce8 : 8d 0f d4 STA $d40f 
0ceb : a9 00 __ LDA #$00
0ced : 8d 13 d4 STA $d413 
0cf0 : a9 88 __ LDA #$88
0cf2 : 8d 14 d4 STA $d414 
0cf5 : a9 00 __ LDA #$00
0cf7 : 8d 12 d4 STA $d412 
.s3:
0cfa : 60 __ __ RTS
--------------------------------------------------------------------
draw_arena: ; draw_arena()->void
; 318, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0cfb : a9 20 __ LDA #$20
0cfd : a2 fa __ LDX #$fa
.l6:
0cff : ca __ __ DEX
0d00 : 9d 00 04 STA $0400,x 
0d03 : 9d fa 04 STA $04fa,x 
0d06 : 9d f4 05 STA $05f4,x 
0d09 : 9d ee 06 STA $06ee,x 
0d0c : d0 f1 __ BNE $0cff ; (draw_arena.l6 + 0)
.s5:
0d0e : a9 01 __ LDA #$01
0d10 : a2 fa __ LDX #$fa
.l8:
0d12 : ca __ __ DEX
0d13 : 9d 00 d8 STA $d800,x 
0d16 : 9d fa d8 STA $d8fa,x 
0d19 : 9d f4 d9 STA $d9f4,x 
0d1c : 9d ee da STA $daee,x 
0d1f : d0 f1 __ BNE $0d12 ; (draw_arena.l8 + 0)
.s7:
0d21 : a9 00 __ LDA #$00
0d23 : 85 0e __ STA P1 
0d25 : 85 0f __ STA P2 
0d27 : 85 10 __ STA P3 
0d29 : a9 66 __ LDA #$66
0d2b : 85 11 __ STA P4 
0d2d : a9 0c __ LDA #$0c
0d2f : 85 12 __ STA P5 
.l11:
0d31 : a9 09 __ LDA #$09
0d33 : 85 0d __ STA P0 
0d35 : 20 4a 0e JSR $0e4a ; (plot.s4 + 0)
0d38 : a9 1e __ LDA #$1e
0d3a : 85 0d __ STA P0 
0d3c : 20 4a 0e JSR $0e4a ; (plot.s4 + 0)
0d3f : e6 0f __ INC P2 
0d41 : a5 0f __ LDA P2 
0d43 : c9 19 __ CMP #$19
0d45 : 90 ea __ BCC $0d31 ; (draw_arena.l11 + 0)
.s10:
0d47 : a9 00 __ LDA #$00
0d49 : 85 0e __ STA P1 
0d4b : 85 0f __ STA P2 
0d4d : 85 10 __ STA P3 
0d4f : a9 66 __ LDA #$66
0d51 : 85 11 __ STA P4 
0d53 : a9 0c __ LDA #$0c
0d55 : 85 12 __ STA P5 
0d57 : a9 09 __ LDA #$09
.l12:
0d59 : 85 0d __ STA P0 
0d5b : 20 4a 0e JSR $0e4a ; (plot.s4 + 0)
0d5e : 18 __ __ CLC
0d5f : a5 0d __ LDA P0 
0d61 : 69 01 __ ADC #$01
0d63 : c9 1f __ CMP #$1f
0d65 : 90 f2 __ BCC $0d59 ; (draw_arena.l12 + 0)
.s9:
0d67 : a9 03 __ LDA #$03
0d69 : 85 0f __ STA P2 
0d6b : a9 0e __ LDA #$0e
0d6d : 85 16 __ STA P9 
0d6f : a9 0f __ LDA #$0f
0d71 : 85 12 __ STA P5 
0d73 : a9 02 __ LDA #$02
0d75 : 85 13 __ STA P6 
0d77 : a9 8b __ LDA #$8b
0d79 : 85 15 __ STA P8 
0d7b : 20 39 14 JSR $1439 ; (print_str@proxy + 0)
0d7e : a9 07 __ LDA #$07
0d80 : 85 0f __ STA P2 
0d82 : a9 0e __ LDA #$0e
0d84 : 85 16 __ STA P9 
0d86 : a9 00 __ LDA #$00
0d88 : 85 10 __ STA P3 
0d8a : a9 0f __ LDA #$0f
0d8c : 85 12 __ STA P5 
0d8e : a9 91 __ LDA #$91
0d90 : 85 15 __ STA P8 
--------------------------------------------------------------------
print_str: ; print_str(i16,i16,const u8*,u8)->void
; 134, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0d92 : a9 00 __ LDA #$00
0d94 : 85 45 __ STA T1 + 0 
0d96 : 85 46 __ STA T1 + 1 
0d98 : 85 10 __ STA P3 ; (y + 1)
0d9a : a5 12 __ LDA P5 ; (col + 0)
0d9c : 85 48 __ STA T6 + 0 
0d9e : a5 0f __ LDA P2 ; (y + 0)
0da0 : 85 47 __ STA T2 + 0 
.l5:
0da2 : a5 45 __ LDA T1 + 0 
0da4 : 85 43 __ STA T0 + 0 
0da6 : 18 __ __ CLC
0da7 : a5 16 __ LDA P9 ; (str + 1)
0da9 : 65 46 __ ADC T1 + 1 
0dab : 85 44 __ STA T0 + 1 
0dad : a4 15 __ LDY P8 ; (str + 0)
0daf : b1 43 __ LDA (T0 + 0),y 
0db1 : d0 01 __ BNE $0db4 ; (print_str.s6 + 0)
.s3:
0db3 : 60 __ __ RTS
.s6:
0db4 : a5 47 __ LDA T2 + 0 
0db6 : 85 0f __ STA P2 ; (y + 0)
0db8 : a5 48 __ LDA T6 + 0 
0dba : 85 12 __ STA P5 ; (col + 0)
0dbc : 18 __ __ CLC
0dbd : a5 13 __ LDA P6 ; (x + 0)
0dbf : 65 45 __ ADC T1 + 0 
0dc1 : 85 0d __ STA P0 
0dc3 : a5 46 __ LDA T1 + 1 
0dc5 : 69 00 __ ADC #$00
0dc7 : 85 0e __ STA P1 
0dc9 : b1 43 __ LDA (T0 + 0),y 
0dcb : 29 3f __ AND #$3f
0dcd : 85 11 __ STA P4 
0dcf : 20 4a 0e JSR $0e4a ; (plot.s4 + 0)
0dd2 : e6 45 __ INC T1 + 0 
0dd4 : d0 cc __ BNE $0da2 ; (print_str.l5 + 0)
.s7:
0dd6 : e6 46 __ INC T1 + 1 
0dd8 : 4c a2 0d JMP $0da2 ; (print_str.l5 + 0)
--------------------------------------------------------------------
update_hud: ; update_hud()->void
; 334, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0ddb : a9 03 __ LDA #$03
0ddd : 85 43 __ STA T0 + 0 
0ddf : a9 01 __ LDA #$01
0de1 : 85 12 __ STA P5 
0de3 : a9 04 __ LDA #$04
0de5 : 85 0f __ STA P2 
0de7 : ad ff 14 LDA $14ff ; (score + 1)
0dea : a2 00 __ LDX #$00
0dec : 86 10 __ STX P3 
0dee : 86 0e __ STX P1 
0df0 : ac fe 14 LDY $14fe ; (score + 0)
0df3 : 4c 0f 0e JMP $0e0f ; (update_hud.l5 + 0)
.s7:
0df6 : 85 43 __ STA T0 + 0 
0df8 : a5 44 __ LDA T1 + 0 
0dfa : 85 1b __ STA ACCU + 0 
0dfc : a5 45 __ LDA T1 + 1 
0dfe : 85 1c __ STA ACCU + 1 
0e00 : a9 0a __ LDA #$0a
0e02 : 85 03 __ STA WORK + 0 
0e04 : a9 00 __ LDA #$00
0e06 : 85 04 __ STA WORK + 1 
0e08 : 20 18 13 JSR $1318 ; (divs16 + 0)
0e0b : a5 1c __ LDA ACCU + 1 
0e0d : a4 1b __ LDY ACCU + 0 
.l5:
0e0f : 84 44 __ STY T1 + 0 
0e11 : 84 1b __ STY ACCU + 0 
0e13 : 85 45 __ STA T1 + 1 
0e15 : 85 1c __ STA ACCU + 1 
0e17 : 18 __ __ CLC
0e18 : a5 43 __ LDA T0 + 0 
0e1a : 69 02 __ ADC #$02
0e1c : 85 0d __ STA P0 
0e1e : a9 00 __ LDA #$00
0e20 : 85 04 __ STA WORK + 1 
0e22 : a9 0a __ LDA #$0a
0e24 : 85 03 __ STA WORK + 0 
0e26 : 20 da 13 JSR $13da ; (mods16 + 0)
0e29 : 18 __ __ CLC
0e2a : a5 05 __ LDA WORK + 2 
0e2c : 69 30 __ ADC #$30
0e2e : 85 11 __ STA P4 
0e30 : 20 4a 0e JSR $0e4a ; (plot.s4 + 0)
0e33 : 18 __ __ CLC
0e34 : a5 0d __ LDA P0 
0e36 : 69 fd __ ADC #$fd
0e38 : 10 bc __ BPL $0df6 ; (update_hud.s7 + 0)
.s6:
0e3a : ad 00 15 LDA $1500 ; (lives + 0)
0e3d : 18 __ __ CLC
0e3e : 69 30 __ ADC #$30
0e40 : 85 11 __ STA P4 
0e42 : a9 04 __ LDA #$04
0e44 : 85 0d __ STA P0 
0e46 : a9 08 __ LDA #$08
0e48 : 85 0f __ STA P2 
--------------------------------------------------------------------
plot: ; plot(i16,i16,u8,u8)->void
; 128, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0e4a : a5 0f __ LDA P2 ; (y + 0)
0e4c : 0a __ __ ASL
0e4d : 85 07 __ STA WORK + 4 
0e4f : a5 10 __ LDA P3 ; (y + 1)
0e51 : 2a __ __ ROL
0e52 : 06 07 __ ASL WORK + 4 
0e54 : 2a __ __ ROL
0e55 : aa __ __ TAX
0e56 : 18 __ __ CLC
0e57 : a5 07 __ LDA WORK + 4 
0e59 : 65 0f __ ADC P2 ; (y + 0)
0e5b : 85 1b __ STA ACCU + 0 
0e5d : 8a __ __ TXA
0e5e : 65 10 __ ADC P3 ; (y + 1)
0e60 : 06 1b __ ASL ACCU + 0 
0e62 : 2a __ __ ROL
0e63 : 06 1b __ ASL ACCU + 0 
0e65 : 2a __ __ ROL
0e66 : 06 1b __ ASL ACCU + 0 
0e68 : 2a __ __ ROL
0e69 : aa __ __ TAX
0e6a : 18 __ __ CLC
0e6b : a5 0d __ LDA P0 ; (x + 0)
0e6d : 65 1b __ ADC ACCU + 0 
0e6f : 85 1b __ STA ACCU + 0 
0e71 : 8a __ __ TXA
0e72 : 65 0e __ ADC P1 ; (x + 1)
0e74 : 18 __ __ CLC
0e75 : 69 04 __ ADC #$04
0e77 : 85 1c __ STA ACCU + 1 
0e79 : a5 11 __ LDA P4 ; (ch + 0)
0e7b : a0 00 __ LDY #$00
0e7d : 91 1b __ STA (ACCU + 0),y 
0e7f : 18 __ __ CLC
0e80 : a5 1c __ LDA ACCU + 1 
0e82 : 69 d4 __ ADC #$d4
0e84 : 85 1c __ STA ACCU + 1 
0e86 : a5 12 __ LDA P5 ; (col + 0)
0e88 : 91 1b __ STA (ACCU + 0),y 
.s3:
0e8a : 60 __ __ RTS
--------------------------------------------------------------------
0e8b : __ __ __ BYT 53 43 4f 52 45 00                               : SCORE.
--------------------------------------------------------------------
0e91 : __ __ __ BYT 4c 49 56 45 53 00                               : LIVES.
--------------------------------------------------------------------
init_bricks: ; init_bricks()->void
; 343, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0e97 : a9 00 __ LDA #$00
0e99 : 85 45 __ STA T3 + 0 
0e9b : 8d 0d 15 STA $150d ; (bricks_left + 1)
0e9e : 85 43 __ STA T1 + 0 
0ea0 : 85 0e __ STA P1 
0ea2 : 85 10 __ STA P3 
0ea4 : a9 32 __ LDA #$32
0ea6 : 8d 0c 15 STA $150c ; (bricks_left + 0)
0ea9 : a9 03 __ LDA #$03
0eab : 85 44 __ STA T2 + 0 
0ead : a9 a0 __ LDA #$a0
0eaf : 85 11 __ STA P4 
.l5:
0eb1 : a5 44 __ LDA T2 + 0 
0eb3 : 85 0f __ STA P2 
0eb5 : a9 00 __ LDA #$00
0eb7 : 85 46 __ STA T5 + 0 
0eb9 : a9 0b __ LDA #$0b
0ebb : 85 47 __ STA T6 + 0 
0ebd : a9 0a __ LDA #$0a
0ebf : 18 __ __ CLC
0ec0 : 90 02 __ BCC $0ec4 ; (init_bricks.l8 + 0)
.s7:
0ec2 : a5 48 __ LDA T7 + 0 
.l8:
0ec4 : 85 0d __ STA P0 
0ec6 : 69 02 __ ADC #$02
0ec8 : 85 48 __ STA T7 + 0 
0eca : 18 __ __ CLC
0ecb : a5 45 __ LDA T3 + 0 
0ecd : 65 46 __ ADC T5 + 0 
0ecf : aa __ __ TAX
0ed0 : a9 01 __ LDA #$01
0ed2 : 9d 0e 15 STA $150e,x ; (bricks[0][0] + 0)
0ed5 : a6 43 __ LDX T1 + 0 
0ed7 : bd 41 14 LDA $1441,x ; (row_colors[0] + 0)
0eda : 85 12 __ STA P5 
0edc : 20 4a 0e JSR $0e4a ; (plot.s4 + 0)
0edf : a5 47 __ LDA T6 + 0 
0ee1 : 85 0d __ STA P0 
0ee3 : 18 __ __ CLC
0ee4 : 69 02 __ ADC #$02
0ee6 : 85 47 __ STA T6 + 0 
0ee8 : 20 4a 0e JSR $0e4a ; (plot.s4 + 0)
0eeb : e6 46 __ INC T5 + 0 
0eed : a5 46 __ LDA T5 + 0 
0eef : c9 0a __ CMP #$0a
0ef1 : 90 cf __ BCC $0ec2 ; (init_bricks.s7 + 0)
.s6:
0ef3 : a5 45 __ LDA T3 + 0 
0ef5 : 69 09 __ ADC #$09
0ef7 : 85 45 __ STA T3 + 0 
0ef9 : e6 44 __ INC T2 + 0 
0efb : e6 43 __ INC T1 + 0 
0efd : a5 43 __ LDA T1 + 0 
0eff : c9 05 __ CMP #$05
0f01 : 90 ae __ BCC $0eb1 ; (init_bricks.l5 + 0)
.s3:
0f03 : 60 __ __ RTS
--------------------------------------------------------------------
init_sprites: ; init_sprites()->void
; 301, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0f04 : a9 80 __ LDA #$80
0f06 : 8d f8 07 STA $07f8 
0f09 : a9 81 __ LDA #$81
0f0b : 8d f9 07 STA $07f9 
0f0e : a2 03 __ LDX #$03
0f10 : 8e 27 d0 STX $d027 
0f13 : a9 01 __ LDA #$01
0f15 : 8d 28 d0 STA $d028 
0f18 : 8d 1d d0 STA $d01d 
0f1b : a9 00 __ LDA #$00
0f1d : 8d 17 d0 STA $d017 
0f20 : 8d 1b d0 STA $d01b 
0f23 : 8d 1c d0 STA $d01c 
0f26 : 8e 15 d0 STX $d015 
0f29 : a2 3f __ LDX #$3f
.l5:
0f2b : bd 46 14 LDA $1446,x ; (paddle_shape[0] + 0)
0f2e : 9d 00 20 STA $2000,x 
0f31 : ca __ __ DEX
0f32 : 10 f7 __ BPL $0f2b ; (init_sprites.l5 + 0)
.s6:
0f34 : a2 3f __ LDX #$3f
.l7:
0f36 : bd 86 14 LDA $1486,x ; (ball_shape[0] + 0)
0f39 : 9d 40 20 STA $2040,x 
0f3c : ca __ __ DEX
0f3d : 10 f7 __ BPL $0f36 ; (init_sprites.l7 + 0)
.s3:
0f3f : 60 __ __ RTS
--------------------------------------------------------------------
reset_ball: ; reset_ball()->void
; 361, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0f40 : a9 00 __ LDA #$00
0f42 : 8d 41 15 STA $1541 ; (paddle_x + 1)
0f45 : 8d 43 15 STA $1543 ; (aim_dir + 1)
0f48 : 8d 45 15 STA $1545 ; (ball_dx + 1)
0f4b : 8d 48 15 STA $1548 ; (ball_launched + 0)
0f4e : 8d 49 15 STA $1549 ; (ball_launched + 1)
0f51 : a9 01 __ LDA #$01
0f53 : 8d 42 15 STA $1542 ; (aim_dir + 0)
0f56 : 8d 44 15 STA $1544 ; (ball_dx + 0)
0f59 : a9 ff __ LDA #$ff
0f5b : 8d 46 15 STA $1546 ; (ball_dy + 0)
0f5e : 8d 47 15 STA $1547 ; (ball_dy + 1)
0f61 : a9 00 __ LDA #$00
0f63 : 85 0d __ STA P0 
0f65 : 85 0f __ STA P2 
0f67 : 85 11 __ STA P4 
0f69 : a9 a0 __ LDA #$a0
0f6b : 8d 40 15 STA $1540 ; (paddle_x + 0)
0f6e : 85 0e __ STA P1 
0f70 : a9 e2 __ LDA #$e2
0f72 : 85 10 __ STA P3 
0f74 : 20 b8 0f JSR $0fb8 ; (sync_docked_ball.s4 + 0)
0f77 : 20 90 0f JSR $0f90 ; (set_sprite_pos.s4 + 0)
0f7a : e6 0d __ INC P0 
--------------------------------------------------------------------
set_sprite_pos@proxy: ; set_sprite_pos@proxy
0f7c : ad 4a 15 LDA $154a ; (ball_x + 0)
0f7f : 85 0e __ STA P1 
0f81 : ad 4b 15 LDA $154b ; (ball_x + 1)
0f84 : 85 0f __ STA P2 
0f86 : ad 4c 15 LDA $154c ; (ball_y + 0)
0f89 : 85 10 __ STA P3 
0f8b : ad 4d 15 LDA $154d ; (ball_y + 1)
0f8e : 85 11 __ STA P4 
--------------------------------------------------------------------
set_sprite_pos: ; set_sprite_pos(u8,i16,i16)->void
; 291, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0f90 : a6 0d __ LDX P0 ; (spr + 0)
0f92 : 8a __ __ TXA
0f93 : 0a __ __ ASL
0f94 : a8 __ __ TAY
0f95 : a5 0e __ LDA P1 ; (x + 0)
0f97 : 99 00 d0 STA $d000,y 
0f9a : a5 10 __ LDA P3 ; (y + 0)
0f9c : 99 01 d0 STA $d001,y 
0f9f : a5 0f __ LDA P2 ; (x + 1)
0fa1 : 49 80 __ EOR #$80
0fa3 : c9 81 __ CMP #$81
0fa5 : bd ce 14 LDA $14ce,x ; (bitshift[0] + 8)
0fa8 : b0 07 __ BCS $0fb1 ; (set_sprite_pos.s7 + 0)
.s5:
0faa : 49 ff __ EOR #$ff
0fac : 2d 10 d0 AND $d010 
0faf : 90 03 __ BCC $0fb4 ; (set_sprite_pos.s6 + 0)
.s7:
0fb1 : 0d 10 d0 ORA $d010 
.s6:
0fb4 : 8d 10 d0 STA $d010 
.s3:
0fb7 : 60 __ __ RTS
--------------------------------------------------------------------
sync_docked_ball: ; sync_docked_ball()->void
; 356, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0fb8 : ad 40 15 LDA $1540 ; (paddle_x + 0)
0fbb : 18 __ __ CLC
0fbc : 69 14 __ ADC #$14
0fbe : 8d 4a 15 STA $154a ; (ball_x + 0)
0fc1 : a9 da __ LDA #$da
0fc3 : 8d 4c 15 STA $154c ; (ball_y + 0)
0fc6 : a9 00 __ LDA #$00
0fc8 : 8d 4d 15 STA $154d ; (ball_y + 1)
0fcb : ad 41 15 LDA $1541 ; (paddle_x + 1)
0fce : 69 00 __ ADC #$00
0fd0 : 8d 4b 15 STA $154b ; (ball_x + 1)
.s3:
0fd3 : 60 __ __ RTS
--------------------------------------------------------------------
wait_vblank: ; wait_vblank()->void
; 391, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0fd4 : a9 fa __ LDA #$fa
.l5:
0fd6 : cd 12 d0 CMP $d012 
0fd9 : d0 fb __ BNE $0fd6 ; (wait_vblank.l5 + 0)
.l6:
0fdb : cd 12 d0 CMP $d012 
0fde : f0 fb __ BEQ $0fdb ; (wait_vblank.l6 + 0)
.s3:
0fe0 : 60 __ __ RTS
--------------------------------------------------------------------
sfx_tick: ; sfx_tick()->void
; 198, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0fe1 : ad 03 15 LDA $1503 ; (sfx_paddle_frames + 1)
0fe4 : 30 1c __ BMI $1002 ; (sfx_tick.s5 + 0)
.s17:
0fe6 : 0d 02 15 ORA $1502 ; (sfx_paddle_frames + 0)
0fe9 : f0 17 __ BEQ $1002 ; (sfx_tick.s5 + 0)
.s15:
0feb : ad 02 15 LDA $1502 ; (sfx_paddle_frames + 0)
0fee : d0 03 __ BNE $0ff3 ; (sfx_tick.s19 + 0)
.s18:
0ff0 : ce 03 15 DEC $1503 ; (sfx_paddle_frames + 1)
.s19:
0ff3 : ce 02 15 DEC $1502 ; (sfx_paddle_frames + 0)
0ff6 : d0 0a __ BNE $1002 ; (sfx_tick.s5 + 0)
.s20:
0ff8 : ad 03 15 LDA $1503 ; (sfx_paddle_frames + 1)
0ffb : d0 05 __ BNE $1002 ; (sfx_tick.s5 + 0)
.s16:
0ffd : a9 40 __ LDA #$40
0fff : 8d 04 d4 STA $d404 
.s5:
1002 : ad 05 15 LDA $1505 ; (sfx_brick_frames + 1)
1005 : 30 1c __ BMI $1023 ; (sfx_tick.s6 + 0)
.s14:
1007 : 0d 04 15 ORA $1504 ; (sfx_brick_frames + 0)
100a : f0 17 __ BEQ $1023 ; (sfx_tick.s6 + 0)
.s12:
100c : ad 04 15 LDA $1504 ; (sfx_brick_frames + 0)
100f : d0 03 __ BNE $1014 ; (sfx_tick.s22 + 0)
.s21:
1011 : ce 05 15 DEC $1505 ; (sfx_brick_frames + 1)
.s22:
1014 : ce 04 15 DEC $1504 ; (sfx_brick_frames + 0)
1017 : d0 0a __ BNE $1023 ; (sfx_tick.s6 + 0)
.s23:
1019 : ad 05 15 LDA $1505 ; (sfx_brick_frames + 1)
101c : d0 05 __ BNE $1023 ; (sfx_tick.s6 + 0)
.s13:
101e : a9 10 __ LDA #$10
1020 : 8d 0b d4 STA $d40b 
.s6:
1023 : ad 07 15 LDA $1507 ; (sfx_lose_frames + 1)
1026 : 30 4d __ BMI $1075 ; (sfx_tick.s3 + 0)
.s11:
1028 : 0d 06 15 ORA $1506 ; (sfx_lose_frames + 0)
102b : f0 48 __ BEQ $1075 ; (sfx_tick.s3 + 0)
.s7:
102d : ad 06 15 LDA $1506 ; (sfx_lose_frames + 0)
1030 : 18 __ __ CLC
1031 : 69 ff __ ADC #$ff
1033 : 8d 06 15 STA $1506 ; (sfx_lose_frames + 0)
1036 : b0 03 __ BCS $103b ; (sfx_tick.s25 + 0)
.s24:
1038 : ce 07 15 DEC $1507 ; (sfx_lose_frames + 1)
.s25:
103b : ad 4e 15 LDA $154e ; (lose_freq + 0)
103e : 38 __ __ SEC
103f : e9 40 __ SBC #$40
1041 : 8d 4e 15 STA $154e ; (lose_freq + 0)
1044 : ad 4f 15 LDA $154f ; (lose_freq + 1)
1047 : e9 00 __ SBC #$00
1049 : 8d 4f 15 STA $154f ; (lose_freq + 1)
104c : 30 04 __ BMI $1052 ; (sfx_tick.s10 + 0)
.s26:
104e : c9 02 __ CMP #$02
1050 : b0 0a __ BCS $105c ; (sfx_tick.s8 + 0)
.s10:
1052 : a9 00 __ LDA #$00
1054 : 8d 4e 15 STA $154e ; (lose_freq + 0)
1057 : a9 02 __ LDA #$02
1059 : 8d 4f 15 STA $154f ; (lose_freq + 1)
.s8:
105c : ad 4e 15 LDA $154e ; (lose_freq + 0)
105f : 8d 0e d4 STA $d40e 
1062 : ad 4f 15 LDA $154f ; (lose_freq + 1)
1065 : 8d 0f d4 STA $d40f 
1068 : ad 06 15 LDA $1506 ; (sfx_lose_frames + 0)
106b : 0d 07 15 ORA $1507 ; (sfx_lose_frames + 1)
106e : d0 05 __ BNE $1075 ; (sfx_tick.s3 + 0)
.s9:
1070 : a9 20 __ LDA #$20
1072 : 8d 12 d4 STA $d412 
.s3:
1075 : 60 __ __ RTS
--------------------------------------------------------------------
key_down: ; key_down(u8,u8)->i16
; 373, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
1076 : ad 02 dc LDA $dc02 
1079 : 85 1b __ STA ACCU + 0 
107b : ad 03 dc LDA $dc03 
107e : 85 1c __ STA ACCU + 1 
1080 : a9 ff __ LDA #$ff
1082 : ae 00 dc LDX $dc00 
1085 : 8d 02 dc STA $dc02 
1088 : a9 00 __ LDA #$00
108a : 8d 03 dc STA $dc03 
108d : a4 0d __ LDY P0 ; (row + 0)
108f : b9 ce 14 LDA $14ce,y ; (bitshift[0] + 8)
1092 : 49 ff __ EOR #$ff
1094 : 8d 00 dc STA $dc00 
1097 : ac 01 dc LDY $dc01 
109a : 8e 00 dc STX $dc00 
109d : a5 1b __ LDA ACCU + 0 
109f : 8d 02 dc STA $dc02 
10a2 : a5 1c __ LDA ACCU + 1 
10a4 : 8d 03 dc STA $dc03 
10a7 : 98 __ __ TYA
10a8 : 25 0e __ AND P1 ; (col_mask + 0)
10aa : c9 01 __ CMP #$01
10ac : a9 00 __ LDA #$00
10ae : 85 1c __ STA ACCU + 1 
10b0 : 69 ff __ ADC #$ff
10b2 : 29 01 __ AND #$01
10b4 : 85 1b __ STA ACCU + 0 
.s3:
10b6 : 60 __ __ RTS
--------------------------------------------------------------------
sfx_paddle_hit: ; sfx_paddle_hit()->void
; 176, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
10b7 : a9 40 __ LDA #$40
10b9 : 8d 04 d4 STA $d404 
10bc : a9 00 __ LDA #$00
10be : 8d 00 d4 STA $d400 
10c1 : 8d 03 15 STA $1503 ; (sfx_paddle_frames + 1)
10c4 : a9 1c __ LDA #$1c
10c6 : 8d 01 d4 STA $d401 
10c9 : a9 41 __ LDA #$41
10cb : 8d 04 d4 STA $d404 
10ce : a9 08 __ LDA #$08
10d0 : 8d 02 15 STA $1502 ; (sfx_paddle_frames + 0)
.s3:
10d3 : 60 __ __ RTS
--------------------------------------------------------------------
sfx_brick_hit: ; sfx_brick_hit(i16)->void
; 183, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
10d4 : 85 0d __ STA P0 ; (row + 0)
10d6 : 0a __ __ ASL
10d7 : 18 __ __ CLC
10d8 : 65 0d __ ADC P0 ; (row + 0)
10da : 49 ff __ EOR #$ff
10dc : 18 __ __ CLC
10dd : 69 29 __ ADC #$29
10df : 8d 08 d4 STA $d408 
10e2 : a9 10 __ LDA #$10
10e4 : 8d 0b d4 STA $d40b 
10e7 : a9 0a __ LDA #$0a
10e9 : 8d 04 15 STA $1504 ; (sfx_brick_frames + 0)
10ec : a9 00 __ LDA #$00
10ee : 8d 05 15 STA $1505 ; (sfx_brick_frames + 1)
10f1 : 8d 07 d4 STA $d407 
10f4 : a9 11 __ LDA #$11
10f6 : 8d 0b d4 STA $d40b 
.s3:
10f9 : 60 __ __ RTS
--------------------------------------------------------------------
sfx_lose_life: ; sfx_lose_life()->void
; 190, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
10fa : a9 20 __ LDA #$20
10fc : 8d 12 d4 STA $d412 
10ff : a9 00 __ LDA #$00
1101 : 8d 4e 15 STA $154e ; (lose_freq + 0)
1104 : 8d 0e d4 STA $d40e 
1107 : 8d 07 15 STA $1507 ; (sfx_lose_frames + 1)
110a : a9 1b __ LDA #$1b
110c : 8d 4f 15 STA $154f ; (lose_freq + 1)
110f : 8d 0f d4 STA $d40f 
1112 : a9 21 __ LDA #$21
1114 : 8d 12 d4 STA $d412 
1117 : a9 2d __ LDA #$2d
1119 : 8d 06 15 STA $1506 ; (sfx_lose_frames + 0)
.s3:
111c : 60 __ __ RTS
--------------------------------------------------------------------
111d : __ __ __ BYT 59 4f 55 20 57 49 4e 21 00                      : YOU WIN!.
--------------------------------------------------------------------
1126 : __ __ __ BYT 47 41 4d 45 20 4f 56 45 52 00                   : GAME OVER.
--------------------------------------------------------------------
1130 : __ __ __ BYT 50 52 45 53 53 20 52 20 54 4f 20 52 45 53 54 41 : PRESS R TO RESTA
1140 : __ __ __ BYT 52 54 00                                        : RT.
--------------------------------------------------------------------
play_win_music: ; play_win_music()->void
; 233, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
1143 : a9 09 __ LDA #$09
1145 : 8d 5c 15 STA $155c ; (music_frames[0] + 0)
1148 : 8d 5e 15 STA $155e ; (music_frames[0] + 2)
114b : 8d 60 15 STA $1560 ; (music_frames[0] + 4)
114e : a9 3e __ LDA #$3e
1150 : 8d 50 15 STA $1550 ; (music_freqs[0] + 0)
1153 : a9 12 __ LDA #$12
1155 : 8d 51 15 STA $1551 ; (music_freqs[0] + 1)
1158 : a9 00 __ LDA #$00
115a : 8d 13 d4 STA $d413 
115d : 8d 5d 15 STA $155d ; (music_frames[0] + 1)
1160 : 8d 5f 15 STA $155f ; (music_frames[0] + 3)
1163 : 8d 61 15 STA $1561 ; (music_frames[0] + 5)
1166 : 8d 63 15 STA $1563 ; (music_frames[0] + 7)
1169 : 8d 69 15 STA $1569 ; (music_count + 1)
116c : 8d 6a 15 STA $156a ; (music_index + 0)
116f : 8d 6b 15 STA $156b ; (music_index + 1)
1172 : 8d 09 15 STA $1509 ; (music_active + 1)
1175 : 8d 0a 15 STA $150a ; (music_gap + 0)
1178 : 8d 0b 15 STA $150b ; (music_gap + 1)
117b : a2 06 __ LDX #$06
117d : 8e 52 15 STX $1552 ; (music_freqs[0] + 2)
1180 : a2 17 __ LDX #$17
1182 : 8e 53 15 STX $1553 ; (music_freqs[0] + 3)
1185 : a2 50 __ LDX #$50
1187 : 8e 54 15 STX $1554 ; (music_freqs[0] + 4)
118a : a2 1b __ LDX #$1b
118c : 8e 55 15 STX $1555 ; (music_freqs[0] + 5)
118f : a2 7c __ LDX #$7c
1191 : 8e 56 15 STX $1556 ; (music_freqs[0] + 6)
1194 : a2 24 __ LDX #$24
1196 : 8e 57 15 STX $1557 ; (music_freqs[0] + 7)
1199 : a2 1a __ LDX #$1a
119b : 8e 62 15 STX $1562 ; (music_frames[0] + 6)
119e : a2 04 __ LDX #$04
11a0 : 8e 68 15 STX $1568 ; (music_count + 0)
11a3 : a2 10 __ LDX #$10
11a5 : 8e 6c 15 STX $156c ; (music_wave + 0)
11a8 : a2 01 __ LDX #$01
11aa : 8e 08 15 STX $1508 ; (music_active + 0)
11ad : a2 a4 __ LDX #$a4
11af : 8e 14 d4 STX $d414 
11b2 : aa __ __ TAX
--------------------------------------------------------------------
start_note: ; start_note(i16)->void
; 224, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
11b3 : 0a __ __ ASL
11b4 : aa __ __ TAX
11b5 : a9 00 __ LDA #$00
11b7 : 8d 0a 15 STA $150a ; (music_gap + 0)
11ba : 8d 0b 15 STA $150b ; (music_gap + 1)
11bd : bd 5c 15 LDA $155c,x ; (music_frames[0] + 0)
11c0 : 8d 6d 15 STA $156d ; (music_timer + 0)
11c3 : bd 5d 15 LDA $155d,x ; (music_frames[0] + 1)
11c6 : 8d 6e 15 STA $156e ; (music_timer + 1)
11c9 : ad 6c 15 LDA $156c ; (music_wave + 0)
11cc : 8d 12 d4 STA $d412 
11cf : 09 01 __ ORA #$01
11d1 : 8d 12 d4 STA $d412 
11d4 : bd 50 15 LDA $1550,x ; (music_freqs[0] + 0)
11d7 : 8d 0e d4 STA $d40e 
11da : bd 51 15 LDA $1551,x ; (music_freqs[0] + 1)
11dd : 8d 0f d4 STA $d40f 
.s3:
11e0 : 60 __ __ RTS
--------------------------------------------------------------------
play_gameover_music: ; play_gameover_music()->void
; 248, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
11e1 : a9 0a __ LDA #$0a
11e3 : 8d 5c 15 STA $155c ; (music_frames[0] + 0)
11e6 : 8d 5e 15 STA $155e ; (music_frames[0] + 2)
11e9 : 8d 60 15 STA $1560 ; (music_frames[0] + 4)
11ec : a9 a8 __ LDA #$a8
11ee : 8d 50 15 STA $1550 ; (music_freqs[0] + 0)
11f1 : a9 0d __ LDA #$0d
11f3 : 8d 51 15 STA $1551 ; (music_freqs[0] + 1)
11f6 : a9 00 __ LDA #$00
11f8 : 8d 13 d4 STA $d413 
11fb : 8d 5d 15 STA $155d ; (music_frames[0] + 1)
11fe : 8d 5f 15 STA $155f ; (music_frames[0] + 3)
1201 : 8d 61 15 STA $1561 ; (music_frames[0] + 5)
1204 : 8d 63 15 STA $1563 ; (music_frames[0] + 7)
1207 : 8d 69 15 STA $1569 ; (music_count + 1)
120a : 8d 6a 15 STA $156a ; (music_index + 0)
120d : 8d 6b 15 STA $156b ; (music_index + 1)
1210 : 8d 09 15 STA $1509 ; (music_active + 1)
1213 : 8d 0a 15 STA $150a ; (music_gap + 0)
1216 : 8d 0b 15 STA $150b ; (music_gap + 1)
1219 : a9 0c __ LDA #$0c
121b : 8d 53 15 STA $1553 ; (music_freqs[0] + 3)
121e : 8d 55 15 STA $1555 ; (music_freqs[0] + 5)
1221 : a9 e0 __ LDA #$e0
1223 : 8d 52 15 STA $1552 ; (music_freqs[0] + 2)
1226 : a9 24 __ LDA #$24
1228 : 8d 54 15 STA $1554 ; (music_freqs[0] + 4)
122b : a9 73 __ LDA #$73
122d : 8d 56 15 STA $1556 ; (music_freqs[0] + 6)
1230 : a9 0b __ LDA #$0b
1232 : 8d 57 15 STA $1557 ; (music_freqs[0] + 7)
1235 : a9 1a __ LDA #$1a
1237 : 8d 62 15 STA $1562 ; (music_frames[0] + 6)
123a : a9 04 __ LDA #$04
123c : 8d 68 15 STA $1568 ; (music_count + 0)
123f : a9 20 __ LDA #$20
1241 : 8d 6c 15 STA $156c ; (music_wave + 0)
1244 : a9 01 __ LDA #$01
1246 : 8d 08 15 STA $1508 ; (music_active + 0)
1249 : a9 87 __ LDA #$87
124b : 8d 14 d4 STA $d414 
124e : a9 00 __ LDA #$00
1250 : aa __ __ TAX
1251 : 4c b3 11 JMP $11b3 ; (start_note.s4 + 0)
--------------------------------------------------------------------
music_tick: ; music_tick()->void
; 263, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
1254 : ad 09 15 LDA $1509 ; (music_active + 1)
1257 : 0d 08 15 ORA $1508 ; (music_active + 0)
125a : f0 46 __ BEQ $12a2 ; (music_tick.s3 + 0)
.s5:
125c : ad 0b 15 LDA $150b ; (music_gap + 1)
125f : 30 05 __ BMI $1266 ; (music_tick.s6 + 0)
.s21:
1261 : 0d 0a 15 ORA $150a ; (music_gap + 0)
1264 : d0 3d __ BNE $12a3 ; (music_tick.s13 + 0)
.s6:
1266 : ad 6e 15 LDA $156e ; (music_timer + 1)
1269 : 30 37 __ BMI $12a2 ; (music_tick.s3 + 0)
.s12:
126b : 0d 6d 15 ORA $156d ; (music_timer + 0)
126e : f0 32 __ BEQ $12a2 ; (music_tick.s3 + 0)
.s7:
1270 : ad 6d 15 LDA $156d ; (music_timer + 0)
1273 : 18 __ __ CLC
1274 : 69 ff __ ADC #$ff
1276 : 8d 6d 15 STA $156d ; (music_timer + 0)
1279 : ad 6e 15 LDA $156e ; (music_timer + 1)
127c : 69 ff __ ADC #$ff
127e : 8d 6e 15 STA $156e ; (music_timer + 1)
1281 : d0 07 __ BNE $128a ; (music_tick.s8 + 0)
.s11:
1283 : ad 6d 15 LDA $156d ; (music_timer + 0)
1286 : c9 02 __ CMP #$02
1288 : f0 12 __ BEQ $129c ; (music_tick.s10 + 0)
.s8:
128a : ad 6d 15 LDA $156d ; (music_timer + 0)
128d : 0d 6e 15 ORA $156e ; (music_timer + 1)
1290 : d0 10 __ BNE $12a2 ; (music_tick.s3 + 0)
.s9:
1292 : a9 01 __ LDA #$01
1294 : 8d 0a 15 STA $150a ; (music_gap + 0)
1297 : a9 00 __ LDA #$00
1299 : 8d 0b 15 STA $150b ; (music_gap + 1)
.s10:
129c : ad 6c 15 LDA $156c ; (music_wave + 0)
129f : 8d 12 d4 STA $d412 
.s3:
12a2 : 60 __ __ RTS
.s13:
12a3 : ad 0a 15 LDA $150a ; (music_gap + 0)
12a6 : d0 03 __ BNE $12ab ; (music_tick.s23 + 0)
.s22:
12a8 : ce 0b 15 DEC $150b ; (music_gap + 1)
.s23:
12ab : ce 0a 15 DEC $150a ; (music_gap + 0)
12ae : d0 f2 __ BNE $12a2 ; (music_tick.s3 + 0)
.s24:
12b0 : ad 0b 15 LDA $150b ; (music_gap + 1)
12b3 : d0 ed __ BNE $12a2 ; (music_tick.s3 + 0)
.s14:
12b5 : ad 6a 15 LDA $156a ; (music_index + 0)
12b8 : 18 __ __ CLC
12b9 : 69 01 __ ADC #$01
12bb : 8d 6a 15 STA $156a ; (music_index + 0)
12be : ad 6b 15 LDA $156b ; (music_index + 1)
12c1 : 69 00 __ ADC #$00
12c3 : 8d 6b 15 STA $156b ; (music_index + 1)
12c6 : cd 69 15 CMP $1569 ; (music_count + 1)
12c9 : d0 0a __ BNE $12d5 ; (music_tick.s20 + 0)
.s17:
12cb : ad 6a 15 LDA $156a ; (music_index + 0)
12ce : cd 68 15 CMP $1568 ; (music_count + 0)
.s18:
12d1 : b0 09 __ BCS $12dc ; (music_tick.s15 + 0)
12d3 : 90 10 __ BCC $12e5 ; (music_tick.s16 + 0)
.s20:
12d5 : 4d 69 15 EOR $1569 ; (music_count + 1)
12d8 : 10 f7 __ BPL $12d1 ; (music_tick.s18 + 0)
.s19:
12da : b0 09 __ BCS $12e5 ; (music_tick.s16 + 0)
.s15:
12dc : a9 00 __ LDA #$00
12de : 8d 08 15 STA $1508 ; (music_active + 0)
12e1 : 8d 09 15 STA $1509 ; (music_active + 1)
12e4 : 60 __ __ RTS
.s16:
12e5 : ad 6a 15 LDA $156a ; (music_index + 0)
12e8 : ae 6b 15 LDX $156b ; (music_index + 1)
12eb : 4c b3 11 JMP $11b3 ; (start_note.s4 + 0)
--------------------------------------------------------------------
silence_sid: ; silence_sid()->void
; 165, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
12ee : a9 00 __ LDA #$00
12f0 : 8d 04 d4 STA $d404 
12f3 : 8d 0b d4 STA $d40b 
12f6 : 8d 12 d4 STA $d412 
12f9 : 8d 02 15 STA $1502 ; (sfx_paddle_frames + 0)
12fc : 8d 03 15 STA $1503 ; (sfx_paddle_frames + 1)
12ff : 8d 04 15 STA $1504 ; (sfx_brick_frames + 0)
1302 : 8d 05 15 STA $1505 ; (sfx_brick_frames + 1)
1305 : 8d 06 15 STA $1506 ; (sfx_lose_frames + 0)
1308 : 8d 07 15 STA $1507 ; (sfx_lose_frames + 1)
130b : 8d 08 15 STA $1508 ; (music_active + 0)
130e : 8d 09 15 STA $1509 ; (music_active + 1)
1311 : 8d 0a 15 STA $150a ; (music_gap + 0)
1314 : 8d 0b 15 STA $150b ; (music_gap + 1)
.s3:
1317 : 60 __ __ RTS
--------------------------------------------------------------------
divs16: ; divs16
1318 : 24 1c __ BIT ACCU + 1 
131a : 10 0d __ BPL $1329 ; (divs16 + 17)
131c : 20 33 13 JSR $1333 ; (negaccu + 0)
131f : 24 04 __ BIT WORK + 1 
1321 : 10 0d __ BPL $1330 ; (divs16 + 24)
1323 : 20 41 13 JSR $1341 ; (negtmp + 0)
1326 : 4c 4f 13 JMP $134f ; (divmod + 0)
1329 : 24 04 __ BIT WORK + 1 
132b : 10 f9 __ BPL $1326 ; (divs16 + 14)
132d : 20 41 13 JSR $1341 ; (negtmp + 0)
1330 : 20 4f 13 JSR $134f ; (divmod + 0)
--------------------------------------------------------------------
negaccu: ; negaccu
1333 : 38 __ __ SEC
1334 : a9 00 __ LDA #$00
1336 : e5 1b __ SBC ACCU + 0 
1338 : 85 1b __ STA ACCU + 0 
133a : a9 00 __ LDA #$00
133c : e5 1c __ SBC ACCU + 1 
133e : 85 1c __ STA ACCU + 1 
1340 : 60 __ __ RTS
--------------------------------------------------------------------
negtmp: ; negtmp
1341 : 38 __ __ SEC
1342 : a9 00 __ LDA #$00
1344 : e5 03 __ SBC WORK + 0 
1346 : 85 03 __ STA WORK + 0 
1348 : a9 00 __ LDA #$00
134a : e5 04 __ SBC WORK + 1 
134c : 85 04 __ STA WORK + 1 
134e : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
134f : a5 1c __ LDA ACCU + 1 
1351 : d0 3b __ BNE $138e ; (divmod + 63)
1353 : a5 04 __ LDA WORK + 1 
1355 : d0 1e __ BNE $1375 ; (divmod + 38)
1357 : 85 06 __ STA WORK + 3 
1359 : a2 04 __ LDX #$04
135b : 06 1b __ ASL ACCU + 0 
135d : 2a __ __ ROL
135e : c5 03 __ CMP WORK + 0 
1360 : 90 02 __ BCC $1364 ; (divmod + 21)
1362 : e5 03 __ SBC WORK + 0 
1364 : 26 1b __ ROL ACCU + 0 
1366 : 2a __ __ ROL
1367 : c5 03 __ CMP WORK + 0 
1369 : 90 02 __ BCC $136d ; (divmod + 30)
136b : e5 03 __ SBC WORK + 0 
136d : 26 1b __ ROL ACCU + 0 
136f : ca __ __ DEX
1370 : d0 eb __ BNE $135d ; (divmod + 14)
1372 : 85 05 __ STA WORK + 2 
1374 : 60 __ __ RTS
1375 : a5 1b __ LDA ACCU + 0 
1377 : 85 05 __ STA WORK + 2 
1379 : a5 1c __ LDA ACCU + 1 
137b : 85 06 __ STA WORK + 3 
137d : a9 00 __ LDA #$00
137f : 85 1b __ STA ACCU + 0 
1381 : 85 1c __ STA ACCU + 1 
1383 : 60 __ __ RTS
1384 : 85 03 __ STA WORK + 0 
1386 : a9 00 __ LDA #$00
1388 : 85 04 __ STA WORK + 1 
138a : a5 1c __ LDA ACCU + 1 
138c : f0 c9 __ BEQ $1357 ; (divmod + 8)
138e : a5 04 __ LDA WORK + 1 
1390 : d0 1f __ BNE $13b1 ; (divmod + 98)
1392 : a5 03 __ LDA WORK + 0 
1394 : 30 1b __ BMI $13b1 ; (divmod + 98)
1396 : a9 00 __ LDA #$00
1398 : 85 06 __ STA WORK + 3 
139a : a2 10 __ LDX #$10
139c : 06 1b __ ASL ACCU + 0 
139e : 26 1c __ ROL ACCU + 1 
13a0 : 2a __ __ ROL
13a1 : c5 03 __ CMP WORK + 0 
13a3 : 90 02 __ BCC $13a7 ; (divmod + 88)
13a5 : e5 03 __ SBC WORK + 0 
13a7 : 26 1b __ ROL ACCU + 0 
13a9 : 26 1c __ ROL ACCU + 1 
13ab : ca __ __ DEX
13ac : d0 f2 __ BNE $13a0 ; (divmod + 81)
13ae : 85 05 __ STA WORK + 2 
13b0 : 60 __ __ RTS
13b1 : a9 00 __ LDA #$00
13b3 : 85 05 __ STA WORK + 2 
13b5 : 85 06 __ STA WORK + 3 
13b7 : a0 10 __ LDY #$10
13b9 : 18 __ __ CLC
13ba : 26 1b __ ROL ACCU + 0 
13bc : 26 1c __ ROL ACCU + 1 
13be : 26 05 __ ROL WORK + 2 
13c0 : 26 06 __ ROL WORK + 3 
13c2 : 38 __ __ SEC
13c3 : a5 05 __ LDA WORK + 2 
13c5 : e5 03 __ SBC WORK + 0 
13c7 : aa __ __ TAX
13c8 : a5 06 __ LDA WORK + 3 
13ca : e5 04 __ SBC WORK + 1 
13cc : 90 04 __ BCC $13d2 ; (divmod + 131)
13ce : 86 05 __ STX WORK + 2 
13d0 : 85 06 __ STA WORK + 3 
13d2 : 88 __ __ DEY
13d3 : d0 e5 __ BNE $13ba ; (divmod + 107)
13d5 : 26 1b __ ROL ACCU + 0 
13d7 : 26 1c __ ROL ACCU + 1 
13d9 : 60 __ __ RTS
--------------------------------------------------------------------
mods16: ; mods16
13da : 24 1c __ BIT ACCU + 1 
13dc : 10 10 __ BPL $13ee ; (mods16 + 20)
13de : 20 33 13 JSR $1333 ; (negaccu + 0)
13e1 : 24 04 __ BIT WORK + 1 
13e3 : 10 03 __ BPL $13e8 ; (mods16 + 14)
13e5 : 20 41 13 JSR $1341 ; (negtmp + 0)
13e8 : 20 4f 13 JSR $134f ; (divmod + 0)
13eb : 4c 23 14 JMP $1423 ; (negtmpb + 0)
13ee : 24 04 __ BIT WORK + 1 
13f0 : 10 03 __ BPL $13f5 ; (mods16 + 27)
13f2 : 20 41 13 JSR $1341 ; (negtmp + 0)
13f5 : 4c 4f 13 JMP $134f ; (divmod + 0)
13f8 : 60 __ __ RTS
--------------------------------------------------------------------
negtmpb: ; negtmpb
1423 : 38 __ __ SEC
1424 : a9 00 __ LDA #$00
1426 : e5 05 __ SBC WORK + 2 
1428 : 85 05 __ STA WORK + 2 
142a : a9 00 __ LDA #$00
142c : e5 06 __ SBC WORK + 3 
142e : 85 06 __ STA WORK + 3 
1430 : 60 __ __ RTS
--------------------------------------------------------------------
__multab10L:
1431 : __ __ __ BYT 00 0a 14 1e 28 32 3c 46                         : ....(2<F
--------------------------------------------------------------------
print_str@proxy: ; print_str@proxy
1439 : a9 00 __ LDA #$00
143b : 85 14 __ STA P7 
143d : 4c 92 0d JMP $0d92 ; (print_str.s4 + 0)
--------------------------------------------------------------------
spentry:
1440 : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
row_colors:
1441 : __ __ __ BYT 02 08 07 05 0e                                  : .....
--------------------------------------------------------------------
paddle_shape:
1446 : __ __ __ BYT ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff : ................
1456 : __ __ __ BYT ff ff 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
1466 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
1476 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
--------------------------------------------------------------------
ball_shape:
1486 : __ __ __ BYT 3c 00 00 7e 00 00 ff 00 00 ff 00 00 ff 00 00 ff : <..~............
1496 : __ __ __ BYT 00 00 7e 00 00 3c 00 00 00 00 00 00 00 00 00 00 : ..~..<..........
14a6 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
14b6 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
--------------------------------------------------------------------
bitshift:
14c6 : __ __ __ BYT 00 00 00 00 00 00 00 00 01 02 04 08 10 20 40 80 : ............. @.
14d6 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
14e6 : __ __ __ BYT 80 40 20 10 08 04 02 01 00 00 00 00 00 00 00 00 : .@ .............
14f6 : __ __ __ BYT 00 00 00 00 00 00 00 00                         : ........
--------------------------------------------------------------------
score:
14fe : __ __ __ BSS	2
--------------------------------------------------------------------
lives:
1500 : __ __ __ BSS	2
--------------------------------------------------------------------
sfx_paddle_frames:
1502 : __ __ __ BSS	2
--------------------------------------------------------------------
sfx_brick_frames:
1504 : __ __ __ BSS	2
--------------------------------------------------------------------
sfx_lose_frames:
1506 : __ __ __ BSS	2
--------------------------------------------------------------------
music_active:
1508 : __ __ __ BSS	2
--------------------------------------------------------------------
music_gap:
150a : __ __ __ BSS	2
--------------------------------------------------------------------
bricks_left:
150c : __ __ __ BSS	2
--------------------------------------------------------------------
bricks:
150e : __ __ __ BSS	50
--------------------------------------------------------------------
paddle_x:
1540 : __ __ __ BSS	2
--------------------------------------------------------------------
aim_dir:
1542 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_dx:
1544 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_dy:
1546 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_launched:
1548 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_x:
154a : __ __ __ BSS	2
--------------------------------------------------------------------
ball_y:
154c : __ __ __ BSS	2
--------------------------------------------------------------------
lose_freq:
154e : __ __ __ BSS	2
--------------------------------------------------------------------
music_freqs:
1550 : __ __ __ BSS	12
--------------------------------------------------------------------
music_frames:
155c : __ __ __ BSS	12
--------------------------------------------------------------------
music_count:
1568 : __ __ __ BSS	2
--------------------------------------------------------------------
music_index:
156a : __ __ __ BSS	2
--------------------------------------------------------------------
music_wave:
156c : __ __ __ BSS	1
--------------------------------------------------------------------
music_timer:
156d : __ __ __ BSS	2
