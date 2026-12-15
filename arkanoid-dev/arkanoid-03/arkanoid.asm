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
080e : 8e e1 10 STX $10e1 ; (spentry + 0)
0811 : a2 11 __ LDX #$11
0813 : a0 b8 __ LDY #$b8
0815 : a9 00 __ LDA #$00
0817 : 85 19 __ STA IP + 0 
0819 : 86 1a __ STX IP + 1 
081b : e0 11 __ CPX #$11
081d : f0 0b __ BEQ $082a ; (startup + 41)
081f : 91 19 __ STA (IP + 0),y 
0821 : c8 __ __ INY
0822 : d0 fb __ BNE $081f ; (startup + 30)
0824 : e8 __ __ INX
0825 : d0 f2 __ BNE $0819 ; (startup + 24)
0827 : 91 19 __ STA (IP + 0),y 
0829 : c8 __ __ INY
082a : c0 ea __ CPY #$ea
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
; 261, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s1:
0880 : a5 53 __ LDA T6 + 0 
0882 : 8d fc 9f STA $9ffc ; (main@stack + 0)
0885 : a5 54 __ LDA T6 + 1 
0887 : 8d fd 9f STA $9ffd ; (main@stack + 1)
.s4:
088a : a9 00 __ LDA #$00
088c : 8d 20 d0 STA $d020 
088f : 8d 21 d0 STA $d021 
0892 : 8d e7 10 STA $10e7 ; (score + 0)
0895 : 8d e8 10 STA $10e8 ; (score + 1)
0898 : 8d ea 10 STA $10ea ; (lives + 1)
089b : 8d eb 10 STA $10eb ; (sfx_paddle_frames + 0)
089e : 8d ec 10 STA $10ec ; (sfx_paddle_frames + 1)
08a1 : 8d ed 10 STA $10ed ; (sfx_brick_frames + 0)
08a4 : 8d ee 10 STA $10ee ; (sfx_brick_frames + 1)
08a7 : 8d ef 10 STA $10ef ; (sfx_lose_frames + 0)
08aa : 8d f0 10 STA $10f0 ; (sfx_lose_frames + 1)
08ad : a9 03 __ LDA #$03
08af : 8d e9 10 STA $10e9 ; (lives + 0)
08b2 : 20 d1 0b JSR $0bd1 ; (init_sid.s4 + 0)
08b5 : 20 27 0c JSR $0c27 ; (draw_arena.s4 + 0)
08b8 : 20 88 0d JSR $0d88 ; (init_bricks.s4 + 0)
08bb : 20 f5 0d JSR $0df5 ; (init_sprites.s4 + 0)
08be : 20 31 0e JSR $0e31 ; (reset_ball.s4 + 0)
08c1 : 20 cc 0c JSR $0ccc ; (update_hud.s4 + 0)
.l5:
08c4 : ad e9 10 LDA $10e9 ; (lives + 0)
08c7 : 85 4b __ STA T2 + 0 
08c9 : ad ea 10 LDA $10ea ; (lives + 1)
08cc : 30 16 __ BMI $08e4 ; (main.s6 + 0)
.s72:
08ce : 85 4c __ STA T2 + 1 
08d0 : 05 4b __ ORA T2 + 0 
08d2 : f0 10 __ BEQ $08e4 ; (main.s6 + 0)
.s14:
08d4 : ad f1 10 LDA $10f1 ; (bricks_left + 0)
08d7 : 85 4d __ STA T3 + 0 
08d9 : ad f2 10 LDA $10f2 ; (bricks_left + 1)
08dc : 30 06 __ BMI $08e4 ; (main.s6 + 0)
.s71:
08de : 85 4e __ STA T3 + 1 
08e0 : 05 4d __ ORA T3 + 0 
08e2 : d0 64 __ BNE $0948 ; (main.s15 + 0)
.s6:
08e4 : ad f0 10 LDA $10f0 ; (sfx_lose_frames + 1)
08e7 : 30 10 __ BMI $08f9 ; (main.s7 + 0)
.l13:
08e9 : 0d ef 10 ORA $10ef ; (sfx_lose_frames + 0)
08ec : f0 0b __ BEQ $08f9 ; (main.s7 + 0)
.s12:
08ee : 20 96 0e JSR $0e96 ; (wait_vblank.s4 + 0)
08f1 : 20 a3 0e JSR $0ea3 ; (sfx_tick.s4 + 0)
08f4 : ad f0 10 LDA $10f0 ; (sfx_lose_frames + 1)
08f7 : 10 f0 __ BPL $08e9 ; (main.l13 + 0)
.s7:
08f9 : a9 00 __ LDA #$00
08fb : 8d 15 d0 STA $d015 
08fe : ad f2 10 LDA $10f2 ; (bricks_left + 1)
0901 : 0d f1 10 ORA $10f1 ; (bricks_left + 0)
0904 : f0 0b __ BEQ $0911 ; (main.s11 + 0)
.s8:
0906 : a9 a7 __ LDA #$a7
0908 : 85 49 __ STA T1 + 0 
090a : a9 09 __ LDA #$09
090c : a2 0f __ LDX #$0f
090e : 4c 19 09 JMP $0919 ; (main.s9 + 0)
.s11:
0911 : a9 9e __ LDA #$9e
0913 : 85 49 __ STA T1 + 0 
0915 : a9 08 __ LDA #$08
0917 : a2 0f __ LDX #$0f
.s9:
0919 : 86 4a __ STX T1 + 1 
091b : 85 4b __ STA T2 + 0 
091d : a9 00 __ LDA #$00
091f : 85 4d __ STA T3 + 0 
0921 : 85 0e __ STA P1 
0923 : 85 10 __ STA P3 
0925 : a9 0c __ LDA #$0c
0927 : 85 0f __ STA P2 
0929 : a9 07 __ LDA #$07
092b : 85 12 __ STA P5 
092d : a9 10 __ LDA #$10
092f : 85 0d __ STA P0 
0931 : a0 00 __ LDY #$00
.l73:
0933 : b1 49 __ LDA (T1 + 0),y 
0935 : 29 3f __ AND #$3f
0937 : 85 11 __ STA P4 
0939 : 20 3b 0d JSR $0d3b ; (plot.s4 + 0)
093c : e6 0d __ INC P0 
093e : e6 4d __ INC T3 + 0 
0940 : a4 4d __ LDY T3 + 0 
0942 : c4 4b __ CPY T2 + 0 
0944 : 90 ed __ BCC $0933 ; (main.l73 + 0)
.l10:
0946 : b0 fe __ BCS $0946 ; (main.l10 + 0)
.s15:
0948 : 20 96 0e JSR $0e96 ; (wait_vblank.s4 + 0)
094b : 20 a3 0e JSR $0ea3 ; (sfx_tick.s4 + 0)
094e : ad 00 dc LDA $dc00 
0951 : 49 ff __ EOR #$ff
0953 : aa __ __ TAX
0954 : 29 04 __ AND #$04
0956 : f0 1c __ BEQ $0974 ; (main.s16 + 0)
.s67:
0958 : ad f4 10 LDA $10f4 ; (paddle_x + 1)
095b : 30 17 __ BMI $0974 ; (main.s16 + 0)
.s70:
095d : d0 07 __ BNE $0966 ; (main.s68 + 0)
.s69:
095f : ad f3 10 LDA $10f3 ; (paddle_x + 0)
0962 : c9 69 __ CMP #$69
0964 : 90 0e __ BCC $0974 ; (main.s16 + 0)
.s68:
0966 : ad f3 10 LDA $10f3 ; (paddle_x + 0)
0969 : 18 __ __ CLC
096a : 69 ff __ ADC #$ff
096c : 8d f3 10 STA $10f3 ; (paddle_x + 0)
096f : b0 03 __ BCS $0974 ; (main.s16 + 0)
.s76:
0971 : ce f4 10 DEC $10f4 ; (paddle_x + 1)
.s16:
0974 : 8a __ __ TXA
0975 : 29 08 __ AND #$08
0977 : f0 16 __ BEQ $098f ; (main.s17 + 0)
.s63:
0979 : ad f4 10 LDA $10f4 ; (paddle_x + 1)
097c : 30 09 __ BMI $0987 ; (main.s64 + 0)
.s66:
097e : d0 0f __ BNE $098f ; (main.s17 + 0)
.s65:
0980 : ad f3 10 LDA $10f3 ; (paddle_x + 0)
0983 : c9 d8 __ CMP #$d8
0985 : b0 08 __ BCS $098f ; (main.s17 + 0)
.s64:
0987 : ee f3 10 INC $10f3 ; (paddle_x + 0)
098a : d0 03 __ BNE $098f ; (main.s17 + 0)
.s77:
098c : ee f4 10 INC $10f4 ; (paddle_x + 1)
.s17:
098f : ad fb 10 LDA $10fb ; (ball_dy + 0)
0992 : 18 __ __ CLC
0993 : 6d f7 10 ADC $10f7 ; (ball_y + 0)
0996 : 85 50 __ STA T5 + 0 
0998 : ad fc 10 LDA $10fc ; (ball_dy + 1)
099b : a8 __ __ TAY
099c : 6d f8 10 ADC $10f8 ; (ball_y + 1)
099f : 85 51 __ STA T5 + 1 
09a1 : ad f9 10 LDA $10f9 ; (ball_dx + 0)
09a4 : 0a __ __ ASL
09a5 : 85 1b __ STA ACCU + 0 
09a7 : ad fa 10 LDA $10fa ; (ball_dx + 1)
09aa : 2a __ __ ROL
09ab : aa __ __ TAX
09ac : ad f5 10 LDA $10f5 ; (ball_x + 0)
09af : 18 __ __ CLC
09b0 : 65 1b __ ADC ACCU + 0 
09b2 : 85 53 __ STA T6 + 0 
09b4 : 8a __ __ TXA
09b5 : 6d f6 10 ADC $10f6 ; (ball_x + 1)
09b8 : 30 0a __ BMI $09c4 ; (main.s60 + 0)
.s62:
09ba : 85 54 __ STA T6 + 1 
09bc : d0 1e __ BNE $09dc ; (main.s18 + 0)
.s61:
09be : a5 53 __ LDA T6 + 0 
09c0 : c9 68 __ CMP #$68
09c2 : b0 18 __ BCS $09dc ; (main.s18 + 0)
.s60:
09c4 : a9 01 __ LDA #$01
09c6 : 8d f9 10 STA $10f9 ; (ball_dx + 0)
09c9 : a9 00 __ LDA #$00
09cb : 8d fa 10 STA $10fa ; (ball_dx + 1)
09ce : 20 38 0f JSR $0f38 ; (sfx_paddle_hit.s4 + 0)
09d1 : a9 00 __ LDA #$00
09d3 : a2 68 __ LDX #$68
.s74:
09d5 : 86 53 __ STX T6 + 0 
09d7 : 85 54 __ STA T6 + 1 
09d9 : 4c fb 09 JMP $09fb ; (main.s19 + 0)
.s18:
09dc : a9 01 __ LDA #$01
09de : c5 54 __ CMP T6 + 1 
09e0 : f0 04 __ BEQ $09e6 ; (main.s58 + 0)
.s59:
09e2 : 90 06 __ BCC $09ea ; (main.s57 + 0)
09e4 : b0 15 __ BCS $09fb ; (main.s19 + 0)
.s58:
09e6 : a5 53 __ LDA T6 + 0 
09e8 : f0 11 __ BEQ $09fb ; (main.s19 + 0)
.s57:
09ea : a9 ff __ LDA #$ff
09ec : 8d f9 10 STA $10f9 ; (ball_dx + 0)
09ef : 8d fa 10 STA $10fa ; (ball_dx + 1)
09f2 : 20 38 0f JSR $0f38 ; (sfx_paddle_hit.s4 + 0)
09f5 : a9 01 __ LDA #$01
09f7 : a2 00 __ LDX #$00
09f9 : f0 da __ BEQ $09d5 ; (main.s74 + 0)
.s19:
09fb : a5 51 __ LDA T5 + 1 
09fd : 30 08 __ BMI $0a07 ; (main.s54 + 0)
.s56:
09ff : d0 1c __ BNE $0a1d ; (main.s20 + 0)
.s55:
0a01 : a5 50 __ LDA T5 + 0 
0a03 : c9 3a __ CMP #$3a
0a05 : b0 16 __ BCS $0a1d ; (main.s20 + 0)
.s54:
0a07 : a9 00 __ LDA #$00
0a09 : 85 51 __ STA T5 + 1 
0a0b : 8d fc 10 STA $10fc ; (ball_dy + 1)
0a0e : a9 01 __ LDA #$01
0a10 : 8d fb 10 STA $10fb ; (ball_dy + 0)
0a13 : 20 38 0f JSR $0f38 ; (sfx_paddle_hit.s4 + 0)
0a16 : a9 3a __ LDA #$3a
0a18 : 85 50 __ STA T5 + 0 
0a1a : 4c c9 0a JMP $0ac9 ; (main.s21 + 0)
.s20:
0a1d : 98 __ __ TYA
0a1e : 10 03 __ BPL $0a23 ; (main.s53 + 0)
0a20 : 4c a7 0a JMP $0aa7 ; (main.s80 + 0)
.s53:
0a23 : 0d fb 10 ORA $10fb ; (ball_dy + 0)
0a26 : f0 7f __ BEQ $0aa7 ; (main.s80 + 0)
.s30:
0a28 : a5 51 __ LDA T5 + 1 
0a2a : f0 05 __ BEQ $0a31 ; (main.s52 + 0)
.s81:
0a2c : a5 50 __ LDA T5 + 0 
0a2e : 4c 37 0a JMP $0a37 ; (main.s31 + 0)
.s52:
0a31 : a5 50 __ LDA T5 + 0 
0a33 : c9 da __ CMP #$da
0a35 : 90 e3 __ BCC $0a1a ; (main.s54 + 19)
.s31:
0a37 : 18 __ __ CLC
0a38 : 69 08 __ ADC #$08
0a3a : aa __ __ TAX
0a3b : a5 51 __ LDA T5 + 1 
0a3d : 69 00 __ ADC #$00
0a3f : d0 66 __ BNE $0aa7 ; (main.s80 + 0)
.s51:
0a41 : e0 e9 __ CPX #$e9
0a43 : b0 62 __ BCS $0aa7 ; (main.s80 + 0)
.s32:
0a45 : 2c f4 10 BIT $10f4 ; (paddle_x + 1)
0a48 : 30 13 __ BMI $0a5d ; (main.s33 + 0)
.s50:
0a4a : a5 53 __ LDA T6 + 0 
0a4c : 69 08 __ ADC #$08
0a4e : aa __ __ TAX
0a4f : a5 54 __ LDA T6 + 1 
0a51 : 69 00 __ ADC #$00
0a53 : cd f4 10 CMP $10f4 ; (paddle_x + 1)
0a56 : d0 03 __ BNE $0a5b ; (main.s49 + 0)
.s48:
0a58 : ec f3 10 CPX $10f3 ; (paddle_x + 0)
.s49:
0a5b : 90 4a __ BCC $0aa7 ; (main.s80 + 0)
.s33:
0a5d : ad f3 10 LDA $10f3 ; (paddle_x + 0)
0a60 : 18 __ __ CLC
0a61 : 69 30 __ ADC #$30
0a63 : aa __ __ TAX
0a64 : ad f4 10 LDA $10f4 ; (paddle_x + 1)
0a67 : 69 00 __ ADC #$00
0a69 : 30 3c __ BMI $0aa7 ; (main.s80 + 0)
.s47:
0a6b : a8 __ __ TAY
0a6c : c4 54 __ CPY T6 + 1 
0a6e : d0 02 __ BNE $0a72 ; (main.s46 + 0)
.s45:
0a70 : e4 53 __ CPX T6 + 0 
.s46:
0a72 : 90 33 __ BCC $0aa7 ; (main.s80 + 0)
.s34:
0a74 : a9 ff __ LDA #$ff
0a76 : 8d fb 10 STA $10fb ; (ball_dy + 0)
0a79 : 8d fc 10 STA $10fc ; (ball_dy + 1)
0a7c : a9 da __ LDA #$da
0a7e : 85 50 __ STA T5 + 0 
0a80 : a9 00 __ LDA #$00
0a82 : 85 51 __ STA T5 + 1 
0a84 : 8a __ __ TXA
0a85 : 69 db __ ADC #$db
0a87 : 85 49 __ STA T1 + 0 
0a89 : 98 __ __ TYA
0a8a : 69 ff __ ADC #$ff
0a8c : 85 4a __ STA T1 + 1 
0a8e : 30 1c __ BMI $0aac ; (main.s35 + 0)
.s44:
0a90 : a5 54 __ LDA T6 + 1 
0a92 : c5 4a __ CMP T1 + 1 
0a94 : d0 04 __ BNE $0a9a ; (main.s43 + 0)
.s42:
0a96 : a5 53 __ LDA T6 + 0 
0a98 : c5 49 __ CMP T1 + 0 
.s43:
0a9a : b0 10 __ BCS $0aac ; (main.s35 + 0)
.s41:
0a9c : a9 ff __ LDA #$ff
0a9e : 8d f9 10 STA $10f9 ; (ball_dx + 0)
.s75:
0aa1 : 8d fa 10 STA $10fa ; (ball_dx + 1)
.s36:
0aa4 : 20 38 0f JSR $0f38 ; (sfx_paddle_hit.s4 + 0)
.s80:
0aa7 : a5 50 __ LDA T5 + 0 
0aa9 : 4c c9 0a JMP $0ac9 ; (main.s21 + 0)
.s35:
0aac : 18 __ __ CLC
0aad : a5 49 __ LDA T1 + 0 
0aaf : 69 10 __ ADC #$10
0ab1 : aa __ __ TAX
0ab2 : a5 4a __ LDA T1 + 1 
0ab4 : 69 00 __ ADC #$00
0ab6 : 30 08 __ BMI $0ac0 ; (main.s37 + 0)
.s40:
0ab8 : c5 54 __ CMP T6 + 1 
0aba : d0 02 __ BNE $0abe ; (main.s39 + 0)
.s38:
0abc : e4 53 __ CPX T6 + 0 
.s39:
0abe : b0 e4 __ BCS $0aa4 ; (main.s36 + 0)
.s37:
0ac0 : a9 01 __ LDA #$01
0ac2 : 8d f9 10 STA $10f9 ; (ball_dx + 0)
0ac5 : a9 00 __ LDA #$00
0ac7 : f0 d8 __ BEQ $0aa1 ; (main.s75 + 0)
.s21:
0ac9 : 38 __ __ SEC
0aca : e9 2e __ SBC #$2e
0acc : aa __ __ TAX
0acd : a5 51 __ LDA T5 + 1 
0acf : e9 00 __ SBC #$00
0ad1 : 4a __ __ LSR
0ad2 : 85 4a __ STA T1 + 1 
0ad4 : 8a __ __ TXA
0ad5 : 6a __ __ ROR
0ad6 : 46 4a __ LSR T1 + 1 
0ad8 : 6a __ __ ROR
0ad9 : 46 4a __ LSR T1 + 1 
0adb : 6a __ __ ROR
0adc : 85 49 __ STA T1 + 0 
0ade : a5 4a __ LDA T1 + 1 
0ae0 : f0 03 __ BEQ $0ae5 ; (main.s29 + 0)
0ae2 : 4c 69 0b JMP $0b69 ; (main.s22 + 0)
.s29:
0ae5 : a5 49 __ LDA T1 + 0 
0ae7 : c9 03 __ CMP #$03
0ae9 : 90 7e __ BCC $0b69 ; (main.s22 + 0)
.s28:
0aeb : c9 08 __ CMP #$08
0aed : b0 7a __ BCS $0b69 ; (main.s22 + 0)
.s26:
0aef : 38 __ __ SEC
0af0 : a5 53 __ LDA T6 + 0 
0af2 : e9 14 __ SBC #$14
0af4 : 4a __ __ LSR
0af5 : 4a __ __ LSR
0af6 : 4a __ __ LSR
0af7 : 38 __ __ SEC
0af8 : e9 0a __ SBC #$0a
0afa : 4a __ __ LSR
0afb : 85 4f __ STA T4 + 0 
0afd : a6 49 __ LDX T1 + 0 
0aff : 18 __ __ CLC
0b00 : 7d ca 10 ADC $10ca,x ; (__multab10L + 0)
0b03 : a8 __ __ TAY
0b04 : b9 9a 11 LDA $119a,y ; (bitshift[0] + 26)
0b07 : f0 60 __ BEQ $0b69 ; (main.s22 + 0)
.s27:
0b09 : a9 00 __ LDA #$00
0b0b : 99 9a 11 STA $119a,y ; (bitshift[0] + 26)
0b0e : 18 __ __ CLC
0b0f : a5 4d __ LDA T3 + 0 
0b11 : 69 ff __ ADC #$ff
0b13 : 8d f1 10 STA $10f1 ; (bricks_left + 0)
0b16 : a5 4e __ LDA T3 + 1 
0b18 : 69 ff __ ADC #$ff
0b1a : 8d f2 10 STA $10f2 ; (bricks_left + 1)
0b1d : ad e7 10 LDA $10e7 ; (score + 0)
0b20 : 18 __ __ CLC
0b21 : 69 0a __ ADC #$0a
0b23 : 8d e7 10 STA $10e7 ; (score + 0)
0b26 : 90 03 __ BCC $0b2b ; (main.s79 + 0)
.s78:
0b28 : ee e8 10 INC $10e8 ; (score + 1)
.s79:
0b2b : 20 cc 0c JSR $0ccc ; (update_hud.s4 + 0)
0b2e : a5 49 __ LDA T1 + 0 
0b30 : 85 0f __ STA P2 
0b32 : a9 00 __ LDA #$00
0b34 : 85 0e __ STA P1 
0b36 : 85 10 __ STA P3 
0b38 : 85 12 __ STA P5 
0b3a : a9 20 __ LDA #$20
0b3c : 85 11 __ STA P4 
0b3e : 18 __ __ CLC
0b3f : a5 4f __ LDA T4 + 0 
0b41 : 69 05 __ ADC #$05
0b43 : 0a __ __ ASL
0b44 : 85 0d __ STA P0 
0b46 : 20 3b 0d JSR $0d3b ; (plot.s4 + 0)
0b49 : e6 0d __ INC P0 
0b4b : 20 3b 0d JSR $0d3b ; (plot.s4 + 0)
0b4e : 38 __ __ SEC
0b4f : a9 00 __ LDA #$00
0b51 : ed fb 10 SBC $10fb ; (ball_dy + 0)
0b54 : 8d fb 10 STA $10fb ; (ball_dy + 0)
0b57 : a9 00 __ LDA #$00
0b59 : ed fc 10 SBC $10fc ; (ball_dy + 1)
0b5c : 8d fc 10 STA $10fc ; (ball_dy + 1)
0b5f : 38 __ __ SEC
0b60 : a5 0f __ LDA P2 
0b62 : e9 03 __ SBC #$03
0b64 : a2 00 __ LDX #$00
0b66 : 20 55 0f JSR $0f55 ; (sfx_brick_hit.s4 + 0)
.s22:
0b69 : a5 53 __ LDA T6 + 0 
0b6b : 8d f5 10 STA $10f5 ; (ball_x + 0)
0b6e : a5 54 __ LDA T6 + 1 
0b70 : 8d f6 10 STA $10f6 ; (ball_x + 1)
0b73 : a5 50 __ LDA T5 + 0 
0b75 : 8d f7 10 STA $10f7 ; (ball_y + 0)
0b78 : a5 51 __ LDA T5 + 1 
0b7a : 8d f8 10 STA $10f8 ; (ball_y + 1)
0b7d : ad f3 10 LDA $10f3 ; (paddle_x + 0)
0b80 : 85 0e __ STA P1 
0b82 : ad f4 10 LDA $10f4 ; (paddle_x + 1)
0b85 : 85 0f __ STA P2 
0b87 : 20 d2 10 JSR $10d2 ; (set_sprite_pos@proxy + 0)
0b8a : e6 0d __ INC P0 
0b8c : a5 53 __ LDA T6 + 0 
0b8e : 85 0e __ STA P1 
0b90 : a5 54 __ LDA T6 + 1 
0b92 : 85 0f __ STA P2 
0b94 : a5 50 __ LDA T5 + 0 
0b96 : 85 10 __ STA P3 
0b98 : a5 51 __ LDA T5 + 1 
0b9a : 85 11 __ STA P4 
0b9c : 20 6e 0e JSR $0e6e ; (set_sprite_pos.s4 + 0)
0b9f : a5 11 __ LDA P4 
0ba1 : d0 09 __ BNE $0bac ; (main.s23 + 0)
.s25:
0ba3 : a5 10 __ LDA P3 
0ba5 : c9 f2 __ CMP #$f2
0ba7 : b0 03 __ BCS $0bac ; (main.s23 + 0)
0ba9 : 4c c4 08 JMP $08c4 ; (main.l5 + 0)
.s23:
0bac : 18 __ __ CLC
0bad : a5 4b __ LDA T2 + 0 
0baf : 69 ff __ ADC #$ff
0bb1 : 85 4b __ STA T2 + 0 
0bb3 : 8d e9 10 STA $10e9 ; (lives + 0)
0bb6 : a5 4c __ LDA T2 + 1 
0bb8 : 69 ff __ ADC #$ff
0bba : 85 4c __ STA T2 + 1 
0bbc : 8d ea 10 STA $10ea ; (lives + 1)
0bbf : 20 cc 0c JSR $0ccc ; (update_hud.s4 + 0)
0bc2 : 20 7b 0f JSR $0f7b ; (sfx_lose_life.s4 + 0)
0bc5 : a5 4b __ LDA T2 + 0 
0bc7 : 05 4c __ ORA T2 + 1 
0bc9 : f0 de __ BEQ $0ba9 ; (main.s25 + 6)
.s24:
0bcb : 20 31 0e JSR $0e31 ; (reset_ball.s4 + 0)
0bce : 4c c4 08 JMP $08c4 ; (main.l5 + 0)
--------------------------------------------------------------------
init_sid: ; init_sid()->void
; 100, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0bd1 : a9 00 __ LDA #$00
0bd3 : 8d 15 d4 STA $d415 
0bd6 : 8d 16 d4 STA $d416 
0bd9 : 8d 17 d4 STA $d417 
0bdc : a2 0f __ LDX #$0f
0bde : 8e 18 d4 STX $d418 
0be1 : 8d 00 d4 STA $d400 
0be4 : a2 18 __ LDX #$18
0be6 : 8e 01 d4 STX $d401 
0be9 : 8d 02 d4 STA $d402 
0bec : a2 08 __ LDX #$08
0bee : 8e 03 d4 STX $d403 
0bf1 : 8d 05 d4 STA $d405 
0bf4 : a2 65 __ LDX #$65
0bf6 : 8e 06 d4 STX $d406 
0bf9 : 8d 04 d4 STA $d404 
0bfc : 8d 07 d4 STA $d407 
0bff : a2 20 __ LDX #$20
0c01 : 8e 08 d4 STX $d408 
0c04 : 8d 0c d4 STA $d40c 
0c07 : a2 76 __ LDX #$76
0c09 : 8e 0d d4 STX $d40d 
0c0c : 8d 0b d4 STA $d40b 
0c0f : 8d 0e d4 STA $d40e 
0c12 : a9 1a __ LDA #$1a
0c14 : 8d 0f d4 STA $d40f 
0c17 : a9 00 __ LDA #$00
0c19 : 8d 13 d4 STA $d413 
0c1c : a9 88 __ LDA #$88
0c1e : 8d 14 d4 STA $d414 
0c21 : a9 00 __ LDA #$00
0c23 : 8d 12 d4 STA $d412 
.s3:
0c26 : 60 __ __ RTS
--------------------------------------------------------------------
draw_arena: ; draw_arena()->void
; 200, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0c27 : a9 20 __ LDA #$20
0c29 : a2 fa __ LDX #$fa
.l6:
0c2b : ca __ __ DEX
0c2c : 9d 00 04 STA $0400,x 
0c2f : 9d fa 04 STA $04fa,x 
0c32 : 9d f4 05 STA $05f4,x 
0c35 : 9d ee 06 STA $06ee,x 
0c38 : d0 f1 __ BNE $0c2b ; (draw_arena.l6 + 0)
.s5:
0c3a : a9 01 __ LDA #$01
0c3c : a2 fa __ LDX #$fa
.l8:
0c3e : ca __ __ DEX
0c3f : 9d 00 d8 STA $d800,x 
0c42 : 9d fa d8 STA $d8fa,x 
0c45 : 9d f4 d9 STA $d9f4,x 
0c48 : 9d ee da STA $daee,x 
0c4b : d0 f1 __ BNE $0c3e ; (draw_arena.l8 + 0)
.s7:
0c4d : a9 00 __ LDA #$00
0c4f : 85 0e __ STA P1 
0c51 : 85 0f __ STA P2 
0c53 : 85 10 __ STA P3 
0c55 : a9 66 __ LDA #$66
0c57 : 85 11 __ STA P4 
0c59 : a9 0c __ LDA #$0c
0c5b : 85 12 __ STA P5 
.l11:
0c5d : a9 09 __ LDA #$09
0c5f : 85 0d __ STA P0 
0c61 : 20 3b 0d JSR $0d3b ; (plot.s4 + 0)
0c64 : a9 1e __ LDA #$1e
0c66 : 85 0d __ STA P0 
0c68 : 20 3b 0d JSR $0d3b ; (plot.s4 + 0)
0c6b : e6 0f __ INC P2 
0c6d : a5 0f __ LDA P2 
0c6f : c9 19 __ CMP #$19
0c71 : 90 ea __ BCC $0c5d ; (draw_arena.l11 + 0)
.s10:
0c73 : a9 00 __ LDA #$00
0c75 : 85 0e __ STA P1 
0c77 : 85 0f __ STA P2 
0c79 : 85 10 __ STA P3 
0c7b : a9 66 __ LDA #$66
0c7d : 85 11 __ STA P4 
0c7f : a9 0c __ LDA #$0c
0c81 : 85 12 __ STA P5 
0c83 : a9 09 __ LDA #$09
.l12:
0c85 : 85 0d __ STA P0 
0c87 : 20 3b 0d JSR $0d3b ; (plot.s4 + 0)
0c8a : 18 __ __ CLC
0c8b : a5 0d __ LDA P0 
0c8d : 69 01 __ ADC #$01
0c8f : c9 1f __ CMP #$1f
0c91 : 90 f2 __ BCC $0c85 ; (draw_arena.l12 + 0)
.s9:
0c93 : a9 00 __ LDA #$00
0c95 : 85 43 __ STA T1 + 0 
0c97 : 85 0e __ STA P1 
0c99 : a9 0f __ LDA #$0f
0c9b : 85 12 __ STA P5 
0c9d : a9 02 __ LDA #$02
0c9f : 85 0d __ STA P0 
0ca1 : a2 00 __ LDX #$00
.l13:
0ca3 : bd 7c 0d LDA $0d7c,x 
0ca6 : 29 3f __ AND #$3f
0ca8 : 85 11 __ STA P4 
0caa : a9 03 __ LDA #$03
0cac : 85 0f __ STA P2 
0cae : 20 3b 0d JSR $0d3b ; (plot.s4 + 0)
0cb1 : a9 07 __ LDA #$07
0cb3 : 85 0f __ STA P2 
0cb5 : a6 43 __ LDX T1 + 0 
0cb7 : bd 82 0d LDA $0d82,x 
0cba : 29 3f __ AND #$3f
0cbc : 85 11 __ STA P4 
0cbe : 20 3b 0d JSR $0d3b ; (plot.s4 + 0)
0cc1 : e6 0d __ INC P0 
0cc3 : e6 43 __ INC T1 + 0 
0cc5 : a6 43 __ LDX T1 + 0 
0cc7 : e0 05 __ CPX #$05
0cc9 : 90 d8 __ BCC $0ca3 ; (draw_arena.l13 + 0)
.s3:
0ccb : 60 __ __ RTS
--------------------------------------------------------------------
update_hud: ; update_hud()->void
; 220, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0ccc : a9 03 __ LDA #$03
0cce : 85 43 __ STA T0 + 0 
0cd0 : a9 01 __ LDA #$01
0cd2 : 85 12 __ STA P5 
0cd4 : a9 04 __ LDA #$04
0cd6 : 85 0f __ STA P2 
0cd8 : ad e8 10 LDA $10e8 ; (score + 1)
0cdb : a2 00 __ LDX #$00
0cdd : 86 10 __ STX P3 
0cdf : 86 0e __ STX P1 
0ce1 : ac e7 10 LDY $10e7 ; (score + 0)
0ce4 : 4c 00 0d JMP $0d00 ; (update_hud.l5 + 0)
.s7:
0ce7 : 85 43 __ STA T0 + 0 
0ce9 : a5 44 __ LDA T1 + 0 
0ceb : 85 1b __ STA ACCU + 0 
0ced : a5 45 __ LDA T1 + 1 
0cef : 85 1c __ STA ACCU + 1 
0cf1 : a9 0a __ LDA #$0a
0cf3 : 85 03 __ STA WORK + 0 
0cf5 : a9 00 __ LDA #$00
0cf7 : 85 04 __ STA WORK + 1 
0cf9 : 20 b1 0f JSR $0fb1 ; (divs16 + 0)
0cfc : a5 1c __ LDA ACCU + 1 
0cfe : a4 1b __ LDY ACCU + 0 
.l5:
0d00 : 84 44 __ STY T1 + 0 
0d02 : 84 1b __ STY ACCU + 0 
0d04 : 85 45 __ STA T1 + 1 
0d06 : 85 1c __ STA ACCU + 1 
0d08 : 18 __ __ CLC
0d09 : a5 43 __ LDA T0 + 0 
0d0b : 69 02 __ ADC #$02
0d0d : 85 0d __ STA P0 
0d0f : a9 00 __ LDA #$00
0d11 : 85 04 __ STA WORK + 1 
0d13 : a9 0a __ LDA #$0a
0d15 : 85 03 __ STA WORK + 0 
0d17 : 20 73 10 JSR $1073 ; (mods16 + 0)
0d1a : 18 __ __ CLC
0d1b : a5 05 __ LDA WORK + 2 
0d1d : 69 30 __ ADC #$30
0d1f : 85 11 __ STA P4 
0d21 : 20 3b 0d JSR $0d3b ; (plot.s4 + 0)
0d24 : 18 __ __ CLC
0d25 : a5 0d __ LDA P0 
0d27 : 69 fd __ ADC #$fd
0d29 : 10 bc __ BPL $0ce7 ; (update_hud.s7 + 0)
.s6:
0d2b : ad e9 10 LDA $10e9 ; (lives + 0)
0d2e : 18 __ __ CLC
0d2f : 69 30 __ ADC #$30
0d31 : 85 11 __ STA P4 
0d33 : a9 04 __ LDA #$04
0d35 : 85 0d __ STA P0 
0d37 : a9 08 __ LDA #$08
0d39 : 85 0f __ STA P2 
--------------------------------------------------------------------
plot: ; plot(i16,i16,u8,u8)->void
;  94, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0d3b : a5 0f __ LDA P2 ; (y + 0)
0d3d : 0a __ __ ASL
0d3e : 85 07 __ STA WORK + 4 
0d40 : a5 10 __ LDA P3 ; (y + 1)
0d42 : 2a __ __ ROL
0d43 : 06 07 __ ASL WORK + 4 
0d45 : 2a __ __ ROL
0d46 : aa __ __ TAX
0d47 : 18 __ __ CLC
0d48 : a5 07 __ LDA WORK + 4 
0d4a : 65 0f __ ADC P2 ; (y + 0)
0d4c : 85 1b __ STA ACCU + 0 
0d4e : 8a __ __ TXA
0d4f : 65 10 __ ADC P3 ; (y + 1)
0d51 : 06 1b __ ASL ACCU + 0 
0d53 : 2a __ __ ROL
0d54 : 06 1b __ ASL ACCU + 0 
0d56 : 2a __ __ ROL
0d57 : 06 1b __ ASL ACCU + 0 
0d59 : 2a __ __ ROL
0d5a : aa __ __ TAX
0d5b : 18 __ __ CLC
0d5c : a5 0d __ LDA P0 ; (x + 0)
0d5e : 65 1b __ ADC ACCU + 0 
0d60 : 85 1b __ STA ACCU + 0 
0d62 : 8a __ __ TXA
0d63 : 65 0e __ ADC P1 ; (x + 1)
0d65 : 18 __ __ CLC
0d66 : 69 04 __ ADC #$04
0d68 : 85 1c __ STA ACCU + 1 
0d6a : a5 11 __ LDA P4 ; (ch + 0)
0d6c : a0 00 __ LDY #$00
0d6e : 91 1b __ STA (ACCU + 0),y 
0d70 : 18 __ __ CLC
0d71 : a5 1c __ LDA ACCU + 1 
0d73 : 69 d4 __ ADC #$d4
0d75 : 85 1c __ STA ACCU + 1 
0d77 : a5 12 __ LDA P5 ; (col + 0)
0d79 : 91 1b __ STA (ACCU + 0),y 
.s3:
0d7b : 60 __ __ RTS
--------------------------------------------------------------------
0d7c : __ __ __ BYT 53 43 4f 52 45 00                               : SCORE.
--------------------------------------------------------------------
0d82 : __ __ __ BYT 4c 49 56 45 53 00                               : LIVES.
--------------------------------------------------------------------
init_bricks: ; init_bricks()->void
; 229, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0d88 : a9 00 __ LDA #$00
0d8a : 85 45 __ STA T3 + 0 
0d8c : 8d f2 10 STA $10f2 ; (bricks_left + 1)
0d8f : 85 43 __ STA T1 + 0 
0d91 : 85 0e __ STA P1 
0d93 : 85 10 __ STA P3 
0d95 : a9 32 __ LDA #$32
0d97 : 8d f1 10 STA $10f1 ; (bricks_left + 0)
0d9a : a9 03 __ LDA #$03
0d9c : 85 44 __ STA T2 + 0 
0d9e : a9 a0 __ LDA #$a0
0da0 : 85 11 __ STA P4 
.l5:
0da2 : a5 44 __ LDA T2 + 0 
0da4 : 85 0f __ STA P2 
0da6 : a9 00 __ LDA #$00
0da8 : 85 46 __ STA T5 + 0 
0daa : a9 0b __ LDA #$0b
0dac : 85 47 __ STA T6 + 0 
0dae : a9 0a __ LDA #$0a
0db0 : 18 __ __ CLC
0db1 : 90 02 __ BCC $0db5 ; (init_bricks.l8 + 0)
.s7:
0db3 : a5 48 __ LDA T7 + 0 
.l8:
0db5 : 85 0d __ STA P0 
0db7 : 69 02 __ ADC #$02
0db9 : 85 48 __ STA T7 + 0 
0dbb : 18 __ __ CLC
0dbc : a5 45 __ LDA T3 + 0 
0dbe : 65 46 __ ADC T5 + 0 
0dc0 : aa __ __ TAX
0dc1 : a9 01 __ LDA #$01
0dc3 : 9d b8 11 STA $11b8,x ; (bricks[0][0] + 0)
0dc6 : a6 43 __ LDX T1 + 0 
0dc8 : bd e2 10 LDA $10e2,x ; (row_colors[0] + 0)
0dcb : 85 12 __ STA P5 
0dcd : 20 3b 0d JSR $0d3b ; (plot.s4 + 0)
0dd0 : a5 47 __ LDA T6 + 0 
0dd2 : 85 0d __ STA P0 
0dd4 : 18 __ __ CLC
0dd5 : 69 02 __ ADC #$02
0dd7 : 85 47 __ STA T6 + 0 
0dd9 : 20 3b 0d JSR $0d3b ; (plot.s4 + 0)
0ddc : e6 46 __ INC T5 + 0 
0dde : a5 46 __ LDA T5 + 0 
0de0 : c9 0a __ CMP #$0a
0de2 : 90 cf __ BCC $0db3 ; (init_bricks.s7 + 0)
.s6:
0de4 : a5 45 __ LDA T3 + 0 
0de6 : 69 09 __ ADC #$09
0de8 : 85 45 __ STA T3 + 0 
0dea : e6 44 __ INC T2 + 0 
0dec : e6 43 __ INC T1 + 0 
0dee : a5 43 __ LDA T1 + 0 
0df0 : c9 05 __ CMP #$05
0df2 : 90 ae __ BCC $0da2 ; (init_bricks.l5 + 0)
.s3:
0df4 : 60 __ __ RTS
--------------------------------------------------------------------
init_sprites: ; init_sprites()->void
; 183, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0df5 : a9 80 __ LDA #$80
0df7 : 8d f8 07 STA $07f8 
0dfa : a9 81 __ LDA #$81
0dfc : 8d f9 07 STA $07f9 
0dff : a2 03 __ LDX #$03
0e01 : 8e 27 d0 STX $d027 
0e04 : a9 01 __ LDA #$01
0e06 : 8d 28 d0 STA $d028 
0e09 : 8d 1d d0 STA $d01d 
0e0c : a9 00 __ LDA #$00
0e0e : 8d 17 d0 STA $d017 
0e11 : 8d 1b d0 STA $d01b 
0e14 : 8d 1c d0 STA $d01c 
0e17 : 8e 15 d0 STX $d015 
0e1a : a2 3f __ LDX #$3f
.l5:
0e1c : bd 00 11 LDA $1100,x ; (paddle_shape[0] + 0)
0e1f : 9d 00 20 STA $2000,x 
0e22 : ca __ __ DEX
0e23 : 10 f7 __ BPL $0e1c ; (init_sprites.l5 + 0)
.s6:
0e25 : a2 3f __ LDX #$3f
.l7:
0e27 : bd 40 11 LDA $1140,x ; (ball_shape[0] + 0)
0e2a : 9d 40 20 STA $2040,x 
0e2d : ca __ __ DEX
0e2e : 10 f7 __ BPL $0e27 ; (init_sprites.l7 + 0)
.s3:
0e30 : 60 __ __ RTS
--------------------------------------------------------------------
reset_ball: ; reset_ball()->void
; 242, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0e31 : a9 00 __ LDA #$00
0e33 : 8d f4 10 STA $10f4 ; (paddle_x + 1)
0e36 : 8d f6 10 STA $10f6 ; (ball_x + 1)
0e39 : 8d f8 10 STA $10f8 ; (ball_y + 1)
0e3c : 8d fa 10 STA $10fa ; (ball_dx + 1)
0e3f : a9 ff __ LDA #$ff
0e41 : 8d fb 10 STA $10fb ; (ball_dy + 0)
0e44 : 8d fc 10 STA $10fc ; (ball_dy + 1)
0e47 : a9 b4 __ LDA #$b4
0e49 : 8d f5 10 STA $10f5 ; (ball_x + 0)
0e4c : a9 da __ LDA #$da
0e4e : 8d f7 10 STA $10f7 ; (ball_y + 0)
0e51 : a9 01 __ LDA #$01
0e53 : 8d f9 10 STA $10f9 ; (ball_dx + 0)
0e56 : a9 00 __ LDA #$00
0e58 : 85 0f __ STA P2 
0e5a : a9 a0 __ LDA #$a0
0e5c : 8d f3 10 STA $10f3 ; (paddle_x + 0)
0e5f : 85 0e __ STA P1 
0e61 : 20 d2 10 JSR $10d2 ; (set_sprite_pos@proxy + 0)
0e64 : e6 0d __ INC P0 
0e66 : a9 b4 __ LDA #$b4
0e68 : 85 0e __ STA P1 
0e6a : a9 da __ LDA #$da
0e6c : 85 10 __ STA P3 
--------------------------------------------------------------------
set_sprite_pos: ; set_sprite_pos(u8,i16,i16)->void
; 173, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0e6e : a6 0d __ LDX P0 ; (spr + 0)
0e70 : 8a __ __ TXA
0e71 : 0a __ __ ASL
0e72 : a8 __ __ TAY
0e73 : a5 0e __ LDA P1 ; (x + 0)
0e75 : 99 00 d0 STA $d000,y 
0e78 : a5 10 __ LDA P3 ; (y + 0)
0e7a : 99 01 d0 STA $d001,y 
0e7d : a5 0f __ LDA P2 ; (x + 1)
0e7f : 49 80 __ EOR #$80
0e81 : c9 81 __ CMP #$81
0e83 : bd 88 11 LDA $1188,x ; (bitshift[0] + 8)
0e86 : b0 07 __ BCS $0e8f ; (set_sprite_pos.s7 + 0)
.s5:
0e88 : 49 ff __ EOR #$ff
0e8a : 2d 10 d0 AND $d010 
0e8d : 90 03 __ BCC $0e92 ; (set_sprite_pos.s6 + 0)
.s7:
0e8f : 0d 10 d0 ORA $d010 
.s6:
0e92 : 8d 10 d0 STA $d010 
.s3:
0e95 : 60 __ __ RTS
--------------------------------------------------------------------
wait_vblank: ; wait_vblank()->void
; 256, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0e96 : a9 fa __ LDA #$fa
.l5:
0e98 : cd 12 d0 CMP $d012 
0e9b : d0 fb __ BNE $0e98 ; (wait_vblank.l5 + 0)
.l6:
0e9d : cd 12 d0 CMP $d012 
0ea0 : f0 fb __ BEQ $0e9d ; (wait_vblank.l6 + 0)
.s3:
0ea2 : 60 __ __ RTS
--------------------------------------------------------------------
sfx_tick: ; sfx_tick()->void
; 147, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0ea3 : ad ec 10 LDA $10ec ; (sfx_paddle_frames + 1)
0ea6 : 30 1c __ BMI $0ec4 ; (sfx_tick.s5 + 0)
.s17:
0ea8 : 0d eb 10 ORA $10eb ; (sfx_paddle_frames + 0)
0eab : f0 17 __ BEQ $0ec4 ; (sfx_tick.s5 + 0)
.s15:
0ead : ad eb 10 LDA $10eb ; (sfx_paddle_frames + 0)
0eb0 : d0 03 __ BNE $0eb5 ; (sfx_tick.s19 + 0)
.s18:
0eb2 : ce ec 10 DEC $10ec ; (sfx_paddle_frames + 1)
.s19:
0eb5 : ce eb 10 DEC $10eb ; (sfx_paddle_frames + 0)
0eb8 : d0 0a __ BNE $0ec4 ; (sfx_tick.s5 + 0)
.s20:
0eba : ad ec 10 LDA $10ec ; (sfx_paddle_frames + 1)
0ebd : d0 05 __ BNE $0ec4 ; (sfx_tick.s5 + 0)
.s16:
0ebf : a9 40 __ LDA #$40
0ec1 : 8d 04 d4 STA $d404 
.s5:
0ec4 : ad ee 10 LDA $10ee ; (sfx_brick_frames + 1)
0ec7 : 30 1c __ BMI $0ee5 ; (sfx_tick.s6 + 0)
.s14:
0ec9 : 0d ed 10 ORA $10ed ; (sfx_brick_frames + 0)
0ecc : f0 17 __ BEQ $0ee5 ; (sfx_tick.s6 + 0)
.s12:
0ece : ad ed 10 LDA $10ed ; (sfx_brick_frames + 0)
0ed1 : d0 03 __ BNE $0ed6 ; (sfx_tick.s22 + 0)
.s21:
0ed3 : ce ee 10 DEC $10ee ; (sfx_brick_frames + 1)
.s22:
0ed6 : ce ed 10 DEC $10ed ; (sfx_brick_frames + 0)
0ed9 : d0 0a __ BNE $0ee5 ; (sfx_tick.s6 + 0)
.s23:
0edb : ad ee 10 LDA $10ee ; (sfx_brick_frames + 1)
0ede : d0 05 __ BNE $0ee5 ; (sfx_tick.s6 + 0)
.s13:
0ee0 : a9 10 __ LDA #$10
0ee2 : 8d 0b d4 STA $d40b 
.s6:
0ee5 : ad f0 10 LDA $10f0 ; (sfx_lose_frames + 1)
0ee8 : 30 4d __ BMI $0f37 ; (sfx_tick.s3 + 0)
.s11:
0eea : 0d ef 10 ORA $10ef ; (sfx_lose_frames + 0)
0eed : f0 48 __ BEQ $0f37 ; (sfx_tick.s3 + 0)
.s7:
0eef : ad ef 10 LDA $10ef ; (sfx_lose_frames + 0)
0ef2 : 18 __ __ CLC
0ef3 : 69 ff __ ADC #$ff
0ef5 : 8d ef 10 STA $10ef ; (sfx_lose_frames + 0)
0ef8 : b0 03 __ BCS $0efd ; (sfx_tick.s25 + 0)
.s24:
0efa : ce f0 10 DEC $10f0 ; (sfx_lose_frames + 1)
.s25:
0efd : ad fd 10 LDA $10fd ; (lose_freq + 0)
0f00 : 38 __ __ SEC
0f01 : e9 40 __ SBC #$40
0f03 : 8d fd 10 STA $10fd ; (lose_freq + 0)
0f06 : ad fe 10 LDA $10fe ; (lose_freq + 1)
0f09 : e9 00 __ SBC #$00
0f0b : 8d fe 10 STA $10fe ; (lose_freq + 1)
0f0e : 30 04 __ BMI $0f14 ; (sfx_tick.s10 + 0)
.s26:
0f10 : c9 02 __ CMP #$02
0f12 : b0 0a __ BCS $0f1e ; (sfx_tick.s8 + 0)
.s10:
0f14 : a9 00 __ LDA #$00
0f16 : 8d fd 10 STA $10fd ; (lose_freq + 0)
0f19 : a9 02 __ LDA #$02
0f1b : 8d fe 10 STA $10fe ; (lose_freq + 1)
.s8:
0f1e : ad fd 10 LDA $10fd ; (lose_freq + 0)
0f21 : 8d 0e d4 STA $d40e 
0f24 : ad fe 10 LDA $10fe ; (lose_freq + 1)
0f27 : 8d 0f d4 STA $d40f 
0f2a : ad ef 10 LDA $10ef ; (sfx_lose_frames + 0)
0f2d : 0d f0 10 ORA $10f0 ; (sfx_lose_frames + 1)
0f30 : d0 05 __ BNE $0f37 ; (sfx_tick.s3 + 0)
.s9:
0f32 : a9 20 __ LDA #$20
0f34 : 8d 12 d4 STA $d412 
.s3:
0f37 : 60 __ __ RTS
--------------------------------------------------------------------
sfx_paddle_hit: ; sfx_paddle_hit()->void
; 125, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0f38 : a9 40 __ LDA #$40
0f3a : 8d 04 d4 STA $d404 
0f3d : a9 00 __ LDA #$00
0f3f : 8d 00 d4 STA $d400 
0f42 : 8d ec 10 STA $10ec ; (sfx_paddle_frames + 1)
0f45 : a9 1c __ LDA #$1c
0f47 : 8d 01 d4 STA $d401 
0f4a : a9 41 __ LDA #$41
0f4c : 8d 04 d4 STA $d404 
0f4f : a9 08 __ LDA #$08
0f51 : 8d eb 10 STA $10eb ; (sfx_paddle_frames + 0)
.s3:
0f54 : 60 __ __ RTS
--------------------------------------------------------------------
sfx_brick_hit: ; sfx_brick_hit(i16)->void
; 132, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0f55 : 85 0d __ STA P0 ; (row + 0)
0f57 : 0a __ __ ASL
0f58 : 18 __ __ CLC
0f59 : 65 0d __ ADC P0 ; (row + 0)
0f5b : 49 ff __ EOR #$ff
0f5d : 18 __ __ CLC
0f5e : 69 29 __ ADC #$29
0f60 : 8d 08 d4 STA $d408 
0f63 : a9 10 __ LDA #$10
0f65 : 8d 0b d4 STA $d40b 
0f68 : a9 0a __ LDA #$0a
0f6a : 8d ed 10 STA $10ed ; (sfx_brick_frames + 0)
0f6d : a9 00 __ LDA #$00
0f6f : 8d ee 10 STA $10ee ; (sfx_brick_frames + 1)
0f72 : 8d 07 d4 STA $d407 
0f75 : a9 11 __ LDA #$11
0f77 : 8d 0b d4 STA $d40b 
.s3:
0f7a : 60 __ __ RTS
--------------------------------------------------------------------
sfx_lose_life: ; sfx_lose_life()->void
; 139, "C:/projects/c64/arkanoid-dev/arkanoid/arkanoid.c"
.s4:
0f7b : a9 20 __ LDA #$20
0f7d : 8d 12 d4 STA $d412 
0f80 : a9 00 __ LDA #$00
0f82 : 8d fd 10 STA $10fd ; (lose_freq + 0)
0f85 : 8d 0e d4 STA $d40e 
0f88 : 8d f0 10 STA $10f0 ; (sfx_lose_frames + 1)
0f8b : a9 1b __ LDA #$1b
0f8d : 8d fe 10 STA $10fe ; (lose_freq + 1)
0f90 : 8d 0f d4 STA $d40f 
0f93 : a9 21 __ LDA #$21
0f95 : 8d 12 d4 STA $d412 
0f98 : a9 2d __ LDA #$2d
0f9a : 8d ef 10 STA $10ef ; (sfx_lose_frames + 0)
.s3:
0f9d : 60 __ __ RTS
--------------------------------------------------------------------
0f9e : __ __ __ BYT 59 4f 55 20 57 49 4e 21 00                      : YOU WIN!.
--------------------------------------------------------------------
0fa7 : __ __ __ BYT 47 41 4d 45 20 4f 56 45 52 00                   : GAME OVER.
--------------------------------------------------------------------
divs16: ; divs16
0fb1 : 24 1c __ BIT ACCU + 1 
0fb3 : 10 0d __ BPL $0fc2 ; (divs16 + 17)
0fb5 : 20 cc 0f JSR $0fcc ; (negaccu + 0)
0fb8 : 24 04 __ BIT WORK + 1 
0fba : 10 0d __ BPL $0fc9 ; (divs16 + 24)
0fbc : 20 da 0f JSR $0fda ; (negtmp + 0)
0fbf : 4c e8 0f JMP $0fe8 ; (divmod + 0)
0fc2 : 24 04 __ BIT WORK + 1 
0fc4 : 10 f9 __ BPL $0fbf ; (divs16 + 14)
0fc6 : 20 da 0f JSR $0fda ; (negtmp + 0)
0fc9 : 20 e8 0f JSR $0fe8 ; (divmod + 0)
--------------------------------------------------------------------
negaccu: ; negaccu
0fcc : 38 __ __ SEC
0fcd : a9 00 __ LDA #$00
0fcf : e5 1b __ SBC ACCU + 0 
0fd1 : 85 1b __ STA ACCU + 0 
0fd3 : a9 00 __ LDA #$00
0fd5 : e5 1c __ SBC ACCU + 1 
0fd7 : 85 1c __ STA ACCU + 1 
0fd9 : 60 __ __ RTS
--------------------------------------------------------------------
negtmp: ; negtmp
0fda : 38 __ __ SEC
0fdb : a9 00 __ LDA #$00
0fdd : e5 03 __ SBC WORK + 0 
0fdf : 85 03 __ STA WORK + 0 
0fe1 : a9 00 __ LDA #$00
0fe3 : e5 04 __ SBC WORK + 1 
0fe5 : 85 04 __ STA WORK + 1 
0fe7 : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
0fe8 : a5 1c __ LDA ACCU + 1 
0fea : d0 3b __ BNE $1027 ; (divmod + 63)
0fec : a5 04 __ LDA WORK + 1 
0fee : d0 1e __ BNE $100e ; (divmod + 38)
0ff0 : 85 06 __ STA WORK + 3 
0ff2 : a2 04 __ LDX #$04
0ff4 : 06 1b __ ASL ACCU + 0 
0ff6 : 2a __ __ ROL
0ff7 : c5 03 __ CMP WORK + 0 
0ff9 : 90 02 __ BCC $0ffd ; (divmod + 21)
0ffb : e5 03 __ SBC WORK + 0 
0ffd : 26 1b __ ROL ACCU + 0 
0fff : 2a __ __ ROL
1000 : c5 03 __ CMP WORK + 0 
1002 : 90 02 __ BCC $1006 ; (divmod + 30)
1004 : e5 03 __ SBC WORK + 0 
1006 : 26 1b __ ROL ACCU + 0 
1008 : ca __ __ DEX
1009 : d0 eb __ BNE $0ff6 ; (divmod + 14)
100b : 85 05 __ STA WORK + 2 
100d : 60 __ __ RTS
100e : a5 1b __ LDA ACCU + 0 
1010 : 85 05 __ STA WORK + 2 
1012 : a5 1c __ LDA ACCU + 1 
1014 : 85 06 __ STA WORK + 3 
1016 : a9 00 __ LDA #$00
1018 : 85 1b __ STA ACCU + 0 
101a : 85 1c __ STA ACCU + 1 
101c : 60 __ __ RTS
101d : 85 03 __ STA WORK + 0 
101f : a9 00 __ LDA #$00
1021 : 85 04 __ STA WORK + 1 
1023 : a5 1c __ LDA ACCU + 1 
1025 : f0 c9 __ BEQ $0ff0 ; (divmod + 8)
1027 : a5 04 __ LDA WORK + 1 
1029 : d0 1f __ BNE $104a ; (divmod + 98)
102b : a5 03 __ LDA WORK + 0 
102d : 30 1b __ BMI $104a ; (divmod + 98)
102f : a9 00 __ LDA #$00
1031 : 85 06 __ STA WORK + 3 
1033 : a2 10 __ LDX #$10
1035 : 06 1b __ ASL ACCU + 0 
1037 : 26 1c __ ROL ACCU + 1 
1039 : 2a __ __ ROL
103a : c5 03 __ CMP WORK + 0 
103c : 90 02 __ BCC $1040 ; (divmod + 88)
103e : e5 03 __ SBC WORK + 0 
1040 : 26 1b __ ROL ACCU + 0 
1042 : 26 1c __ ROL ACCU + 1 
1044 : ca __ __ DEX
1045 : d0 f2 __ BNE $1039 ; (divmod + 81)
1047 : 85 05 __ STA WORK + 2 
1049 : 60 __ __ RTS
104a : a9 00 __ LDA #$00
104c : 85 05 __ STA WORK + 2 
104e : 85 06 __ STA WORK + 3 
1050 : a0 10 __ LDY #$10
1052 : 18 __ __ CLC
1053 : 26 1b __ ROL ACCU + 0 
1055 : 26 1c __ ROL ACCU + 1 
1057 : 26 05 __ ROL WORK + 2 
1059 : 26 06 __ ROL WORK + 3 
105b : 38 __ __ SEC
105c : a5 05 __ LDA WORK + 2 
105e : e5 03 __ SBC WORK + 0 
1060 : aa __ __ TAX
1061 : a5 06 __ LDA WORK + 3 
1063 : e5 04 __ SBC WORK + 1 
1065 : 90 04 __ BCC $106b ; (divmod + 131)
1067 : 86 05 __ STX WORK + 2 
1069 : 85 06 __ STA WORK + 3 
106b : 88 __ __ DEY
106c : d0 e5 __ BNE $1053 ; (divmod + 107)
106e : 26 1b __ ROL ACCU + 0 
1070 : 26 1c __ ROL ACCU + 1 
1072 : 60 __ __ RTS
--------------------------------------------------------------------
mods16: ; mods16
1073 : 24 1c __ BIT ACCU + 1 
1075 : 10 10 __ BPL $1087 ; (mods16 + 20)
1077 : 20 cc 0f JSR $0fcc ; (negaccu + 0)
107a : 24 04 __ BIT WORK + 1 
107c : 10 03 __ BPL $1081 ; (mods16 + 14)
107e : 20 da 0f JSR $0fda ; (negtmp + 0)
1081 : 20 e8 0f JSR $0fe8 ; (divmod + 0)
1084 : 4c bc 10 JMP $10bc ; (negtmpb + 0)
1087 : 24 04 __ BIT WORK + 1 
1089 : 10 03 __ BPL $108e ; (mods16 + 27)
108b : 20 da 0f JSR $0fda ; (negtmp + 0)
108e : 4c e8 0f JMP $0fe8 ; (divmod + 0)
1091 : 60 __ __ RTS
--------------------------------------------------------------------
negtmpb: ; negtmpb
10bc : 38 __ __ SEC
10bd : a9 00 __ LDA #$00
10bf : e5 05 __ SBC WORK + 2 
10c1 : 85 05 __ STA WORK + 2 
10c3 : a9 00 __ LDA #$00
10c5 : e5 06 __ SBC WORK + 3 
10c7 : 85 06 __ STA WORK + 3 
10c9 : 60 __ __ RTS
--------------------------------------------------------------------
__multab10L:
10ca : __ __ __ BYT 00 0a 14 1e 28 32 3c 46                         : ....(2<F
--------------------------------------------------------------------
set_sprite_pos@proxy: ; set_sprite_pos@proxy
10d2 : a9 00 __ LDA #$00
10d4 : 85 0d __ STA P0 
10d6 : a9 e2 __ LDA #$e2
10d8 : 85 10 __ STA P3 
10da : a9 00 __ LDA #$00
10dc : 85 11 __ STA P4 
10de : 4c 6e 0e JMP $0e6e ; (set_sprite_pos.s4 + 0)
--------------------------------------------------------------------
spentry:
10e1 : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
row_colors:
10e2 : __ __ __ BYT 02 08 07 05 0e                                  : .....
--------------------------------------------------------------------
score:
10e7 : __ __ __ BSS	2
--------------------------------------------------------------------
lives:
10e9 : __ __ __ BSS	2
--------------------------------------------------------------------
sfx_paddle_frames:
10eb : __ __ __ BSS	2
--------------------------------------------------------------------
sfx_brick_frames:
10ed : __ __ __ BSS	2
--------------------------------------------------------------------
sfx_lose_frames:
10ef : __ __ __ BSS	2
--------------------------------------------------------------------
bricks_left:
10f1 : __ __ __ BSS	2
--------------------------------------------------------------------
paddle_x:
10f3 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_x:
10f5 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_y:
10f7 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_dx:
10f9 : __ __ __ BSS	2
--------------------------------------------------------------------
ball_dy:
10fb : __ __ __ BSS	2
--------------------------------------------------------------------
lose_freq:
10fd : __ __ __ BSS	2
--------------------------------------------------------------------
paddle_shape:
1100 : __ __ __ BYT ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff : ................
1110 : __ __ __ BYT ff ff 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
1120 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
1130 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
--------------------------------------------------------------------
ball_shape:
1140 : __ __ __ BYT 3c 00 00 7e 00 00 ff 00 00 ff 00 00 ff 00 00 ff : <..~............
1150 : __ __ __ BYT 00 00 7e 00 00 3c 00 00 00 00 00 00 00 00 00 00 : ..~..<..........
1160 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
1170 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
--------------------------------------------------------------------
bitshift:
1180 : __ __ __ BYT 00 00 00 00 00 00 00 00 01 02 04 08 10 20 40 80 : ............. @.
1190 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
11a0 : __ __ __ BYT 80 40 20 10 08 04 02 01 00 00 00 00 00 00 00 00 : .@ .............
11b0 : __ __ __ BYT 00 00 00 00 00 00 00 00                         : ........
--------------------------------------------------------------------
bricks:
11b8 : __ __ __ BSS	50
