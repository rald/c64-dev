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
080e : 8e 7c 14 STX $147c ; (spentry + 0)
0811 : a2 15 __ LDX #$15
0813 : a0 40 __ LDY #$40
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
082a : c0 ab __ CPY #$ab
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
; 419, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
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
0892 : 20 9d 0c JSR $0c9d ; (init_sid.s4 + 0)
.l5:
0895 : a9 00 __ LDA #$00
0897 : 8d 46 15 STA $1546 ; (music_gap + 0)
089a : 8d 47 15 STA $1547 ; (music_gap + 1)
089d : 8d 44 15 STA $1544 ; (music_active + 0)
08a0 : 8d 45 15 STA $1545 ; (music_active + 1)
08a3 : 8d 42 15 STA $1542 ; (sfx_lose_frames + 0)
08a6 : 8d 43 15 STA $1543 ; (sfx_lose_frames + 1)
08a9 : 8d 40 15 STA $1540 ; (sfx_brick_frames + 0)
08ac : 8d 41 15 STA $1541 ; (sfx_brick_frames + 1)
08af : 8d fe 14 STA $14fe ; (sfx_paddle_frames + 0)
08b2 : 8d ff 14 STA $14ff ; (sfx_paddle_frames + 1)
08b5 : 8d fd 14 STA $14fd ; (lives + 1)
08b8 : 8d fa 14 STA $14fa ; (score + 0)
08bb : 8d fb 14 STA $14fb ; (score + 1)
08be : a9 03 __ LDA #$03
08c0 : 8d fc 14 STA $14fc ; (lives + 0)
08c3 : 20 f3 0c JSR $0cf3 ; (draw_arena.s4 + 0)
08c6 : 20 8f 0e JSR $0e8f ; (init_bricks.s4 + 0)
08c9 : 20 fc 0e JSR $0efc ; (init_sprites.s4 + 0)
08cc : 20 38 0f JSR $0f38 ; (reset_ball.s4 + 0)
08cf : 20 d3 0d JSR $0dd3 ; (update_hud.s4 + 0)
.l6:
08d2 : ad fc 14 LDA $14fc ; (lives + 0)
08d5 : 85 4d __ STA T2 + 0 
08d7 : ad fd 14 LDA $14fd ; (lives + 1)
08da : 30 19 __ BMI $08f5 ; (main.s7 + 0)
.s86:
08dc : 85 4e __ STA T2 + 1 
08de : 05 4d __ ORA T2 + 0 
08e0 : f0 13 __ BEQ $08f5 ; (main.s7 + 0)
.s18:
08e2 : ad 48 15 LDA $1548 ; (bricks_left + 0)
08e5 : 85 4f __ STA T3 + 0 
08e7 : ad 49 15 LDA $1549 ; (bricks_left + 1)
08ea : 30 09 __ BMI $08f5 ; (main.s7 + 0)
.s85:
08ec : 85 50 __ STA T3 + 1 
08ee : 05 4f __ ORA T3 + 0 
08f0 : f0 03 __ BEQ $08f5 ; (main.s7 + 0)
08f2 : 4c 7e 09 JMP $097e ; (main.s19 + 0)
.s7:
08f5 : a9 00 __ LDA #$00
08f7 : 85 10 __ STA P3 
08f9 : 85 14 __ STA P7 
08fb : a9 0b __ LDA #$0b
08fd : 85 0f __ STA P2 
08ff : a9 07 __ LDA #$07
0901 : 85 12 __ STA P5 
0903 : a9 0f __ LDA #$0f
0905 : 85 13 __ STA P6 
0907 : ad 43 15 LDA $1543 ; (sfx_lose_frames + 1)
090a : 30 10 __ BMI $091c ; (main.s8 + 0)
.l17:
090c : 0d 42 15 ORA $1542 ; (sfx_lose_frames + 0)
090f : f0 0b __ BEQ $091c ; (main.s8 + 0)
.s16:
0911 : 20 cc 0f JSR $0fcc ; (wait_vblank.s4 + 0)
0914 : 20 d9 0f JSR $0fd9 ; (sfx_tick.s4 + 0)
0917 : ad 43 15 LDA $1543 ; (sfx_lose_frames + 1)
091a : 10 f0 __ BPL $090c ; (main.l17 + 0)
.s8:
091c : ad 49 15 LDA $1549 ; (bricks_left + 1)
091f : 0d 48 15 ORA $1548 ; (bricks_left + 0)
0922 : c9 01 __ CMP #$01
0924 : a9 00 __ LDA #$00
0926 : 8d 15 d0 STA $d015 
0929 : 69 ff __ ADC #$ff
092b : 29 01 __ AND #$01
092d : 85 4b __ STA T1 + 0 
092f : d0 07 __ BNE $0938 ; (main.s15 + 0)
.s9:
0931 : a9 11 __ LDA #$11
0933 : a2 1e __ LDX #$1e
0935 : 4c 3c 09 JMP $093c ; (main.s10 + 0)
.s15:
0938 : a9 11 __ LDA #$11
093a : a2 15 __ LDX #$15
.s10:
093c : 86 15 __ STX P8 
093e : 85 16 __ STA P9 
0940 : 20 8a 0d JSR $0d8a ; (print_str.s4 + 0)
0943 : a9 0d __ LDA #$0d
0945 : 85 0f __ STA P2 
0947 : 85 13 __ STA P6 
0949 : a9 00 __ LDA #$00
094b : 85 10 __ STA P3 
094d : a9 01 __ LDA #$01
094f : 85 12 __ STA P5 
0951 : a9 11 __ LDA #$11
0953 : 85 16 __ STA P9 
0955 : a9 28 __ LDA #$28
0957 : 85 15 __ STA P8 
0959 : 20 75 14 JSR $1475 ; (print_str@proxy + 0)
095c : a5 4b __ LDA T1 + 0 
095e : d0 06 __ BNE $0966 ; (main.s14 + 0)
.s11:
0960 : 20 d4 11 JSR $11d4 ; (play_gameover_music.s4 + 0)
0963 : 4c 69 09 JMP $0969 ; (main.l12 + 0)
.s14:
0966 : 20 36 11 JSR $1136 ; (play_win_music.s4 + 0)
.l12:
0969 : 20 cc 0f JSR $0fcc ; (wait_vblank.s4 + 0)
096c : 20 47 12 JSR $1247 ; (music_tick.s4 + 0)
096f : 20 e1 12 JSR $12e1 ; (poll_any_key.s4 + 0)
0972 : a5 1b __ LDA ACCU + 0 
0974 : 05 1c __ ORA ACCU + 1 
0976 : f0 f1 __ BEQ $0969 ; (main.l12 + 0)
.s13:
0978 : 20 2a 13 JSR $132a ; (silence_sid.s4 + 0)
097b : 4c 95 08 JMP $0895 ; (main.l5 + 0)
.s19:
097e : a9 01 __ LDA #$01
0980 : 85 0d __ STA P0 
0982 : a9 04 __ LDA #$04
0984 : 85 0e __ STA P1 
0986 : 20 cc 0f JSR $0fcc ; (wait_vblank.s4 + 0)
0989 : 20 d9 0f JSR $0fd9 ; (sfx_tick.s4 + 0)
098c : 20 6e 10 JSR $106e ; (key_down.s4 + 0)
098f : a5 1c __ LDA ACCU + 1 
0991 : 05 1b __ ORA ACCU + 0 
0993 : 85 4a __ STA T0 + 1 
0995 : e6 0d __ INC P0 
0997 : 20 6e 10 JSR $106e ; (key_down.s4 + 0)
099a : a5 1b __ LDA ACCU + 0 
099c : 85 51 __ STA T4 + 0 
099e : a5 1c __ LDA ACCU + 1 
09a0 : 85 52 __ STA T4 + 1 
09a2 : c6 0d __ DEC P0 
09a4 : a9 02 __ LDA #$02
09a6 : 85 0e __ STA P1 
09a8 : 20 6e 10 JSR $106e ; (key_down.s4 + 0)
09ab : a5 1c __ LDA ACCU + 1 
09ad : 85 54 __ STA T5 + 1 
09af : a6 1b __ LDX ACCU + 0 
09b1 : a5 4a __ LDA T0 + 1 
09b3 : f0 2c __ BEQ $09e1 ; (main.s20 + 0)
.s79:
09b5 : ad 85 15 LDA $1585 ; (ball_launched + 1)
09b8 : 0d 84 15 ORA $1584 ; (ball_launched + 0)
09bb : d0 08 __ BNE $09c5 ; (main.s81 + 0)
.s80:
09bd : a9 ff __ LDA #$ff
09bf : 8d 7e 15 STA $157e ; (aim_dir + 0)
09c2 : 8d 7f 15 STA $157f ; (aim_dir + 1)
.s81:
09c5 : ad 7d 15 LDA $157d ; (paddle_x + 1)
09c8 : 30 17 __ BMI $09e1 ; (main.s20 + 0)
.s84:
09ca : d0 07 __ BNE $09d3 ; (main.s82 + 0)
.s83:
09cc : ad 7c 15 LDA $157c ; (paddle_x + 0)
09cf : c9 69 __ CMP #$69
09d1 : 90 0e __ BCC $09e1 ; (main.s20 + 0)
.s82:
09d3 : ad 7c 15 LDA $157c ; (paddle_x + 0)
09d6 : 18 __ __ CLC
09d7 : 69 ff __ ADC #$ff
09d9 : 8d 7c 15 STA $157c ; (paddle_x + 0)
09dc : b0 03 __ BCS $09e1 ; (main.s20 + 0)
.s89:
09de : ce 7d 15 DEC $157d ; (paddle_x + 1)
.s20:
09e1 : a5 51 __ LDA T4 + 0 
09e3 : 05 52 __ ORA T4 + 1 
09e5 : f0 23 __ BEQ $0a0a ; (main.s21 + 0)
.s73:
09e7 : ad 85 15 LDA $1585 ; (ball_launched + 1)
09ea : 0d 84 15 ORA $1584 ; (ball_launched + 0)
09ed : d0 0a __ BNE $09f9 ; (main.s75 + 0)
.s74:
09ef : a9 01 __ LDA #$01
09f1 : 8d 7e 15 STA $157e ; (aim_dir + 0)
09f4 : a9 00 __ LDA #$00
09f6 : 8d 7f 15 STA $157f ; (aim_dir + 1)
.s75:
09f9 : ad 7d 15 LDA $157d ; (paddle_x + 1)
09fc : 10 03 __ BPL $0a01 ; (main.s78 + 0)
09fe : 4c 87 0c JMP $0c87 ; (main.s76 + 0)
.s78:
0a01 : d0 07 __ BNE $0a0a ; (main.s21 + 0)
.s77:
0a03 : ad 7c 15 LDA $157c ; (paddle_x + 0)
0a06 : c9 d8 __ CMP #$d8
0a08 : 90 f4 __ BCC $09fe ; (main.s75 + 5)
.s21:
0a0a : ad 85 15 LDA $1585 ; (ball_launched + 1)
0a0d : 0d 84 15 ORA $1584 ; (ball_launched + 0)
0a10 : f0 03 __ BEQ $0a15 ; (main.s22 + 0)
0a12 : 4c 96 0a JMP $0a96 ; (main.s30 + 0)
.s22:
0a15 : 20 b0 0f JSR $0fb0 ; (sync_docked_ball.s4 + 0)
0a18 : 8a __ __ TXA
0a19 : 05 54 __ ORA T5 + 1 
0a1b : f0 21 __ BEQ $0a3e ; (main.s23 + 0)
.s29:
0a1d : a9 ff __ LDA #$ff
0a1f : 8d 82 15 STA $1582 ; (ball_dy + 0)
0a22 : 8d 83 15 STA $1583 ; (ball_dy + 1)
0a25 : a9 01 __ LDA #$01
0a27 : 8d 84 15 STA $1584 ; (ball_launched + 0)
0a2a : a9 00 __ LDA #$00
0a2c : 8d 85 15 STA $1585 ; (ball_launched + 1)
0a2f : ad 7e 15 LDA $157e ; (aim_dir + 0)
0a32 : 8d 80 15 STA $1580 ; (ball_dx + 0)
0a35 : ad 7f 15 LDA $157f ; (aim_dir + 1)
0a38 : 8d 81 15 STA $1581 ; (ball_dx + 1)
0a3b : 20 af 10 JSR $10af ; (sfx_paddle_hit.s4 + 0)
.s23:
0a3e : a9 00 __ LDA #$00
0a40 : 85 0d __ STA P0 
0a42 : 85 11 __ STA P4 
0a44 : ad 7c 15 LDA $157c ; (paddle_x + 0)
0a47 : 85 0e __ STA P1 
0a49 : a9 e2 __ LDA #$e2
0a4b : 85 10 __ STA P3 
0a4d : ad 7d 15 LDA $157d ; (paddle_x + 1)
0a50 : 85 0f __ STA P2 
0a52 : 20 88 0f JSR $0f88 ; (set_sprite_pos.s4 + 0)
0a55 : e6 0d __ INC P0 
0a57 : 20 74 0f JSR $0f74 ; (set_sprite_pos@proxy + 0)
0a5a : ad 85 15 LDA $1585 ; (ball_launched + 1)
0a5d : 0d 84 15 ORA $1584 ; (ball_launched + 0)
0a60 : d0 03 __ BNE $0a65 ; (main.s24 + 0)
0a62 : 4c d2 08 JMP $08d2 ; (main.l6 + 0)
.s24:
0a65 : a5 11 __ LDA P4 
0a67 : 30 f9 __ BMI $0a62 ; (main.s23 + 36)
.s28:
0a69 : d0 06 __ BNE $0a71 ; (main.s25 + 0)
.s27:
0a6b : a5 10 __ LDA P3 
0a6d : c9 f2 __ CMP #$f2
0a6f : 90 f1 __ BCC $0a62 ; (main.s23 + 36)
.s25:
0a71 : 18 __ __ CLC
0a72 : a5 4d __ LDA T2 + 0 
0a74 : 69 ff __ ADC #$ff
0a76 : 85 4d __ STA T2 + 0 
0a78 : 8d fc 14 STA $14fc ; (lives + 0)
0a7b : a5 4e __ LDA T2 + 1 
0a7d : 69 ff __ ADC #$ff
0a7f : 85 4e __ STA T2 + 1 
0a81 : 8d fd 14 STA $14fd ; (lives + 1)
0a84 : 20 d3 0d JSR $0dd3 ; (update_hud.s4 + 0)
0a87 : 20 f2 10 JSR $10f2 ; (sfx_lose_life.s4 + 0)
0a8a : a5 4d __ LDA T2 + 0 
0a8c : 05 4e __ ORA T2 + 1 
0a8e : f0 d2 __ BEQ $0a62 ; (main.s23 + 36)
.s26:
0a90 : 20 38 0f JSR $0f38 ; (reset_ball.s4 + 0)
0a93 : 4c d2 08 JMP $08d2 ; (main.l6 + 0)
.s30:
0a96 : ad 82 15 LDA $1582 ; (ball_dy + 0)
0a99 : 18 __ __ CLC
0a9a : 6d 88 15 ADC $1588 ; (ball_y + 0)
0a9d : 85 53 __ STA T5 + 0 
0a9f : ad 83 15 LDA $1583 ; (ball_dy + 1)
0aa2 : a8 __ __ TAY
0aa3 : 6d 89 15 ADC $1589 ; (ball_y + 1)
0aa6 : 85 54 __ STA T5 + 1 
0aa8 : ad 80 15 LDA $1580 ; (ball_dx + 0)
0aab : 0a __ __ ASL
0aac : 85 49 __ STA T0 + 0 
0aae : ad 81 15 LDA $1581 ; (ball_dx + 1)
0ab1 : 2a __ __ ROL
0ab2 : aa __ __ TAX
0ab3 : ad 86 15 LDA $1586 ; (ball_x + 0)
0ab6 : 18 __ __ CLC
0ab7 : 65 49 __ ADC T0 + 0 
0ab9 : 85 55 __ STA T6 + 0 
0abb : 8a __ __ TXA
0abc : 6d 87 15 ADC $1587 ; (ball_x + 1)
0abf : 30 0a __ BMI $0acb ; (main.s70 + 0)
.s72:
0ac1 : 85 56 __ STA T6 + 1 
0ac3 : d0 1e __ BNE $0ae3 ; (main.s31 + 0)
.s71:
0ac5 : a5 55 __ LDA T6 + 0 
0ac7 : c9 68 __ CMP #$68
0ac9 : b0 18 __ BCS $0ae3 ; (main.s31 + 0)
.s70:
0acb : a9 01 __ LDA #$01
0acd : 8d 80 15 STA $1580 ; (ball_dx + 0)
0ad0 : a9 00 __ LDA #$00
0ad2 : 8d 81 15 STA $1581 ; (ball_dx + 1)
0ad5 : 20 af 10 JSR $10af ; (sfx_paddle_hit.s4 + 0)
0ad8 : a9 00 __ LDA #$00
0ada : a2 68 __ LDX #$68
.s87:
0adc : 86 55 __ STX T6 + 0 
0ade : 85 56 __ STA T6 + 1 
0ae0 : 4c 02 0b JMP $0b02 ; (main.s32 + 0)
.s31:
0ae3 : a9 01 __ LDA #$01
0ae5 : c5 56 __ CMP T6 + 1 
0ae7 : f0 04 __ BEQ $0aed ; (main.s68 + 0)
.s69:
0ae9 : 90 06 __ BCC $0af1 ; (main.s67 + 0)
0aeb : b0 15 __ BCS $0b02 ; (main.s32 + 0)
.s68:
0aed : a5 55 __ LDA T6 + 0 
0aef : f0 11 __ BEQ $0b02 ; (main.s32 + 0)
.s67:
0af1 : a9 ff __ LDA #$ff
0af3 : 8d 80 15 STA $1580 ; (ball_dx + 0)
0af6 : 8d 81 15 STA $1581 ; (ball_dx + 1)
0af9 : 20 af 10 JSR $10af ; (sfx_paddle_hit.s4 + 0)
0afc : a9 01 __ LDA #$01
0afe : a2 00 __ LDX #$00
0b00 : f0 da __ BEQ $0adc ; (main.s87 + 0)
.s32:
0b02 : a5 54 __ LDA T5 + 1 
0b04 : 30 08 __ BMI $0b0e ; (main.s64 + 0)
.s66:
0b06 : d0 1c __ BNE $0b24 ; (main.s33 + 0)
.s65:
0b08 : a5 53 __ LDA T5 + 0 
0b0a : c9 3a __ CMP #$3a
0b0c : b0 16 __ BCS $0b24 ; (main.s33 + 0)
.s64:
0b0e : a9 00 __ LDA #$00
0b10 : 85 54 __ STA T5 + 1 
0b12 : 8d 83 15 STA $1583 ; (ball_dy + 1)
0b15 : a9 01 __ LDA #$01
0b17 : 8d 82 15 STA $1582 ; (ball_dy + 0)
0b1a : 20 af 10 JSR $10af ; (sfx_paddle_hit.s4 + 0)
0b1d : a9 3a __ LDA #$3a
0b1f : 85 53 __ STA T5 + 0 
0b21 : 4c d0 0b JMP $0bd0 ; (main.s34 + 0)
.s33:
0b24 : 98 __ __ TYA
0b25 : 10 03 __ BPL $0b2a ; (main.s63 + 0)
0b27 : 4c ae 0b JMP $0bae ; (main.s94 + 0)
.s63:
0b2a : 0d 82 15 ORA $1582 ; (ball_dy + 0)
0b2d : f0 7f __ BEQ $0bae ; (main.s94 + 0)
.s40:
0b2f : a5 54 __ LDA T5 + 1 
0b31 : f0 05 __ BEQ $0b38 ; (main.s62 + 0)
.s95:
0b33 : a5 53 __ LDA T5 + 0 
0b35 : 4c 3e 0b JMP $0b3e ; (main.s41 + 0)
.s62:
0b38 : a5 53 __ LDA T5 + 0 
0b3a : c9 da __ CMP #$da
0b3c : 90 e3 __ BCC $0b21 ; (main.s64 + 19)
.s41:
0b3e : 18 __ __ CLC
0b3f : 69 08 __ ADC #$08
0b41 : aa __ __ TAX
0b42 : a5 54 __ LDA T5 + 1 
0b44 : 69 00 __ ADC #$00
0b46 : d0 66 __ BNE $0bae ; (main.s94 + 0)
.s61:
0b48 : e0 e9 __ CPX #$e9
0b4a : b0 62 __ BCS $0bae ; (main.s94 + 0)
.s42:
0b4c : 2c 7d 15 BIT $157d ; (paddle_x + 1)
0b4f : 30 13 __ BMI $0b64 ; (main.s43 + 0)
.s60:
0b51 : a5 55 __ LDA T6 + 0 
0b53 : 69 08 __ ADC #$08
0b55 : aa __ __ TAX
0b56 : a5 56 __ LDA T6 + 1 
0b58 : 69 00 __ ADC #$00
0b5a : cd 7d 15 CMP $157d ; (paddle_x + 1)
0b5d : d0 03 __ BNE $0b62 ; (main.s59 + 0)
.s58:
0b5f : ec 7c 15 CPX $157c ; (paddle_x + 0)
.s59:
0b62 : 90 4a __ BCC $0bae ; (main.s94 + 0)
.s43:
0b64 : ad 7c 15 LDA $157c ; (paddle_x + 0)
0b67 : 18 __ __ CLC
0b68 : 69 30 __ ADC #$30
0b6a : aa __ __ TAX
0b6b : ad 7d 15 LDA $157d ; (paddle_x + 1)
0b6e : 69 00 __ ADC #$00
0b70 : 30 3c __ BMI $0bae ; (main.s94 + 0)
.s57:
0b72 : a8 __ __ TAY
0b73 : c4 56 __ CPY T6 + 1 
0b75 : d0 02 __ BNE $0b79 ; (main.s56 + 0)
.s55:
0b77 : e4 55 __ CPX T6 + 0 
.s56:
0b79 : 90 33 __ BCC $0bae ; (main.s94 + 0)
.s44:
0b7b : a9 ff __ LDA #$ff
0b7d : 8d 82 15 STA $1582 ; (ball_dy + 0)
0b80 : 8d 83 15 STA $1583 ; (ball_dy + 1)
0b83 : a9 da __ LDA #$da
0b85 : 85 53 __ STA T5 + 0 
0b87 : a9 00 __ LDA #$00
0b89 : 85 54 __ STA T5 + 1 
0b8b : 8a __ __ TXA
0b8c : 69 db __ ADC #$db
0b8e : 85 4b __ STA T1 + 0 
0b90 : 98 __ __ TYA
0b91 : 69 ff __ ADC #$ff
0b93 : 85 4c __ STA T1 + 1 
0b95 : 30 1c __ BMI $0bb3 ; (main.s45 + 0)
.s54:
0b97 : a5 56 __ LDA T6 + 1 
0b99 : c5 4c __ CMP T1 + 1 
0b9b : d0 04 __ BNE $0ba1 ; (main.s53 + 0)
.s52:
0b9d : a5 55 __ LDA T6 + 0 
0b9f : c5 4b __ CMP T1 + 0 
.s53:
0ba1 : b0 10 __ BCS $0bb3 ; (main.s45 + 0)
.s51:
0ba3 : a9 ff __ LDA #$ff
0ba5 : 8d 80 15 STA $1580 ; (ball_dx + 0)
.s88:
0ba8 : 8d 81 15 STA $1581 ; (ball_dx + 1)
.s46:
0bab : 20 af 10 JSR $10af ; (sfx_paddle_hit.s4 + 0)
.s94:
0bae : a5 53 __ LDA T5 + 0 
0bb0 : 4c d0 0b JMP $0bd0 ; (main.s34 + 0)
.s45:
0bb3 : 18 __ __ CLC
0bb4 : a5 4b __ LDA T1 + 0 
0bb6 : 69 10 __ ADC #$10
0bb8 : aa __ __ TAX
0bb9 : a5 4c __ LDA T1 + 1 
0bbb : 69 00 __ ADC #$00
0bbd : 30 08 __ BMI $0bc7 ; (main.s47 + 0)
.s50:
0bbf : c5 56 __ CMP T6 + 1 
0bc1 : d0 02 __ BNE $0bc5 ; (main.s49 + 0)
.s48:
0bc3 : e4 55 __ CPX T6 + 0 
.s49:
0bc5 : b0 e4 __ BCS $0bab ; (main.s46 + 0)
.s47:
0bc7 : a9 01 __ LDA #$01
0bc9 : 8d 80 15 STA $1580 ; (ball_dx + 0)
0bcc : a9 00 __ LDA #$00
0bce : f0 d8 __ BEQ $0ba8 ; (main.s88 + 0)
.s34:
0bd0 : 38 __ __ SEC
0bd1 : e9 2e __ SBC #$2e
0bd3 : aa __ __ TAX
0bd4 : a5 54 __ LDA T5 + 1 
0bd6 : e9 00 __ SBC #$00
0bd8 : 4a __ __ LSR
0bd9 : 85 4c __ STA T1 + 1 
0bdb : 8a __ __ TXA
0bdc : 6a __ __ ROR
0bdd : 46 4c __ LSR T1 + 1 
0bdf : 6a __ __ ROR
0be0 : 46 4c __ LSR T1 + 1 
0be2 : 6a __ __ ROR
0be3 : 85 4b __ STA T1 + 0 
0be5 : a5 4c __ LDA T1 + 1 
0be7 : f0 03 __ BEQ $0bec ; (main.s39 + 0)
0be9 : 4c 70 0c JMP $0c70 ; (main.s35 + 0)
.s39:
0bec : a5 4b __ LDA T1 + 0 
0bee : c9 03 __ CMP #$03
0bf0 : 90 7e __ BCC $0c70 ; (main.s35 + 0)
.s38:
0bf2 : c9 08 __ CMP #$08
0bf4 : b0 7a __ BCS $0c70 ; (main.s35 + 0)
.s36:
0bf6 : 38 __ __ SEC
0bf7 : a5 55 __ LDA T6 + 0 
0bf9 : e9 14 __ SBC #$14
0bfb : 4a __ __ LSR
0bfc : 4a __ __ LSR
0bfd : 4a __ __ LSR
0bfe : 38 __ __ SEC
0bff : e9 0a __ SBC #$0a
0c01 : 4a __ __ LSR
0c02 : 85 51 __ STA T4 + 0 
0c04 : a6 4b __ LDX T1 + 0 
0c06 : 18 __ __ CLC
0c07 : 7d 6d 14 ADC $146d,x ; (__multab10L + 0)
0c0a : a8 __ __ TAY
0c0b : b9 2c 15 LDA $152c,y ; (ball_shape[0] + 44)
0c0e : f0 60 __ BEQ $0c70 ; (main.s35 + 0)
.s37:
0c10 : a9 00 __ LDA #$00
0c12 : 99 2c 15 STA $152c,y ; (ball_shape[0] + 44)
0c15 : 18 __ __ CLC
0c16 : a5 4f __ LDA T3 + 0 
0c18 : 69 ff __ ADC #$ff
0c1a : 8d 48 15 STA $1548 ; (bricks_left + 0)
0c1d : a5 50 __ LDA T3 + 1 
0c1f : 69 ff __ ADC #$ff
0c21 : 8d 49 15 STA $1549 ; (bricks_left + 1)
0c24 : ad fa 14 LDA $14fa ; (score + 0)
0c27 : 18 __ __ CLC
0c28 : 69 0a __ ADC #$0a
0c2a : 8d fa 14 STA $14fa ; (score + 0)
0c2d : 90 03 __ BCC $0c32 ; (main.s93 + 0)
.s92:
0c2f : ee fb 14 INC $14fb ; (score + 1)
.s93:
0c32 : 20 d3 0d JSR $0dd3 ; (update_hud.s4 + 0)
0c35 : a5 4b __ LDA T1 + 0 
0c37 : 85 0f __ STA P2 
0c39 : a9 00 __ LDA #$00
0c3b : 85 0e __ STA P1 
0c3d : 85 10 __ STA P3 
0c3f : 85 12 __ STA P5 
0c41 : a9 20 __ LDA #$20
0c43 : 85 11 __ STA P4 
0c45 : 18 __ __ CLC
0c46 : a5 51 __ LDA T4 + 0 
0c48 : 69 05 __ ADC #$05
0c4a : 0a __ __ ASL
0c4b : 85 0d __ STA P0 
0c4d : 20 42 0e JSR $0e42 ; (plot.s4 + 0)
0c50 : e6 0d __ INC P0 
0c52 : 20 42 0e JSR $0e42 ; (plot.s4 + 0)
0c55 : 38 __ __ SEC
0c56 : a9 00 __ LDA #$00
0c58 : ed 82 15 SBC $1582 ; (ball_dy + 0)
0c5b : 8d 82 15 STA $1582 ; (ball_dy + 0)
0c5e : a9 00 __ LDA #$00
0c60 : ed 83 15 SBC $1583 ; (ball_dy + 1)
0c63 : 8d 83 15 STA $1583 ; (ball_dy + 1)
0c66 : 38 __ __ SEC
0c67 : a5 0f __ LDA P2 
0c69 : e9 03 __ SBC #$03
0c6b : a2 00 __ LDX #$00
0c6d : 20 cc 10 JSR $10cc ; (sfx_brick_hit.s4 + 0)
.s35:
0c70 : a5 53 __ LDA T5 + 0 
0c72 : 8d 88 15 STA $1588 ; (ball_y + 0)
0c75 : a5 54 __ LDA T5 + 1 
0c77 : 8d 89 15 STA $1589 ; (ball_y + 1)
0c7a : a5 55 __ LDA T6 + 0 
0c7c : 8d 86 15 STA $1586 ; (ball_x + 0)
0c7f : a5 56 __ LDA T6 + 1 
0c81 : 8d 87 15 STA $1587 ; (ball_x + 1)
0c84 : 4c 3e 0a JMP $0a3e ; (main.s23 + 0)
.s76:
0c87 : ee 7c 15 INC $157c ; (paddle_x + 0)
0c8a : d0 03 __ BNE $0c8f ; (main.s91 + 0)
.s90:
0c8c : ee 7d 15 INC $157d ; (paddle_x + 1)
.s91:
0c8f : ad 84 15 LDA $1584 ; (ball_launched + 0)
0c92 : 0d 85 15 ORA $1585 ; (ball_launched + 1)
0c95 : f0 03 __ BEQ $0c9a ; (main.s91 + 11)
0c97 : 4c 96 0a JMP $0a96 ; (main.s30 + 0)
0c9a : 4c 15 0a JMP $0a15 ; (main.s22 + 0)
--------------------------------------------------------------------
init_sid: ; init_sid()->void
; 138, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0c9d : a9 00 __ LDA #$00
0c9f : 8d 15 d4 STA $d415 
0ca2 : 8d 16 d4 STA $d416 
0ca5 : 8d 17 d4 STA $d417 
0ca8 : a2 0f __ LDX #$0f
0caa : 8e 18 d4 STX $d418 
0cad : 8d 00 d4 STA $d400 
0cb0 : a2 18 __ LDX #$18
0cb2 : 8e 01 d4 STX $d401 
0cb5 : 8d 02 d4 STA $d402 
0cb8 : a2 08 __ LDX #$08
0cba : 8e 03 d4 STX $d403 
0cbd : 8d 05 d4 STA $d405 
0cc0 : a2 65 __ LDX #$65
0cc2 : 8e 06 d4 STX $d406 
0cc5 : 8d 04 d4 STA $d404 
0cc8 : 8d 07 d4 STA $d407 
0ccb : a2 20 __ LDX #$20
0ccd : 8e 08 d4 STX $d408 
0cd0 : 8d 0c d4 STA $d40c 
0cd3 : a2 76 __ LDX #$76
0cd5 : 8e 0d d4 STX $d40d 
0cd8 : 8d 0b d4 STA $d40b 
0cdb : 8d 0e d4 STA $d40e 
0cde : a9 1a __ LDA #$1a
0ce0 : 8d 0f d4 STA $d40f 
0ce3 : a9 00 __ LDA #$00
0ce5 : 8d 13 d4 STA $d413 
0ce8 : a9 88 __ LDA #$88
0cea : 8d 14 d4 STA $d414 
0ced : a9 00 __ LDA #$00
0cef : 8d 12 d4 STA $d412 
.s3:
0cf2 : 60 __ __ RTS
--------------------------------------------------------------------
draw_arena: ; draw_arena()->void
; 316, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0cf3 : a9 20 __ LDA #$20
0cf5 : a2 fa __ LDX #$fa
.l6:
0cf7 : ca __ __ DEX
0cf8 : 9d 00 04 STA $0400,x 
0cfb : 9d fa 04 STA $04fa,x 
0cfe : 9d f4 05 STA $05f4,x 
0d01 : 9d ee 06 STA $06ee,x 
0d04 : d0 f1 __ BNE $0cf7 ; (draw_arena.l6 + 0)
.s5:
0d06 : a9 01 __ LDA #$01
0d08 : a2 fa __ LDX #$fa
.l8:
0d0a : ca __ __ DEX
0d0b : 9d 00 d8 STA $d800,x 
0d0e : 9d fa d8 STA $d8fa,x 
0d11 : 9d f4 d9 STA $d9f4,x 
0d14 : 9d ee da STA $daee,x 
0d17 : d0 f1 __ BNE $0d0a ; (draw_arena.l8 + 0)
.s7:
0d19 : a9 00 __ LDA #$00
0d1b : 85 0e __ STA P1 
0d1d : 85 0f __ STA P2 
0d1f : 85 10 __ STA P3 
0d21 : a9 66 __ LDA #$66
0d23 : 85 11 __ STA P4 
0d25 : a9 0c __ LDA #$0c
0d27 : 85 12 __ STA P5 
.l11:
0d29 : a9 09 __ LDA #$09
0d2b : 85 0d __ STA P0 
0d2d : 20 42 0e JSR $0e42 ; (plot.s4 + 0)
0d30 : a9 1e __ LDA #$1e
0d32 : 85 0d __ STA P0 
0d34 : 20 42 0e JSR $0e42 ; (plot.s4 + 0)
0d37 : e6 0f __ INC P2 
0d39 : a5 0f __ LDA P2 
0d3b : c9 19 __ CMP #$19
0d3d : 90 ea __ BCC $0d29 ; (draw_arena.l11 + 0)
.s10:
0d3f : a9 00 __ LDA #$00
0d41 : 85 0e __ STA P1 
0d43 : 85 0f __ STA P2 
0d45 : 85 10 __ STA P3 
0d47 : a9 66 __ LDA #$66
0d49 : 85 11 __ STA P4 
0d4b : a9 0c __ LDA #$0c
0d4d : 85 12 __ STA P5 
0d4f : a9 09 __ LDA #$09
.l12:
0d51 : 85 0d __ STA P0 
0d53 : 20 42 0e JSR $0e42 ; (plot.s4 + 0)
0d56 : 18 __ __ CLC
0d57 : a5 0d __ LDA P0 
0d59 : 69 01 __ ADC #$01
0d5b : c9 1f __ CMP #$1f
0d5d : 90 f2 __ BCC $0d51 ; (draw_arena.l12 + 0)
.s9:
0d5f : a9 03 __ LDA #$03
0d61 : 85 0f __ STA P2 
0d63 : a9 0e __ LDA #$0e
0d65 : 85 16 __ STA P9 
0d67 : a9 0f __ LDA #$0f
0d69 : 85 12 __ STA P5 
0d6b : a9 02 __ LDA #$02
0d6d : 85 13 __ STA P6 
0d6f : a9 83 __ LDA #$83
0d71 : 85 15 __ STA P8 
0d73 : 20 75 14 JSR $1475 ; (print_str@proxy + 0)
0d76 : a9 07 __ LDA #$07
0d78 : 85 0f __ STA P2 
0d7a : a9 0e __ LDA #$0e
0d7c : 85 16 __ STA P9 
0d7e : a9 00 __ LDA #$00
0d80 : 85 10 __ STA P3 
0d82 : a9 0f __ LDA #$0f
0d84 : 85 12 __ STA P5 
0d86 : a9 89 __ LDA #$89
0d88 : 85 15 __ STA P8 
--------------------------------------------------------------------
print_str: ; print_str(i16,i16,const u8*,u8)->void
; 132, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0d8a : a9 00 __ LDA #$00
0d8c : 85 45 __ STA T1 + 0 
0d8e : 85 46 __ STA T1 + 1 
0d90 : 85 10 __ STA P3 ; (y + 1)
0d92 : a5 12 __ LDA P5 ; (col + 0)
0d94 : 85 48 __ STA T6 + 0 
0d96 : a5 0f __ LDA P2 ; (y + 0)
0d98 : 85 47 __ STA T2 + 0 
.l5:
0d9a : a5 45 __ LDA T1 + 0 
0d9c : 85 43 __ STA T0 + 0 
0d9e : 18 __ __ CLC
0d9f : a5 16 __ LDA P9 ; (str + 1)
0da1 : 65 46 __ ADC T1 + 1 
0da3 : 85 44 __ STA T0 + 1 
0da5 : a4 15 __ LDY P8 ; (str + 0)
0da7 : b1 43 __ LDA (T0 + 0),y 
0da9 : d0 01 __ BNE $0dac ; (print_str.s6 + 0)
.s3:
0dab : 60 __ __ RTS
.s6:
0dac : a5 47 __ LDA T2 + 0 
0dae : 85 0f __ STA P2 ; (y + 0)
0db0 : a5 48 __ LDA T6 + 0 
0db2 : 85 12 __ STA P5 ; (col + 0)
0db4 : 18 __ __ CLC
0db5 : a5 13 __ LDA P6 ; (x + 0)
0db7 : 65 45 __ ADC T1 + 0 
0db9 : 85 0d __ STA P0 
0dbb : a5 46 __ LDA T1 + 1 
0dbd : 69 00 __ ADC #$00
0dbf : 85 0e __ STA P1 
0dc1 : b1 43 __ LDA (T0 + 0),y 
0dc3 : 29 3f __ AND #$3f
0dc5 : 85 11 __ STA P4 
0dc7 : 20 42 0e JSR $0e42 ; (plot.s4 + 0)
0dca : e6 45 __ INC T1 + 0 
0dcc : d0 cc __ BNE $0d9a ; (print_str.l5 + 0)
.s7:
0dce : e6 46 __ INC T1 + 1 
0dd0 : 4c 9a 0d JMP $0d9a ; (print_str.l5 + 0)
--------------------------------------------------------------------
update_hud: ; update_hud()->void
; 332, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0dd3 : a9 03 __ LDA #$03
0dd5 : 85 43 __ STA T0 + 0 
0dd7 : a9 01 __ LDA #$01
0dd9 : 85 12 __ STA P5 
0ddb : a9 04 __ LDA #$04
0ddd : 85 0f __ STA P2 
0ddf : ad fb 14 LDA $14fb ; (score + 1)
0de2 : a2 00 __ LDX #$00
0de4 : 86 10 __ STX P3 
0de6 : 86 0e __ STX P1 
0de8 : ac fa 14 LDY $14fa ; (score + 0)
0deb : 4c 07 0e JMP $0e07 ; (update_hud.l5 + 0)
.s7:
0dee : 85 43 __ STA T0 + 0 
0df0 : a5 44 __ LDA T1 + 0 
0df2 : 85 1b __ STA ACCU + 0 
0df4 : a5 45 __ LDA T1 + 1 
0df6 : 85 1c __ STA ACCU + 1 
0df8 : a9 0a __ LDA #$0a
0dfa : 85 03 __ STA WORK + 0 
0dfc : a9 00 __ LDA #$00
0dfe : 85 04 __ STA WORK + 1 
0e00 : 20 54 13 JSR $1354 ; (divs16 + 0)
0e03 : a5 1c __ LDA ACCU + 1 
0e05 : a4 1b __ LDY ACCU + 0 
.l5:
0e07 : 84 44 __ STY T1 + 0 
0e09 : 84 1b __ STY ACCU + 0 
0e0b : 85 45 __ STA T1 + 1 
0e0d : 85 1c __ STA ACCU + 1 
0e0f : 18 __ __ CLC
0e10 : a5 43 __ LDA T0 + 0 
0e12 : 69 02 __ ADC #$02
0e14 : 85 0d __ STA P0 
0e16 : a9 00 __ LDA #$00
0e18 : 85 04 __ STA WORK + 1 
0e1a : a9 0a __ LDA #$0a
0e1c : 85 03 __ STA WORK + 0 
0e1e : 20 16 14 JSR $1416 ; (mods16 + 0)
0e21 : 18 __ __ CLC
0e22 : a5 05 __ LDA WORK + 2 
0e24 : 69 30 __ ADC #$30
0e26 : 85 11 __ STA P4 
0e28 : 20 42 0e JSR $0e42 ; (plot.s4 + 0)
0e2b : 18 __ __ CLC
0e2c : a5 0d __ LDA P0 
0e2e : 69 fd __ ADC #$fd
0e30 : 10 bc __ BPL $0dee ; (update_hud.s7 + 0)
.s6:
0e32 : ad fc 14 LDA $14fc ; (lives + 0)
0e35 : 18 __ __ CLC
0e36 : 69 30 __ ADC #$30
0e38 : 85 11 __ STA P4 
0e3a : a9 04 __ LDA #$04
0e3c : 85 0d __ STA P0 
0e3e : a9 08 __ LDA #$08
0e40 : 85 0f __ STA P2 
--------------------------------------------------------------------
plot: ; plot(i16,i16,u8,u8)->void
; 126, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0e42 : a5 0f __ LDA P2 ; (y + 0)
0e44 : 0a __ __ ASL
0e45 : 85 07 __ STA WORK + 4 
0e47 : a5 10 __ LDA P3 ; (y + 1)
0e49 : 2a __ __ ROL
0e4a : 06 07 __ ASL WORK + 4 
0e4c : 2a __ __ ROL
0e4d : aa __ __ TAX
0e4e : 18 __ __ CLC
0e4f : a5 07 __ LDA WORK + 4 
0e51 : 65 0f __ ADC P2 ; (y + 0)
0e53 : 85 1b __ STA ACCU + 0 
0e55 : 8a __ __ TXA
0e56 : 65 10 __ ADC P3 ; (y + 1)
0e58 : 06 1b __ ASL ACCU + 0 
0e5a : 2a __ __ ROL
0e5b : 06 1b __ ASL ACCU + 0 
0e5d : 2a __ __ ROL
0e5e : 06 1b __ ASL ACCU + 0 
0e60 : 2a __ __ ROL
0e61 : aa __ __ TAX
0e62 : 18 __ __ CLC
0e63 : a5 0d __ LDA P0 ; (x + 0)
0e65 : 65 1b __ ADC ACCU + 0 
0e67 : 85 1b __ STA ACCU + 0 
0e69 : 8a __ __ TXA
0e6a : 65 0e __ ADC P1 ; (x + 1)
0e6c : 18 __ __ CLC
0e6d : 69 04 __ ADC #$04
0e6f : 85 1c __ STA ACCU + 1 
0e71 : a5 11 __ LDA P4 ; (ch + 0)
0e73 : a0 00 __ LDY #$00
0e75 : 91 1b __ STA (ACCU + 0),y 
0e77 : 18 __ __ CLC
0e78 : a5 1c __ LDA ACCU + 1 
0e7a : 69 d4 __ ADC #$d4
0e7c : 85 1c __ STA ACCU + 1 
0e7e : a5 12 __ LDA P5 ; (col + 0)
0e80 : 91 1b __ STA (ACCU + 0),y 
.s3:
0e82 : 60 __ __ RTS
--------------------------------------------------------------------
0e83 : __ __ __ BYT 53 43 4f 52 45 00                               : SCORE.
--------------------------------------------------------------------
0e89 : __ __ __ BYT 4c 49 56 45 53 00                               : LIVES.
--------------------------------------------------------------------
init_bricks: ; init_bricks()->void
; 341, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0e8f : a9 00 __ LDA #$00
0e91 : 85 45 __ STA T3 + 0 
0e93 : 8d 49 15 STA $1549 ; (bricks_left + 1)
0e96 : 85 43 __ STA T1 + 0 
0e98 : 85 0e __ STA P1 
0e9a : 85 10 __ STA P3 
0e9c : a9 32 __ LDA #$32
0e9e : 8d 48 15 STA $1548 ; (bricks_left + 0)
0ea1 : a9 03 __ LDA #$03
0ea3 : 85 44 __ STA T2 + 0 
0ea5 : a9 a0 __ LDA #$a0
0ea7 : 85 11 __ STA P4 
.l5:
0ea9 : a5 44 __ LDA T2 + 0 
0eab : 85 0f __ STA P2 
0ead : a9 00 __ LDA #$00
0eaf : 85 46 __ STA T5 + 0 
0eb1 : a9 0b __ LDA #$0b
0eb3 : 85 47 __ STA T6 + 0 
0eb5 : a9 0a __ LDA #$0a
0eb7 : 18 __ __ CLC
0eb8 : 90 02 __ BCC $0ebc ; (init_bricks.l8 + 0)
.s7:
0eba : a5 48 __ LDA T7 + 0 
.l8:
0ebc : 85 0d __ STA P0 
0ebe : 69 02 __ ADC #$02
0ec0 : 85 48 __ STA T7 + 0 
0ec2 : 18 __ __ CLC
0ec3 : a5 45 __ LDA T3 + 0 
0ec5 : 65 46 __ ADC T5 + 0 
0ec7 : aa __ __ TAX
0ec8 : a9 01 __ LDA #$01
0eca : 9d 4a 15 STA $154a,x ; (bricks[0][0] + 0)
0ecd : a6 43 __ LDX T1 + 0 
0ecf : bd 7d 14 LDA $147d,x ; (row_colors[0] + 0)
0ed2 : 85 12 __ STA P5 
0ed4 : 20 42 0e JSR $0e42 ; (plot.s4 + 0)
0ed7 : a5 47 __ LDA T6 + 0 
0ed9 : 85 0d __ STA P0 
0edb : 18 __ __ CLC
0edc : 69 02 __ ADC #$02
0ede : 85 47 __ STA T6 + 0 
0ee0 : 20 42 0e JSR $0e42 ; (plot.s4 + 0)
0ee3 : e6 46 __ INC T5 + 0 
0ee5 : a5 46 __ LDA T5 + 0 
0ee7 : c9 0a __ CMP #$0a
0ee9 : 90 cf __ BCC $0eba ; (init_bricks.s7 + 0)
.s6:
0eeb : a5 45 __ LDA T3 + 0 
0eed : 69 09 __ ADC #$09
0eef : 85 45 __ STA T3 + 0 
0ef1 : e6 44 __ INC T2 + 0 
0ef3 : e6 43 __ INC T1 + 0 
0ef5 : a5 43 __ LDA T1 + 0 
0ef7 : c9 05 __ CMP #$05
0ef9 : 90 ae __ BCC $0ea9 ; (init_bricks.l5 + 0)
.s3:
0efb : 60 __ __ RTS
--------------------------------------------------------------------
init_sprites: ; init_sprites()->void
; 299, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0efc : a9 80 __ LDA #$80
0efe : 8d f8 07 STA $07f8 
0f01 : a9 81 __ LDA #$81
0f03 : 8d f9 07 STA $07f9 
0f06 : a2 03 __ LDX #$03
0f08 : 8e 27 d0 STX $d027 
0f0b : a9 01 __ LDA #$01
0f0d : 8d 28 d0 STA $d028 
0f10 : 8d 1d d0 STA $d01d 
0f13 : a9 00 __ LDA #$00
0f15 : 8d 17 d0 STA $d017 
0f18 : 8d 1b d0 STA $d01b 
0f1b : 8d 1c d0 STA $d01c 
0f1e : 8e 15 d0 STX $d015 
0f21 : a2 3f __ LDX #$3f
.l5:
0f23 : bd 82 14 LDA $1482,x ; (paddle_shape[0] + 0)
0f26 : 9d 00 20 STA $2000,x 
0f29 : ca __ __ DEX
0f2a : 10 f7 __ BPL $0f23 ; (init_sprites.l5 + 0)
.s6:
0f2c : a2 3f __ LDX #$3f
.l7:
0f2e : bd 00 15 LDA $1500,x ; (ball_shape[0] + 0)
0f31 : 9d 40 20 STA $2040,x 
0f34 : ca __ __ DEX
0f35 : 10 f7 __ BPL $0f2e ; (init_sprites.l7 + 0)
.s3:
0f37 : 60 __ __ RTS
--------------------------------------------------------------------
reset_ball: ; reset_ball()->void
; 359, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0f38 : a9 00 __ LDA #$00
0f3a : 8d 7d 15 STA $157d ; (paddle_x + 1)
0f3d : 8d 7f 15 STA $157f ; (aim_dir + 1)
0f40 : 8d 81 15 STA $1581 ; (ball_dx + 1)
0f43 : 8d 84 15 STA $1584 ; (ball_launched + 0)
0f46 : 8d 85 15 STA $1585 ; (ball_launched + 1)
0f49 : a9 01 __ LDA #$01
0f4b : 8d 7e 15 STA $157e ; (aim_dir + 0)
0f4e : 8d 80 15 STA $1580 ; (ball_dx + 0)
0f51 : a9 ff __ LDA #$ff
0f53 : 8d 82 15 STA $1582 ; (ball_dy + 0)
0f56 : 8d 83 15 STA $1583 ; (ball_dy + 1)
0f59 : a9 00 __ LDA #$00
0f5b : 85 0d __ STA P0 
0f5d : 85 0f __ STA P2 
0f5f : 85 11 __ STA P4 
0f61 : a9 a0 __ LDA #$a0
0f63 : 8d 7c 15 STA $157c ; (paddle_x + 0)
0f66 : 85 0e __ STA P1 
0f68 : a9 e2 __ LDA #$e2
0f6a : 85 10 __ STA P3 
0f6c : 20 b0 0f JSR $0fb0 ; (sync_docked_ball.s4 + 0)
0f6f : 20 88 0f JSR $0f88 ; (set_sprite_pos.s4 + 0)
0f72 : e6 0d __ INC P0 
--------------------------------------------------------------------
set_sprite_pos@proxy: ; set_sprite_pos@proxy
0f74 : ad 86 15 LDA $1586 ; (ball_x + 0)
0f77 : 85 0e __ STA P1 
0f79 : ad 87 15 LDA $1587 ; (ball_x + 1)
0f7c : 85 0f __ STA P2 
0f7e : ad 88 15 LDA $1588 ; (ball_y + 0)
0f81 : 85 10 __ STA P3 
0f83 : ad 89 15 LDA $1589 ; (ball_y + 1)
0f86 : 85 11 __ STA P4 
--------------------------------------------------------------------
set_sprite_pos: ; set_sprite_pos(u8,i16,i16)->void
; 289, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0f88 : a6 0d __ LDX P0 ; (spr + 0)
0f8a : 8a __ __ TXA
0f8b : 0a __ __ ASL
0f8c : a8 __ __ TAY
0f8d : a5 0e __ LDA P1 ; (x + 0)
0f8f : 99 00 d0 STA $d000,y 
0f92 : a5 10 __ LDA P3 ; (y + 0)
0f94 : 99 01 d0 STA $d001,y 
0f97 : a5 0f __ LDA P2 ; (x + 1)
0f99 : 49 80 __ EOR #$80
0f9b : c9 81 __ CMP #$81
0f9d : bd ca 14 LDA $14ca,x ; (bitshift[0] + 8)
0fa0 : b0 07 __ BCS $0fa9 ; (set_sprite_pos.s7 + 0)
.s5:
0fa2 : 49 ff __ EOR #$ff
0fa4 : 2d 10 d0 AND $d010 
0fa7 : 90 03 __ BCC $0fac ; (set_sprite_pos.s6 + 0)
.s7:
0fa9 : 0d 10 d0 ORA $d010 
.s6:
0fac : 8d 10 d0 STA $d010 
.s3:
0faf : 60 __ __ RTS
--------------------------------------------------------------------
sync_docked_ball: ; sync_docked_ball()->void
; 354, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0fb0 : ad 7c 15 LDA $157c ; (paddle_x + 0)
0fb3 : 18 __ __ CLC
0fb4 : 69 14 __ ADC #$14
0fb6 : 8d 86 15 STA $1586 ; (ball_x + 0)
0fb9 : a9 da __ LDA #$da
0fbb : 8d 88 15 STA $1588 ; (ball_y + 0)
0fbe : a9 00 __ LDA #$00
0fc0 : 8d 89 15 STA $1589 ; (ball_y + 1)
0fc3 : ad 7d 15 LDA $157d ; (paddle_x + 1)
0fc6 : 69 00 __ ADC #$00
0fc8 : 8d 87 15 STA $1587 ; (ball_x + 1)
.s3:
0fcb : 60 __ __ RTS
--------------------------------------------------------------------
wait_vblank: ; wait_vblank()->void
; 414, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0fcc : a9 fa __ LDA #$fa
.l5:
0fce : cd 12 d0 CMP $d012 
0fd1 : d0 fb __ BNE $0fce ; (wait_vblank.l5 + 0)
.l6:
0fd3 : cd 12 d0 CMP $d012 
0fd6 : f0 fb __ BEQ $0fd3 ; (wait_vblank.l6 + 0)
.s3:
0fd8 : 60 __ __ RTS
--------------------------------------------------------------------
sfx_tick: ; sfx_tick()->void
; 196, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0fd9 : ad ff 14 LDA $14ff ; (sfx_paddle_frames + 1)
0fdc : 30 1c __ BMI $0ffa ; (sfx_tick.s5 + 0)
.s17:
0fde : 0d fe 14 ORA $14fe ; (sfx_paddle_frames + 0)
0fe1 : f0 17 __ BEQ $0ffa ; (sfx_tick.s5 + 0)
.s15:
0fe3 : ad fe 14 LDA $14fe ; (sfx_paddle_frames + 0)
0fe6 : d0 03 __ BNE $0feb ; (sfx_tick.s19 + 0)
.s18:
0fe8 : ce ff 14 DEC $14ff ; (sfx_paddle_frames + 1)
.s19:
0feb : ce fe 14 DEC $14fe ; (sfx_paddle_frames + 0)
0fee : d0 0a __ BNE $0ffa ; (sfx_tick.s5 + 0)
.s20:
0ff0 : ad ff 14 LDA $14ff ; (sfx_paddle_frames + 1)
0ff3 : d0 05 __ BNE $0ffa ; (sfx_tick.s5 + 0)
.s16:
0ff5 : a9 40 __ LDA #$40
0ff7 : 8d 04 d4 STA $d404 
.s5:
0ffa : ad 41 15 LDA $1541 ; (sfx_brick_frames + 1)
0ffd : 30 1c __ BMI $101b ; (sfx_tick.s6 + 0)
.s14:
0fff : 0d 40 15 ORA $1540 ; (sfx_brick_frames + 0)
1002 : f0 17 __ BEQ $101b ; (sfx_tick.s6 + 0)
.s12:
1004 : ad 40 15 LDA $1540 ; (sfx_brick_frames + 0)
1007 : d0 03 __ BNE $100c ; (sfx_tick.s22 + 0)
.s21:
1009 : ce 41 15 DEC $1541 ; (sfx_brick_frames + 1)
.s22:
100c : ce 40 15 DEC $1540 ; (sfx_brick_frames + 0)
100f : d0 0a __ BNE $101b ; (sfx_tick.s6 + 0)
.s23:
1011 : ad 41 15 LDA $1541 ; (sfx_brick_frames + 1)
1014 : d0 05 __ BNE $101b ; (sfx_tick.s6 + 0)
.s13:
1016 : a9 10 __ LDA #$10
1018 : 8d 0b d4 STA $d40b 
.s6:
101b : ad 43 15 LDA $1543 ; (sfx_lose_frames + 1)
101e : 30 4d __ BMI $106d ; (sfx_tick.s3 + 0)
.s11:
1020 : 0d 42 15 ORA $1542 ; (sfx_lose_frames + 0)
1023 : f0 48 __ BEQ $106d ; (sfx_tick.s3 + 0)
.s7:
1025 : ad 42 15 LDA $1542 ; (sfx_lose_frames + 0)
1028 : 18 __ __ CLC
1029 : 69 ff __ ADC #$ff
102b : 8d 42 15 STA $1542 ; (sfx_lose_frames + 0)
102e : b0 03 __ BCS $1033 ; (sfx_tick.s25 + 0)
.s24:
1030 : ce 43 15 DEC $1543 ; (sfx_lose_frames + 1)
.s25:
1033 : ad 8a 15 LDA $158a ; (lose_freq + 0)
1036 : 38 __ __ SEC
1037 : e9 40 __ SBC #$40
1039 : 8d 8a 15 STA $158a ; (lose_freq + 0)
103c : ad 8b 15 LDA $158b ; (lose_freq + 1)
103f : e9 00 __ SBC #$00
1041 : 8d 8b 15 STA $158b ; (lose_freq + 1)
1044 : 30 04 __ BMI $104a ; (sfx_tick.s10 + 0)
.s26:
1046 : c9 02 __ CMP #$02
1048 : b0 0a __ BCS $1054 ; (sfx_tick.s8 + 0)
.s10:
104a : a9 00 __ LDA #$00
104c : 8d 8a 15 STA $158a ; (lose_freq + 0)
104f : a9 02 __ LDA #$02
1051 : 8d 8b 15 STA $158b ; (lose_freq + 1)
.s8:
1054 : ad 8a 15 LDA $158a ; (lose_freq + 0)
1057 : 8d 0e d4 STA $d40e 
105a : ad 8b 15 LDA $158b ; (lose_freq + 1)
105d : 8d 0f d4 STA $d40f 
1060 : ad 42 15 LDA $1542 ; (sfx_lose_frames + 0)
1063 : 0d 43 15 ORA $1543 ; (sfx_lose_frames + 1)
1066 : d0 05 __ BNE $106d ; (sfx_tick.s3 + 0)
.s9:
1068 : a9 20 __ LDA #$20
106a : 8d 12 d4 STA $d412 
.s3:
106d : 60 __ __ RTS
--------------------------------------------------------------------
key_down: ; key_down(u8,u8)->i16
; 371, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
106e : ad 02 dc LDA $dc02 
1071 : 85 1b __ STA ACCU + 0 
1073 : ad 03 dc LDA $dc03 
1076 : 85 1c __ STA ACCU + 1 
1078 : a9 ff __ LDA #$ff
107a : ae 00 dc LDX $dc00 
107d : 8d 02 dc STA $dc02 
1080 : a9 00 __ LDA #$00
1082 : 8d 03 dc STA $dc03 
1085 : a4 0d __ LDY P0 ; (row + 0)
1087 : b9 ca 14 LDA $14ca,y ; (bitshift[0] + 8)
108a : 49 ff __ EOR #$ff
108c : 8d 00 dc STA $dc00 
108f : ac 01 dc LDY $dc01 
1092 : 8e 00 dc STX $dc00 
1095 : a5 1b __ LDA ACCU + 0 
1097 : 8d 02 dc STA $dc02 
109a : a5 1c __ LDA ACCU + 1 
109c : 8d 03 dc STA $dc03 
109f : 98 __ __ TYA
10a0 : 25 0e __ AND P1 ; (col_mask + 0)
10a2 : c9 01 __ CMP #$01
10a4 : a9 00 __ LDA #$00
10a6 : 85 1c __ STA ACCU + 1 
10a8 : 69 ff __ ADC #$ff
10aa : 29 01 __ AND #$01
10ac : 85 1b __ STA ACCU + 0 
.s3:
10ae : 60 __ __ RTS
--------------------------------------------------------------------
sfx_paddle_hit: ; sfx_paddle_hit()->void
; 174, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
10af : a9 40 __ LDA #$40
10b1 : 8d 04 d4 STA $d404 
10b4 : a9 00 __ LDA #$00
10b6 : 8d 00 d4 STA $d400 
10b9 : 8d ff 14 STA $14ff ; (sfx_paddle_frames + 1)
10bc : a9 1c __ LDA #$1c
10be : 8d 01 d4 STA $d401 
10c1 : a9 41 __ LDA #$41
10c3 : 8d 04 d4 STA $d404 
10c6 : a9 08 __ LDA #$08
10c8 : 8d fe 14 STA $14fe ; (sfx_paddle_frames + 0)
.s3:
10cb : 60 __ __ RTS
--------------------------------------------------------------------
sfx_brick_hit: ; sfx_brick_hit(i16)->void
; 181, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
10cc : 85 0d __ STA P0 ; (row + 0)
10ce : 0a __ __ ASL
10cf : 18 __ __ CLC
10d0 : 65 0d __ ADC P0 ; (row + 0)
10d2 : 49 ff __ EOR #$ff
10d4 : 18 __ __ CLC
10d5 : 69 29 __ ADC #$29
10d7 : 8d 08 d4 STA $d408 
10da : a9 10 __ LDA #$10
10dc : 8d 0b d4 STA $d40b 
10df : a9 0a __ LDA #$0a
10e1 : 8d 40 15 STA $1540 ; (sfx_brick_frames + 0)
10e4 : a9 00 __ LDA #$00
10e6 : 8d 41 15 STA $1541 ; (sfx_brick_frames + 1)
10e9 : 8d 07 d4 STA $d407 
10ec : a9 11 __ LDA #$11
10ee : 8d 0b d4 STA $d40b 
.s3:
10f1 : 60 __ __ RTS
--------------------------------------------------------------------
sfx_lose_life: ; sfx_lose_life()->void
; 188, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
10f2 : a9 20 __ LDA #$20
10f4 : 8d 12 d4 STA $d412 
10f7 : a9 00 __ LDA #$00
10f9 : 8d 8a 15 STA $158a ; (lose_freq + 0)
10fc : 8d 0e d4 STA $d40e 
10ff : 8d 43 15 STA $1543 ; (sfx_lose_frames + 1)
1102 : a9 1b __ LDA #$1b
1104 : 8d 8b 15 STA $158b ; (lose_freq + 1)
1107 : 8d 0f d4 STA $d40f 
110a : a9 21 __ LDA #$21
110c : 8d 12 d4 STA $d412 
110f : a9 2d __ LDA #$2d
1111 : 8d 42 15 STA $1542 ; (sfx_lose_frames + 0)
.s3:
1114 : 60 __ __ RTS
--------------------------------------------------------------------
1115 : __ __ __ BYT 59 4f 55 20 57 49 4e 21 00                      : YOU WIN!.
--------------------------------------------------------------------
111e : __ __ __ BYT 47 41 4d 45 20 4f 56 45 52 00                   : GAME OVER.
--------------------------------------------------------------------
1128 : __ __ __ BYT 50 52 45 53 53 20 41 4e 59 20 4b 45 59 00       : PRESS ANY KEY.
--------------------------------------------------------------------
play_win_music: ; play_win_music()->void
; 231, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
1136 : a9 09 __ LDA #$09
1138 : 8d 98 15 STA $1598 ; (music_frames[0] + 0)
113b : 8d 9a 15 STA $159a ; (music_frames[0] + 2)
113e : 8d 9c 15 STA $159c ; (music_frames[0] + 4)
1141 : a9 3e __ LDA #$3e
1143 : 8d 8c 15 STA $158c ; (music_freqs[0] + 0)
1146 : a9 12 __ LDA #$12
1148 : 8d 8d 15 STA $158d ; (music_freqs[0] + 1)
114b : a9 00 __ LDA #$00
114d : 8d 13 d4 STA $d413 
1150 : 8d 99 15 STA $1599 ; (music_frames[0] + 1)
1153 : 8d 9b 15 STA $159b ; (music_frames[0] + 3)
1156 : 8d 9d 15 STA $159d ; (music_frames[0] + 5)
1159 : 8d 9f 15 STA $159f ; (music_frames[0] + 7)
115c : 8d a5 15 STA $15a5 ; (music_count + 1)
115f : 8d a6 15 STA $15a6 ; (music_index + 0)
1162 : 8d a7 15 STA $15a7 ; (music_index + 1)
1165 : 8d 45 15 STA $1545 ; (music_active + 1)
1168 : 8d 46 15 STA $1546 ; (music_gap + 0)
116b : 8d 47 15 STA $1547 ; (music_gap + 1)
116e : a2 06 __ LDX #$06
1170 : 8e 8e 15 STX $158e ; (music_freqs[0] + 2)
1173 : a2 17 __ LDX #$17
1175 : 8e 8f 15 STX $158f ; (music_freqs[0] + 3)
1178 : a2 50 __ LDX #$50
117a : 8e 90 15 STX $1590 ; (music_freqs[0] + 4)
117d : a2 1b __ LDX #$1b
117f : 8e 91 15 STX $1591 ; (music_freqs[0] + 5)
1182 : a2 7c __ LDX #$7c
1184 : 8e 92 15 STX $1592 ; (music_freqs[0] + 6)
1187 : a2 24 __ LDX #$24
1189 : 8e 93 15 STX $1593 ; (music_freqs[0] + 7)
118c : a2 1a __ LDX #$1a
118e : 8e 9e 15 STX $159e ; (music_frames[0] + 6)
1191 : a2 04 __ LDX #$04
1193 : 8e a4 15 STX $15a4 ; (music_count + 0)
1196 : a2 10 __ LDX #$10
1198 : 8e a8 15 STX $15a8 ; (music_wave + 0)
119b : a2 01 __ LDX #$01
119d : 8e 44 15 STX $1544 ; (music_active + 0)
11a0 : a2 a4 __ LDX #$a4
11a2 : 8e 14 d4 STX $d414 
11a5 : aa __ __ TAX
--------------------------------------------------------------------
start_note: ; start_note(i16)->void
; 222, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
11a6 : 0a __ __ ASL
11a7 : aa __ __ TAX
11a8 : a9 00 __ LDA #$00
11aa : 8d 46 15 STA $1546 ; (music_gap + 0)
11ad : 8d 47 15 STA $1547 ; (music_gap + 1)
11b0 : bd 98 15 LDA $1598,x ; (music_frames[0] + 0)
11b3 : 8d a9 15 STA $15a9 ; (music_timer + 0)
11b6 : bd 99 15 LDA $1599,x ; (music_frames[0] + 1)
11b9 : 8d aa 15 STA $15aa ; (music_timer + 1)
11bc : ad a8 15 LDA $15a8 ; (music_wave + 0)
11bf : 8d 12 d4 STA $d412 
11c2 : 09 01 __ ORA #$01
11c4 : 8d 12 d4 STA $d412 
11c7 : bd 8c 15 LDA $158c,x ; (music_freqs[0] + 0)
11ca : 8d 0e d4 STA $d40e 
11cd : bd 8d 15 LDA $158d,x ; (music_freqs[0] + 1)
11d0 : 8d 0f d4 STA $d40f 
.s3:
11d3 : 60 __ __ RTS
--------------------------------------------------------------------
play_gameover_music: ; play_gameover_music()->void
; 246, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
11d4 : a9 0a __ LDA #$0a
11d6 : 8d 98 15 STA $1598 ; (music_frames[0] + 0)
11d9 : 8d 9a 15 STA $159a ; (music_frames[0] + 2)
11dc : 8d 9c 15 STA $159c ; (music_frames[0] + 4)
11df : a9 a8 __ LDA #$a8
11e1 : 8d 8c 15 STA $158c ; (music_freqs[0] + 0)
11e4 : a9 0d __ LDA #$0d
11e6 : 8d 8d 15 STA $158d ; (music_freqs[0] + 1)
11e9 : a9 00 __ LDA #$00
11eb : 8d 13 d4 STA $d413 
11ee : 8d 99 15 STA $1599 ; (music_frames[0] + 1)
11f1 : 8d 9b 15 STA $159b ; (music_frames[0] + 3)
11f4 : 8d 9d 15 STA $159d ; (music_frames[0] + 5)
11f7 : 8d 9f 15 STA $159f ; (music_frames[0] + 7)
11fa : 8d a5 15 STA $15a5 ; (music_count + 1)
11fd : 8d a6 15 STA $15a6 ; (music_index + 0)
1200 : 8d a7 15 STA $15a7 ; (music_index + 1)
1203 : 8d 45 15 STA $1545 ; (music_active + 1)
1206 : 8d 46 15 STA $1546 ; (music_gap + 0)
1209 : 8d 47 15 STA $1547 ; (music_gap + 1)
120c : a9 0c __ LDA #$0c
120e : 8d 8f 15 STA $158f ; (music_freqs[0] + 3)
1211 : 8d 91 15 STA $1591 ; (music_freqs[0] + 5)
1214 : a9 e0 __ LDA #$e0
1216 : 8d 8e 15 STA $158e ; (music_freqs[0] + 2)
1219 : a9 24 __ LDA #$24
121b : 8d 90 15 STA $1590 ; (music_freqs[0] + 4)
121e : a9 73 __ LDA #$73
1220 : 8d 92 15 STA $1592 ; (music_freqs[0] + 6)
1223 : a9 0b __ LDA #$0b
1225 : 8d 93 15 STA $1593 ; (music_freqs[0] + 7)
1228 : a9 1a __ LDA #$1a
122a : 8d 9e 15 STA $159e ; (music_frames[0] + 6)
122d : a9 04 __ LDA #$04
122f : 8d a4 15 STA $15a4 ; (music_count + 0)
1232 : a9 20 __ LDA #$20
1234 : 8d a8 15 STA $15a8 ; (music_wave + 0)
1237 : a9 01 __ LDA #$01
1239 : 8d 44 15 STA $1544 ; (music_active + 0)
123c : a9 87 __ LDA #$87
123e : 8d 14 d4 STA $d414 
1241 : a9 00 __ LDA #$00
1243 : aa __ __ TAX
1244 : 4c a6 11 JMP $11a6 ; (start_note.s4 + 0)
--------------------------------------------------------------------
music_tick: ; music_tick()->void
; 261, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
1247 : ad 45 15 LDA $1545 ; (music_active + 1)
124a : 0d 44 15 ORA $1544 ; (music_active + 0)
124d : f0 46 __ BEQ $1295 ; (music_tick.s3 + 0)
.s5:
124f : ad 47 15 LDA $1547 ; (music_gap + 1)
1252 : 30 05 __ BMI $1259 ; (music_tick.s6 + 0)
.s21:
1254 : 0d 46 15 ORA $1546 ; (music_gap + 0)
1257 : d0 3d __ BNE $1296 ; (music_tick.s13 + 0)
.s6:
1259 : ad aa 15 LDA $15aa ; (music_timer + 1)
125c : 30 37 __ BMI $1295 ; (music_tick.s3 + 0)
.s12:
125e : 0d a9 15 ORA $15a9 ; (music_timer + 0)
1261 : f0 32 __ BEQ $1295 ; (music_tick.s3 + 0)
.s7:
1263 : ad a9 15 LDA $15a9 ; (music_timer + 0)
1266 : 18 __ __ CLC
1267 : 69 ff __ ADC #$ff
1269 : 8d a9 15 STA $15a9 ; (music_timer + 0)
126c : ad aa 15 LDA $15aa ; (music_timer + 1)
126f : 69 ff __ ADC #$ff
1271 : 8d aa 15 STA $15aa ; (music_timer + 1)
1274 : d0 07 __ BNE $127d ; (music_tick.s8 + 0)
.s11:
1276 : ad a9 15 LDA $15a9 ; (music_timer + 0)
1279 : c9 02 __ CMP #$02
127b : f0 12 __ BEQ $128f ; (music_tick.s10 + 0)
.s8:
127d : ad a9 15 LDA $15a9 ; (music_timer + 0)
1280 : 0d aa 15 ORA $15aa ; (music_timer + 1)
1283 : d0 10 __ BNE $1295 ; (music_tick.s3 + 0)
.s9:
1285 : a9 01 __ LDA #$01
1287 : 8d 46 15 STA $1546 ; (music_gap + 0)
128a : a9 00 __ LDA #$00
128c : 8d 47 15 STA $1547 ; (music_gap + 1)
.s10:
128f : ad a8 15 LDA $15a8 ; (music_wave + 0)
1292 : 8d 12 d4 STA $d412 
.s3:
1295 : 60 __ __ RTS
.s13:
1296 : ad 46 15 LDA $1546 ; (music_gap + 0)
1299 : d0 03 __ BNE $129e ; (music_tick.s23 + 0)
.s22:
129b : ce 47 15 DEC $1547 ; (music_gap + 1)
.s23:
129e : ce 46 15 DEC $1546 ; (music_gap + 0)
12a1 : d0 f2 __ BNE $1295 ; (music_tick.s3 + 0)
.s24:
12a3 : ad 47 15 LDA $1547 ; (music_gap + 1)
12a6 : d0 ed __ BNE $1295 ; (music_tick.s3 + 0)
.s14:
12a8 : ad a6 15 LDA $15a6 ; (music_index + 0)
12ab : 18 __ __ CLC
12ac : 69 01 __ ADC #$01
12ae : 8d a6 15 STA $15a6 ; (music_index + 0)
12b1 : ad a7 15 LDA $15a7 ; (music_index + 1)
12b4 : 69 00 __ ADC #$00
12b6 : 8d a7 15 STA $15a7 ; (music_index + 1)
12b9 : cd a5 15 CMP $15a5 ; (music_count + 1)
12bc : d0 0a __ BNE $12c8 ; (music_tick.s20 + 0)
.s17:
12be : ad a6 15 LDA $15a6 ; (music_index + 0)
12c1 : cd a4 15 CMP $15a4 ; (music_count + 0)
.s18:
12c4 : b0 09 __ BCS $12cf ; (music_tick.s15 + 0)
12c6 : 90 10 __ BCC $12d8 ; (music_tick.s16 + 0)
.s20:
12c8 : 4d a5 15 EOR $15a5 ; (music_count + 1)
12cb : 10 f7 __ BPL $12c4 ; (music_tick.s18 + 0)
.s19:
12cd : b0 09 __ BCS $12d8 ; (music_tick.s16 + 0)
.s15:
12cf : a9 00 __ LDA #$00
12d1 : 8d 44 15 STA $1544 ; (music_active + 0)
12d4 : 8d 45 15 STA $1545 ; (music_active + 1)
12d7 : 60 __ __ RTS
.s16:
12d8 : ad a6 15 LDA $15a6 ; (music_index + 0)
12db : ae a7 15 LDX $15a7 ; (music_index + 1)
12de : 4c a6 11 JMP $11a6 ; (start_note.s4 + 0)
--------------------------------------------------------------------
poll_any_key: ; poll_any_key()->i16
; 390, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
12e1 : ad 02 dc LDA $dc02 
12e4 : 85 1c __ STA ACCU + 1 
12e6 : ad 03 dc LDA $dc03 
12e9 : 85 1d __ STA ACCU + 2 
12eb : ad 00 dc LDA $dc00 
12ee : 85 1e __ STA ACCU + 3 
12f0 : a9 ff __ LDA #$ff
12f2 : 8d 02 dc STA $dc02 
12f5 : a0 00 __ LDY #$00
12f7 : 8c 03 dc STY $dc03 
12fa : a2 00 __ LDX #$00
.l5:
12fc : b9 ca 14 LDA $14ca,y ; (bitshift[0] + 8)
12ff : 49 ff __ EOR #$ff
1301 : 8d 00 dc STA $dc00 
1304 : ad 01 dc LDA $dc01 
1307 : c9 ff __ CMP #$ff
1309 : d0 1b __ BNE $1326 ; (poll_any_key.s8 + 0)
.s6:
130b : c8 __ __ INY
130c : c0 08 __ CPY #$08
130e : 90 ec __ BCC $12fc ; (poll_any_key.l5 + 0)
.s7:
1310 : 86 1b __ STX ACCU + 0 
1312 : a5 1e __ LDA ACCU + 3 
1314 : 8d 00 dc STA $dc00 
1317 : a5 1c __ LDA ACCU + 1 
1319 : 8d 02 dc STA $dc02 
131c : a5 1d __ LDA ACCU + 2 
131e : 8d 03 dc STA $dc03 
1321 : a9 00 __ LDA #$00
1323 : 85 1c __ STA ACCU + 1 
.s3:
1325 : 60 __ __ RTS
.s8:
1326 : a2 01 __ LDX #$01
1328 : d0 e6 __ BNE $1310 ; (poll_any_key.s7 + 0)
--------------------------------------------------------------------
silence_sid: ; silence_sid()->void
; 163, "C:/projects/c64-dev/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
132a : a9 00 __ LDA #$00
132c : 8d 04 d4 STA $d404 
132f : 8d 0b d4 STA $d40b 
1332 : 8d 12 d4 STA $d412 
1335 : 8d fe 14 STA $14fe ; (sfx_paddle_frames + 0)
1338 : 8d ff 14 STA $14ff ; (sfx_paddle_frames + 1)
133b : 8d 40 15 STA $1540 ; (sfx_brick_frames + 0)
133e : 8d 41 15 STA $1541 ; (sfx_brick_frames + 1)
1341 : 8d 42 15 STA $1542 ; (sfx_lose_frames + 0)
1344 : 8d 43 15 STA $1543 ; (sfx_lose_frames + 1)
1347 : 8d 44 15 STA $1544 ; (music_active + 0)
134a : 8d 45 15 STA $1545 ; (music_active + 1)
134d : 8d 46 15 STA $1546 ; (music_gap + 0)
1350 : 8d 47 15 STA $1547 ; (music_gap + 1)
.s3:
1353 : 60 __ __ RTS
--------------------------------------------------------------------
divs16: ; divs16
1354 : 24 1c __ BIT ACCU + 1 
1356 : 10 0d __ BPL $1365 ; (divs16 + 17)
1358 : 20 6f 13 JSR $136f ; (negaccu + 0)
135b : 24 04 __ BIT WORK + 1 
135d : 10 0d __ BPL $136c ; (divs16 + 24)
135f : 20 7d 13 JSR $137d ; (negtmp + 0)
1362 : 4c 8b 13 JMP $138b ; (divmod + 0)
1365 : 24 04 __ BIT WORK + 1 
1367 : 10 f9 __ BPL $1362 ; (divs16 + 14)
1369 : 20 7d 13 JSR $137d ; (negtmp + 0)
136c : 20 8b 13 JSR $138b ; (divmod + 0)
--------------------------------------------------------------------
negaccu: ; negaccu
136f : 38 __ __ SEC
1370 : a9 00 __ LDA #$00
1372 : e5 1b __ SBC ACCU + 0 
1374 : 85 1b __ STA ACCU + 0 
1376 : a9 00 __ LDA #$00
1378 : e5 1c __ SBC ACCU + 1 
137a : 85 1c __ STA ACCU + 1 
137c : 60 __ __ RTS
--------------------------------------------------------------------
negtmp: ; negtmp
137d : 38 __ __ SEC
137e : a9 00 __ LDA #$00
1380 : e5 03 __ SBC WORK + 0 
1382 : 85 03 __ STA WORK + 0 
1384 : a9 00 __ LDA #$00
1386 : e5 04 __ SBC WORK + 1 
1388 : 85 04 __ STA WORK + 1 
138a : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
138b : a5 1c __ LDA ACCU + 1 
138d : d0 3b __ BNE $13ca ; (divmod + 63)
138f : a5 04 __ LDA WORK + 1 
1391 : d0 1e __ BNE $13b1 ; (divmod + 38)
1393 : 85 06 __ STA WORK + 3 
1395 : a2 04 __ LDX #$04
1397 : 06 1b __ ASL ACCU + 0 
1399 : 2a __ __ ROL
139a : c5 03 __ CMP WORK + 0 
139c : 90 02 __ BCC $13a0 ; (divmod + 21)
139e : e5 03 __ SBC WORK + 0 
13a0 : 26 1b __ ROL ACCU + 0 
13a2 : 2a __ __ ROL
13a3 : c5 03 __ CMP WORK + 0 
13a5 : 90 02 __ BCC $13a9 ; (divmod + 30)
13a7 : e5 03 __ SBC WORK + 0 
13a9 : 26 1b __ ROL ACCU + 0 
13ab : ca __ __ DEX
13ac : d0 eb __ BNE $1399 ; (divmod + 14)
13ae : 85 05 __ STA WORK + 2 
13b0 : 60 __ __ RTS
13b1 : a5 1b __ LDA ACCU + 0 
13b3 : 85 05 __ STA WORK + 2 
13b5 : a5 1c __ LDA ACCU + 1 
13b7 : 85 06 __ STA WORK + 3 
13b9 : a9 00 __ LDA #$00
13bb : 85 1b __ STA ACCU + 0 
13bd : 85 1c __ STA ACCU + 1 
13bf : 60 __ __ RTS
13c0 : 85 03 __ STA WORK + 0 
13c2 : a9 00 __ LDA #$00
13c4 : 85 04 __ STA WORK + 1 
13c6 : a5 1c __ LDA ACCU + 1 
13c8 : f0 c9 __ BEQ $1393 ; (divmod + 8)
13ca : a5 04 __ LDA WORK + 1 
13cc : d0 1f __ BNE $13ed ; (divmod + 98)
13ce : a5 03 __ LDA WORK + 0 
13d0 : 30 1b __ BMI $13ed ; (divmod + 98)
13d2 : a9 00 __ LDA #$00
13d4 : 85 06 __ STA WORK + 3 
13d6 : a2 10 __ LDX #$10
13d8 : 06 1b __ ASL ACCU + 0 
13da : 26 1c __ ROL ACCU + 1 
13dc : 2a __ __ ROL
13dd : c5 03 __ CMP WORK + 0 
13df : 90 02 __ BCC $13e3 ; (divmod + 88)
13e1 : e5 03 __ SBC WORK + 0 
13e3 : 26 1b __ ROL ACCU + 0 
13e5 : 26 1c __ ROL ACCU + 1 
13e7 : ca __ __ DEX
13e8 : d0 f2 __ BNE $13dc ; (divmod + 81)
13ea : 85 05 __ STA WORK + 2 
13ec : 60 __ __ RTS
13ed : a9 00 __ LDA #$00
13ef : 85 05 __ STA WORK + 2 
13f1 : 85 06 __ STA WORK + 3 
13f3 : a0 10 __ LDY #$10
13f5 : 18 __ __ CLC
13f6 : 26 1b __ ROL ACCU + 0 
13f8 : 26 1c __ ROL ACCU + 1 
13fa : 26 05 __ ROL WORK + 2 
13fc : 26 06 __ ROL WORK + 3 
13fe : 38 __ __ SEC
13ff : a5 05 __ LDA WORK + 2 
1401 : e5 03 __ SBC WORK + 0 
1403 : aa __ __ TAX
1404 : a5 06 __ LDA WORK + 3 
1406 : e5 04 __ SBC WORK + 1 
1408 : 90 04 __ BCC $140e ; (divmod + 131)
140a : 86 05 __ STX WORK + 2 
140c : 85 06 __ STA WORK + 3 
140e : 88 __ __ DEY
140f : d0 e5 __ BNE $13f6 ; (divmod + 107)
1411 : 26 1b __ ROL ACCU + 0 
1413 : 26 1c __ ROL ACCU + 1 
1415 : 60 __ __ RTS
--------------------------------------------------------------------
mods16: ; mods16
1416 : 24 1c __ BIT ACCU + 1 
1418 : 10 10 __ BPL $142a ; (mods16 + 20)
141a : 20 6f 13 JSR $136f ; (negaccu + 0)
141d : 24 04 __ BIT WORK + 1 
141f : 10 03 __ BPL $1424 ; (mods16 + 14)
1421 : 20 7d 13 JSR $137d ; (negtmp + 0)
1424 : 20 8b 13 JSR $138b ; (divmod + 0)
1427 : 4c 5f 14 JMP $145f ; (negtmpb + 0)
142a : 24 04 __ BIT WORK + 1 
142c : 10 03 __ BPL $1431 ; (mods16 + 27)
142e : 20 7d 13 JSR $137d ; (negtmp + 0)
1431 : 4c 8b 13 JMP $138b ; (divmod + 0)
1434 : 60 __ __ RTS
--------------------------------------------------------------------
negtmpb: ; negtmpb
145f : 38 __ __ SEC
1460 : a9 00 __ LDA #$00
1462 : e5 05 __ SBC WORK + 2 
1464 : 85 05 __ STA WORK + 2 
1466 : a9 00 __ LDA #$00
1468 : e5 06 __ SBC WORK + 3 
146a : 85 06 __ STA WORK + 3 
146c : 60 __ __ RTS
--------------------------------------------------------------------
__multab10L:
146d : __ __ __ BYT 00 0a 14 1e 28 32 3c 46                         : ....(2<F
--------------------------------------------------------------------
print_str@proxy: ; print_str@proxy
1475 : a9 00 __ LDA #$00
1477 : 85 14 __ STA P7 
1479 : 4c 8a 0d JMP $0d8a ; (print_str.s4 + 0)
--------------------------------------------------------------------
spentry:
147c : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
row_colors:
147d : __ __ __ BYT 02 08 07 05 0e                                  : .....
--------------------------------------------------------------------
paddle_shape:
1482 : __ __ __ BYT ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff : ................
1492 : __ __ __ BYT ff ff 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
14a2 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
14b2 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
--------------------------------------------------------------------
bitshift:
14c2 : __ __ __ BYT 00 00 00 00 00 00 00 00 01 02 04 08 10 20 40 80 : ............. @.
14d2 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
14e2 : __ __ __ BYT 80 40 20 10 08 04 02 01 00 00 00 00 00 00 00 00 : .@ .............
14f2 : __ __ __ BYT 00 00 00 00 00 00 00 00                         : ........
--------------------------------------------------------------------
score:
14fa : __ __ __ BSS	2
--------------------------------------------------------------------
lives:
14fc : __ __ __ BSS	2
--------------------------------------------------------------------
sfx_paddle_frames:
14fe : __ __ __ BSS	2
--------------------------------------------------------------------
ball_shape:
1500 : __ __ __ BYT 3c 00 00 7e 00 00 ff 00 00 ff 00 00 ff 00 00 ff : <..~............
1510 : __ __ __ BYT 00 00 7e 00 00 3c 00 00 00 00 00 00 00 00 00 00 : ..~..<..........
1520 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
1530 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
--------------------------------------------------------------------
sfx_brick_frames:
1540 : __ __ __ BSS	2
--------------------------------------------------------------------
sfx_lose_frames:
1542 : __ __ __ BSS	2
--------------------------------------------------------------------
music_active:
1544 : __ __ __ BSS	2
--------------------------------------------------------------------
music_gap:
1546 : __ __ __ BSS	2
--------------------------------------------------------------------
bricks_left:
1548 : __ __ __ BSS	2
--------------------------------------------------------------------
bricks:
154a : __ __ __ BSS	50
--------------------------------------------------------------------
paddle_x:
157c : __ __ __ BSS	2
--------------------------------------------------------------------
aim_dir:
157e : __ __ __ BSS	2
--------------------------------------------------------------------
ball_dx:
1580 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_dy:
1582 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_launched:
1584 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_x:
1586 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_y:
1588 : __ __ __ BSS	2
--------------------------------------------------------------------
lose_freq:
158a : __ __ __ BSS	2
--------------------------------------------------------------------
music_freqs:
158c : __ __ __ BSS	12
--------------------------------------------------------------------
music_frames:
1598 : __ __ __ BSS	12
--------------------------------------------------------------------
music_count:
15a4 : __ __ __ BSS	2
--------------------------------------------------------------------
music_index:
15a6 : __ __ __ BSS	2
--------------------------------------------------------------------
music_wave:
15a8 : __ __ __ BSS	1
--------------------------------------------------------------------
music_timer:
15a9 : __ __ __ BSS	2
