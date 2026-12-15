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
080e : 8e f0 22 STX $22f0 ; (spentry + 0)
0811 : a2 23 __ LDX #$23
0813 : a0 34 __ LDY #$34
0815 : a9 00 __ LDA #$00
0817 : 85 19 __ STA IP + 0 
0819 : 86 1a __ STX IP + 1 
081b : e0 31 __ CPX #$31
081d : f0 0b __ BEQ $082a ; (startup + 41)
081f : 91 19 __ STA (IP + 0),y 
0821 : c8 __ __ INY
0822 : d0 fb __ BNE $081f ; (startup + 30)
0824 : e8 __ __ INX
0825 : d0 f2 __ BNE $0819 ; (startup + 24)
0827 : 91 19 __ STA (IP + 0),y 
0829 : c8 __ __ INY
082a : c0 94 __ CPY #$94
082c : d0 f9 __ BNE $0827 ; (startup + 38)
082e : a9 00 __ LDA #$00
0830 : a2 f7 __ LDX #$f7
0832 : d0 03 __ BNE $0837 ; (startup + 54)
0834 : 95 00 __ STA $00,x 
0836 : e8 __ __ INX
0837 : e0 f7 __ CPX #$f7
0839 : d0 f9 __ BNE $0834 ; (startup + 51)
083b : a9 4b __ LDA #$4b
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
; 452, "C:/projects/c64-dev/xonix-dev/xonix/xonix.c"
.s1:
0880 : a2 09 __ LDX #$09
0882 : b5 53 __ LDA T0 + 0,x 
0884 : 9d 4d 9f STA $9f4d,x ; (main@stack + 0)
0887 : ca __ __ DEX
0888 : 10 f8 __ BPL $0882 ; (main.s1 + 2)
.s4:
088a : a9 5c __ LDA #$5c
088c : 8d fe 9f STA $9ffe ; (sstack + 8)
088f : a9 9f __ LDA #$9f
0891 : 8d ff 9f STA $9fff ; (sstack + 9)
0894 : 20 a1 0b JSR $0ba1 ; (start_round.s1 + 0)
0897 : ad 5c 9f LDA $9f5c ; (game.quit + 0)
089a : f0 03 __ BEQ $089f ; (main.l6 + 0)
089c : 4c 2b 0b JMP $0b2b ; (main.s83 + 0)
.l6:
089f : 20 f2 18 JSR $18f2 ; (kbhit.s4 + 0)
08a2 : aa __ __ TAX
08a3 : f0 61 __ BEQ $0906 ; (main.s7 + 0)
.s58:
08a5 : 20 f9 18 JSR $18f9 ; (getch.l4 + 0)
08a8 : c9 71 __ CMP #$71
08aa : f0 04 __ BEQ $08b0 ; (main.s82 + 0)
.s59:
08ac : c9 51 __ CMP #$51
08ae : d0 07 __ BNE $08b7 ; (main.s60 + 0)
.s82:
08b0 : a9 01 __ LDA #$01
08b2 : 8d 5c 9f STA $9f5c ; (game.quit + 0)
08b5 : d0 4f __ BNE $0906 ; (main.s7 + 0)
.s60:
08b7 : aa __ __ TAX
08b8 : ad 5d 9f LDA $9f5d ; (game.game_over + 0)
08bb : f0 03 __ BEQ $08c0 ; (main.s61 + 0)
08bd : 4c 89 0b JMP $0b89 ; (main.s79 + 0)
.s61:
08c0 : ad 5e 9f LDA $9f5e ; (game.stage_cleared + 0)
08c3 : d0 f8 __ BNE $08bd ; (main.s60 + 6)
.s62:
08c5 : e0 61 __ CPX #$61
08c7 : d0 03 __ BNE $08cc ; (main.s63 + 0)
08c9 : 4c 7c 0b JMP $0b7c ; (main.s78 + 0)
.s63:
08cc : 8a __ __ TXA
08cd : e0 61 __ CPX #$61
08cf : b0 03 __ BCS $08d4 ; (main.s64 + 0)
08d1 : 4c 68 0b JMP $0b68 ; (main.s73 + 0)
.s64:
08d4 : c9 73 __ CMP #$73
08d6 : d0 1a __ BNE $08f2 ; (main.s65 + 0)
.s72:
08d8 : a9 00 __ LDA #$00
08da : 85 0f __ STA P2 
08dc : 85 10 __ STA P3 
08de : 85 12 __ STA P5 
08e0 : a9 01 __ LDA #$01
08e2 : 85 11 __ STA P4 
.s68:
08e4 : a9 5c __ LDA #$5c
08e6 : 85 0d __ STA P0 
08e8 : a9 9f __ LDA #$9f
08ea : 85 0e __ STA P1 
08ec : 20 06 19 JSR $1906 ; (set_direction.s4 + 0)
08ef : 4c 06 09 JMP $0906 ; (main.s7 + 0)
.s65:
08f2 : b0 03 __ BCS $08f7 ; (main.s66 + 0)
08f4 : 4c 55 0b JMP $0b55 ; (main.s69 + 0)
.s66:
08f7 : c9 77 __ CMP #$77
08f9 : d0 0b __ BNE $0906 ; (main.s7 + 0)
.s67:
08fb : a9 00 __ LDA #$00
08fd : 85 0f __ STA P2 
08ff : 85 10 __ STA P3 
0901 : a9 ff __ LDA #$ff
0903 : 4c 4e 0b JMP $0b4e ; (main.s87 + 0)
.s7:
0906 : 20 fa 0c JSR $0cfa ; (clock.s4 + 0)
0909 : ad 5d 9f LDA $9f5d ; (game.game_over + 0)
090c : f0 03 __ BEQ $0911 ; (main.s8 + 0)
090e : 4c 41 0b JMP $0b41 ; (main.s5 + 0)
.s8:
0911 : ad 5e 9f LDA $9f5e ; (game.stage_cleared + 0)
0914 : d0 f8 __ BNE $090e ; (main.s7 + 8)
.s9:
0916 : a5 1b __ LDA ACCU + 0 
0918 : 85 56 __ STA T1 + 0 
091a : 38 __ __ SEC
091b : ed 5f 9f SBC $9f5f ; (game.last_step + 0)
091e : a8 __ __ TAY
091f : a5 1c __ LDA ACCU + 1 
0921 : 85 57 __ STA T1 + 1 
0923 : ed 60 9f SBC $9f60 ; (game.last_step + 1)
0926 : 85 54 __ STA T0 + 1 
0928 : a5 1d __ LDA ACCU + 2 
092a : 85 58 __ STA T1 + 2 
092c : ed 61 9f SBC $9f61 ; (game.last_step + 2)
092f : 85 55 __ STA T0 + 2 
0931 : a6 1e __ LDX ACCU + 3 
0933 : 86 59 __ STX T1 + 3 
0935 : 8a __ __ TXA
0936 : ed 62 9f SBC $9f62 ; (game.last_step + 3)
0939 : 30 3a __ BMI $0975 ; (main.s10 + 0)
.s54:
093b : d0 0c __ BNE $0949 ; (main.s23 + 0)
.s55:
093d : a5 55 __ LDA T0 + 2 
093f : d0 08 __ BNE $0949 ; (main.s23 + 0)
.s56:
0941 : a5 54 __ LDA T0 + 1 
0943 : d0 04 __ BNE $0949 ; (main.s23 + 0)
.s57:
0945 : c0 06 __ CPY #$06
0947 : 90 2c __ BCC $0975 ; (main.s10 + 0)
.s23:
0949 : 8e 62 9f STX $9f62 ; (game.last_step + 3)
094c : a5 1b __ LDA ACCU + 0 
094e : 8d 5f 9f STA $9f5f ; (game.last_step + 0)
0951 : a5 1c __ LDA ACCU + 1 
0953 : 8d 60 9f STA $9f60 ; (game.last_step + 1)
0956 : a5 1d __ LDA ACCU + 2 
0958 : 8d 61 9f STA $9f61 ; (game.last_step + 2)
095b : ad 6c 9f LDA $9f6c ; (game.player.vx + 0)
095e : 85 53 __ STA T0 + 0 
0960 : ad 6d 9f LDA $9f6d ; (game.player.vx + 1)
0963 : 85 54 __ STA T0 + 1 
0965 : 05 53 __ ORA T0 + 0 
0967 : d0 11 __ BNE $097a ; (main.s24 + 0)
.s53:
0969 : 85 53 __ STA T0 + 0 
096b : 85 54 __ STA T0 + 1 
096d : ad 6f 9f LDA $9f6f ; (game.player.vy + 1)
0970 : 0d 6e 9f ORA $9f6e ; (game.player.vy + 0)
0973 : d0 05 __ BNE $097a ; (main.s24 + 0)
.s10:
0975 : a2 00 __ LDX #$00
0977 : 4c b5 0a JMP $0ab5 ; (main.s11 + 0)
.s24:
097a : ad 6e 9f LDA $9f6e ; (game.player.vy + 0)
097d : 18 __ __ CLC
097e : 6d 6a 9f ADC $9f6a ; (game.player.y + 0)
0981 : 85 5a __ STA T5 + 0 
0983 : ad 6f 9f LDA $9f6f ; (game.player.vy + 1)
0986 : 6d 6b 9f ADC $9f6b ; (game.player.y + 1)
0989 : aa __ __ TAX
098a : ad 68 9f LDA $9f68 ; (game.player.x + 0)
098d : 18 __ __ CLC
098e : 65 53 __ ADC T0 + 0 
0990 : 85 5b __ STA T6 + 0 
0992 : ad 69 9f LDA $9f69 ; (game.player.x + 1)
0995 : 65 54 __ ADC T0 + 1 
0997 : 10 08 __ BPL $09a1 ; (main.s25 + 0)
.s52:
0999 : a9 00 __ LDA #$00
.s85:
099b : 85 5b __ STA T6 + 0 
099d : a0 00 __ LDY #$00
099f : f0 0d __ BEQ $09ae ; (main.s26 + 0)
.s25:
09a1 : a8 __ __ TAY
09a2 : d0 06 __ BNE $09aa ; (main.s50 + 0)
.s51:
09a4 : a5 5b __ LDA T6 + 0 
09a6 : c9 28 __ CMP #$28
09a8 : 90 04 __ BCC $09ae ; (main.s26 + 0)
.s50:
09aa : a9 27 __ LDA #$27
09ac : d0 ed __ BNE $099b ; (main.s85 + 0)
.s26:
09ae : 8a __ __ TXA
09af : 10 08 __ BPL $09b9 ; (main.s27 + 0)
.s49:
09b1 : a9 00 __ LDA #$00
.s86:
09b3 : 85 5a __ STA T5 + 0 
09b5 : a2 00 __ LDX #$00
09b7 : f0 0c __ BEQ $09c5 ; (main.s28 + 0)
.s27:
09b9 : d0 06 __ BNE $09c1 ; (main.s47 + 0)
.s48:
09bb : a5 5a __ LDA T5 + 0 
09bd : c9 17 __ CMP #$17
09bf : 90 04 __ BCC $09c5 ; (main.s28 + 0)
.s47:
09c1 : a9 16 __ LDA #$16
09c3 : d0 ee __ BNE $09b3 ; (main.s86 + 0)
.s28:
09c5 : cc 69 9f CPY $9f69 ; (game.player.x + 1)
09c8 : d0 16 __ BNE $09e0 ; (main.s90 + 0)
.s46:
09ca : a5 5b __ LDA T6 + 0 
09cc : cd 68 9f CMP $9f68 ; (game.player.x + 0)
09cf : f0 03 __ BEQ $09d4 ; (main.s44 + 0)
09d1 : 4c 49 0b JMP $0b49 ; (main.s91 + 0)
.s44:
09d4 : ec 6b 9f CPX $9f6b ; (game.player.y + 1)
09d7 : d0 f8 __ BNE $09d1 ; (main.s46 + 7)
.s45:
09d9 : a5 5a __ LDA T5 + 0 
09db : cd 6a 9f CMP $9f6a ; (game.player.y + 0)
09de : f0 95 __ BEQ $0975 ; (main.s10 + 0)
.s90:
09e0 : 0a __ __ ASL
09e1 : 0a __ __ ASL
09e2 : 65 5a __ ADC T5 + 0 
09e4 : 0a __ __ ASL
09e5 : 0a __ __ ASL
09e6 : 85 53 __ STA T0 + 0 
09e8 : a9 00 __ LDA #$00
09ea : 2a __ __ ROL
09eb : 06 53 __ ASL T0 + 0 
09ed : 2a __ __ ROL
09ee : aa __ __ TAX
09ef : a9 34 __ LDA #$34
09f1 : 65 53 __ ADC T0 + 0 
09f3 : 85 53 __ STA T0 + 0 
09f5 : 8a __ __ TXA
09f6 : 69 23 __ ADC #$23
09f8 : 85 54 __ STA T0 + 1 
09fa : a4 5b __ LDY T6 + 0 
09fc : b1 53 __ LDA (T0 + 0),y 
09fe : c9 02 __ CMP #$02
0a00 : d0 08 __ BNE $0a0a ; (main.s29 + 0)
.s43:
0a02 : a9 01 __ LDA #$01
0a04 : 8d 5d 9f STA $9f5d ; (game.game_over + 0)
0a07 : 4c 18 0b JMP $0b18 ; (main.s17 + 0)
.s29:
0a0a : 85 5c __ STA T7 + 0 
0a0c : ad 6a 9f LDA $9f6a ; (game.player.y + 0)
0a0f : 85 0e __ STA P1 
0a11 : 0a __ __ ASL
0a12 : 0a __ __ ASL
0a13 : 65 0e __ ADC P1 
0a15 : 0a __ __ ASL
0a16 : 0a __ __ ASL
0a17 : 85 43 __ STA T2 + 0 
0a19 : a9 00 __ LDA #$00
0a1b : 2a __ __ ROL
0a1c : 06 43 __ ASL T2 + 0 
0a1e : 2a __ __ ROL
0a1f : aa __ __ TAX
0a20 : a9 34 __ LDA #$34
0a22 : 65 43 __ ADC T2 + 0 
0a24 : 85 53 __ STA T0 + 0 
0a26 : 8a __ __ TXA
0a27 : 69 23 __ ADC #$23
0a29 : 85 54 __ STA T0 + 1 
0a2b : ac 68 9f LDY $9f68 ; (game.player.x + 0)
0a2e : ad 70 9f LDA $9f70 ; (game.player.drawing_trail + 0)
0a31 : f0 0e __ BEQ $0a41 ; (main.s30 + 0)
.s42:
0a33 : a9 02 __ LDA #$02
0a35 : 91 53 __ STA (T0 + 0),y 
0a37 : a6 0e __ LDX P1 
0a39 : 18 __ __ CLC
0a3a : 20 f0 ff JSR $fff0 
0a3d : a9 2b __ LDA #$2b
0a3f : d0 23 __ BNE $0a64 ; (main.s84 + 0)
.s30:
0a41 : b1 53 __ LDA (T0 + 0),y 
0a43 : c9 02 __ CMP #$02
0a45 : d0 0f __ BNE $0a56 ; (main.s31 + 0)
.s41:
0a47 : a9 2b __ LDA #$2b
.s32:
0a49 : 85 53 __ STA T0 + 0 
0a4b : a6 0e __ LDX P1 
0a4d : 18 __ __ CLC
0a4e : 20 f0 ff JSR $fff0 
0a51 : a5 53 __ LDA T0 + 0 
0a53 : 4c 64 0a JMP $0a64 ; (main.s84 + 0)
.s31:
0a56 : b0 08 __ BCS $0a60 ; (main.s88 + 0)
.s40:
0a58 : c9 00 __ CMP #$00
0a5a : f0 04 __ BEQ $0a60 ; (main.s88 + 0)
.s89:
0a5c : a9 23 __ LDA #$23
0a5e : b0 e9 __ BCS $0a49 ; (main.s32 + 0)
.s88:
0a60 : a9 20 __ LDA #$20
0a62 : b0 e5 __ BCS $0a49 ; (main.s32 + 0)
.s84:
0a64 : 20 05 0e JSR $0e05 ; (putpch.s4 + 0)
0a67 : a5 5b __ LDA T6 + 0 
0a69 : 8d 68 9f STA $9f68 ; (game.player.x + 0)
0a6c : a9 00 __ LDA #$00
0a6e : 8d 69 9f STA $9f69 ; (game.player.x + 1)
0a71 : 8d 6b 9f STA $9f6b ; (game.player.y + 1)
0a74 : a5 5a __ LDA T5 + 0 
0a76 : 8d 6a 9f STA $9f6a ; (game.player.y + 0)
0a79 : a9 01 __ LDA #$01
0a7b : c5 5c __ CMP T7 + 0 
0a7d : f0 06 __ BEQ $0a85 ; (main.s38 + 0)
.s33:
0a7f : 8d 70 9f STA $9f70 ; (game.player.drawing_trail + 0)
0a82 : 4c 9a 0a JMP $0a9a ; (main.s34 + 0)
.s38:
0a85 : ad 70 9f LDA $9f70 ; (game.player.drawing_trail + 0)
0a88 : f0 10 __ BEQ $0a9a ; (main.s34 + 0)
.s39:
0a8a : a9 5c __ LDA #$5c
0a8c : 85 11 __ STA P4 
0a8e : a9 00 __ LDA #$00
0a90 : 8d 70 9f STA $9f70 ; (game.player.drawing_trail + 0)
0a93 : a9 9f __ LDA #$9f
0a95 : 85 12 __ STA P5 
0a97 : 20 62 19 JSR $1962 ; (capture_territory.s4 + 0)
.s34:
0a9a : ad 5d 9f LDA $9f5d ; (game.game_over + 0)
0a9d : d0 14 __ BNE $0ab3 ; (main.s37 + 0)
.s35:
0a9f : ad 5e 9f LDA $9f5e ; (game.stage_cleared + 0)
0aa2 : d0 0f __ BNE $0ab3 ; (main.s37 + 0)
.s36:
0aa4 : ae 6a 9f LDX $9f6a ; (game.player.y + 0)
0aa7 : ac 68 9f LDY $9f68 ; (game.player.x + 0)
0aaa : 18 __ __ CLC
0aab : 20 f0 ff JSR $fff0 
0aae : a9 58 __ LDA #$58
0ab0 : 20 05 0e JSR $0e05 ; (putpch.s4 + 0)
.s37:
0ab3 : a2 01 __ LDX #$01
.s11:
0ab5 : ad 5d 9f LDA $9f5d ; (game.game_over + 0)
0ab8 : d0 51 __ BNE $0b0b ; (main.s14 + 0)
.s12:
0aba : ad 5e 9f LDA $9f5e ; (game.stage_cleared + 0)
0abd : d0 4c __ BNE $0b0b ; (main.s14 + 0)
.s13:
0abf : 38 __ __ SEC
0ac0 : a5 56 __ LDA T1 + 0 
0ac2 : ed 63 9f SBC $9f63 ; (game.last_enemy_step + 0)
0ac5 : a8 __ __ TAY
0ac6 : a5 57 __ LDA T1 + 1 
0ac8 : ed 64 9f SBC $9f64 ; (game.last_enemy_step + 1)
0acb : 85 54 __ STA T0 + 1 
0acd : a5 58 __ LDA T1 + 2 
0acf : ed 65 9f SBC $9f65 ; (game.last_enemy_step + 2)
0ad2 : 85 55 __ STA T0 + 2 
0ad4 : a5 59 __ LDA T1 + 3 
0ad6 : ed 66 9f SBC $9f66 ; (game.last_enemy_step + 3)
0ad9 : 30 30 __ BMI $0b0b ; (main.s14 + 0)
.s19:
0adb : d0 0c __ BNE $0ae9 ; (main.s18 + 0)
.s20:
0add : a5 55 __ LDA T0 + 2 
0adf : d0 08 __ BNE $0ae9 ; (main.s18 + 0)
.s21:
0ae1 : a5 54 __ LDA T0 + 1 
0ae3 : d0 04 __ BNE $0ae9 ; (main.s18 + 0)
.s22:
0ae5 : c0 0c __ CPY #$0c
0ae7 : 90 22 __ BCC $0b0b ; (main.s14 + 0)
.s18:
0ae9 : a5 56 __ LDA T1 + 0 
0aeb : 8d 63 9f STA $9f63 ; (game.last_enemy_step + 0)
0aee : a9 5c __ LDA #$5c
0af0 : 85 11 __ STA P4 
0af2 : a9 9f __ LDA #$9f
0af4 : 85 12 __ STA P5 
0af6 : a5 57 __ LDA T1 + 1 
0af8 : 8d 64 9f STA $9f64 ; (game.last_enemy_step + 1)
0afb : a5 58 __ LDA T1 + 2 
0afd : 8d 65 9f STA $9f65 ; (game.last_enemy_step + 2)
0b00 : a5 59 __ LDA T1 + 3 
0b02 : 8d 66 9f STA $9f66 ; (game.last_enemy_step + 3)
0b05 : 20 3f 1b JSR $1b3f ; (step_enemies.s4 + 0)
0b08 : 4c 18 0b JMP $0b18 ; (main.s17 + 0)
.s14:
0b0b : 8a __ __ TXA
0b0c : d0 0a __ BNE $0b18 ; (main.s17 + 0)
.s15:
0b0e : ad 5d 9f LDA $9f5d ; (game.game_over + 0)
0b11 : d0 05 __ BNE $0b18 ; (main.s17 + 0)
.s16:
0b13 : ad 5e 9f LDA $9f5e ; (game.stage_cleared + 0)
0b16 : f0 29 __ BEQ $0b41 ; (main.s5 + 0)
.s17:
0b18 : a9 5c __ LDA #$5c
0b1a : 85 16 __ STA P9 
0b1c : a9 9f __ LDA #$9f
0b1e : 85 17 __ STA P10 
0b20 : 20 22 0e JSR $0e22 ; (draw_hud.s4 + 0)
0b23 : ad 5c 9f LDA $9f5c ; (game.quit + 0)
0b26 : d0 03 __ BNE $0b2b ; (main.s83 + 0)
0b28 : 4c 9f 08 JMP $089f ; (main.l6 + 0)
.s83:
0b2b : a9 93 __ LDA #$93
0b2d : 20 d2 ff JSR $ffd2 
0b30 : a9 00 __ LDA #$00
0b32 : 85 1b __ STA ACCU + 0 
0b34 : 85 1c __ STA ACCU + 1 
.s3:
0b36 : a2 09 __ LDX #$09
0b38 : bd 4d 9f LDA $9f4d,x ; (main@stack + 0)
0b3b : 95 53 __ STA T0 + 0,x 
0b3d : ca __ __ DEX
0b3e : 10 f8 __ BPL $0b38 ; (main.s3 + 2)
0b40 : 60 __ __ RTS
.s5:
0b41 : ad 5c 9f LDA $9f5c ; (game.quit + 0)
0b44 : d0 e5 __ BNE $0b2b ; (main.s83 + 0)
0b46 : 4c 9f 08 JMP $089f ; (main.l6 + 0)
.s91:
0b49 : a5 5a __ LDA T5 + 0 
0b4b : 4c e0 09 JMP $09e0 ; (main.s90 + 0)
.s87:
0b4e : 85 11 __ STA P4 
0b50 : 85 12 __ STA P5 
0b52 : 4c e4 08 JMP $08e4 ; (main.s68 + 0)
.s69:
0b55 : c9 64 __ CMP #$64
0b57 : f0 03 __ BEQ $0b5c ; (main.s70 + 0)
0b59 : 4c 06 09 JMP $0906 ; (main.s7 + 0)
.s70:
0b5c : a9 01 __ LDA #$01
0b5e : 85 0f __ STA P2 
0b60 : a9 00 __ LDA #$00
.s71:
0b62 : 85 10 __ STA P3 
0b64 : a9 00 __ LDA #$00
0b66 : f0 e6 __ BEQ $0b4e ; (main.s87 + 0)
.s73:
0b68 : c9 53 __ CMP #$53
0b6a : d0 03 __ BNE $0b6f ; (main.s74 + 0)
0b6c : 4c d8 08 JMP $08d8 ; (main.s72 + 0)
.s74:
0b6f : 90 07 __ BCC $0b78 ; (main.s76 + 0)
.s75:
0b71 : c9 57 __ CMP #$57
0b73 : d0 e4 __ BNE $0b59 ; (main.s69 + 4)
0b75 : 4c fb 08 JMP $08fb ; (main.s67 + 0)
.s76:
0b78 : c9 41 __ CMP #$41
0b7a : d0 06 __ BNE $0b82 ; (main.s77 + 0)
.s78:
0b7c : a9 ff __ LDA #$ff
0b7e : 85 0f __ STA P2 
0b80 : d0 e0 __ BNE $0b62 ; (main.s71 + 0)
.s77:
0b82 : c9 44 __ CMP #$44
0b84 : f0 d6 __ BEQ $0b5c ; (main.s70 + 0)
0b86 : 4c 06 09 JMP $0906 ; (main.s7 + 0)
.s79:
0b89 : e0 72 __ CPX #$72
0b8b : f0 04 __ BEQ $0b91 ; (main.s81 + 0)
.s80:
0b8d : e0 52 __ CPX #$52
0b8f : d0 f5 __ BNE $0b86 ; (main.s77 + 4)
.s81:
0b91 : a9 5c __ LDA #$5c
0b93 : 8d fe 9f STA $9ffe ; (sstack + 8)
0b96 : a9 9f __ LDA #$9f
0b98 : 8d ff 9f STA $9fff ; (sstack + 9)
0b9b : 20 a1 0b JSR $0ba1 ; (start_round.s1 + 0)
0b9e : 4c 06 09 JMP $0906 ; (main.s7 + 0)
--------------------------------------------------------------------
start_round: ; start_round(struct S#580*)->void
; 262, "C:/projects/c64-dev/xonix-dev/xonix/xonix.c"
.s1:
0ba1 : a5 53 __ LDA T1 + 0 
0ba3 : 8d 9e 9f STA $9f9e ; (start_round@stack + 0)
0ba6 : a5 54 __ LDA T1 + 1 
0ba8 : 8d 9f 9f STA $9f9f ; (start_round@stack + 1)
0bab : a5 55 __ LDA T3 + 0 
0bad : 8d a0 9f STA $9fa0 ; (start_round@stack + 2)
.s4:
0bb0 : ad fe 9f LDA $9ffe ; (sstack + 8)
0bb3 : 85 53 __ STA T1 + 0 
0bb5 : ad ff 9f LDA $9fff ; (sstack + 9)
0bb8 : 85 54 __ STA T1 + 1 
0bba : a9 00 __ LDA #$00
0bbc : a8 __ __ TAY
0bbd : 91 53 __ STA (T1 + 0),y 
0bbf : c8 __ __ INY
0bc0 : 91 53 __ STA (T1 + 0),y 
0bc2 : c8 __ __ INY
0bc3 : 91 53 __ STA (T1 + 0),y 
0bc5 : 20 fa 0c JSR $0cfa ; (clock.s4 + 0)
0bc8 : a5 1b __ LDA ACCU + 0 
0bca : a0 03 __ LDY #$03
0bcc : 91 53 __ STA (T1 + 0),y 
0bce : a5 1c __ LDA ACCU + 1 
0bd0 : c8 __ __ INY
0bd1 : 91 53 __ STA (T1 + 0),y 
0bd3 : a5 1d __ LDA ACCU + 2 
0bd5 : c8 __ __ INY
0bd6 : 91 53 __ STA (T1 + 0),y 
0bd8 : a5 1e __ LDA ACCU + 3 
0bda : c8 __ __ INY
0bdb : 91 53 __ STA (T1 + 0),y 
0bdd : a5 1b __ LDA ACCU + 0 
0bdf : c8 __ __ INY
0be0 : 91 53 __ STA (T1 + 0),y 
0be2 : a5 1c __ LDA ACCU + 1 
0be4 : c8 __ __ INY
0be5 : 91 53 __ STA (T1 + 0),y 
0be7 : a5 1d __ LDA ACCU + 2 
0be9 : c8 __ __ INY
0bea : 91 53 __ STA (T1 + 0),y 
0bec : a5 1e __ LDA ACCU + 3 
0bee : c8 __ __ INY
0bef : 91 53 __ STA (T1 + 0),y 
0bf1 : a9 00 __ LDA #$00
0bf3 : a0 0c __ LDY #$0c
0bf5 : 91 53 __ STA (T1 + 0),y 
0bf7 : c8 __ __ INY
0bf8 : 91 53 __ STA (T1 + 0),y 
0bfa : c8 __ __ INY
0bfb : 91 53 __ STA (T1 + 0),y 
0bfd : c8 __ __ INY
0bfe : 91 53 __ STA (T1 + 0),y 
0c00 : c8 __ __ INY
0c01 : 91 53 __ STA (T1 + 0),y 
0c03 : c8 __ __ INY
0c04 : 91 53 __ STA (T1 + 0),y 
0c06 : c8 __ __ INY
0c07 : 91 53 __ STA (T1 + 0),y 
0c09 : c8 __ __ INY
0c0a : 91 53 __ STA (T1 + 0),y 
0c0c : c8 __ __ INY
0c0d : 91 53 __ STA (T1 + 0),y 
0c0f : a9 93 __ LDA #$93
0c11 : 20 d2 ff JSR $ffd2 
0c14 : a9 34 __ LDA #$34
0c16 : 85 43 __ STA T0 + 0 
0c18 : a9 23 __ LDA #$23
0c1a : 85 44 __ STA T0 + 1 
0c1c : a9 00 __ LDA #$00
0c1e : 85 53 __ STA T1 + 0 
0c20 : a9 01 __ LDA #$01
0c22 : a2 27 __ LDX #$27
.l14:
0c24 : 9d 34 23 STA $2334,x ; (grid[0][0] + 0)
0c27 : ca __ __ DEX
0c28 : 10 fa __ BPL $0c24 ; (start_round.l14 + 0)
.l5:
0c2a : e6 53 __ INC T1 + 0 
0c2c : a5 53 __ LDA T1 + 0 
0c2e : c9 17 __ CMP #$17
0c30 : b0 03 __ BCS $0c35 ; (start_round.s6 + 0)
0c32 : 4c bb 0c JMP $0cbb ; (start_round.s8 + 0)
.s6:
0c35 : ad fe 9f LDA $9ffe ; (sstack + 8)
0c38 : 85 55 __ STA T3 + 0 
0c3a : 69 14 __ ADC #$14
0c3c : 85 53 __ STA T1 + 0 
0c3e : ad ff 9f LDA $9fff ; (sstack + 9)
0c41 : 85 0e __ STA P1 
0c43 : 69 00 __ ADC #$00
0c45 : 85 54 __ STA T1 + 1 
0c47 : a2 00 __ LDX #$00
.l16:
0c49 : bd f2 22 LDA $22f2,x ; (start_x[0] + 1)
0c4c : a0 01 __ LDY #$01
0c4e : 91 53 __ STA (T1 + 0),y 
0c50 : bd f1 22 LDA $22f1,x ; (start_x[0] + 0)
0c53 : 88 __ __ DEY
0c54 : 91 53 __ STA (T1 + 0),y 
0c56 : bd 01 23 LDA $2301,x ; (start_y[0] + 1)
0c59 : a0 03 __ LDY #$03
0c5b : 91 53 __ STA (T1 + 0),y 
0c5d : bd 00 23 LDA $2300,x ; (start_y[0] + 0)
0c60 : 88 __ __ DEY
0c61 : 91 53 __ STA (T1 + 0),y 
0c63 : bd 09 23 LDA $2309,x ; (start_vx[0] + 1)
0c66 : a0 05 __ LDY #$05
0c68 : 91 53 __ STA (T1 + 0),y 
0c6a : bd 08 23 LDA $2308,x ; (start_vx[0] + 0)
0c6d : 88 __ __ DEY
0c6e : 91 53 __ STA (T1 + 0),y 
0c70 : bd 11 23 LDA $2311,x ; (start_vy[0] + 1)
0c73 : a0 07 __ LDY #$07
0c75 : 91 53 __ STA (T1 + 0),y 
0c77 : bd 10 23 LDA $2310,x ; (start_vy[0] + 0)
0c7a : 88 __ __ DEY
0c7b : 91 53 __ STA (T1 + 0),y 
0c7d : 18 __ __ CLC
0c7e : a5 53 __ LDA T1 + 0 
0c80 : 69 08 __ ADC #$08
0c82 : 85 53 __ STA T1 + 0 
0c84 : 90 02 __ BCC $0c88 ; (start_round.s21 + 0)
.s20:
0c86 : e6 54 __ INC T1 + 1 
.s21:
0c88 : e8 __ __ INX
0c89 : e8 __ __ INX
0c8a : e0 08 __ CPX #$08
0c8c : d0 bb __ BNE $0c49 ; (start_round.l16 + 0)
.s7:
0c8e : a5 55 __ LDA T3 + 0 
0c90 : 85 0d __ STA P0 
0c92 : 20 0b 0d JSR $0d0b ; (update_claimed_pct.s4 + 0)
0c95 : a5 0d __ LDA P0 
0c97 : 85 0f __ STA P2 
0c99 : a5 0e __ LDA P1 
0c9b : 85 10 __ STA P3 
0c9d : 20 78 0d JSR $0d78 ; (draw_grid.s4 + 0)
0ca0 : a5 55 __ LDA T3 + 0 
0ca2 : 85 16 __ STA P9 
0ca4 : a5 0e __ LDA P1 
0ca6 : 85 17 __ STA P10 
0ca8 : 20 22 0e JSR $0e22 ; (draw_hud.s4 + 0)
.s3:
0cab : ad 9e 9f LDA $9f9e ; (start_round@stack + 0)
0cae : 85 53 __ STA T1 + 0 
0cb0 : ad 9f 9f LDA $9f9f ; (start_round@stack + 1)
0cb3 : 85 54 __ STA T1 + 1 
0cb5 : ad a0 9f LDA $9fa0 ; (start_round@stack + 2)
0cb8 : 85 55 __ STA T3 + 0 
0cba : 60 __ __ RTS
.s8:
0cbb : a9 00 __ LDA #$00
0cbd : 85 47 __ STA T2 + 0 
0cbf : a5 43 __ LDA T0 + 0 
0cc1 : 69 28 __ ADC #$28
0cc3 : 85 43 __ STA T0 + 0 
0cc5 : 90 02 __ BCC $0cc9 ; (start_round.s19 + 0)
.s18:
0cc7 : e6 44 __ INC T0 + 1 
.s19:
0cc9 : a5 53 __ LDA T1 + 0 
0ccb : c9 16 __ CMP #$16
0ccd : f0 1f __ BEQ $0cee ; (start_round.s13 + 0)
.l9:
0ccf : a9 01 __ LDA #$01
0cd1 : a6 47 __ LDX T2 + 0 
0cd3 : a4 47 __ LDY T2 + 0 
0cd5 : 4c dc 0c JMP $0cdc ; (start_round.l10 + 0)
.s12:
0cd8 : 8a __ __ TXA
0cd9 : a8 __ __ TAY
0cda : a9 00 __ LDA #$00
.l10:
0cdc : 91 43 __ STA (T0 + 0),y 
0cde : e8 __ __ INX
0cdf : e0 28 __ CPX #$28
0ce1 : 90 03 __ BCC $0ce6 ; (start_round.s11 + 0)
0ce3 : 4c 2a 0c JMP $0c2a ; (start_round.l5 + 0)
.s11:
0ce6 : e0 27 __ CPX #$27
0ce8 : d0 ee __ BNE $0cd8 ; (start_round.s12 + 0)
.s17:
0cea : 86 47 __ STX T2 + 0 
0cec : f0 e1 __ BEQ $0ccf ; (start_round.l9 + 0)
.s13:
0cee : a9 01 __ LDA #$01
0cf0 : a0 27 __ LDY #$27
.l15:
0cf2 : 91 43 __ STA (T0 + 0),y 
0cf4 : 88 __ __ DEY
0cf5 : 10 fb __ BPL $0cf2 ; (start_round.l15 + 0)
0cf7 : 4c 2a 0c JMP $0c2a ; (start_round.l5 + 0)
--------------------------------------------------------------------
clock: ; clock()->i32
;   8, "C:/projects/programs/oscar64/include/time.h"
.s4:
0cfa : a5 a2 __ LDA $a2 
0cfc : 85 1b __ STA ACCU + 0 
0cfe : a5 a1 __ LDA $a1 
0d00 : 85 1c __ STA ACCU + 1 
0d02 : a5 a0 __ LDA $a0 
0d04 : 85 1d __ STA ACCU + 2 
0d06 : a9 00 __ LDA #$00
0d08 : 85 1e __ STA ACCU + 3 
.s3:
0d0a : 60 __ __ RTS
--------------------------------------------------------------------
update_claimed_pct: ; update_claimed_pct(struct S#580*)->void
;  86, "C:/projects/c64-dev/xonix-dev/xonix/xonix.c"
.s4:
0d0b : a2 00 __ LDX #$00
0d0d : 86 44 __ STX T1 + 1 
0d0f : a9 34 __ LDA #$34
0d11 : 85 1b __ STA ACCU + 0 
0d13 : a9 23 __ LDA #$23
0d15 : 85 1c __ STA ACCU + 1 
.l5:
0d17 : a0 00 __ LDY #$00
.l12:
0d19 : b1 1b __ LDA (ACCU + 0),y 
0d1b : c9 01 __ CMP #$01
0d1d : d0 05 __ BNE $0d24 ; (update_claimed_pct.s6 + 0)
.s11:
0d1f : e8 __ __ INX
0d20 : d0 02 __ BNE $0d24 ; (update_claimed_pct.s6 + 0)
.s13:
0d22 : e6 44 __ INC T1 + 1 
.s6:
0d24 : c8 __ __ INY
0d25 : c0 28 __ CPY #$28
0d27 : 90 f0 __ BCC $0d19 ; (update_claimed_pct.l12 + 0)
.s7:
0d29 : a5 1b __ LDA ACCU + 0 
0d2b : 69 27 __ ADC #$27
0d2d : 85 1b __ STA ACCU + 0 
0d2f : 90 02 __ BCC $0d33 ; (update_claimed_pct.s15 + 0)
.s14:
0d31 : e6 1c __ INC ACCU + 1 
.s15:
0d33 : c9 cc __ CMP #$cc
0d35 : d0 e0 __ BNE $0d17 ; (update_claimed_pct.l5 + 0)
.s10:
0d37 : a5 1c __ LDA ACCU + 1 
0d39 : c9 26 __ CMP #$26
0d3b : d0 da __ BNE $0d17 ; (update_claimed_pct.l5 + 0)
.s8:
0d3d : 86 1b __ STX ACCU + 0 
0d3f : a5 44 __ LDA T1 + 1 
0d41 : 85 1c __ STA ACCU + 1 
0d43 : a9 00 __ LDA #$00
0d45 : 85 1d __ STA ACCU + 2 
0d47 : 85 1e __ STA ACCU + 3 
0d49 : a9 64 __ LDA #$64
0d4b : 20 15 1d JSR $1d15 ; (mul32by8 + 0)
0d4e : a5 07 __ LDA WORK + 4 
0d50 : 85 1b __ STA ACCU + 0 
0d52 : a5 08 __ LDA WORK + 5 
0d54 : 85 1c __ STA ACCU + 1 
0d56 : a5 09 __ LDA WORK + 6 
0d58 : 85 1d __ STA ACCU + 2 
0d5a : a5 0a __ LDA WORK + 7 
0d5c : 85 1e __ STA ACCU + 3 
0d5e : a9 98 __ LDA #$98
0d60 : 85 03 __ STA WORK + 0 
0d62 : a9 03 __ LDA #$03
0d64 : 85 04 __ STA WORK + 1 
0d66 : 20 e5 22 JSR $22e5 ; (divmod32@proxy + 0)
0d69 : a5 1b __ LDA ACCU + 0 
0d6b : c9 4b __ CMP #$4b
0d6d : a0 0b __ LDY #$0b
0d6f : 90 04 __ BCC $0d75 ; (update_claimed_pct.s3 + 0)
.s9:
0d71 : a9 01 __ LDA #$01
0d73 : a0 02 __ LDY #$02
.s3:
0d75 : 91 0d __ STA (P0),y ; (state + 0)
0d77 : 60 __ __ RTS
--------------------------------------------------------------------
draw_grid: ; draw_grid(const struct S#643*)->void
; 142, "C:/projects/c64-dev/xonix-dev/xonix/xonix.c"
.s4:
0d78 : a9 00 __ LDA #$00
0d7a : 85 44 __ STA T1 + 0 
0d7c : a9 34 __ LDA #$34
0d7e : 85 45 __ STA T2 + 0 
0d80 : a9 23 __ LDA #$23
0d82 : 85 46 __ STA T2 + 1 
.l5:
0d84 : a0 00 __ LDY #$00
.l6:
0d86 : 84 47 __ STY T3 + 0 
0d88 : b1 45 __ LDA (T2 + 0),y 
0d8a : c9 02 __ CMP #$02
0d8c : d0 04 __ BNE $0d92 ; (draw_grid.s7 + 0)
.s14:
0d8e : a9 2b __ LDA #$2b
0d90 : d0 0c __ BNE $0d9e ; (draw_grid.s8 + 0)
.s7:
0d92 : b0 08 __ BCS $0d9c ; (draw_grid.s17 + 0)
.s13:
0d94 : c9 00 __ CMP #$00
0d96 : f0 04 __ BEQ $0d9c ; (draw_grid.s17 + 0)
.s18:
0d98 : a9 23 __ LDA #$23
0d9a : b0 02 __ BCS $0d9e ; (draw_grid.s8 + 0)
.s17:
0d9c : a9 20 __ LDA #$20
.s8:
0d9e : 85 43 __ STA T0 + 0 
0da0 : a6 44 __ LDX T1 + 0 
0da2 : 18 __ __ CLC
0da3 : 20 f0 ff JSR $fff0 
0da6 : a5 43 __ LDA T0 + 0 
0da8 : 20 05 0e JSR $0e05 ; (putpch.s4 + 0)
0dab : a4 47 __ LDY T3 + 0 
0dad : c8 __ __ INY
0dae : c0 28 __ CPY #$28
0db0 : 90 d4 __ BCC $0d86 ; (draw_grid.l6 + 0)
.s9:
0db2 : a5 45 __ LDA T2 + 0 
0db4 : 69 27 __ ADC #$27
0db6 : 85 45 __ STA T2 + 0 
0db8 : 90 02 __ BCC $0dbc ; (draw_grid.s16 + 0)
.s15:
0dba : e6 46 __ INC T2 + 1 
.s16:
0dbc : e6 44 __ INC T1 + 0 
0dbe : a5 44 __ LDA T1 + 0 
0dc0 : c9 17 __ CMP #$17
0dc2 : 90 c0 __ BCC $0d84 ; (draw_grid.l5 + 0)
.s10:
0dc4 : a5 0f __ LDA P2 ; (state + 0)
0dc6 : 69 14 __ ADC #$14
0dc8 : 85 47 __ STA T3 + 0 
0dca : a5 10 __ LDA P3 ; (state + 1)
0dcc : 69 00 __ ADC #$00
0dce : 85 48 __ STA T3 + 1 
0dd0 : a9 00 __ LDA #$00
.l11:
0dd2 : 85 49 __ STA T4 + 0 
0dd4 : a8 __ __ TAY
0dd5 : b1 47 __ LDA (T3 + 0),y 
0dd7 : 85 0d __ STA P0 
0dd9 : c8 __ __ INY
0dda : c8 __ __ INY
0ddb : b1 47 __ LDA (T3 + 0),y 
0ddd : aa __ __ TAX
0dde : a4 0d __ LDY P0 
0de0 : 18 __ __ CLC
0de1 : 20 f0 ff JSR $fff0 
0de4 : a9 4f __ LDA #$4f
0de6 : 20 05 0e JSR $0e05 ; (putpch.s4 + 0)
0de9 : 18 __ __ CLC
0dea : a5 49 __ LDA T4 + 0 
0dec : 69 08 __ ADC #$08
0dee : c9 20 __ CMP #$20
0df0 : d0 e0 __ BNE $0dd2 ; (draw_grid.l11 + 0)
.s12:
0df2 : a0 0c __ LDY #$0c
0df4 : b1 0f __ LDA (P2),y ; (state + 0)
0df6 : 85 0d __ STA P0 
0df8 : a0 0e __ LDY #$0e
0dfa : b1 0f __ LDA (P2),y ; (state + 0)
0dfc : aa __ __ TAX
0dfd : a4 0d __ LDY P0 
0dff : 18 __ __ CLC
0e00 : 20 f0 ff JSR $fff0 
0e03 : a9 58 __ LDA #$58
--------------------------------------------------------------------
putpch: ; putpch(u8)->void
;  69, "C:/projects/programs/oscar64/include/conio.h"
.s4:
0e05 : c9 0a __ CMP #$0a
0e07 : d0 05 __ BNE $0e0e ; (putpch.s5 + 0)
.s8:
0e09 : a9 0d __ LDA #$0d
.s9:
0e0b : 4c d2 ff JMP $ffd2 
.s5:
0e0e : c9 09 __ CMP #$09
0e10 : d0 f9 __ BNE $0e0b ; (putpch.s9 + 0)
.s6:
0e12 : a5 d3 __ LDA $d3 
0e14 : 29 03 __ AND #$03
0e16 : a8 __ __ TAY
.l7:
0e17 : a9 20 __ LDA #$20
0e19 : 20 d2 ff JSR $ffd2 
0e1c : c8 __ __ INY
0e1d : c0 04 __ CPY #$04
0e1f : 90 f6 __ BCC $0e17 ; (putpch.l7 + 0)
.s3:
0e21 : 60 __ __ RTS
--------------------------------------------------------------------
draw_hud: ; draw_hud(const struct S#643*)->void
; 154, "C:/projects/c64-dev/xonix-dev/xonix/xonix.c"
.s4:
0e22 : a2 17 __ LDX #$17
0e24 : a0 00 __ LDY #$00
0e26 : 18 __ __ CLC
0e27 : 20 f0 ff JSR $fff0 
0e2a : a0 0b __ LDY #$0b
0e2c : b1 16 __ LDA (P9),y ; (state + 0)
0e2e : 85 45 __ STA T1 + 0 
0e30 : a0 02 __ LDY #$02
0e32 : b1 16 __ LDA (P9),y ; (state + 0)
0e34 : f0 17 __ BEQ $0e4d ; (draw_hud.s5 + 0)
.s9:
0e36 : a9 18 __ LDA #$18
0e38 : a2 97 __ LDX #$97
.s7:
0e3a : 8e f6 9f STX $9ff6 ; (sstack + 0)
0e3d : 8d f7 9f STA $9ff7 ; (sstack + 1)
0e40 : a5 45 __ LDA T1 + 0 
0e42 : 8d f8 9f STA $9ff8 ; (sstack + 2)
0e45 : a9 00 __ LDA #$00
0e47 : 8d f9 9f STA $9ff9 ; (sstack + 3)
0e4a : 4c 7d 0e JMP $0e7d ; (printf.s1 + 0)
.s5:
0e4d : 88 __ __ DEY
0e4e : b1 16 __ LDA (P9),y ; (state + 0)
0e50 : d0 24 __ BNE $0e76 ; (draw_hud.s8 + 0)
.s6:
0e52 : a5 45 __ LDA T1 + 0 
0e54 : 8d fc 9f STA $9ffc ; (sstack + 6)
0e57 : a9 00 __ LDA #$00
0e59 : 8d fd 9f STA $9ffd ; (sstack + 7)
0e5c : a0 0c __ LDY #$0c
0e5e : b1 16 __ LDA (P9),y ; (state + 0)
0e60 : 85 45 __ STA T1 + 0 
0e62 : a0 0e __ LDY #$0e
0e64 : b1 16 __ LDA (P9),y ; (state + 0)
0e66 : 8d fa 9f STA $9ffa ; (sstack + 4)
0e69 : c8 __ __ INY
0e6a : b1 16 __ LDA (P9),y ; (state + 0)
0e6c : 8d fb 9f STA $9ffb ; (sstack + 5)
0e6f : a9 18 __ LDA #$18
0e71 : a2 d1 __ LDX #$d1
0e73 : 4c 3a 0e JMP $0e3a ; (draw_hud.s7 + 0)
.s8:
0e76 : a9 18 __ LDA #$18
0e78 : a2 b4 __ LDX #$b4
0e7a : 4c 3a 0e JMP $0e3a ; (draw_hud.s7 + 0)
--------------------------------------------------------------------
printf: ; printf(const u8*)->void
;  18, "C:/projects/programs/oscar64/include/stdio.h"
.s1:
0e7d : a2 07 __ LDX #$07
0e7f : b5 53 __ LDA T1 + 0,x 
0e81 : 9d a2 9f STA $9fa2,x ; (printf@stack + 0)
0e84 : ca __ __ DEX
0e85 : 10 f8 __ BPL $0e7f ; (printf.s1 + 2)
.s4:
0e87 : ad f6 9f LDA $9ff6 ; (sstack + 0)
0e8a : 85 57 __ STA T5 + 0 
0e8c : a9 f8 __ LDA #$f8
0e8e : 85 55 __ STA T3 + 0 
0e90 : a9 9f __ LDA #$9f
0e92 : 85 56 __ STA T3 + 1 
0e94 : a9 00 __ LDA #$00
0e96 : 85 59 __ STA T7 + 0 
0e98 : ad f7 9f LDA $9ff7 ; (sstack + 1)
0e9b : 85 58 __ STA T5 + 1 
.l5:
0e9d : a0 00 __ LDY #$00
0e9f : b1 57 __ LDA (T5 + 0),y 
0ea1 : d0 15 __ BNE $0eb8 ; (printf.s8 + 0)
.s6:
0ea3 : a6 59 __ LDX T7 + 0 
0ea5 : 9d b4 9f STA $9fb4,x ; (buff[0] + 0)
0ea8 : f0 03 __ BEQ $0ead ; (printf.s3 + 0)
.s7:
0eaa : 20 cd 11 JSR $11cd ; (puts@proxy + 0)
.s3:
0ead : a2 07 __ LDX #$07
0eaf : bd a2 9f LDA $9fa2,x ; (printf@stack + 0)
0eb2 : 95 53 __ STA T1 + 0,x 
0eb4 : ca __ __ DEX
0eb5 : 10 f8 __ BPL $0eaf ; (printf.s3 + 2)
0eb7 : 60 __ __ RTS
.s8:
0eb8 : c9 25 __ CMP #$25
0eba : f0 20 __ BEQ $0edc ; (printf.s11 + 0)
.s9:
0ebc : a6 59 __ LDX T7 + 0 
0ebe : 9d b4 9f STA $9fb4,x ; (buff[0] + 0)
0ec1 : e6 57 __ INC T5 + 0 
0ec3 : d0 02 __ BNE $0ec7 ; (printf.s109 + 0)
.s108:
0ec5 : e6 58 __ INC T5 + 1 
.s109:
0ec7 : e8 __ __ INX
0ec8 : 86 59 __ STX T7 + 0 
0eca : e0 28 __ CPX #$28
0ecc : 90 cf __ BCC $0e9d ; (printf.l5 + 0)
.s10:
0ece : 98 __ __ TYA
0ecf : 9d b4 9f STA $9fb4,x ; (buff[0] + 0)
0ed2 : 20 cd 11 JSR $11cd ; (puts@proxy + 0)
0ed5 : a9 00 __ LDA #$00
.s91:
0ed7 : 85 59 __ STA T7 + 0 
0ed9 : 4c 9d 0e JMP $0e9d ; (printf.l5 + 0)
.s11:
0edc : a5 59 __ LDA T7 + 0 
0ede : f0 0c __ BEQ $0eec ; (printf.s12 + 0)
.s84:
0ee0 : aa __ __ TAX
0ee1 : 98 __ __ TYA
0ee2 : 9d b4 9f STA $9fb4,x ; (buff[0] + 0)
0ee5 : 20 cd 11 JSR $11cd ; (puts@proxy + 0)
0ee8 : a9 00 __ LDA #$00
0eea : 85 59 __ STA T7 + 0 
.s12:
0eec : 8d b1 9f STA $9fb1 ; (si.sign + 0)
0eef : 8d b2 9f STA $9fb2 ; (si.left + 0)
0ef2 : 8d b3 9f STA $9fb3 ; (si.prefix + 0)
0ef5 : a0 01 __ LDY #$01
0ef7 : b1 57 __ LDA (T5 + 0),y 
0ef9 : a2 20 __ LDX #$20
0efb : 8e ac 9f STX $9fac ; (si.fill + 0)
0efe : a2 00 __ LDX #$00
0f00 : 8e ad 9f STX $9fad ; (si.width + 0)
0f03 : ca __ __ DEX
0f04 : 8e ae 9f STX $9fae ; (si.precision + 0)
0f07 : a2 0a __ LDX #$0a
0f09 : 8e b0 9f STX $9fb0 ; (si.base + 0)
0f0c : aa __ __ TAX
0f0d : a9 02 __ LDA #$02
0f0f : d0 07 __ BNE $0f18 ; (printf.l13 + 0)
.s80:
0f11 : a0 00 __ LDY #$00
0f13 : b1 57 __ LDA (T5 + 0),y 
0f15 : aa __ __ TAX
0f16 : a9 01 __ LDA #$01
.l13:
0f18 : 18 __ __ CLC
0f19 : 65 57 __ ADC T5 + 0 
0f1b : 85 57 __ STA T5 + 0 
0f1d : 90 02 __ BCC $0f21 ; (printf.s95 + 0)
.s94:
0f1f : e6 58 __ INC T5 + 1 
.s95:
0f21 : e0 2b __ CPX #$2b
0f23 : d0 07 __ BNE $0f2c ; (printf.s14 + 0)
.s83:
0f25 : a9 01 __ LDA #$01
0f27 : 8d b1 9f STA $9fb1 ; (si.sign + 0)
0f2a : d0 e5 __ BNE $0f11 ; (printf.s80 + 0)
.s14:
0f2c : 8a __ __ TXA
0f2d : e0 30 __ CPX #$30
0f2f : d0 05 __ BNE $0f36 ; (printf.s15 + 0)
.s82:
0f31 : 8d ac 9f STA $9fac ; (si.fill + 0)
0f34 : f0 db __ BEQ $0f11 ; (printf.s80 + 0)
.s15:
0f36 : c9 23 __ CMP #$23
0f38 : d0 07 __ BNE $0f41 ; (printf.s16 + 0)
.s81:
0f3a : a9 01 __ LDA #$01
0f3c : 8d b3 9f STA $9fb3 ; (si.prefix + 0)
0f3f : d0 d0 __ BNE $0f11 ; (printf.s80 + 0)
.s16:
0f41 : c9 2d __ CMP #$2d
0f43 : d0 07 __ BNE $0f4c ; (printf.s17 + 0)
.s79:
0f45 : a9 01 __ LDA #$01
0f47 : 8d b2 9f STA $9fb2 ; (si.left + 0)
0f4a : d0 c5 __ BNE $0f11 ; (printf.s80 + 0)
.s17:
0f4c : 85 47 __ STA T2 + 0 
0f4e : c9 30 __ CMP #$30
0f50 : 90 3a __ BCC $0f8c ; (printf.s18 + 0)
.s74:
0f52 : e0 3a __ CPX #$3a
0f54 : b0 66 __ BCS $0fbc ; (printf.s19 + 0)
.s75:
0f56 : a9 00 __ LDA #$00
0f58 : e0 3a __ CPX #$3a
0f5a : b0 2b __ BCS $0f87 ; (printf.s77 + 0)
.s110:
0f5c : 85 43 __ STA T0 + 0 
0f5e : a4 57 __ LDY T5 + 0 
0f60 : 85 57 __ STA T5 + 0 
.l78:
0f62 : a5 43 __ LDA T0 + 0 
0f64 : 0a __ __ ASL
0f65 : 0a __ __ ASL
0f66 : 18 __ __ CLC
0f67 : 65 43 __ ADC T0 + 0 
0f69 : 0a __ __ ASL
0f6a : 18 __ __ CLC
0f6b : 65 47 __ ADC T2 + 0 
0f6d : 38 __ __ SEC
0f6e : e9 30 __ SBC #$30
0f70 : 85 43 __ STA T0 + 0 
0f72 : b1 57 __ LDA (T5 + 0),y 
0f74 : 85 47 __ STA T2 + 0 
0f76 : c8 __ __ INY
0f77 : d0 02 __ BNE $0f7b ; (printf.s107 + 0)
.s106:
0f79 : e6 58 __ INC T5 + 1 
.s107:
0f7b : c9 30 __ CMP #$30
0f7d : 90 04 __ BCC $0f83 ; (printf.s111 + 0)
.s76:
0f7f : c9 3a __ CMP #$3a
0f81 : 90 df __ BCC $0f62 ; (printf.l78 + 0)
.s111:
0f83 : 84 57 __ STY T5 + 0 
0f85 : a5 43 __ LDA T0 + 0 
.s77:
0f87 : 8d ad 9f STA $9fad ; (si.width + 0)
0f8a : a5 47 __ LDA T2 + 0 
.s18:
0f8c : c9 2e __ CMP #$2e
0f8e : d0 2c __ BNE $0fbc ; (printf.s19 + 0)
.s69:
0f90 : a9 00 __ LDA #$00
0f92 : a8 __ __ TAY
0f93 : f0 0e __ BEQ $0fa3 ; (printf.l70 + 0)
.s73:
0f95 : a5 43 __ LDA T0 + 0 
0f97 : 0a __ __ ASL
0f98 : 0a __ __ ASL
0f99 : 18 __ __ CLC
0f9a : 65 43 __ ADC T0 + 0 
0f9c : 0a __ __ ASL
0f9d : 18 __ __ CLC
0f9e : 65 47 __ ADC T2 + 0 
0fa0 : 38 __ __ SEC
0fa1 : e9 30 __ SBC #$30
.l70:
0fa3 : 85 43 __ STA T0 + 0 
0fa5 : b1 57 __ LDA (T5 + 0),y 
0fa7 : 85 47 __ STA T2 + 0 
0fa9 : e6 57 __ INC T5 + 0 
0fab : d0 02 __ BNE $0faf ; (printf.s97 + 0)
.s96:
0fad : e6 58 __ INC T5 + 1 
.s97:
0faf : c9 30 __ CMP #$30
0fb1 : 90 04 __ BCC $0fb7 ; (printf.s71 + 0)
.s72:
0fb3 : c9 3a __ CMP #$3a
0fb5 : 90 de __ BCC $0f95 ; (printf.s73 + 0)
.s71:
0fb7 : a6 43 __ LDX T0 + 0 
0fb9 : 8e ae 9f STX $9fae ; (si.precision + 0)
.s19:
0fbc : c9 64 __ CMP #$64
0fbe : f0 0c __ BEQ $0fcc ; (printf.s68 + 0)
.s20:
0fc0 : c9 44 __ CMP #$44
0fc2 : f0 08 __ BEQ $0fcc ; (printf.s68 + 0)
.s21:
0fc4 : c9 69 __ CMP #$69
0fc6 : f0 04 __ BEQ $0fcc ; (printf.s68 + 0)
.s22:
0fc8 : c9 49 __ CMP #$49
0fca : d0 0f __ BNE $0fdb ; (printf.s23 + 0)
.s68:
0fcc : a9 01 __ LDA #$01
.s67:
0fce : 85 13 __ STA P6 
0fd0 : a0 00 __ LDY #$00
0fd2 : b1 55 __ LDA (T3 + 0),y 
0fd4 : aa __ __ TAX
0fd5 : c8 __ __ INY
0fd6 : b1 55 __ LDA (T3 + 0),y 
0fd8 : 4c af 11 JMP $11af ; (printf.s65 + 0)
.s23:
0fdb : c9 75 __ CMP #$75
0fdd : f0 04 __ BEQ $0fe3 ; (printf.s66 + 0)
.s24:
0fdf : c9 55 __ CMP #$55
0fe1 : d0 04 __ BNE $0fe7 ; (printf.s25 + 0)
.s66:
0fe3 : a9 00 __ LDA #$00
0fe5 : f0 e7 __ BEQ $0fce ; (printf.s67 + 0)
.s25:
0fe7 : c9 78 __ CMP #$78
0fe9 : f0 04 __ BEQ $0fef ; (printf.s64 + 0)
.s26:
0feb : c9 58 __ CMP #$58
0fed : d0 1d __ BNE $100c ; (printf.s27 + 0)
.s64:
0fef : a0 00 __ LDY #$00
0ff1 : 84 13 __ STY P6 
0ff3 : a9 10 __ LDA #$10
0ff5 : 8d b0 9f STA $9fb0 ; (si.base + 0)
0ff8 : b1 55 __ LDA (T3 + 0),y 
0ffa : aa __ __ TAX
0ffb : c8 __ __ INY
0ffc : b1 55 __ LDA (T3 + 0),y 
0ffe : a8 __ __ TAY
0fff : a5 47 __ LDA T2 + 0 
1001 : 29 e0 __ AND #$e0
1003 : 09 01 __ ORA #$01
1005 : 8d af 9f STA $9faf ; (si.cha + 0)
1008 : 98 __ __ TYA
1009 : 4c af 11 JMP $11af ; (printf.s65 + 0)
.s27:
100c : c9 6c __ CMP #$6c
100e : d0 03 __ BNE $1013 ; (printf.s28 + 0)
1010 : 4c 34 11 JMP $1134 ; (printf.s52 + 0)
.s28:
1013 : c9 4c __ CMP #$4c
1015 : f0 f9 __ BEQ $1010 ; (printf.s27 + 4)
.s29:
1017 : c9 66 __ CMP #$66
1019 : f0 14 __ BEQ $102f ; (printf.s51 + 0)
.s30:
101b : c9 67 __ CMP #$67
101d : f0 10 __ BEQ $102f ; (printf.s51 + 0)
.s31:
101f : c9 65 __ CMP #$65
1021 : f0 0c __ BEQ $102f ; (printf.s51 + 0)
.s32:
1023 : c9 46 __ CMP #$46
1025 : f0 08 __ BEQ $102f ; (printf.s51 + 0)
.s33:
1027 : c9 47 __ CMP #$47
1029 : f0 04 __ BEQ $102f ; (printf.s51 + 0)
.s34:
102b : c9 45 __ CMP #$45
102d : d0 44 __ BNE $1073 ; (printf.s35 + 0)
.s51:
102f : a9 b4 __ LDA #$b4
1031 : 85 0f __ STA P2 
1033 : a9 9f __ LDA #$9f
1035 : 85 10 __ STA P3 
1037 : a0 00 __ LDY #$00
1039 : b1 55 __ LDA (T3 + 0),y 
103b : 85 11 __ STA P4 
103d : c8 __ __ INY
103e : b1 55 __ LDA (T3 + 0),y 
1040 : 85 12 __ STA P5 
1042 : c8 __ __ INY
1043 : b1 55 __ LDA (T3 + 0),y 
1045 : 85 13 __ STA P6 
1047 : c8 __ __ INY
1048 : b1 55 __ LDA (T3 + 0),y 
104a : 85 14 __ STA P7 
104c : a5 47 __ LDA T2 + 0 
104e : 29 e0 __ AND #$e0
1050 : 09 01 __ ORA #$01
1052 : 8d af 9f STA $9faf ; (si.cha + 0)
1055 : a9 ac __ LDA #$ac
1057 : 85 0d __ STA P0 
1059 : a9 9f __ LDA #$9f
105b : 85 0e __ STA P1 
105d : a5 47 __ LDA T2 + 0 
105f : ed af 9f SBC $9faf ; (si.cha + 0)
1062 : 18 __ __ CLC
1063 : 69 61 __ ADC #$61
1065 : 85 15 __ STA P8 
1067 : 20 4b 14 JSR $144b ; (nformf.s1 + 0)
106a : a5 1b __ LDA ACCU + 0 ; (fmt + 2)
106c : 85 59 __ STA T7 + 0 
106e : a9 04 __ LDA #$04
1070 : 4c 28 11 JMP $1128 ; (printf.s89 + 0)
.s35:
1073 : c9 73 __ CMP #$73
1075 : f0 2d __ BEQ $10a4 ; (printf.s43 + 0)
.s36:
1077 : c9 53 __ CMP #$53
1079 : f0 29 __ BEQ $10a4 ; (printf.s43 + 0)
.s37:
107b : c9 63 __ CMP #$63
107d : f0 12 __ BEQ $1091 ; (printf.s42 + 0)
.s38:
107f : c9 43 __ CMP #$43
1081 : f0 0e __ BEQ $1091 ; (printf.s42 + 0)
.s39:
1083 : aa __ __ TAX
1084 : d0 03 __ BNE $1089 ; (printf.s40 + 0)
1086 : 4c 9d 0e JMP $0e9d ; (printf.l5 + 0)
.s40:
1089 : 8d b4 9f STA $9fb4 ; (buff[0] + 0)
.s41:
108c : a9 01 __ LDA #$01
108e : 4c d7 0e JMP $0ed7 ; (printf.s91 + 0)
.s42:
1091 : a0 00 __ LDY #$00
1093 : b1 55 __ LDA (T3 + 0),y 
1095 : 8d b4 9f STA $9fb4 ; (buff[0] + 0)
1098 : a5 55 __ LDA T3 + 0 
109a : 69 01 __ ADC #$01
109c : 85 55 __ STA T3 + 0 
109e : 90 ec __ BCC $108c ; (printf.s41 + 0)
.s105:
10a0 : e6 56 __ INC T3 + 1 
10a2 : b0 e8 __ BCS $108c ; (printf.s41 + 0)
.s43:
10a4 : a0 00 __ LDY #$00
10a6 : 84 5a __ STY T8 + 0 
10a8 : b1 55 __ LDA (T3 + 0),y 
10aa : 85 53 __ STA T1 + 0 
10ac : c8 __ __ INY
10ad : b1 55 __ LDA (T3 + 0),y 
10af : 85 54 __ STA T1 + 1 
10b1 : a5 55 __ LDA T3 + 0 
10b3 : 69 01 __ ADC #$01
10b5 : 85 55 __ STA T3 + 0 
10b7 : 90 02 __ BCC $10bb ; (printf.s104 + 0)
.s103:
10b9 : e6 56 __ INC T3 + 1 
.s104:
10bb : ad ad 9f LDA $9fad ; (si.width + 0)
10be : f0 0d __ BEQ $10cd ; (printf.s44 + 0)
.s92:
10c0 : a0 00 __ LDY #$00
10c2 : b1 53 __ LDA (T1 + 0),y 
10c4 : f0 05 __ BEQ $10cb ; (printf.s93 + 0)
.l50:
10c6 : c8 __ __ INY
10c7 : b1 53 __ LDA (T1 + 0),y 
10c9 : d0 fb __ BNE $10c6 ; (printf.l50 + 0)
.s93:
10cb : 84 5a __ STY T8 + 0 
.s44:
10cd : ad b2 9f LDA $9fb2 ; (si.left + 0)
10d0 : d0 28 __ BNE $10fa ; (printf.s46 + 0)
.s45:
10d2 : a4 5a __ LDY T8 + 0 
10d4 : cc ad 9f CPY $9fad ; (si.width + 0)
10d7 : b0 21 __ BCS $10fa ; (printf.s46 + 0)
.s49:
10d9 : ad ac 9f LDA $9fac ; (si.fill + 0)
10dc : a2 00 __ LDX #$00
.l88:
10de : 9d b4 9f STA $9fb4,x ; (buff[0] + 0)
10e1 : e8 __ __ INX
10e2 : c8 __ __ INY
10e3 : cc ad 9f CPY $9fad ; (si.width + 0)
10e6 : 90 f6 __ BCC $10de ; (printf.l88 + 0)
.s86:
10e8 : 84 5a __ STY T8 + 0 
10ea : a9 b4 __ LDA #$b4
10ec : 85 0e __ STA P1 
10ee : a9 9f __ LDA #$9f
10f0 : 85 0f __ STA P2 
10f2 : a9 00 __ LDA #$00
10f4 : 9d b4 9f STA $9fb4,x ; (buff[0] + 0)
10f7 : 20 d5 11 JSR $11d5 ; (puts.l4 + 0)
.s46:
10fa : a5 53 __ LDA T1 + 0 
10fc : 85 0e __ STA P1 
10fe : a5 54 __ LDA T1 + 1 
1100 : 85 0f __ STA P2 
1102 : 20 d5 11 JSR $11d5 ; (puts.l4 + 0)
1105 : ad b2 9f LDA $9fb2 ; (si.left + 0)
1108 : d0 03 __ BNE $110d ; (printf.s47 + 0)
110a : 4c 9d 0e JMP $0e9d ; (printf.l5 + 0)
.s47:
110d : a4 5a __ LDY T8 + 0 
110f : cc ad 9f CPY $9fad ; (si.width + 0)
1112 : b0 f6 __ BCS $110a ; (printf.s46 + 16)
.s48:
1114 : ad ac 9f LDA $9fac ; (si.fill + 0)
1117 : a2 00 __ LDX #$00
.l87:
1119 : 9d b4 9f STA $9fb4,x ; (buff[0] + 0)
111c : e8 __ __ INX
111d : c8 __ __ INY
111e : cc ad 9f CPY $9fad ; (si.width + 0)
1121 : 90 f6 __ BCC $1119 ; (printf.l87 + 0)
.s85:
1123 : 86 59 __ STX T7 + 0 
1125 : 4c 9d 0e JMP $0e9d ; (printf.l5 + 0)
.s89:
1128 : 18 __ __ CLC
1129 : 65 55 __ ADC T3 + 0 
112b : 85 55 __ STA T3 + 0 
112d : 90 f6 __ BCC $1125 ; (printf.s85 + 2)
.s98:
112f : e6 56 __ INC T3 + 1 
1131 : 4c 9d 0e JMP $0e9d ; (printf.l5 + 0)
.s52:
1134 : a0 00 __ LDY #$00
1136 : b1 55 __ LDA (T3 + 0),y 
1138 : 85 11 __ STA P4 
113a : c8 __ __ INY
113b : b1 55 __ LDA (T3 + 0),y 
113d : 85 12 __ STA P5 
113f : c8 __ __ INY
1140 : b1 55 __ LDA (T3 + 0),y 
1142 : 85 13 __ STA P6 
1144 : c8 __ __ INY
1145 : b1 55 __ LDA (T3 + 0),y 
1147 : 85 14 __ STA P7 
1149 : a5 55 __ LDA T3 + 0 
114b : 69 03 __ ADC #$03
114d : 85 55 __ STA T3 + 0 
114f : 90 02 __ BCC $1153 ; (printf.s100 + 0)
.s99:
1151 : e6 56 __ INC T3 + 1 
.s100:
1153 : a0 00 __ LDY #$00
1155 : b1 57 __ LDA (T5 + 0),y 
1157 : aa __ __ TAX
1158 : e6 57 __ INC T5 + 0 
115a : d0 02 __ BNE $115e ; (printf.s102 + 0)
.s101:
115c : e6 58 __ INC T5 + 1 
.s102:
115e : e0 64 __ CPX #$64
1160 : f0 0c __ BEQ $116e ; (printf.s63 + 0)
.s53:
1162 : e0 44 __ CPX #$44
1164 : f0 08 __ BEQ $116e ; (printf.s63 + 0)
.s54:
1166 : e0 69 __ CPX #$69
1168 : f0 04 __ BEQ $116e ; (printf.s63 + 0)
.s55:
116a : e0 49 __ CPX #$49
116c : d0 1c __ BNE $118a ; (printf.s56 + 0)
.s63:
116e : a9 01 __ LDA #$01
.s90:
1170 : 85 15 __ STA P8 
.s61:
1172 : a9 b4 __ LDA #$b4
1174 : 85 0f __ STA P2 
1176 : a9 9f __ LDA #$9f
1178 : 85 0e __ STA P1 
117a : a9 9f __ LDA #$9f
117c : 85 10 __ STA P3 
117e : a9 ac __ LDA #$ac
1180 : 85 0d __ STA P0 
1182 : 20 04 13 JSR $1304 ; (nforml.s4 + 0)
1185 : a5 1b __ LDA ACCU + 0 ; (fmt + 2)
1187 : 4c d7 0e JMP $0ed7 ; (printf.s91 + 0)
.s56:
118a : e0 75 __ CPX #$75
118c : f0 04 __ BEQ $1192 ; (printf.s62 + 0)
.s57:
118e : e0 55 __ CPX #$55
1190 : d0 03 __ BNE $1195 ; (printf.s58 + 0)
.s62:
1192 : 98 __ __ TYA
1193 : f0 db __ BEQ $1170 ; (printf.s90 + 0)
.s58:
1195 : e0 78 __ CPX #$78
1197 : f0 04 __ BEQ $119d ; (printf.s60 + 0)
.s59:
1199 : e0 58 __ CPX #$58
119b : d0 94 __ BNE $1131 ; (printf.s98 + 2)
.s60:
119d : 84 15 __ STY P8 
119f : a9 10 __ LDA #$10
11a1 : 8d b0 9f STA $9fb0 ; (si.base + 0)
11a4 : 8a __ __ TXA
11a5 : 29 e0 __ AND #$e0
11a7 : 09 01 __ ORA #$01
11a9 : 8d af 9f STA $9faf ; (si.cha + 0)
11ac : 4c 72 11 JMP $1172 ; (printf.s61 + 0)
.s65:
11af : 86 11 __ STX P4 
11b1 : 85 12 __ STA P5 
11b3 : a9 b4 __ LDA #$b4
11b5 : 85 0f __ STA P2 
11b7 : a9 9f __ LDA #$9f
11b9 : 85 0e __ STA P1 
11bb : a9 9f __ LDA #$9f
11bd : 85 10 __ STA P3 
11bf : a9 ac __ LDA #$ac
11c1 : 85 0d __ STA P0 
11c3 : 20 ef 11 JSR $11ef ; (nformi.s4 + 0)
11c6 : 85 59 __ STA T7 + 0 
11c8 : a9 02 __ LDA #$02
11ca : 4c 28 11 JMP $1128 ; (printf.s89 + 0)
--------------------------------------------------------------------
puts@proxy: ; puts@proxy
11cd : a9 b4 __ LDA #$b4
11cf : 85 0e __ STA P1 
11d1 : a9 9f __ LDA #$9f
11d3 : 85 0f __ STA P2 
--------------------------------------------------------------------
puts: ; puts(const u8*)->void
;  12, "C:/projects/programs/oscar64/include/stdio.h"
.l4:
11d5 : a0 00 __ LDY #$00
11d7 : b1 0e __ LDA (P1),y ; (str + 0)
11d9 : aa __ __ TAX
11da : 18 __ __ CLC
11db : a5 0e __ LDA P1 ; (str + 0)
11dd : 69 01 __ ADC #$01
11df : 85 0e __ STA P1 ; (str + 0)
11e1 : 8a __ __ TXA
11e2 : d0 01 __ BNE $11e5 ; (puts.s5 + 0)
.s3:
11e4 : 60 __ __ RTS
.s5:
11e5 : 90 02 __ BCC $11e9 ; (puts.s7 + 0)
.s6:
11e7 : e6 0f __ INC P2 ; (str + 1)
.s7:
11e9 : 20 05 0e JSR $0e05 ; (putpch.s4 + 0)
11ec : 4c d5 11 JMP $11d5 ; (puts.l4 + 0)
--------------------------------------------------------------------
nformi: ; nformi(const struct sinfo*,u8*,i16,bool)->u8
;  79, "C:/projects/programs/oscar64/include/stdio.c"
.s4:
11ef : a9 00 __ LDA #$00
11f1 : 85 43 __ STA T5 + 0 
11f3 : a0 04 __ LDY #$04
11f5 : b1 0d __ LDA (P0),y ; (si + 0)
11f7 : 85 44 __ STA T6 + 0 
11f9 : a5 13 __ LDA P6 ; (s + 0)
11fb : f0 13 __ BEQ $1210 ; (nformi.s5 + 0)
.s34:
11fd : 24 12 __ BIT P5 ; (v + 1)
11ff : 10 0f __ BPL $1210 ; (nformi.s5 + 0)
.s35:
1201 : 38 __ __ SEC
1202 : a9 00 __ LDA #$00
1204 : e5 11 __ SBC P4 ; (v + 0)
1206 : 85 11 __ STA P4 ; (v + 0)
1208 : a9 00 __ LDA #$00
120a : e5 12 __ SBC P5 ; (v + 1)
120c : 85 12 __ STA P5 ; (v + 1)
120e : e6 43 __ INC T5 + 0 
.s5:
1210 : a9 10 __ LDA #$10
1212 : 85 45 __ STA T7 + 0 
1214 : a5 11 __ LDA P4 ; (v + 0)
1216 : 05 12 __ ORA P5 ; (v + 1)
1218 : f0 2d __ BEQ $1247 ; (nformi.s6 + 0)
.s29:
121a : a5 11 __ LDA P4 ; (v + 0)
121c : 85 1b __ STA ACCU + 0 
121e : a5 12 __ LDA P5 ; (v + 1)
1220 : 85 1c __ STA ACCU + 1 
.l30:
1222 : a5 44 __ LDA T6 + 0 
1224 : 20 5f 20 JSR $205f ; (divmod + 53)
1227 : a5 05 __ LDA WORK + 2 
1229 : c9 0a __ CMP #$0a
122b : b0 04 __ BCS $1231 ; (nformi.s33 + 0)
.s31:
122d : a9 30 __ LDA #$30
122f : 90 06 __ BCC $1237 ; (nformi.s32 + 0)
.s33:
1231 : a0 03 __ LDY #$03
1233 : b1 0d __ LDA (P0),y ; (si + 0)
1235 : e9 0a __ SBC #$0a
.s32:
1237 : 18 __ __ CLC
1238 : 65 05 __ ADC WORK + 2 
123a : a6 45 __ LDX T7 + 0 
123c : 9d e5 9f STA $9fe5,x ; (buff[0] + 49)
123f : c6 45 __ DEC T7 + 0 
1241 : a5 1b __ LDA ACCU + 0 
1243 : 05 1c __ ORA ACCU + 1 
1245 : d0 db __ BNE $1222 ; (nformi.l30 + 0)
.s6:
1247 : a9 ff __ LDA #$ff
1249 : a0 02 __ LDY #$02
124b : d1 0d __ CMP (P0),y ; (si + 0)
124d : d0 04 __ BNE $1253 ; (nformi.s28 + 0)
.s7:
124f : a9 0f __ LDA #$0f
1251 : d0 05 __ BNE $1258 ; (nformi.s40 + 0)
.s28:
1253 : 38 __ __ SEC
1254 : a9 10 __ LDA #$10
1256 : f1 0d __ SBC (P0),y ; (si + 0)
.s40:
1258 : a8 __ __ TAY
1259 : c4 45 __ CPY T7 + 0 
125b : b0 0d __ BCS $126a ; (nformi.s8 + 0)
.s27:
125d : a9 30 __ LDA #$30
.l41:
125f : a6 45 __ LDX T7 + 0 
1261 : 9d e5 9f STA $9fe5,x ; (buff[0] + 49)
1264 : c6 45 __ DEC T7 + 0 
1266 : c4 45 __ CPY T7 + 0 
1268 : 90 f5 __ BCC $125f ; (nformi.l41 + 0)
.s8:
126a : a0 07 __ LDY #$07
126c : b1 0d __ LDA (P0),y ; (si + 0)
126e : f0 1c __ BEQ $128c ; (nformi.s9 + 0)
.s25:
1270 : a5 44 __ LDA T6 + 0 
1272 : c9 10 __ CMP #$10
1274 : d0 16 __ BNE $128c ; (nformi.s9 + 0)
.s26:
1276 : a0 03 __ LDY #$03
1278 : b1 0d __ LDA (P0),y ; (si + 0)
127a : a8 __ __ TAY
127b : a9 30 __ LDA #$30
127d : a6 45 __ LDX T7 + 0 
127f : 9d e4 9f STA $9fe4,x ; (buff[0] + 48)
1282 : 98 __ __ TYA
1283 : 69 16 __ ADC #$16
1285 : 9d e5 9f STA $9fe5,x ; (buff[0] + 49)
1288 : ca __ __ DEX
1289 : ca __ __ DEX
128a : 86 45 __ STX T7 + 0 
.s9:
128c : a9 00 __ LDA #$00
128e : 85 1b __ STA ACCU + 0 
1290 : a5 43 __ LDA T5 + 0 
1292 : f0 0c __ BEQ $12a0 ; (nformi.s10 + 0)
.s24:
1294 : a9 2d __ LDA #$2d
.s23:
1296 : a6 45 __ LDX T7 + 0 
1298 : 9d e5 9f STA $9fe5,x ; (buff[0] + 49)
129b : c6 45 __ DEC T7 + 0 
129d : 4c aa 12 JMP $12aa ; (nformi.s11 + 0)
.s10:
12a0 : a0 05 __ LDY #$05
12a2 : b1 0d __ LDA (P0),y ; (si + 0)
12a4 : f0 04 __ BEQ $12aa ; (nformi.s11 + 0)
.s22:
12a6 : a9 2b __ LDA #$2b
12a8 : d0 ec __ BNE $1296 ; (nformi.s23 + 0)
.s11:
12aa : a6 45 __ LDX T7 + 0 
12ac : a0 06 __ LDY #$06
12ae : b1 0d __ LDA (P0),y ; (si + 0)
12b0 : d0 2b __ BNE $12dd ; (nformi.s18 + 0)
.l12:
12b2 : 8a __ __ TXA
12b3 : 18 __ __ CLC
12b4 : a0 01 __ LDY #$01
12b6 : 71 0d __ ADC (P0),y ; (si + 0)
12b8 : b0 04 __ BCS $12be ; (nformi.s16 + 0)
.s17:
12ba : c9 11 __ CMP #$11
12bc : 90 0a __ BCC $12c8 ; (nformi.s13 + 0)
.s16:
12be : a0 00 __ LDY #$00
12c0 : b1 0d __ LDA (P0),y ; (si + 0)
12c2 : 9d e5 9f STA $9fe5,x ; (buff[0] + 49)
12c5 : ca __ __ DEX
12c6 : b0 ea __ BCS $12b2 ; (nformi.l12 + 0)
.s13:
12c8 : e0 10 __ CPX #$10
12ca : b0 0e __ BCS $12da ; (nformi.s14 + 0)
.s15:
12cc : 88 __ __ DEY
.l38:
12cd : bd e6 9f LDA $9fe6,x ; (buffer[0] + 0)
12d0 : 91 0f __ STA (P2),y ; (str + 0)
12d2 : c8 __ __ INY
12d3 : e8 __ __ INX
12d4 : e0 10 __ CPX #$10
12d6 : 90 f5 __ BCC $12cd ; (nformi.l38 + 0)
.s39:
12d8 : 84 1b __ STY ACCU + 0 
.s14:
12da : a5 1b __ LDA ACCU + 0 
.s3:
12dc : 60 __ __ RTS
.s18:
12dd : e0 10 __ CPX #$10
12df : b0 1a __ BCS $12fb ; (nformi.l19 + 0)
.s21:
12e1 : a0 00 __ LDY #$00
.l36:
12e3 : bd e6 9f LDA $9fe6,x ; (buffer[0] + 0)
12e6 : 91 0f __ STA (P2),y ; (str + 0)
12e8 : c8 __ __ INY
12e9 : e8 __ __ INX
12ea : e0 10 __ CPX #$10
12ec : 90 f5 __ BCC $12e3 ; (nformi.l36 + 0)
.s37:
12ee : 84 1b __ STY ACCU + 0 
12f0 : b0 09 __ BCS $12fb ; (nformi.l19 + 0)
.s20:
12f2 : 88 __ __ DEY
12f3 : b1 0d __ LDA (P0),y ; (si + 0)
12f5 : a4 1b __ LDY ACCU + 0 
12f7 : 91 0f __ STA (P2),y ; (str + 0)
12f9 : e6 1b __ INC ACCU + 0 
.l19:
12fb : a5 1b __ LDA ACCU + 0 
12fd : a0 01 __ LDY #$01
12ff : d1 0d __ CMP (P0),y ; (si + 0)
1301 : 90 ef __ BCC $12f2 ; (nformi.s20 + 0)
1303 : 60 __ __ RTS
--------------------------------------------------------------------
nforml: ; nforml(const struct sinfo*,u8*,i32,bool)->u8
; 137, "C:/projects/programs/oscar64/include/stdio.c"
.s4:
1304 : a9 00 __ LDA #$00
1306 : 85 43 __ STA T4 + 0 
1308 : a5 15 __ LDA P8 ; (s + 0)
130a : f0 1f __ BEQ $132b ; (nforml.s5 + 0)
.s35:
130c : 24 14 __ BIT P7 ; (v + 3)
130e : 10 1b __ BPL $132b ; (nforml.s5 + 0)
.s36:
1310 : 38 __ __ SEC
1311 : a9 00 __ LDA #$00
1313 : e5 11 __ SBC P4 ; (v + 0)
1315 : 85 11 __ STA P4 ; (v + 0)
1317 : a9 00 __ LDA #$00
1319 : e5 12 __ SBC P5 ; (v + 1)
131b : 85 12 __ STA P5 ; (v + 1)
131d : a9 00 __ LDA #$00
131f : e5 13 __ SBC P6 ; (v + 2)
1321 : 85 13 __ STA P6 ; (v + 2)
1323 : a9 00 __ LDA #$00
1325 : e5 14 __ SBC P7 ; (v + 3)
1327 : 85 14 __ STA P7 ; (v + 3)
1329 : e6 43 __ INC T4 + 0 
.s5:
132b : a9 10 __ LDA #$10
132d : 85 44 __ STA T5 + 0 
132f : a5 14 __ LDA P7 ; (v + 3)
1331 : d0 0c __ BNE $133f ; (nforml.l43 + 0)
.s31:
1333 : a5 13 __ LDA P6 ; (v + 2)
1335 : d0 08 __ BNE $133f ; (nforml.l43 + 0)
.s32:
1337 : a5 12 __ LDA P5 ; (v + 1)
1339 : d0 04 __ BNE $133f ; (nforml.l43 + 0)
.s33:
133b : c5 11 __ CMP P4 ; (v + 0)
133d : b0 13 __ BCS $1352 ; (nforml.s6 + 0)
.l43:
133f : a5 11 __ LDA P4 ; (v + 0)
1341 : 85 1b __ STA ACCU + 0 
1343 : a5 12 __ LDA P5 ; (v + 1)
1345 : 85 1c __ STA ACCU + 1 
1347 : a5 13 __ LDA P6 ; (v + 2)
1349 : 85 1d __ STA ACCU + 2 
134b : a5 14 __ LDA P7 ; (v + 3)
134d : 85 1e __ STA ACCU + 3 
134f : 4c 0e 14 JMP $140e ; (nforml.l28 + 0)
.s6:
1352 : a9 ff __ LDA #$ff
1354 : a0 02 __ LDY #$02
1356 : d1 0d __ CMP (P0),y ; (si + 0)
1358 : d0 04 __ BNE $135e ; (nforml.s27 + 0)
.s7:
135a : a9 0f __ LDA #$0f
135c : d0 05 __ BNE $1363 ; (nforml.s41 + 0)
.s27:
135e : 38 __ __ SEC
135f : a9 10 __ LDA #$10
1361 : f1 0d __ SBC (P0),y ; (si + 0)
.s41:
1363 : a8 __ __ TAY
1364 : c4 44 __ CPY T5 + 0 
1366 : b0 0d __ BCS $1375 ; (nforml.s8 + 0)
.s26:
1368 : a9 30 __ LDA #$30
.l42:
136a : a6 44 __ LDX T5 + 0 
136c : 9d e5 9f STA $9fe5,x ; (buff[0] + 49)
136f : c6 44 __ DEC T5 + 0 
1371 : c4 44 __ CPY T5 + 0 
1373 : 90 f5 __ BCC $136a ; (nforml.l42 + 0)
.s8:
1375 : a0 07 __ LDY #$07
1377 : b1 0d __ LDA (P0),y ; (si + 0)
1379 : f0 1d __ BEQ $1398 ; (nforml.s9 + 0)
.s24:
137b : a9 10 __ LDA #$10
137d : a0 04 __ LDY #$04
137f : d1 0d __ CMP (P0),y ; (si + 0)
1381 : d0 15 __ BNE $1398 ; (nforml.s9 + 0)
.s25:
1383 : 88 __ __ DEY
1384 : b1 0d __ LDA (P0),y ; (si + 0)
1386 : a8 __ __ TAY
1387 : a9 30 __ LDA #$30
1389 : a6 44 __ LDX T5 + 0 
138b : 9d e4 9f STA $9fe4,x ; (buff[0] + 48)
138e : 98 __ __ TYA
138f : 69 16 __ ADC #$16
1391 : 9d e5 9f STA $9fe5,x ; (buff[0] + 49)
1394 : ca __ __ DEX
1395 : ca __ __ DEX
1396 : 86 44 __ STX T5 + 0 
.s9:
1398 : a9 00 __ LDA #$00
139a : 85 1b __ STA ACCU + 0 
139c : a5 43 __ LDA T4 + 0 
139e : f0 0c __ BEQ $13ac ; (nforml.s10 + 0)
.s23:
13a0 : a9 2d __ LDA #$2d
.s22:
13a2 : a6 44 __ LDX T5 + 0 
13a4 : 9d e5 9f STA $9fe5,x ; (buff[0] + 49)
13a7 : c6 44 __ DEC T5 + 0 
13a9 : 4c b6 13 JMP $13b6 ; (nforml.s11 + 0)
.s10:
13ac : a0 05 __ LDY #$05
13ae : b1 0d __ LDA (P0),y ; (si + 0)
13b0 : f0 04 __ BEQ $13b6 ; (nforml.s11 + 0)
.s21:
13b2 : a9 2b __ LDA #$2b
13b4 : d0 ec __ BNE $13a2 ; (nforml.s22 + 0)
.s11:
13b6 : a0 06 __ LDY #$06
13b8 : a6 44 __ LDX T5 + 0 
13ba : b1 0d __ LDA (P0),y ; (si + 0)
13bc : d0 29 __ BNE $13e7 ; (nforml.s17 + 0)
.l12:
13be : 8a __ __ TXA
13bf : 18 __ __ CLC
13c0 : a0 01 __ LDY #$01
13c2 : 71 0d __ ADC (P0),y ; (si + 0)
13c4 : b0 04 __ BCS $13ca ; (nforml.s15 + 0)
.s16:
13c6 : c9 11 __ CMP #$11
13c8 : 90 0a __ BCC $13d4 ; (nforml.s13 + 0)
.s15:
13ca : a0 00 __ LDY #$00
13cc : b1 0d __ LDA (P0),y ; (si + 0)
13ce : 9d e5 9f STA $9fe5,x ; (buff[0] + 49)
13d1 : ca __ __ DEX
13d2 : b0 ea __ BCS $13be ; (nforml.l12 + 0)
.s13:
13d4 : e0 10 __ CPX #$10
13d6 : b0 0e __ BCS $13e6 ; (nforml.s3 + 0)
.s14:
13d8 : 88 __ __ DEY
.l39:
13d9 : bd e6 9f LDA $9fe6,x ; (buffer[0] + 0)
13dc : 91 0f __ STA (P2),y ; (str + 0)
13de : c8 __ __ INY
13df : e8 __ __ INX
13e0 : e0 10 __ CPX #$10
13e2 : 90 f5 __ BCC $13d9 ; (nforml.l39 + 0)
.s40:
13e4 : 84 1b __ STY ACCU + 0 
.s3:
13e6 : 60 __ __ RTS
.s17:
13e7 : e0 10 __ CPX #$10
13e9 : b0 1a __ BCS $1405 ; (nforml.l18 + 0)
.s20:
13eb : a0 00 __ LDY #$00
.l37:
13ed : bd e6 9f LDA $9fe6,x ; (buffer[0] + 0)
13f0 : 91 0f __ STA (P2),y ; (str + 0)
13f2 : c8 __ __ INY
13f3 : e8 __ __ INX
13f4 : e0 10 __ CPX #$10
13f6 : 90 f5 __ BCC $13ed ; (nforml.l37 + 0)
.s38:
13f8 : 84 1b __ STY ACCU + 0 
13fa : b0 09 __ BCS $1405 ; (nforml.l18 + 0)
.s19:
13fc : 88 __ __ DEY
13fd : b1 0d __ LDA (P0),y ; (si + 0)
13ff : a4 1b __ LDY ACCU + 0 
1401 : 91 0f __ STA (P2),y ; (str + 0)
1403 : e6 1b __ INC ACCU + 0 
.l18:
1405 : a5 1b __ LDA ACCU + 0 
1407 : a0 01 __ LDY #$01
1409 : d1 0d __ CMP (P0),y ; (si + 0)
140b : 90 ef __ BCC $13fc ; (nforml.s19 + 0)
140d : 60 __ __ RTS
.l28:
140e : a0 04 __ LDY #$04
1410 : b1 0d __ LDA (P0),y ; (si + 0)
1412 : 85 03 __ STA WORK + 0 
1414 : a9 00 __ LDA #$00
1416 : 85 04 __ STA WORK + 1 
1418 : 20 e5 22 JSR $22e5 ; (divmod32@proxy + 0)
141b : a5 07 __ LDA WORK + 4 
141d : c9 0a __ CMP #$0a
141f : b0 04 __ BCS $1425 ; (nforml.s34 + 0)
.s29:
1421 : a9 30 __ LDA #$30
1423 : 90 06 __ BCC $142b ; (nforml.s30 + 0)
.s34:
1425 : a0 03 __ LDY #$03
1427 : b1 0d __ LDA (P0),y ; (si + 0)
1429 : e9 0a __ SBC #$0a
.s30:
142b : 18 __ __ CLC
142c : 65 07 __ ADC WORK + 4 
142e : a6 44 __ LDX T5 + 0 
1430 : 9d e5 9f STA $9fe5,x ; (buff[0] + 49)
1433 : a5 1b __ LDA ACCU + 0 
1435 : 85 11 __ STA P4 ; (v + 0)
1437 : a5 1c __ LDA ACCU + 1 
1439 : 85 12 __ STA P5 ; (v + 1)
143b : a5 1d __ LDA ACCU + 2 
143d : 85 13 __ STA P6 ; (v + 2)
143f : a5 1e __ LDA ACCU + 3 
1441 : 85 14 __ STA P7 ; (v + 3)
1443 : c6 44 __ DEC T5 + 0 
1445 : aa __ __ TAX
1446 : d0 c6 __ BNE $140e ; (nforml.l28 + 0)
1448 : 4c 33 13 JMP $1333 ; (nforml.s31 + 0)
--------------------------------------------------------------------
nformf: ; nformf(const struct sinfo*,u8*,float,u8)->u8
; 199, "C:/projects/programs/oscar64/include/stdio.c"
.s1:
144b : a5 53 __ LDA T10 + 0 
144d : 8d ed 9f STA $9fed ; (nformf@stack + 0)
1450 : a5 54 __ LDA T11 + 0 
1452 : 8d ee 9f STA $9fee ; (nformf@stack + 1)
.s4:
1455 : a5 11 __ LDA P4 ; (f + 0)
1457 : 85 43 __ STA T0 + 0 
1459 : a5 12 __ LDA P5 ; (f + 1)
145b : 85 44 __ STA T0 + 1 
145d : a5 14 __ LDA P7 ; (f + 3)
145f : 29 7f __ AND #$7f
1461 : 05 13 __ ORA P6 ; (f + 2)
1463 : 05 12 __ ORA P5 ; (f + 1)
1465 : a6 13 __ LDX P6 ; (f + 2)
1467 : 86 45 __ STX T0 + 2 
1469 : 05 11 __ ORA P4 ; (f + 0)
146b : f0 14 __ BEQ $1481 ; (nformf.s5 + 0)
.s89:
146d : 24 14 __ BIT P7 ; (f + 3)
146f : 10 10 __ BPL $1481 ; (nformf.s5 + 0)
.s88:
1471 : a9 2d __ LDA #$2d
1473 : a0 00 __ LDY #$00
1475 : 91 0f __ STA (P2),y ; (str + 0)
1477 : a5 14 __ LDA P7 ; (f + 3)
1479 : 49 80 __ EOR #$80
147b : 85 14 __ STA P7 ; (f + 3)
.s87:
147d : a9 01 __ LDA #$01
147f : d0 0e __ BNE $148f ; (nformf.s6 + 0)
.s5:
1481 : a0 05 __ LDY #$05
1483 : b1 0d __ LDA (P0),y ; (si + 0)
1485 : f0 08 __ BEQ $148f ; (nformf.s6 + 0)
.s86:
1487 : a9 2b __ LDA #$2b
1489 : a0 00 __ LDY #$00
148b : 91 0f __ STA (P2),y ; (str + 0)
148d : a9 01 __ LDA #$01
.s6:
148f : 85 52 __ STA T9 + 0 
1491 : 8a __ __ TXA
1492 : 0a __ __ ASL
1493 : a5 14 __ LDA P7 ; (f + 3)
1495 : 2a __ __ ROL
1496 : c9 ff __ CMP #$ff
1498 : d0 29 __ BNE $14c3 ; (nformf.s7 + 0)
.s85:
149a : a0 03 __ LDY #$03
149c : b1 0d __ LDA (P0),y ; (si + 0)
149e : 69 07 __ ADC #$07
14a0 : a4 52 __ LDY T9 + 0 
14a2 : 91 0f __ STA (P2),y ; (str + 0)
14a4 : 18 __ __ CLC
14a5 : a0 03 __ LDY #$03
14a7 : b1 0d __ LDA (P0),y ; (si + 0)
14a9 : 69 0d __ ADC #$0d
14ab : a4 52 __ LDY T9 + 0 
14ad : c8 __ __ INY
14ae : 91 0f __ STA (P2),y ; (str + 0)
14b0 : 18 __ __ CLC
14b1 : a0 03 __ LDY #$03
14b3 : b1 0d __ LDA (P0),y ; (si + 0)
14b5 : 69 05 __ ADC #$05
14b7 : a4 52 __ LDY T9 + 0 
14b9 : c8 __ __ INY
14ba : c8 __ __ INY
14bb : 91 0f __ STA (P2),y ; (str + 0)
14bd : c8 __ __ INY
14be : 84 52 __ STY T9 + 0 
14c0 : 4c 95 17 JMP $1795 ; (nformf.s27 + 0)
.s7:
14c3 : a0 02 __ LDY #$02
14c5 : b1 0d __ LDA (P0),y ; (si + 0)
14c7 : a6 14 __ LDX P7 ; (f + 3)
14c9 : 86 46 __ STX T0 + 3 
14cb : c9 ff __ CMP #$ff
14cd : d0 02 __ BNE $14d1 ; (nformf.s84 + 0)
.s8:
14cf : a9 06 __ LDA #$06
.s84:
14d1 : 85 50 __ STA T7 + 0 
14d3 : a9 00 __ LDA #$00
14d5 : 85 4d __ STA T5 + 0 
14d7 : 85 4e __ STA T5 + 1 
14d9 : 8a __ __ TXA
14da : 29 7f __ AND #$7f
14dc : 05 13 __ ORA P6 ; (f + 2)
14de : 05 12 __ ORA P5 ; (f + 1)
14e0 : 05 11 __ ORA P4 ; (f + 0)
14e2 : d0 03 __ BNE $14e7 ; (nformf.s63 + 0)
14e4 : 4c b9 15 JMP $15b9 ; (nformf.s9 + 0)
.s63:
14e7 : 8a __ __ TXA
14e8 : 30 51 __ BMI $153b ; (nformf.l72 + 0)
.s81:
14ea : c9 44 __ CMP #$44
14ec : d0 06 __ BNE $14f4 ; (nformf.l83 + 0)
.s82:
14ee : a5 13 __ LDA P6 ; (f + 2)
14f0 : c9 7a __ CMP #$7a
14f2 : f0 02 __ BEQ $14f6 ; (nformf.l78 + 0)
.l83:
14f4 : 90 35 __ BCC $152b ; (nformf.s64 + 0)
.l78:
14f6 : 18 __ __ CLC
14f7 : a5 4d __ LDA T5 + 0 
14f9 : 69 03 __ ADC #$03
14fb : 85 4d __ STA T5 + 0 
14fd : 90 02 __ BCC $1501 ; (nformf.s103 + 0)
.s102:
14ff : e6 4e __ INC T5 + 1 
.s103:
1501 : a9 7a __ LDA #$7a
1503 : 85 05 __ STA WORK + 2 
1505 : a9 44 __ LDA #$44
1507 : 85 06 __ STA WORK + 3 
1509 : 20 b7 22 JSR $22b7 ; (freg@proxy + 0)
150c : 20 45 1f JSR $1f45 ; (crt_fdiv + 0)
150f : a5 1b __ LDA ACCU + 0 
1511 : 85 43 __ STA T0 + 0 
1513 : a5 1c __ LDA ACCU + 1 
1515 : 85 44 __ STA T0 + 1 
1517 : a6 1d __ LDX ACCU + 2 
1519 : 86 45 __ STX T0 + 2 
151b : a5 1e __ LDA ACCU + 3 
151d : 85 46 __ STA T0 + 3 
151f : 30 0a __ BMI $152b ; (nformf.s64 + 0)
.s79:
1521 : c9 44 __ CMP #$44
1523 : d0 cf __ BNE $14f4 ; (nformf.l83 + 0)
.s80:
1525 : e0 7a __ CPX #$7a
1527 : f0 cd __ BEQ $14f6 ; (nformf.l78 + 0)
1529 : d0 c9 __ BNE $14f4 ; (nformf.l83 + 0)
.s64:
152b : a5 46 __ LDA T0 + 3 
152d : 30 0c __ BMI $153b ; (nformf.l72 + 0)
.s76:
152f : c9 3f __ CMP #$3f
1531 : d0 06 __ BNE $1539 ; (nformf.s75 + 0)
.s77:
1533 : a5 45 __ LDA T0 + 2 
1535 : c9 80 __ CMP #$80
1537 : f0 40 __ BEQ $1579 ; (nformf.s65 + 0)
.s75:
1539 : b0 3e __ BCS $1579 ; (nformf.s65 + 0)
.l72:
153b : 38 __ __ SEC
153c : a5 4d __ LDA T5 + 0 
153e : e9 03 __ SBC #$03
1540 : 85 4d __ STA T5 + 0 
1542 : b0 02 __ BCS $1546 ; (nformf.s98 + 0)
.s97:
1544 : c6 4e __ DEC T5 + 1 
.s98:
1546 : a9 00 __ LDA #$00
1548 : 85 1b __ STA ACCU + 0 
154a : 85 1c __ STA ACCU + 1 
154c : a9 7a __ LDA #$7a
154e : 85 1d __ STA ACCU + 2 
1550 : a9 44 __ LDA #$44
1552 : 85 1e __ STA ACCU + 3 
1554 : a2 43 __ LDX #$43
1556 : 20 4f 1d JSR $1d4f ; (freg + 4)
1559 : 20 7d 1e JSR $1e7d ; (crt_fmul + 0)
155c : a5 1b __ LDA ACCU + 0 
155e : 85 43 __ STA T0 + 0 
1560 : a5 1c __ LDA ACCU + 1 
1562 : 85 44 __ STA T0 + 1 
1564 : a6 1d __ LDX ACCU + 2 
1566 : 86 45 __ STX T0 + 2 
1568 : a5 1e __ LDA ACCU + 3 
156a : 85 46 __ STA T0 + 3 
156c : 30 cd __ BMI $153b ; (nformf.l72 + 0)
.s73:
156e : c9 3f __ CMP #$3f
1570 : 90 c9 __ BCC $153b ; (nformf.l72 + 0)
.s106:
1572 : d0 05 __ BNE $1579 ; (nformf.s65 + 0)
.s74:
1574 : e0 80 __ CPX #$80
1576 : 4c 39 15 JMP $1539 ; (nformf.s75 + 0)
.s65:
1579 : a5 46 __ LDA T0 + 3 
157b : 30 3c __ BMI $15b9 ; (nformf.s9 + 0)
.s69:
157d : c9 41 __ CMP #$41
157f : d0 06 __ BNE $1587 ; (nformf.l71 + 0)
.s70:
1581 : a5 45 __ LDA T0 + 2 
1583 : c9 20 __ CMP #$20
1585 : f0 02 __ BEQ $1589 ; (nformf.l66 + 0)
.l71:
1587 : 90 30 __ BCC $15b9 ; (nformf.s9 + 0)
.l66:
1589 : e6 4d __ INC T5 + 0 
158b : d0 02 __ BNE $158f ; (nformf.s101 + 0)
.s100:
158d : e6 4e __ INC T5 + 1 
.s101:
158f : a9 20 __ LDA #$20
1591 : 85 05 __ STA WORK + 2 
1593 : a9 41 __ LDA #$41
1595 : 85 06 __ STA WORK + 3 
1597 : 20 b7 22 JSR $22b7 ; (freg@proxy + 0)
159a : 20 45 1f JSR $1f45 ; (crt_fdiv + 0)
159d : a5 1b __ LDA ACCU + 0 
159f : 85 43 __ STA T0 + 0 
15a1 : a5 1c __ LDA ACCU + 1 
15a3 : 85 44 __ STA T0 + 1 
15a5 : a6 1d __ LDX ACCU + 2 
15a7 : 86 45 __ STX T0 + 2 
15a9 : a5 1e __ LDA ACCU + 3 
15ab : 85 46 __ STA T0 + 3 
15ad : 30 0a __ BMI $15b9 ; (nformf.s9 + 0)
.s67:
15af : c9 41 __ CMP #$41
15b1 : d0 d4 __ BNE $1587 ; (nformf.l71 + 0)
.s68:
15b3 : e0 20 __ CPX #$20
15b5 : f0 d2 __ BEQ $1589 ; (nformf.l66 + 0)
15b7 : d0 ce __ BNE $1587 ; (nformf.l71 + 0)
.s9:
15b9 : a5 15 __ LDA P8 ; (type + 0)
15bb : c9 65 __ CMP #$65
15bd : d0 04 __ BNE $15c3 ; (nformf.s11 + 0)
.s10:
15bf : a9 01 __ LDA #$01
15c1 : d0 02 __ BNE $15c5 ; (nformf.s12 + 0)
.s11:
15c3 : a9 00 __ LDA #$00
.s12:
15c5 : 85 53 __ STA T10 + 0 
15c7 : a6 50 __ LDX T7 + 0 
15c9 : e8 __ __ INX
15ca : 86 4f __ STX T6 + 0 
15cc : a5 15 __ LDA P8 ; (type + 0)
15ce : c9 67 __ CMP #$67
15d0 : d0 13 __ BNE $15e5 ; (nformf.s13 + 0)
.s59:
15d2 : a5 4e __ LDA T5 + 1 
15d4 : 30 08 __ BMI $15de ; (nformf.s60 + 0)
.s62:
15d6 : d0 06 __ BNE $15de ; (nformf.s60 + 0)
.s61:
15d8 : a5 4d __ LDA T5 + 0 
15da : c9 04 __ CMP #$04
15dc : 90 07 __ BCC $15e5 ; (nformf.s13 + 0)
.s60:
15de : a9 01 __ LDA #$01
15e0 : 85 53 __ STA T10 + 0 
15e2 : 4c 22 18 JMP $1822 ; (nformf.s51 + 0)
.s13:
15e5 : a5 53 __ LDA T10 + 0 
15e7 : d0 f9 __ BNE $15e2 ; (nformf.s60 + 4)
.s14:
15e9 : 24 4e __ BIT T5 + 1 
15eb : 10 35 __ BPL $1622 ; (nformf.s15 + 0)
.s50:
15ed : a5 43 __ LDA T0 + 0 
15ef : 85 1b __ STA ACCU + 0 
15f1 : a5 44 __ LDA T0 + 1 
15f3 : 85 1c __ STA ACCU + 1 
15f5 : a5 45 __ LDA T0 + 2 
15f7 : 85 1d __ STA ACCU + 2 
15f9 : a5 46 __ LDA T0 + 3 
15fb : 85 1e __ STA ACCU + 3 
.l90:
15fd : 20 a4 22 JSR $22a4 ; (freg@proxy + 0)
1600 : 20 45 1f JSR $1f45 ; (crt_fdiv + 0)
1603 : 18 __ __ CLC
1604 : a5 4d __ LDA T5 + 0 
1606 : 69 01 __ ADC #$01
1608 : 85 4d __ STA T5 + 0 
160a : a5 4e __ LDA T5 + 1 
160c : 69 00 __ ADC #$00
160e : 85 4e __ STA T5 + 1 
1610 : 30 eb __ BMI $15fd ; (nformf.l90 + 0)
.s91:
1612 : a5 1e __ LDA ACCU + 3 
1614 : 85 46 __ STA T0 + 3 
1616 : a5 1d __ LDA ACCU + 2 
1618 : 85 45 __ STA T0 + 2 
161a : a5 1c __ LDA ACCU + 1 
161c : 85 44 __ STA T0 + 1 
161e : a5 1b __ LDA ACCU + 0 
1620 : 85 43 __ STA T0 + 0 
.s15:
1622 : 18 __ __ CLC
1623 : a5 50 __ LDA T7 + 0 
1625 : 65 4d __ ADC T5 + 0 
1627 : 18 __ __ CLC
1628 : 69 01 __ ADC #$01
162a : 85 4f __ STA T6 + 0 
162c : c9 07 __ CMP #$07
162e : 90 14 __ BCC $1644 ; (nformf.s49 + 0)
.s16:
1630 : ad 30 23 LDA $2330 ; (fround5[0] + 24)
1633 : 85 47 __ STA T1 + 0 
1635 : ad 31 23 LDA $2331 ; (fround5[0] + 25)
1638 : 85 48 __ STA T1 + 1 
163a : ad 32 23 LDA $2332 ; (fround5[0] + 26)
163d : 85 49 __ STA T1 + 2 
163f : ad 33 23 LDA $2333 ; (fround5[0] + 27)
1642 : b0 15 __ BCS $1659 ; (nformf.s17 + 0)
.s49:
1644 : 0a __ __ ASL
1645 : 0a __ __ ASL
1646 : aa __ __ TAX
1647 : bd 14 23 LDA $2314,x ; (start_vy[0] + 4)
164a : 85 47 __ STA T1 + 0 
164c : bd 15 23 LDA $2315,x ; (start_vy[0] + 5)
164f : 85 48 __ STA T1 + 1 
1651 : bd 16 23 LDA $2316,x ; (start_vy[0] + 6)
1654 : 85 49 __ STA T1 + 2 
1656 : bd 17 23 LDA $2317,x ; (start_vy[0] + 7)
.s17:
1659 : 85 4a __ STA T1 + 3 
165b : a2 47 __ LDX #$47
165d : 20 d2 22 JSR $22d2 ; (freg@proxy + 0)
1660 : 20 96 1d JSR $1d96 ; (faddsub + 6)
1663 : a5 1c __ LDA ACCU + 1 
1665 : 85 12 __ STA P5 ; (f + 1)
1667 : a5 1d __ LDA ACCU + 2 
1669 : 85 13 __ STA P6 ; (f + 2)
166b : a6 1b __ LDX ACCU + 0 
166d : a5 1e __ LDA ACCU + 3 
166f : 85 14 __ STA P7 ; (f + 3)
1671 : 30 22 __ BMI $1695 ; (nformf.s18 + 0)
.s46:
1673 : c9 41 __ CMP #$41
1675 : d0 06 __ BNE $167d ; (nformf.s48 + 0)
.s47:
1677 : a5 13 __ LDA P6 ; (f + 2)
1679 : c9 20 __ CMP #$20
167b : f0 02 __ BEQ $167f ; (nformf.s45 + 0)
.s48:
167d : 90 16 __ BCC $1695 ; (nformf.s18 + 0)
.s45:
167f : 20 a4 22 JSR $22a4 ; (freg@proxy + 0)
1682 : 20 45 1f JSR $1f45 ; (crt_fdiv + 0)
1685 : a5 1c __ LDA ACCU + 1 
1687 : 85 12 __ STA P5 ; (f + 1)
1689 : a5 1d __ LDA ACCU + 2 
168b : 85 13 __ STA P6 ; (f + 2)
168d : a5 1e __ LDA ACCU + 3 
168f : 85 14 __ STA P7 ; (f + 3)
1691 : c6 50 __ DEC T7 + 0 
1693 : a6 1b __ LDX ACCU + 0 
.s18:
1695 : 38 __ __ SEC
1696 : a5 4f __ LDA T6 + 0 
1698 : e5 50 __ SBC T7 + 0 
169a : 85 4b __ STA T4 + 0 
169c : a5 4f __ LDA T6 + 0 
169e : c9 15 __ CMP #$15
16a0 : 90 04 __ BCC $16a6 ; (nformf.s19 + 0)
.s44:
16a2 : a9 14 __ LDA #$14
16a4 : 85 4f __ STA T6 + 0 
.s19:
16a6 : a5 4b __ LDA T4 + 0 
16a8 : d0 08 __ BNE $16b2 ; (nformf.s21 + 0)
.s20:
16aa : a9 30 __ LDA #$30
16ac : a4 52 __ LDY T9 + 0 
16ae : 91 0f __ STA (P2),y ; (str + 0)
16b0 : e6 52 __ INC T9 + 0 
.s21:
16b2 : a9 00 __ LDA #$00
16b4 : 85 54 __ STA T11 + 0 
16b6 : c5 4b __ CMP T4 + 0 
16b8 : f0 61 __ BEQ $171b ; (nformf.l43 + 0)
.s23:
16ba : c9 07 __ CMP #$07
16bc : 90 04 __ BCC $16c2 ; (nformf.s24 + 0)
.l42:
16be : a9 30 __ LDA #$30
16c0 : b0 47 __ BCS $1709 ; (nformf.l25 + 0)
.s24:
16c2 : 86 1b __ STX ACCU + 0 
16c4 : 86 43 __ STX T0 + 0 
16c6 : a5 12 __ LDA P5 ; (f + 1)
16c8 : 85 1c __ STA ACCU + 1 
16ca : 85 44 __ STA T0 + 1 
16cc : a5 13 __ LDA P6 ; (f + 2)
16ce : 85 1d __ STA ACCU + 2 
16d0 : 85 45 __ STA T0 + 2 
16d2 : a5 14 __ LDA P7 ; (f + 3)
16d4 : 85 1e __ STA ACCU + 3 
16d6 : 85 46 __ STA T0 + 3 
16d8 : 20 0c 21 JSR $210c ; (f32_to_i16 + 0)
16db : a5 1b __ LDA ACCU + 0 
16dd : 85 51 __ STA T8 + 0 
16df : 20 58 21 JSR $2158 ; (sint16_to_float + 0)
16e2 : a2 43 __ LDX #$43
16e4 : 20 4f 1d JSR $1d4f ; (freg + 4)
16e7 : a5 1e __ LDA ACCU + 3 
16e9 : 49 80 __ EOR #$80
16eb : 85 1e __ STA ACCU + 3 
16ed : 20 96 1d JSR $1d96 ; (faddsub + 6)
16f0 : 20 a4 22 JSR $22a4 ; (freg@proxy + 0)
16f3 : 20 7d 1e JSR $1e7d ; (crt_fmul + 0)
16f6 : a5 1c __ LDA ACCU + 1 
16f8 : 85 12 __ STA P5 ; (f + 1)
16fa : a5 1d __ LDA ACCU + 2 
16fc : 85 13 __ STA P6 ; (f + 2)
16fe : a5 1e __ LDA ACCU + 3 
1700 : 85 14 __ STA P7 ; (f + 3)
1702 : 18 __ __ CLC
1703 : a5 51 __ LDA T8 + 0 
1705 : 69 30 __ ADC #$30
1707 : a6 1b __ LDX ACCU + 0 
.l25:
1709 : a4 52 __ LDY T9 + 0 
170b : 91 0f __ STA (P2),y ; (str + 0)
170d : e6 52 __ INC T9 + 0 
170f : e6 54 __ INC T11 + 0 
1711 : a5 54 __ LDA T11 + 0 
1713 : c5 4f __ CMP T6 + 0 
1715 : b0 14 __ BCS $172b ; (nformf.s26 + 0)
.s22:
1717 : c5 4b __ CMP T4 + 0 
1719 : d0 9f __ BNE $16ba ; (nformf.s23 + 0)
.l43:
171b : a9 2e __ LDA #$2e
171d : a4 52 __ LDY T9 + 0 
171f : 91 0f __ STA (P2),y ; (str + 0)
1721 : a5 54 __ LDA T11 + 0 
1723 : c9 07 __ CMP #$07
1725 : e6 52 __ INC T9 + 0 
1727 : 90 99 __ BCC $16c2 ; (nformf.s24 + 0)
1729 : b0 93 __ BCS $16be ; (nformf.l42 + 0)
.s26:
172b : a5 53 __ LDA T10 + 0 
172d : f0 66 __ BEQ $1795 ; (nformf.s27 + 0)
.s38:
172f : a0 03 __ LDY #$03
1731 : b1 0d __ LDA (P0),y ; (si + 0)
1733 : 69 03 __ ADC #$03
1735 : a4 52 __ LDY T9 + 0 
1737 : 91 0f __ STA (P2),y ; (str + 0)
1739 : c8 __ __ INY
173a : 84 52 __ STY T9 + 0 
173c : 24 4e __ BIT T5 + 1 
173e : 30 06 __ BMI $1746 ; (nformf.s41 + 0)
.s39:
1740 : a9 2b __ LDA #$2b
1742 : 91 0f __ STA (P2),y ; (str + 0)
1744 : d0 11 __ BNE $1757 ; (nformf.s40 + 0)
.s41:
1746 : a9 2d __ LDA #$2d
1748 : 91 0f __ STA (P2),y ; (str + 0)
174a : 38 __ __ SEC
174b : a9 00 __ LDA #$00
174d : e5 4d __ SBC T5 + 0 
174f : 85 4d __ STA T5 + 0 
1751 : a9 00 __ LDA #$00
1753 : e5 4e __ SBC T5 + 1 
1755 : 85 4e __ STA T5 + 1 
.s40:
1757 : a5 4d __ LDA T5 + 0 
1759 : 85 1b __ STA ACCU + 0 
175b : a5 4e __ LDA T5 + 1 
175d : 85 1c __ STA ACCU + 1 
175f : e6 52 __ INC T9 + 0 
1761 : a9 0a __ LDA #$0a
1763 : 85 03 __ STA WORK + 0 
1765 : a9 00 __ LDA #$00
1767 : 85 04 __ STA WORK + 1 
1769 : 20 f3 1f JSR $1ff3 ; (divs16 + 0)
176c : 18 __ __ CLC
176d : a5 1b __ LDA ACCU + 0 
176f : 69 30 __ ADC #$30
1771 : a4 52 __ LDY T9 + 0 
1773 : 91 0f __ STA (P2),y ; (str + 0)
1775 : a5 4d __ LDA T5 + 0 
1777 : 85 1b __ STA ACCU + 0 
1779 : a5 4e __ LDA T5 + 1 
177b : 85 1c __ STA ACCU + 1 
177d : e6 52 __ INC T9 + 0 
177f : a9 0a __ LDA #$0a
1781 : 85 03 __ STA WORK + 0 
1783 : a9 00 __ LDA #$00
1785 : 85 04 __ STA WORK + 1 
1787 : 20 b5 20 JSR $20b5 ; (mods16 + 0)
178a : 18 __ __ CLC
178b : a5 05 __ LDA WORK + 2 
178d : 69 30 __ ADC #$30
178f : a4 52 __ LDY T9 + 0 
1791 : 91 0f __ STA (P2),y ; (str + 0)
1793 : e6 52 __ INC T9 + 0 
.s27:
1795 : a5 52 __ LDA T9 + 0 
1797 : a0 01 __ LDY #$01
1799 : d1 0d __ CMP (P0),y ; (si + 0)
179b : b0 69 __ BCS $1806 ; (nformf.s3 + 0)
.s28:
179d : a0 06 __ LDY #$06
179f : b1 0d __ LDA (P0),y ; (si + 0)
17a1 : f0 04 __ BEQ $17a7 ; (nformf.s29 + 0)
.s92:
17a3 : a6 52 __ LDX T9 + 0 
17a5 : 90 6c __ BCC $1813 ; (nformf.l36 + 0)
.s29:
17a7 : a5 52 __ LDA T9 + 0 
17a9 : f0 3c __ BEQ $17e7 ; (nformf.s30 + 0)
.s35:
17ab : e9 00 __ SBC #$00
17ad : a2 00 __ LDX #$00
17af : b0 01 __ BCS $17b2 ; (nformf.s105 + 0)
.s104:
17b1 : ca __ __ DEX
.s105:
17b2 : 18 __ __ CLC
17b3 : 65 0f __ ADC P2 ; (str + 0)
17b5 : 85 43 __ STA T0 + 0 
17b7 : 8a __ __ TXA
17b8 : 65 10 __ ADC P3 ; (str + 1)
17ba : 85 44 __ STA T0 + 1 
17bc : a9 01 __ LDA #$01
17be : 85 47 __ STA T1 + 0 
17c0 : a6 10 __ LDX P3 ; (str + 1)
17c2 : 38 __ __ SEC
.l93:
17c3 : a0 01 __ LDY #$01
17c5 : b1 0d __ LDA (P0),y ; (si + 0)
17c7 : e5 47 __ SBC T1 + 0 
17c9 : 85 4b __ STA T4 + 0 
17cb : 8a __ __ TXA
17cc : 69 ff __ ADC #$ff
17ce : 85 4c __ STA T4 + 1 
17d0 : 88 __ __ DEY
17d1 : b1 43 __ LDA (T0 + 0),y 
17d3 : a4 0f __ LDY P2 ; (str + 0)
17d5 : 91 4b __ STA (T4 + 0),y 
17d7 : a5 43 __ LDA T0 + 0 
17d9 : d0 02 __ BNE $17dd ; (nformf.s96 + 0)
.s95:
17db : c6 44 __ DEC T0 + 1 
.s96:
17dd : c6 43 __ DEC T0 + 0 
17df : e6 47 __ INC T1 + 0 
17e1 : a5 52 __ LDA T9 + 0 
17e3 : c5 47 __ CMP T1 + 0 
17e5 : b0 dc __ BCS $17c3 ; (nformf.l93 + 0)
.s30:
17e7 : a9 00 __ LDA #$00
17e9 : 85 4b __ STA T4 + 0 
17eb : 90 08 __ BCC $17f5 ; (nformf.l31 + 0)
.s33:
17ed : a9 20 __ LDA #$20
17ef : a4 4b __ LDY T4 + 0 
17f1 : 91 0f __ STA (P2),y ; (str + 0)
17f3 : e6 4b __ INC T4 + 0 
.l31:
17f5 : a0 01 __ LDY #$01
17f7 : b1 0d __ LDA (P0),y ; (si + 0)
17f9 : 38 __ __ SEC
17fa : e5 52 __ SBC T9 + 0 
17fc : 90 ef __ BCC $17ed ; (nformf.s33 + 0)
.s34:
17fe : c5 4b __ CMP T4 + 0 
1800 : 90 02 __ BCC $1804 ; (nformf.s32 + 0)
.s94:
1802 : d0 e9 __ BNE $17ed ; (nformf.s33 + 0)
.s32:
1804 : b1 0d __ LDA (P0),y ; (si + 0)
.s3:
1806 : 85 1b __ STA ACCU + 0 
1808 : ad ed 9f LDA $9fed ; (nformf@stack + 0)
180b : 85 53 __ STA T10 + 0 
180d : ad ee 9f LDA $9fee ; (nformf@stack + 1)
1810 : 85 54 __ STA T11 + 0 
1812 : 60 __ __ RTS
.l36:
1813 : 8a __ __ TXA
1814 : a0 01 __ LDY #$01
1816 : d1 0d __ CMP (P0),y ; (si + 0)
1818 : b0 ea __ BCS $1804 ; (nformf.s32 + 0)
.s37:
181a : a8 __ __ TAY
181b : a9 20 __ LDA #$20
181d : 91 0f __ STA (P2),y ; (str + 0)
181f : e8 __ __ INX
1820 : 90 f1 __ BCC $1813 ; (nformf.l36 + 0)
.s51:
1822 : a5 4f __ LDA T6 + 0 
1824 : c9 07 __ CMP #$07
1826 : 90 14 __ BCC $183c ; (nformf.s58 + 0)
.s52:
1828 : ad 30 23 LDA $2330 ; (fround5[0] + 24)
182b : 85 47 __ STA T1 + 0 
182d : ad 31 23 LDA $2331 ; (fround5[0] + 25)
1830 : 85 48 __ STA T1 + 1 
1832 : ad 32 23 LDA $2332 ; (fround5[0] + 26)
1835 : 85 49 __ STA T1 + 2 
1837 : ad 33 23 LDA $2333 ; (fround5[0] + 27)
183a : b0 15 __ BCS $1851 ; (nformf.s53 + 0)
.s58:
183c : 0a __ __ ASL
183d : 0a __ __ ASL
183e : aa __ __ TAX
183f : bd 14 23 LDA $2314,x ; (start_vy[0] + 4)
1842 : 85 47 __ STA T1 + 0 
1844 : bd 15 23 LDA $2315,x ; (start_vy[0] + 5)
1847 : 85 48 __ STA T1 + 1 
1849 : bd 16 23 LDA $2316,x ; (start_vy[0] + 6)
184c : 85 49 __ STA T1 + 2 
184e : bd 17 23 LDA $2317,x ; (start_vy[0] + 7)
.s53:
1851 : 85 4a __ STA T1 + 3 
1853 : a2 47 __ LDX #$47
1855 : 20 d2 22 JSR $22d2 ; (freg@proxy + 0)
1858 : 20 96 1d JSR $1d96 ; (faddsub + 6)
185b : a5 1c __ LDA ACCU + 1 
185d : 85 12 __ STA P5 ; (f + 1)
185f : a5 1d __ LDA ACCU + 2 
1861 : 85 13 __ STA P6 ; (f + 2)
1863 : a6 1b __ LDX ACCU + 0 
1865 : a5 1e __ LDA ACCU + 3 
1867 : 85 14 __ STA P7 ; (f + 3)
1869 : 10 03 __ BPL $186e ; (nformf.s55 + 0)
186b : 4c 95 16 JMP $1695 ; (nformf.s18 + 0)
.s55:
186e : c9 41 __ CMP #$41
1870 : d0 06 __ BNE $1878 ; (nformf.s57 + 0)
.s56:
1872 : a5 13 __ LDA P6 ; (f + 2)
1874 : c9 20 __ CMP #$20
1876 : f0 02 __ BEQ $187a ; (nformf.s54 + 0)
.s57:
1878 : 90 f1 __ BCC $186b ; (nformf.s53 + 26)
.s54:
187a : 20 a4 22 JSR $22a4 ; (freg@proxy + 0)
187d : 20 45 1f JSR $1f45 ; (crt_fdiv + 0)
1880 : a5 1c __ LDA ACCU + 1 
1882 : 85 12 __ STA P5 ; (f + 1)
1884 : a5 1d __ LDA ACCU + 2 
1886 : 85 13 __ STA P6 ; (f + 2)
1888 : a5 1e __ LDA ACCU + 3 
188a : 85 14 __ STA P7 ; (f + 3)
188c : a6 1b __ LDX ACCU + 0 
188e : e6 4d __ INC T5 + 0 
1890 : d0 d9 __ BNE $186b ; (nformf.s53 + 26)
.s99:
1892 : e6 4e __ INC T5 + 1 
1894 : 4c 95 16 JMP $1695 ; (nformf.s18 + 0)
--------------------------------------------------------------------
1897 : __ __ __ BYT 43 4c 45 41 52 20 25 33 75 25 25 20 52 3a 41 47 : CLEAR %3u%% R:AG
18a7 : __ __ __ BYT 41 49 4e 20 51 3a 51 55 49 54 20 20 00          : AIN Q:QUIT  .
--------------------------------------------------------------------
18b4 : __ __ __ BYT 44 45 41 44 20 20 25 33 75 25 25 20 52 3a 41 47 : DEAD  %3u%% R:AG
18c4 : __ __ __ BYT 41 49 4e 20 51 3a 51 55 49 54 20 20 00          : AIN Q:QUIT  .
--------------------------------------------------------------------
18d1 : __ __ __ BYT 50 4f 53 20 25 30 32 64 3a 25 30 32 64 20 25 33 : POS %02d:%02d %3
18e1 : __ __ __ BYT 75 25 25 20 20 20 20 20 20 20 20 20 20 20 20 20 : u%%             
18f1 : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
kbhit: ; kbhit()->u8
;  79, "C:/projects/programs/oscar64/include/conio.h"
.s4:
18f2 : a5 c6 __ LDA $c6 
18f4 : 85 1b __ STA ACCU + 0 
.s3:
18f6 : a5 1b __ LDA ACCU + 0 
18f8 : 60 __ __ RTS
--------------------------------------------------------------------
getch: ; getch()->u8
;  83, "C:/projects/programs/oscar64/include/conio.h"
.l4:
18f9 : 20 e4 ff JSR $ffe4 
18fc : aa __ __ TAX
18fd : f0 fa __ BEQ $18f9 ; (getch.l4 + 0)
.s5:
18ff : c9 0d __ CMP #$0d
1901 : d0 02 __ BNE $1905 ; (getch.s3 + 0)
.s6:
1903 : a9 0a __ LDA #$0a
.s3:
1905 : 60 __ __ RTS
--------------------------------------------------------------------
set_direction: ; set_direction(struct S#580*,i16,i16)->void
; 251, "C:/projects/c64-dev/xonix-dev/xonix/xonix.c"
.s4:
1906 : a0 14 __ LDY #$14
1908 : b1 0d __ LDA (P0),y ; (state + 0)
190a : f0 40 __ BEQ $194c ; (set_direction.s5 + 0)
.s6:
190c : a0 10 __ LDY #$10
190e : b1 0d __ LDA (P0),y ; (state + 0)
1910 : 85 1b __ STA ACCU + 0 
1912 : c8 __ __ INY
1913 : 11 0d __ ORA (P0),y ; (state + 0)
1915 : f0 15 __ BEQ $192c ; (set_direction.s7 + 0)
.s10:
1917 : 38 __ __ SEC
1918 : a9 00 __ LDA #$00
191a : e5 1b __ SBC ACCU + 0 
191c : 85 1b __ STA ACCU + 0 
191e : a9 00 __ LDA #$00
1920 : f1 0d __ SBC (P0),y ; (state + 0)
1922 : c5 10 __ CMP P3 ; (vx + 1)
1924 : d0 06 __ BNE $192c ; (set_direction.s7 + 0)
.s11:
1926 : a5 0f __ LDA P2 ; (vx + 0)
1928 : c5 1b __ CMP ACCU + 0 
192a : f0 35 __ BEQ $1961 ; (set_direction.s3 + 0)
.s7:
192c : a0 12 __ LDY #$12
192e : b1 0d __ LDA (P0),y ; (state + 0)
1930 : 85 1b __ STA ACCU + 0 
1932 : c8 __ __ INY
1933 : 11 0d __ ORA (P0),y ; (state + 0)
1935 : f0 15 __ BEQ $194c ; (set_direction.s5 + 0)
.s8:
1937 : 38 __ __ SEC
1938 : a9 00 __ LDA #$00
193a : e5 1b __ SBC ACCU + 0 
193c : 85 1b __ STA ACCU + 0 
193e : a9 00 __ LDA #$00
1940 : f1 0d __ SBC (P0),y ; (state + 0)
1942 : c5 12 __ CMP P5 ; (vy + 1)
1944 : d0 06 __ BNE $194c ; (set_direction.s5 + 0)
.s9:
1946 : a5 11 __ LDA P4 ; (vy + 0)
1948 : c5 1b __ CMP ACCU + 0 
194a : f0 15 __ BEQ $1961 ; (set_direction.s3 + 0)
.s5:
194c : a5 0f __ LDA P2 ; (vx + 0)
194e : a0 10 __ LDY #$10
1950 : 91 0d __ STA (P0),y ; (state + 0)
1952 : a5 10 __ LDA P3 ; (vx + 1)
1954 : c8 __ __ INY
1955 : 91 0d __ STA (P0),y ; (state + 0)
1957 : a5 11 __ LDA P4 ; (vy + 0)
1959 : c8 __ __ INY
195a : 91 0d __ STA (P0),y ; (state + 0)
195c : a5 12 __ LDA P5 ; (vy + 1)
195e : c8 __ __ INY
195f : 91 0d __ STA (P0),y ; (state + 0)
.s3:
1961 : 60 __ __ RTS
--------------------------------------------------------------------
capture_territory: ; capture_territory(struct S#580*)->void
; 239, "C:/projects/c64-dev/xonix-dev/xonix/xonix.c"
.s4:
1962 : a9 34 __ LDA #$34
1964 : 85 43 __ STA T0 + 0 
1966 : a9 23 __ LDA #$23
1968 : 85 44 __ STA T0 + 1 
196a : a9 cc __ LDA #$cc
196c : 85 4a __ STA T1 + 0 
196e : a9 26 __ LDA #$26
1970 : 85 4b __ STA T1 + 1 
.l5:
1972 : a0 00 __ LDY #$00
.l22:
1974 : b1 43 __ LDA (T0 + 0),y 
1976 : 91 4a __ STA (T1 + 0),y 
1978 : c8 __ __ INY
1979 : c0 28 __ CPY #$28
197b : d0 f7 __ BNE $1974 ; (capture_territory.l22 + 0)
.s23:
197d : 18 __ __ CLC
197e : a5 43 __ LDA T0 + 0 
1980 : 69 28 __ ADC #$28
1982 : 85 43 __ STA T0 + 0 
1984 : 90 03 __ BCC $1989 ; (capture_territory.s26 + 0)
.s25:
1986 : e6 44 __ INC T0 + 1 
1988 : 18 __ __ CLC
.s26:
1989 : a5 4a __ LDA T1 + 0 
198b : 69 28 __ ADC #$28
198d : 85 4a __ STA T1 + 0 
198f : 90 02 __ BCC $1993 ; (capture_territory.s28 + 0)
.s27:
1991 : e6 4b __ INC T1 + 1 
.s28:
1993 : c9 64 __ CMP #$64
1995 : d0 db __ BNE $1972 ; (capture_territory.l5 + 0)
.s21:
1997 : a5 4b __ LDA T1 + 1 
1999 : c9 2a __ CMP #$2a
199b : d0 d5 __ BNE $1972 ; (capture_territory.l5 + 0)
.s6:
199d : a9 00 __ LDA #$00
199f : 85 4c __ STA T2 + 0 
19a1 : a9 63 __ LDA #$63
19a3 : 85 4a __ STA T1 + 0 
.l7:
19a5 : a9 00 __ LDA #$00
19a7 : 8d f9 22 STA $22f9 ; (flood_sp + 0)
19aa : 8d fa 22 STA $22fa ; (flood_sp + 1)
19ad : 18 __ __ CLC
19ae : a5 4c __ LDA T2 + 0 
19b0 : 69 02 __ ADC #$02
19b2 : 0a __ __ ASL
19b3 : 0a __ __ ASL
19b4 : 0a __ __ ASL
19b5 : 09 05 __ ORA #$05
19b7 : a8 __ __ TAY
19b8 : b1 11 __ LDA (P4),y ; (state + 0)
19ba : 85 0d __ STA P0 
19bc : c8 __ __ INY
19bd : b1 11 __ LDA (P4),y ; (state + 0)
19bf : 85 0e __ STA P1 
19c1 : c8 __ __ INY
19c2 : b1 11 __ LDA (P4),y ; (state + 0)
19c4 : 85 0f __ STA P2 
19c6 : c8 __ __ INY
19c7 : b1 11 __ LDA (P4),y ; (state + 0)
19c9 : 85 10 __ STA P3 
19cb : 20 b8 1a JSR $1ab8 ; (push_flood_cell.s4 + 0)
19ce : aa __ __ TAX
19cf : f0 10 __ BEQ $19e1 ; (capture_territory.s8 + 0)
.l18:
19d1 : ad f9 22 LDA $22f9 ; (flood_sp + 0)
19d4 : 85 43 __ STA T0 + 0 
19d6 : ad fa 22 LDA $22fa ; (flood_sp + 1)
19d9 : 30 06 __ BMI $19e1 ; (capture_territory.s8 + 0)
.s20:
19db : 85 44 __ STA T0 + 1 
19dd : 05 43 __ ORA T0 + 0 
19df : d0 65 __ BNE $1a46 ; (capture_territory.s19 + 0)
.s8:
19e1 : e6 4c __ INC T2 + 0 
19e3 : a5 4c __ LDA T2 + 0 
19e5 : c9 04 __ CMP #$04
19e7 : 90 bc __ BCC $19a5 ; (capture_territory.l7 + 0)
.s9:
19e9 : a9 cc __ LDA #$cc
19eb : 85 43 __ STA T0 + 0 
19ed : a9 26 __ LDA #$26
19ef : 85 44 __ STA T0 + 1 
19f1 : a9 34 __ LDA #$34
19f3 : 85 4a __ STA T1 + 0 
19f5 : a9 23 __ LDA #$23
19f7 : 85 4b __ STA T1 + 1 
.l10:
19f9 : a0 00 __ LDY #$00
.l24:
19fb : b1 4a __ LDA (T1 + 0),y 
19fd : c9 02 __ CMP #$02
19ff : f0 07 __ BEQ $1a08 ; (capture_territory.s13 + 0)
.s11:
1a01 : aa __ __ TAX
1a02 : d0 08 __ BNE $1a0c ; (capture_territory.s14 + 0)
.s12:
1a04 : b1 43 __ LDA (T0 + 0),y 
1a06 : d0 04 __ BNE $1a0c ; (capture_territory.s14 + 0)
.s13:
1a08 : a9 01 __ LDA #$01
1a0a : 91 4a __ STA (T1 + 0),y 
.s14:
1a0c : c8 __ __ INY
1a0d : c0 28 __ CPY #$28
1a0f : 90 ea __ BCC $19fb ; (capture_territory.l24 + 0)
.s15:
1a11 : a5 43 __ LDA T0 + 0 
1a13 : 69 27 __ ADC #$27
1a15 : 85 43 __ STA T0 + 0 
1a17 : 90 03 __ BCC $1a1c ; (capture_territory.s32 + 0)
.s31:
1a19 : e6 44 __ INC T0 + 1 
1a1b : 18 __ __ CLC
.s32:
1a1c : a5 4a __ LDA T1 + 0 
1a1e : 69 28 __ ADC #$28
1a20 : 85 4a __ STA T1 + 0 
1a22 : 90 02 __ BCC $1a26 ; (capture_territory.s34 + 0)
.s33:
1a24 : e6 4b __ INC T1 + 1 
.s34:
1a26 : c9 cc __ CMP #$cc
1a28 : d0 cf __ BNE $19f9 ; (capture_territory.l10 + 0)
.s17:
1a2a : a5 4b __ LDA T1 + 1 
1a2c : c9 26 __ CMP #$26
1a2e : d0 c9 __ BNE $19f9 ; (capture_territory.l10 + 0)
.s16:
1a30 : a5 11 __ LDA P4 ; (state + 0)
1a32 : 85 0d __ STA P0 
1a34 : a5 12 __ LDA P5 ; (state + 1)
1a36 : 85 0e __ STA P1 
1a38 : 20 0b 0d JSR $0d0b ; (update_claimed_pct.s4 + 0)
1a3b : a5 11 __ LDA P4 ; (state + 0)
1a3d : 85 0f __ STA P2 
1a3f : a5 12 __ LDA P5 ; (state + 1)
1a41 : 85 10 __ STA P3 
1a43 : 4c 78 0d JMP $0d78 ; (draw_grid.s4 + 0)
.s19:
1a46 : 18 __ __ CLC
1a47 : a5 43 __ LDA T0 + 0 
1a49 : 69 ff __ ADC #$ff
1a4b : 8d f9 22 STA $22f9 ; (flood_sp + 0)
1a4e : a5 44 __ LDA T0 + 1 
1a50 : 69 ff __ ADC #$ff
1a52 : 8d fa 22 STA $22fa ; (flood_sp + 1)
1a55 : 18 __ __ CLC
1a56 : a9 2a __ LDA #$2a
1a58 : 65 44 __ ADC T0 + 1 
1a5a : 85 4b __ STA T1 + 1 
1a5c : a4 43 __ LDY T0 + 0 
1a5e : b1 4a __ LDA (T1 + 0),y 
1a60 : 85 4d __ STA T3 + 0 
1a62 : 38 __ __ SEC
1a63 : e9 01 __ SBC #$01
1a65 : 85 0d __ STA P0 
1a67 : a9 00 __ LDA #$00
1a69 : e9 00 __ SBC #$00
1a6b : 85 0e __ STA P1 
1a6d : 98 __ __ TYA
1a6e : 18 __ __ CLC
1a6f : 69 fb __ ADC #$fb
1a71 : 85 43 __ STA T0 + 0 
1a73 : a9 2d __ LDA #$2d
1a75 : 65 44 __ ADC T0 + 1 
1a77 : 85 44 __ STA T0 + 1 
1a79 : a0 00 __ LDY #$00
1a7b : 84 10 __ STY P3 
1a7d : b1 43 __ LDA (T0 + 0),y 
1a7f : 85 0f __ STA P2 
1a81 : 20 b8 1a JSR $1ab8 ; (push_flood_cell.s4 + 0)
1a84 : 18 __ __ CLC
1a85 : a5 4d __ LDA T3 + 0 
1a87 : 69 01 __ ADC #$01
1a89 : 85 0d __ STA P0 
1a8b : a9 00 __ LDA #$00
1a8d : 2a __ __ ROL
1a8e : 85 0e __ STA P1 
1a90 : 20 b8 1a JSR $1ab8 ; (push_flood_cell.s4 + 0)
1a93 : c6 0d __ DEC P0 
1a95 : 38 __ __ SEC
1a96 : a5 0f __ LDA P2 
1a98 : e9 01 __ SBC #$01
1a9a : 85 0f __ STA P2 
1a9c : a9 00 __ LDA #$00
1a9e : 85 0e __ STA P1 
1aa0 : e9 00 __ SBC #$00
1aa2 : 85 10 __ STA P3 
1aa4 : 20 b8 1a JSR $1ab8 ; (push_flood_cell.s4 + 0)
1aa7 : 18 __ __ CLC
1aa8 : a5 0f __ LDA P2 
1aaa : 69 02 __ ADC #$02
1aac : 85 0f __ STA P2 
1aae : 90 02 __ BCC $1ab2 ; (capture_territory.s30 + 0)
.s29:
1ab0 : e6 10 __ INC P3 
.s30:
1ab2 : 20 b8 1a JSR $1ab8 ; (push_flood_cell.s4 + 0)
1ab5 : 4c d1 19 JMP $19d1 ; (capture_territory.l18 + 0)
--------------------------------------------------------------------
push_flood_cell: ; push_flood_cell(i16,i16)->bool
; 179, "C:/projects/c64-dev/xonix-dev/xonix/xonix.c"
.s4:
1ab8 : a5 0e __ LDA P1 ; (x + 1)
1aba : 10 03 __ BPL $1abf ; (push_flood_cell.s5 + 0)
1abc : 4c 3c 1b JMP $1b3c ; (push_flood_cell.s11 + 0)
.s5:
1abf : d0 7b __ BNE $1b3c ; (push_flood_cell.s11 + 0)
.s15:
1ac1 : a5 0d __ LDA P0 ; (x + 0)
1ac3 : c9 28 __ CMP #$28
1ac5 : b0 75 __ BCS $1b3c ; (push_flood_cell.s11 + 0)
.s6:
1ac7 : a5 10 __ LDA P3 ; (y + 1)
1ac9 : 30 71 __ BMI $1b3c ; (push_flood_cell.s11 + 0)
.s7:
1acb : d0 6f __ BNE $1b3c ; (push_flood_cell.s11 + 0)
.s14:
1acd : a5 0f __ LDA P2 ; (y + 0)
1acf : c9 17 __ CMP #$17
1ad1 : b0 69 __ BCS $1b3c ; (push_flood_cell.s11 + 0)
.s8:
1ad3 : 0a __ __ ASL
1ad4 : 0a __ __ ASL
1ad5 : 65 0f __ ADC P2 ; (y + 0)
1ad7 : 0a __ __ ASL
1ad8 : 0a __ __ ASL
1ad9 : 85 1b __ STA ACCU + 0 
1adb : a9 00 __ LDA #$00
1add : 2a __ __ ROL
1ade : 06 1b __ ASL ACCU + 0 
1ae0 : 2a __ __ ROL
1ae1 : aa __ __ TAX
1ae2 : a9 cc __ LDA #$cc
1ae4 : 65 1b __ ADC ACCU + 0 
1ae6 : 85 1b __ STA ACCU + 0 
1ae8 : 8a __ __ TXA
1ae9 : 69 26 __ ADC #$26
1aeb : 85 1c __ STA ACCU + 1 
1aed : a4 0d __ LDY P0 ; (x + 0)
1aef : b1 1b __ LDA (ACCU + 0),y 
1af1 : d0 49 __ BNE $1b3c ; (push_flood_cell.s11 + 0)
.s9:
1af3 : ad f9 22 LDA $22f9 ; (flood_sp + 0)
1af6 : 85 43 __ STA T3 + 0 
1af8 : ad fa 22 LDA $22fa ; (flood_sp + 1)
1afb : 85 44 __ STA T3 + 1 
1afd : 49 80 __ EOR #$80
1aff : c9 83 __ CMP #$83
1b01 : d0 04 __ BNE $1b07 ; (push_flood_cell.s13 + 0)
.s12:
1b03 : a5 43 __ LDA T3 + 0 
1b05 : c9 98 __ CMP #$98
.s13:
1b07 : b0 33 __ BCS $1b3c ; (push_flood_cell.s11 + 0)
.s10:
1b09 : a9 03 __ LDA #$03
1b0b : 91 1b __ STA (ACCU + 0),y 
1b0d : a9 64 __ LDA #$64
1b0f : 85 1b __ STA ACCU + 0 
1b11 : a9 2a __ LDA #$2a
1b13 : 65 44 __ ADC T3 + 1 
1b15 : 85 1c __ STA ACCU + 1 
1b17 : 98 __ __ TYA
1b18 : a4 43 __ LDY T3 + 0 
1b1a : 91 1b __ STA (ACCU + 0),y 
1b1c : a9 fc __ LDA #$fc
1b1e : 85 1b __ STA ACCU + 0 
1b20 : 18 __ __ CLC
1b21 : a9 2d __ LDA #$2d
1b23 : 65 44 __ ADC T3 + 1 
1b25 : 85 1c __ STA ACCU + 1 
1b27 : a5 0f __ LDA P2 ; (y + 0)
1b29 : 91 1b __ STA (ACCU + 0),y 
1b2b : 98 __ __ TYA
1b2c : 18 __ __ CLC
1b2d : 69 01 __ ADC #$01
1b2f : 8d f9 22 STA $22f9 ; (flood_sp + 0)
1b32 : a5 44 __ LDA T3 + 1 
1b34 : 69 00 __ ADC #$00
1b36 : 8d fa 22 STA $22fa ; (flood_sp + 1)
1b39 : a9 01 __ LDA #$01
1b3b : 60 __ __ RTS
.s11:
1b3c : a9 00 __ LDA #$00
.s3:
1b3e : 60 __ __ RTS
--------------------------------------------------------------------
step_enemies: ; step_enemies(struct S#580*)->void
; 387, "C:/projects/c64-dev/xonix-dev/xonix/xonix.c"
.s4:
1b3f : a9 00 __ LDA #$00
1b41 : 85 47 __ STA T2 + 0 
1b43 : 18 __ __ CLC
.l5:
1b44 : 69 02 __ ADC #$02
1b46 : 0a __ __ ASL
1b47 : 0a __ __ ASL
1b48 : 0a __ __ ASL
1b49 : 09 05 __ ORA #$05
1b4b : 18 __ __ CLC
1b4c : 65 11 __ ADC P4 ; (state + 0)
1b4e : 85 48 __ STA T4 + 0 
1b50 : a5 12 __ LDA P5 ; (state + 1)
1b52 : 69 00 __ ADC #$00
1b54 : 85 49 __ STA T4 + 1 
1b56 : a0 00 __ LDY #$00
1b58 : b1 48 __ LDA (T4 + 0),y 
1b5a : 85 0d __ STA P0 
1b5c : a0 02 __ LDY #$02
1b5e : b1 48 __ LDA (T4 + 0),y 
1b60 : 85 0e __ STA P1 
1b62 : 0a __ __ ASL
1b63 : 0a __ __ ASL
1b64 : 65 0e __ ADC P1 
1b66 : 0a __ __ ASL
1b67 : 0a __ __ ASL
1b68 : 85 45 __ STA T1 + 0 
1b6a : a9 00 __ LDA #$00
1b6c : 2a __ __ ROL
1b6d : 06 45 __ ASL T1 + 0 
1b6f : 2a __ __ ROL
1b70 : aa __ __ TAX
1b71 : a9 34 __ LDA #$34
1b73 : 65 45 __ ADC T1 + 0 
1b75 : 85 45 __ STA T1 + 0 
1b77 : 8a __ __ TXA
1b78 : 69 23 __ ADC #$23
1b7a : 85 46 __ STA T1 + 1 
1b7c : a4 0d __ LDY P0 
1b7e : b1 45 __ LDA (T1 + 0),y 
1b80 : c9 02 __ CMP #$02
1b82 : d0 04 __ BNE $1b88 ; (step_enemies.s6 + 0)
.s23:
1b84 : a9 2b __ LDA #$2b
1b86 : d0 0c __ BNE $1b94 ; (step_enemies.s7 + 0)
.s6:
1b88 : b0 08 __ BCS $1b92 ; (step_enemies.s24 + 0)
.s22:
1b8a : c9 00 __ CMP #$00
1b8c : f0 04 __ BEQ $1b92 ; (step_enemies.s24 + 0)
.s25:
1b8e : a9 23 __ LDA #$23
1b90 : b0 02 __ BCS $1b94 ; (step_enemies.s7 + 0)
.s24:
1b92 : a9 20 __ LDA #$20
.s7:
1b94 : 85 43 __ STA T0 + 0 
1b96 : a6 0e __ LDX P1 
1b98 : 18 __ __ CLC
1b99 : 20 f0 ff JSR $fff0 
1b9c : a5 43 __ LDA T0 + 0 
1b9e : 20 05 0e JSR $0e05 ; (putpch.s4 + 0)
1ba1 : a0 00 __ LDY #$00
1ba3 : b1 48 __ LDA (T4 + 0),y 
1ba5 : 85 45 __ STA T1 + 0 
1ba7 : c8 __ __ INY
1ba8 : b1 48 __ LDA (T4 + 0),y 
1baa : 85 46 __ STA T1 + 1 
1bac : a0 04 __ LDY #$04
1bae : b1 48 __ LDA (T4 + 0),y 
1bb0 : 85 43 __ STA T0 + 0 
1bb2 : 18 __ __ CLC
1bb3 : 65 45 __ ADC T1 + 0 
1bb5 : 85 4a __ STA T5 + 0 
1bb7 : 85 0d __ STA P0 
1bb9 : c8 __ __ INY
1bba : b1 48 __ LDA (T4 + 0),y 
1bbc : 85 44 __ STA T0 + 1 
1bbe : 65 46 __ ADC T1 + 1 
1bc0 : 85 4b __ STA T5 + 1 
1bc2 : 85 0e __ STA P1 
1bc4 : a0 02 __ LDY #$02
1bc6 : b1 48 __ LDA (T4 + 0),y 
1bc8 : 85 4c __ STA T6 + 0 
1bca : 85 0f __ STA P2 
1bcc : c8 __ __ INY
1bcd : b1 48 __ LDA (T4 + 0),y 
1bcf : 85 4d __ STA T6 + 1 
1bd1 : 85 10 __ STA P3 
1bd3 : 20 d7 1c JSR $1cd7 ; (enemy_blocked_at.s4 + 0)
1bd6 : aa __ __ TAX
1bd7 : f0 1f __ BEQ $1bf8 ; (step_enemies.s8 + 0)
.s21:
1bd9 : 38 __ __ SEC
1bda : a9 00 __ LDA #$00
1bdc : e5 43 __ SBC T0 + 0 
1bde : a0 04 __ LDY #$04
1be0 : 91 48 __ STA (T4 + 0),y 
1be2 : aa __ __ TAX
1be3 : a9 00 __ LDA #$00
1be5 : e5 44 __ SBC T0 + 1 
1be7 : 85 4b __ STA T5 + 1 
1be9 : c8 __ __ INY
1bea : 91 48 __ STA (T4 + 0),y 
1bec : 8a __ __ TXA
1bed : 18 __ __ CLC
1bee : 65 45 __ ADC T1 + 0 
1bf0 : 85 4a __ STA T5 + 0 
1bf2 : a5 4b __ LDA T5 + 1 
1bf4 : 65 46 __ ADC T1 + 1 
1bf6 : 85 4b __ STA T5 + 1 
.s8:
1bf8 : a5 4a __ LDA T5 + 0 
1bfa : 85 0d __ STA P0 
1bfc : a5 4b __ LDA T5 + 1 
1bfe : 85 0e __ STA P1 
1c00 : 20 d7 1c JSR $1cd7 ; (enemy_blocked_at.s4 + 0)
1c03 : aa __ __ TAX
1c04 : d0 0b __ BNE $1c11 ; (step_enemies.s10 + 0)
.s9:
1c06 : a5 0d __ LDA P0 
1c08 : a0 00 __ LDY #$00
1c0a : 91 48 __ STA (T4 + 0),y 
1c0c : a5 0e __ LDA P1 
1c0e : c8 __ __ INY
1c0f : 91 48 __ STA (T4 + 0),y 
.s10:
1c11 : a0 00 __ LDY #$00
1c13 : b1 48 __ LDA (T4 + 0),y 
1c15 : 85 0d __ STA P0 
1c17 : c8 __ __ INY
1c18 : b1 48 __ LDA (T4 + 0),y 
1c1a : 85 4b __ STA T5 + 1 
1c1c : 85 0e __ STA P1 
1c1e : a0 06 __ LDY #$06
1c20 : b1 48 __ LDA (T4 + 0),y 
1c22 : 85 43 __ STA T0 + 0 
1c24 : 18 __ __ CLC
1c25 : 65 0f __ ADC P2 
1c27 : 85 45 __ STA T1 + 0 
1c29 : 85 0f __ STA P2 
1c2b : c8 __ __ INY
1c2c : b1 48 __ LDA (T4 + 0),y 
1c2e : 85 44 __ STA T0 + 1 
1c30 : 65 10 __ ADC P3 
1c32 : 85 46 __ STA T1 + 1 
1c34 : 85 10 __ STA P3 
1c36 : 20 d7 1c JSR $1cd7 ; (enemy_blocked_at.s4 + 0)
1c39 : aa __ __ TAX
1c3a : f0 1f __ BEQ $1c5b ; (step_enemies.s11 + 0)
.s20:
1c3c : 38 __ __ SEC
1c3d : a9 00 __ LDA #$00
1c3f : e5 43 __ SBC T0 + 0 
1c41 : a0 06 __ LDY #$06
1c43 : 91 48 __ STA (T4 + 0),y 
1c45 : aa __ __ TAX
1c46 : a9 00 __ LDA #$00
1c48 : e5 44 __ SBC T0 + 1 
1c4a : 85 46 __ STA T1 + 1 
1c4c : c8 __ __ INY
1c4d : 91 48 __ STA (T4 + 0),y 
1c4f : 8a __ __ TXA
1c50 : 18 __ __ CLC
1c51 : 65 4c __ ADC T6 + 0 
1c53 : 85 45 __ STA T1 + 0 
1c55 : a5 46 __ LDA T1 + 1 
1c57 : 65 4d __ ADC T6 + 1 
1c59 : 85 46 __ STA T1 + 1 
.s11:
1c5b : a5 45 __ LDA T1 + 0 
1c5d : 85 0f __ STA P2 
1c5f : a5 46 __ LDA T1 + 1 
1c61 : 85 10 __ STA P3 
1c63 : 20 d7 1c JSR $1cd7 ; (enemy_blocked_at.s4 + 0)
1c66 : aa __ __ TAX
1c67 : d0 0b __ BNE $1c74 ; (step_enemies.s13 + 0)
.s12:
1c69 : a5 0f __ LDA P2 
1c6b : a0 02 __ LDY #$02
1c6d : 91 48 __ STA (T4 + 0),y 
1c6f : a5 10 __ LDA P3 
1c71 : c8 __ __ INY
1c72 : 91 48 __ STA (T4 + 0),y 
.s13:
1c74 : a0 02 __ LDY #$02
1c76 : b1 48 __ LDA (T4 + 0),y 
1c78 : 85 0e __ STA P1 
1c7a : 0a __ __ ASL
1c7b : 0a __ __ ASL
1c7c : 65 0e __ ADC P1 
1c7e : 0a __ __ ASL
1c7f : 0a __ __ ASL
1c80 : 85 45 __ STA T1 + 0 
1c82 : a9 00 __ LDA #$00
1c84 : 2a __ __ ROL
1c85 : 06 45 __ ASL T1 + 0 
1c87 : 2a __ __ ROL
1c88 : aa __ __ TAX
1c89 : a9 34 __ LDA #$34
1c8b : 65 45 __ ADC T1 + 0 
1c8d : 85 45 __ STA T1 + 0 
1c8f : 8a __ __ TXA
1c90 : 69 23 __ ADC #$23
1c92 : 85 46 __ STA T1 + 1 
1c94 : 98 __ __ TYA
1c95 : a4 0d __ LDY P0 
1c97 : d1 45 __ CMP (T1 + 0),y 
1c99 : f0 1e __ BEQ $1cb9 ; (step_enemies.s17 + 0)
.s14:
1c9b : a5 4b __ LDA T5 + 1 
1c9d : a0 0d __ LDY #$0d
1c9f : d1 11 __ CMP (P4),y ; (state + 0)
1ca1 : d0 1b __ BNE $1cbe ; (step_enemies.s15 + 0)
.s19:
1ca3 : a5 0d __ LDA P0 
1ca5 : 88 __ __ DEY
1ca6 : d1 11 __ CMP (P4),y ; (state + 0)
1ca8 : d0 14 __ BNE $1cbe ; (step_enemies.s15 + 0)
.s16:
1caa : a9 00 __ LDA #$00
1cac : a0 0f __ LDY #$0f
1cae : d1 11 __ CMP (P4),y ; (state + 0)
1cb0 : d0 0c __ BNE $1cbe ; (step_enemies.s15 + 0)
.s18:
1cb2 : a5 0e __ LDA P1 
1cb4 : 88 __ __ DEY
1cb5 : d1 11 __ CMP (P4),y ; (state + 0)
1cb7 : d0 05 __ BNE $1cbe ; (step_enemies.s15 + 0)
.s17:
1cb9 : a9 01 __ LDA #$01
1cbb : a8 __ __ TAY
1cbc : 91 11 __ STA (P4),y ; (state + 0)
.s15:
1cbe : a4 0d __ LDY P0 
1cc0 : a6 0e __ LDX P1 
1cc2 : 18 __ __ CLC
1cc3 : 20 f0 ff JSR $fff0 
1cc6 : a9 4f __ LDA #$4f
1cc8 : 20 05 0e JSR $0e05 ; (putpch.s4 + 0)
1ccb : e6 47 __ INC T2 + 0 
1ccd : a5 47 __ LDA T2 + 0 
1ccf : c9 04 __ CMP #$04
1cd1 : b0 03 __ BCS $1cd6 ; (step_enemies.s3 + 0)
1cd3 : 4c 44 1b JMP $1b44 ; (step_enemies.l5 + 0)
.s3:
1cd6 : 60 __ __ RTS
--------------------------------------------------------------------
enemy_blocked_at: ; enemy_blocked_at(i16,i16)->bool
; 379, "C:/projects/c64-dev/xonix-dev/xonix/xonix.c"
.s4:
1cd7 : a4 0d __ LDY P0 ; (x + 0)
1cd9 : a5 0e __ LDA P1 ; (x + 1)
1cdb : 30 12 __ BMI $1cef ; (enemy_blocked_at.s10 + 0)
.s5:
1cdd : d0 10 __ BNE $1cef ; (enemy_blocked_at.s10 + 0)
.s12:
1cdf : c0 28 __ CPY #$28
1ce1 : b0 0c __ BCS $1cef ; (enemy_blocked_at.s10 + 0)
.s6:
1ce3 : a5 10 __ LDA P3 ; (y + 1)
1ce5 : 30 08 __ BMI $1cef ; (enemy_blocked_at.s10 + 0)
.s7:
1ce7 : d0 06 __ BNE $1cef ; (enemy_blocked_at.s10 + 0)
.s11:
1ce9 : a5 0f __ LDA P2 ; (y + 0)
1ceb : c9 17 __ CMP #$17
1ced : 90 03 __ BCC $1cf2 ; (enemy_blocked_at.s8 + 0)
.s10:
1cef : a9 01 __ LDA #$01
.s3:
1cf1 : 60 __ __ RTS
.s8:
1cf2 : 0a __ __ ASL
1cf3 : 0a __ __ ASL
1cf4 : 65 0f __ ADC P2 ; (y + 0)
1cf6 : 0a __ __ ASL
1cf7 : 0a __ __ ASL
1cf8 : 85 1b __ STA ACCU + 0 
1cfa : a9 00 __ LDA #$00
1cfc : 2a __ __ ROL
1cfd : 06 1b __ ASL ACCU + 0 
1cff : 2a __ __ ROL
1d00 : aa __ __ TAX
1d01 : a9 34 __ LDA #$34
1d03 : 65 1b __ ADC ACCU + 0 
1d05 : 85 1b __ STA ACCU + 0 
1d07 : 8a __ __ TXA
1d08 : 69 23 __ ADC #$23
1d0a : 85 1c __ STA ACCU + 1 
1d0c : b1 1b __ LDA (ACCU + 0),y 
1d0e : c9 01 __ CMP #$01
1d10 : f0 df __ BEQ $1cf1 ; (enemy_blocked_at.s3 + 0)
.s9:
1d12 : a9 00 __ LDA #$00
1d14 : 60 __ __ RTS
--------------------------------------------------------------------
mul32by8: ; mul32by8
1d15 : a0 00 __ LDY #$00
1d17 : 84 07 __ STY WORK + 4 
1d19 : 84 08 __ STY WORK + 5 
1d1b : 84 09 __ STY WORK + 6 
1d1d : 4a __ __ LSR
1d1e : b0 0d __ BCS $1d2d ; (mul32by8 + 24)
1d20 : f0 26 __ BEQ $1d48 ; (mul32by8 + 51)
1d22 : 06 1b __ ASL ACCU + 0 
1d24 : 26 1c __ ROL ACCU + 1 
1d26 : 26 1d __ ROL ACCU + 2 
1d28 : 26 1e __ ROL ACCU + 3 
1d2a : 4a __ __ LSR
1d2b : 90 f5 __ BCC $1d22 ; (mul32by8 + 13)
1d2d : aa __ __ TAX
1d2e : 18 __ __ CLC
1d2f : a5 07 __ LDA WORK + 4 
1d31 : 65 1b __ ADC ACCU + 0 
1d33 : 85 07 __ STA WORK + 4 
1d35 : a5 08 __ LDA WORK + 5 
1d37 : 65 1c __ ADC ACCU + 1 
1d39 : 85 08 __ STA WORK + 5 
1d3b : a5 09 __ LDA WORK + 6 
1d3d : 65 1d __ ADC ACCU + 2 
1d3f : 85 09 __ STA WORK + 6 
1d41 : 98 __ __ TYA
1d42 : 65 1e __ ADC ACCU + 3 
1d44 : a8 __ __ TAY
1d45 : 8a __ __ TXA
1d46 : d0 da __ BNE $1d22 ; (mul32by8 + 13)
1d48 : 84 0a __ STY WORK + 7 
1d4a : 60 __ __ RTS
--------------------------------------------------------------------
freg: ; freg
1d4b : b1 19 __ LDA (IP + 0),y 
1d4d : c8 __ __ INY
1d4e : aa __ __ TAX
1d4f : b5 00 __ LDA $00,x 
1d51 : 85 03 __ STA WORK + 0 
1d53 : b5 01 __ LDA $01,x 
1d55 : 85 04 __ STA WORK + 1 
1d57 : b5 02 __ LDA $02,x 
1d59 : 85 05 __ STA WORK + 2 
1d5b : b5 03 __ LDA WORK + 0,x 
1d5d : 85 06 __ STA WORK + 3 
1d5f : a5 05 __ LDA WORK + 2 
1d61 : 0a __ __ ASL
1d62 : a5 06 __ LDA WORK + 3 
1d64 : 2a __ __ ROL
1d65 : 85 08 __ STA WORK + 5 
1d67 : f0 06 __ BEQ $1d6f ; (freg + 36)
1d69 : a5 05 __ LDA WORK + 2 
1d6b : 09 80 __ ORA #$80
1d6d : 85 05 __ STA WORK + 2 
1d6f : a5 1d __ LDA ACCU + 2 
1d71 : 0a __ __ ASL
1d72 : a5 1e __ LDA ACCU + 3 
1d74 : 2a __ __ ROL
1d75 : 85 07 __ STA WORK + 4 
1d77 : f0 06 __ BEQ $1d7f ; (freg + 52)
1d79 : a5 1d __ LDA ACCU + 2 
1d7b : 09 80 __ ORA #$80
1d7d : 85 1d __ STA ACCU + 2 
1d7f : 60 __ __ RTS
1d80 : 06 1e __ ASL ACCU + 3 
1d82 : a5 07 __ LDA WORK + 4 
1d84 : 6a __ __ ROR
1d85 : 85 1e __ STA ACCU + 3 
1d87 : b0 06 __ BCS $1d8f ; (freg + 68)
1d89 : a5 1d __ LDA ACCU + 2 
1d8b : 29 7f __ AND #$7f
1d8d : 85 1d __ STA ACCU + 2 
1d8f : 60 __ __ RTS
--------------------------------------------------------------------
faddsub: ; faddsub
1d90 : a5 06 __ LDA WORK + 3 
1d92 : 49 80 __ EOR #$80
1d94 : 85 06 __ STA WORK + 3 
1d96 : a9 ff __ LDA #$ff
1d98 : c5 07 __ CMP WORK + 4 
1d9a : f0 04 __ BEQ $1da0 ; (faddsub + 16)
1d9c : c5 08 __ CMP WORK + 5 
1d9e : d0 11 __ BNE $1db1 ; (faddsub + 33)
1da0 : a5 1e __ LDA ACCU + 3 
1da2 : 09 7f __ ORA #$7f
1da4 : 85 1e __ STA ACCU + 3 
1da6 : a9 80 __ LDA #$80
1da8 : 85 1d __ STA ACCU + 2 
1daa : a9 00 __ LDA #$00
1dac : 85 1b __ STA ACCU + 0 
1dae : 85 1c __ STA ACCU + 1 
1db0 : 60 __ __ RTS
1db1 : 38 __ __ SEC
1db2 : a5 07 __ LDA WORK + 4 
1db4 : e5 08 __ SBC WORK + 5 
1db6 : f0 38 __ BEQ $1df0 ; (faddsub + 96)
1db8 : aa __ __ TAX
1db9 : b0 25 __ BCS $1de0 ; (faddsub + 80)
1dbb : e0 e9 __ CPX #$e9
1dbd : b0 0e __ BCS $1dcd ; (faddsub + 61)
1dbf : a5 08 __ LDA WORK + 5 
1dc1 : 85 07 __ STA WORK + 4 
1dc3 : a9 00 __ LDA #$00
1dc5 : 85 1b __ STA ACCU + 0 
1dc7 : 85 1c __ STA ACCU + 1 
1dc9 : 85 1d __ STA ACCU + 2 
1dcb : f0 23 __ BEQ $1df0 ; (faddsub + 96)
1dcd : a5 1d __ LDA ACCU + 2 
1dcf : 4a __ __ LSR
1dd0 : 66 1c __ ROR ACCU + 1 
1dd2 : 66 1b __ ROR ACCU + 0 
1dd4 : e8 __ __ INX
1dd5 : d0 f8 __ BNE $1dcf ; (faddsub + 63)
1dd7 : 85 1d __ STA ACCU + 2 
1dd9 : a5 08 __ LDA WORK + 5 
1ddb : 85 07 __ STA WORK + 4 
1ddd : 4c f0 1d JMP $1df0 ; (faddsub + 96)
1de0 : e0 18 __ CPX #$18
1de2 : b0 33 __ BCS $1e17 ; (faddsub + 135)
1de4 : a5 05 __ LDA WORK + 2 
1de6 : 4a __ __ LSR
1de7 : 66 04 __ ROR WORK + 1 
1de9 : 66 03 __ ROR WORK + 0 
1deb : ca __ __ DEX
1dec : d0 f8 __ BNE $1de6 ; (faddsub + 86)
1dee : 85 05 __ STA WORK + 2 
1df0 : a5 1e __ LDA ACCU + 3 
1df2 : 29 80 __ AND #$80
1df4 : 85 1e __ STA ACCU + 3 
1df6 : 45 06 __ EOR WORK + 3 
1df8 : 30 31 __ BMI $1e2b ; (faddsub + 155)
1dfa : 18 __ __ CLC
1dfb : a5 1b __ LDA ACCU + 0 
1dfd : 65 03 __ ADC WORK + 0 
1dff : 85 1b __ STA ACCU + 0 
1e01 : a5 1c __ LDA ACCU + 1 
1e03 : 65 04 __ ADC WORK + 1 
1e05 : 85 1c __ STA ACCU + 1 
1e07 : a5 1d __ LDA ACCU + 2 
1e09 : 65 05 __ ADC WORK + 2 
1e0b : 85 1d __ STA ACCU + 2 
1e0d : 90 08 __ BCC $1e17 ; (faddsub + 135)
1e0f : 66 1d __ ROR ACCU + 2 
1e11 : 66 1c __ ROR ACCU + 1 
1e13 : 66 1b __ ROR ACCU + 0 
1e15 : e6 07 __ INC WORK + 4 
1e17 : a5 07 __ LDA WORK + 4 
1e19 : c9 ff __ CMP #$ff
1e1b : f0 83 __ BEQ $1da0 ; (faddsub + 16)
1e1d : 4a __ __ LSR
1e1e : 05 1e __ ORA ACCU + 3 
1e20 : 85 1e __ STA ACCU + 3 
1e22 : b0 06 __ BCS $1e2a ; (faddsub + 154)
1e24 : a5 1d __ LDA ACCU + 2 
1e26 : 29 7f __ AND #$7f
1e28 : 85 1d __ STA ACCU + 2 
1e2a : 60 __ __ RTS
1e2b : 38 __ __ SEC
1e2c : a5 1b __ LDA ACCU + 0 
1e2e : e5 03 __ SBC WORK + 0 
1e30 : 85 1b __ STA ACCU + 0 
1e32 : a5 1c __ LDA ACCU + 1 
1e34 : e5 04 __ SBC WORK + 1 
1e36 : 85 1c __ STA ACCU + 1 
1e38 : a5 1d __ LDA ACCU + 2 
1e3a : e5 05 __ SBC WORK + 2 
1e3c : 85 1d __ STA ACCU + 2 
1e3e : b0 19 __ BCS $1e59 ; (faddsub + 201)
1e40 : 38 __ __ SEC
1e41 : a9 00 __ LDA #$00
1e43 : e5 1b __ SBC ACCU + 0 
1e45 : 85 1b __ STA ACCU + 0 
1e47 : a9 00 __ LDA #$00
1e49 : e5 1c __ SBC ACCU + 1 
1e4b : 85 1c __ STA ACCU + 1 
1e4d : a9 00 __ LDA #$00
1e4f : e5 1d __ SBC ACCU + 2 
1e51 : 85 1d __ STA ACCU + 2 
1e53 : a5 1e __ LDA ACCU + 3 
1e55 : 49 80 __ EOR #$80
1e57 : 85 1e __ STA ACCU + 3 
1e59 : a5 1d __ LDA ACCU + 2 
1e5b : 30 ba __ BMI $1e17 ; (faddsub + 135)
1e5d : 05 1c __ ORA ACCU + 1 
1e5f : 05 1b __ ORA ACCU + 0 
1e61 : f0 0f __ BEQ $1e72 ; (faddsub + 226)
1e63 : c6 07 __ DEC WORK + 4 
1e65 : f0 0b __ BEQ $1e72 ; (faddsub + 226)
1e67 : 06 1b __ ASL ACCU + 0 
1e69 : 26 1c __ ROL ACCU + 1 
1e6b : 26 1d __ ROL ACCU + 2 
1e6d : 10 f4 __ BPL $1e63 ; (faddsub + 211)
1e6f : 4c 17 1e JMP $1e17 ; (faddsub + 135)
1e72 : a9 00 __ LDA #$00
1e74 : 85 1b __ STA ACCU + 0 
1e76 : 85 1c __ STA ACCU + 1 
1e78 : 85 1d __ STA ACCU + 2 
1e7a : 85 1e __ STA ACCU + 3 
1e7c : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul: ; crt_fmul
1e7d : a5 1b __ LDA ACCU + 0 
1e7f : 05 1c __ ORA ACCU + 1 
1e81 : 05 1d __ ORA ACCU + 2 
1e83 : f0 0e __ BEQ $1e93 ; (crt_fmul + 22)
1e85 : a5 03 __ LDA WORK + 0 
1e87 : 05 04 __ ORA WORK + 1 
1e89 : 05 05 __ ORA WORK + 2 
1e8b : d0 09 __ BNE $1e96 ; (crt_fmul + 25)
1e8d : 85 1b __ STA ACCU + 0 
1e8f : 85 1c __ STA ACCU + 1 
1e91 : 85 1d __ STA ACCU + 2 
1e93 : 85 1e __ STA ACCU + 3 
1e95 : 60 __ __ RTS
1e96 : a5 1e __ LDA ACCU + 3 
1e98 : 45 06 __ EOR WORK + 3 
1e9a : 29 80 __ AND #$80
1e9c : 85 1e __ STA ACCU + 3 
1e9e : a9 ff __ LDA #$ff
1ea0 : c5 07 __ CMP WORK + 4 
1ea2 : f0 42 __ BEQ $1ee6 ; (crt_fmul + 105)
1ea4 : c5 08 __ CMP WORK + 5 
1ea6 : f0 3e __ BEQ $1ee6 ; (crt_fmul + 105)
1ea8 : a9 00 __ LDA #$00
1eaa : 85 09 __ STA WORK + 6 
1eac : 85 0a __ STA WORK + 7 
1eae : 85 0b __ STA WORK + 8 
1eb0 : a4 1b __ LDY ACCU + 0 
1eb2 : a5 03 __ LDA WORK + 0 
1eb4 : d0 06 __ BNE $1ebc ; (crt_fmul + 63)
1eb6 : a5 04 __ LDA WORK + 1 
1eb8 : f0 0a __ BEQ $1ec4 ; (crt_fmul + 71)
1eba : d0 05 __ BNE $1ec1 ; (crt_fmul + 68)
1ebc : 20 17 1f JSR $1f17 ; (crt_fmul8 + 0)
1ebf : a5 04 __ LDA WORK + 1 
1ec1 : 20 17 1f JSR $1f17 ; (crt_fmul8 + 0)
1ec4 : a5 05 __ LDA WORK + 2 
1ec6 : 20 17 1f JSR $1f17 ; (crt_fmul8 + 0)
1ec9 : 38 __ __ SEC
1eca : a5 0b __ LDA WORK + 8 
1ecc : 30 06 __ BMI $1ed4 ; (crt_fmul + 87)
1ece : 06 09 __ ASL WORK + 6 
1ed0 : 26 0a __ ROL WORK + 7 
1ed2 : 2a __ __ ROL
1ed3 : 18 __ __ CLC
1ed4 : 29 7f __ AND #$7f
1ed6 : 85 0b __ STA WORK + 8 
1ed8 : a5 07 __ LDA WORK + 4 
1eda : 65 08 __ ADC WORK + 5 
1edc : 90 19 __ BCC $1ef7 ; (crt_fmul + 122)
1ede : e9 7f __ SBC #$7f
1ee0 : b0 04 __ BCS $1ee6 ; (crt_fmul + 105)
1ee2 : c9 ff __ CMP #$ff
1ee4 : d0 15 __ BNE $1efb ; (crt_fmul + 126)
1ee6 : a5 1e __ LDA ACCU + 3 
1ee8 : 09 7f __ ORA #$7f
1eea : 85 1e __ STA ACCU + 3 
1eec : a9 80 __ LDA #$80
1eee : 85 1d __ STA ACCU + 2 
1ef0 : a9 00 __ LDA #$00
1ef2 : 85 1b __ STA ACCU + 0 
1ef4 : 85 1c __ STA ACCU + 1 
1ef6 : 60 __ __ RTS
1ef7 : e9 7e __ SBC #$7e
1ef9 : 90 15 __ BCC $1f10 ; (crt_fmul + 147)
1efb : 4a __ __ LSR
1efc : 05 1e __ ORA ACCU + 3 
1efe : 85 1e __ STA ACCU + 3 
1f00 : a9 00 __ LDA #$00
1f02 : 6a __ __ ROR
1f03 : 05 0b __ ORA WORK + 8 
1f05 : 85 1d __ STA ACCU + 2 
1f07 : a5 0a __ LDA WORK + 7 
1f09 : 85 1c __ STA ACCU + 1 
1f0b : a5 09 __ LDA WORK + 6 
1f0d : 85 1b __ STA ACCU + 0 
1f0f : 60 __ __ RTS
1f10 : a9 00 __ LDA #$00
1f12 : 85 1e __ STA ACCU + 3 
1f14 : f0 d8 __ BEQ $1eee ; (crt_fmul + 113)
1f16 : 60 __ __ RTS
--------------------------------------------------------------------
crt_fmul8: ; crt_fmul8
1f17 : 38 __ __ SEC
1f18 : 6a __ __ ROR
1f19 : 90 1e __ BCC $1f39 ; (crt_fmul8 + 34)
1f1b : aa __ __ TAX
1f1c : 18 __ __ CLC
1f1d : 98 __ __ TYA
1f1e : 65 09 __ ADC WORK + 6 
1f20 : 85 09 __ STA WORK + 6 
1f22 : a5 0a __ LDA WORK + 7 
1f24 : 65 1c __ ADC ACCU + 1 
1f26 : 85 0a __ STA WORK + 7 
1f28 : a5 0b __ LDA WORK + 8 
1f2a : 65 1d __ ADC ACCU + 2 
1f2c : 6a __ __ ROR
1f2d : 85 0b __ STA WORK + 8 
1f2f : 8a __ __ TXA
1f30 : 66 0a __ ROR WORK + 7 
1f32 : 66 09 __ ROR WORK + 6 
1f34 : 4a __ __ LSR
1f35 : f0 0d __ BEQ $1f44 ; (crt_fmul8 + 45)
1f37 : b0 e2 __ BCS $1f1b ; (crt_fmul8 + 4)
1f39 : 66 0b __ ROR WORK + 8 
1f3b : 66 0a __ ROR WORK + 7 
1f3d : 66 09 __ ROR WORK + 6 
1f3f : 4a __ __ LSR
1f40 : 90 f7 __ BCC $1f39 ; (crt_fmul8 + 34)
1f42 : d0 d7 __ BNE $1f1b ; (crt_fmul8 + 4)
1f44 : 60 __ __ RTS
--------------------------------------------------------------------
crt_fdiv: ; crt_fdiv
1f45 : a5 1b __ LDA ACCU + 0 
1f47 : 05 1c __ ORA ACCU + 1 
1f49 : 05 1d __ ORA ACCU + 2 
1f4b : d0 03 __ BNE $1f50 ; (crt_fdiv + 11)
1f4d : 85 1e __ STA ACCU + 3 
1f4f : 60 __ __ RTS
1f50 : a5 1e __ LDA ACCU + 3 
1f52 : 45 06 __ EOR WORK + 3 
1f54 : 29 80 __ AND #$80
1f56 : 85 1e __ STA ACCU + 3 
1f58 : a5 08 __ LDA WORK + 5 
1f5a : f0 62 __ BEQ $1fbe ; (crt_fdiv + 121)
1f5c : a5 07 __ LDA WORK + 4 
1f5e : c9 ff __ CMP #$ff
1f60 : f0 5c __ BEQ $1fbe ; (crt_fdiv + 121)
1f62 : a9 00 __ LDA #$00
1f64 : 85 09 __ STA WORK + 6 
1f66 : 85 0a __ STA WORK + 7 
1f68 : 85 0b __ STA WORK + 8 
1f6a : a2 18 __ LDX #$18
1f6c : a5 1b __ LDA ACCU + 0 
1f6e : c5 03 __ CMP WORK + 0 
1f70 : a5 1c __ LDA ACCU + 1 
1f72 : e5 04 __ SBC WORK + 1 
1f74 : a5 1d __ LDA ACCU + 2 
1f76 : e5 05 __ SBC WORK + 2 
1f78 : 90 13 __ BCC $1f8d ; (crt_fdiv + 72)
1f7a : a5 1b __ LDA ACCU + 0 
1f7c : e5 03 __ SBC WORK + 0 
1f7e : 85 1b __ STA ACCU + 0 
1f80 : a5 1c __ LDA ACCU + 1 
1f82 : e5 04 __ SBC WORK + 1 
1f84 : 85 1c __ STA ACCU + 1 
1f86 : a5 1d __ LDA ACCU + 2 
1f88 : e5 05 __ SBC WORK + 2 
1f8a : 85 1d __ STA ACCU + 2 
1f8c : 38 __ __ SEC
1f8d : 26 09 __ ROL WORK + 6 
1f8f : 26 0a __ ROL WORK + 7 
1f91 : 26 0b __ ROL WORK + 8 
1f93 : ca __ __ DEX
1f94 : f0 0a __ BEQ $1fa0 ; (crt_fdiv + 91)
1f96 : 06 1b __ ASL ACCU + 0 
1f98 : 26 1c __ ROL ACCU + 1 
1f9a : 26 1d __ ROL ACCU + 2 
1f9c : b0 dc __ BCS $1f7a ; (crt_fdiv + 53)
1f9e : 90 cc __ BCC $1f6c ; (crt_fdiv + 39)
1fa0 : 38 __ __ SEC
1fa1 : a5 0b __ LDA WORK + 8 
1fa3 : 30 06 __ BMI $1fab ; (crt_fdiv + 102)
1fa5 : 06 09 __ ASL WORK + 6 
1fa7 : 26 0a __ ROL WORK + 7 
1fa9 : 2a __ __ ROL
1faa : 18 __ __ CLC
1fab : 29 7f __ AND #$7f
1fad : 85 0b __ STA WORK + 8 
1faf : a5 07 __ LDA WORK + 4 
1fb1 : e5 08 __ SBC WORK + 5 
1fb3 : 90 1a __ BCC $1fcf ; (crt_fdiv + 138)
1fb5 : 18 __ __ CLC
1fb6 : 69 7f __ ADC #$7f
1fb8 : b0 04 __ BCS $1fbe ; (crt_fdiv + 121)
1fba : c9 ff __ CMP #$ff
1fbc : d0 15 __ BNE $1fd3 ; (crt_fdiv + 142)
1fbe : a5 1e __ LDA ACCU + 3 
1fc0 : 09 7f __ ORA #$7f
1fc2 : 85 1e __ STA ACCU + 3 
1fc4 : a9 80 __ LDA #$80
1fc6 : 85 1d __ STA ACCU + 2 
1fc8 : a9 00 __ LDA #$00
1fca : 85 1c __ STA ACCU + 1 
1fcc : 85 1b __ STA ACCU + 0 
1fce : 60 __ __ RTS
1fcf : 69 7f __ ADC #$7f
1fd1 : 90 15 __ BCC $1fe8 ; (crt_fdiv + 163)
1fd3 : 4a __ __ LSR
1fd4 : 05 1e __ ORA ACCU + 3 
1fd6 : 85 1e __ STA ACCU + 3 
1fd8 : a9 00 __ LDA #$00
1fda : 6a __ __ ROR
1fdb : 05 0b __ ORA WORK + 8 
1fdd : 85 1d __ STA ACCU + 2 
1fdf : a5 0a __ LDA WORK + 7 
1fe1 : 85 1c __ STA ACCU + 1 
1fe3 : a5 09 __ LDA WORK + 6 
1fe5 : 85 1b __ STA ACCU + 0 
1fe7 : 60 __ __ RTS
1fe8 : a9 00 __ LDA #$00
1fea : 85 1e __ STA ACCU + 3 
1fec : 85 1d __ STA ACCU + 2 
1fee : 85 1c __ STA ACCU + 1 
1ff0 : 85 1b __ STA ACCU + 0 
1ff2 : 60 __ __ RTS
--------------------------------------------------------------------
divs16: ; divs16
1ff3 : 24 1c __ BIT ACCU + 1 
1ff5 : 10 0d __ BPL $2004 ; (divs16 + 17)
1ff7 : 20 0e 20 JSR $200e ; (negaccu + 0)
1ffa : 24 04 __ BIT WORK + 1 
1ffc : 10 0d __ BPL $200b ; (divs16 + 24)
1ffe : 20 1c 20 JSR $201c ; (negtmp + 0)
2001 : 4c 2a 20 JMP $202a ; (divmod + 0)
2004 : 24 04 __ BIT WORK + 1 
2006 : 10 f9 __ BPL $2001 ; (divs16 + 14)
2008 : 20 1c 20 JSR $201c ; (negtmp + 0)
200b : 20 2a 20 JSR $202a ; (divmod + 0)
--------------------------------------------------------------------
negaccu: ; negaccu
200e : 38 __ __ SEC
200f : a9 00 __ LDA #$00
2011 : e5 1b __ SBC ACCU + 0 
2013 : 85 1b __ STA ACCU + 0 
2015 : a9 00 __ LDA #$00
2017 : e5 1c __ SBC ACCU + 1 
2019 : 85 1c __ STA ACCU + 1 
201b : 60 __ __ RTS
--------------------------------------------------------------------
negtmp: ; negtmp
201c : 38 __ __ SEC
201d : a9 00 __ LDA #$00
201f : e5 03 __ SBC WORK + 0 
2021 : 85 03 __ STA WORK + 0 
2023 : a9 00 __ LDA #$00
2025 : e5 04 __ SBC WORK + 1 
2027 : 85 04 __ STA WORK + 1 
2029 : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
202a : a5 1c __ LDA ACCU + 1 
202c : d0 3b __ BNE $2069 ; (divmod + 63)
202e : a5 04 __ LDA WORK + 1 
2030 : d0 1e __ BNE $2050 ; (divmod + 38)
2032 : 85 06 __ STA WORK + 3 
2034 : a2 04 __ LDX #$04
2036 : 06 1b __ ASL ACCU + 0 
2038 : 2a __ __ ROL
2039 : c5 03 __ CMP WORK + 0 
203b : 90 02 __ BCC $203f ; (divmod + 21)
203d : e5 03 __ SBC WORK + 0 
203f : 26 1b __ ROL ACCU + 0 
2041 : 2a __ __ ROL
2042 : c5 03 __ CMP WORK + 0 
2044 : 90 02 __ BCC $2048 ; (divmod + 30)
2046 : e5 03 __ SBC WORK + 0 
2048 : 26 1b __ ROL ACCU + 0 
204a : ca __ __ DEX
204b : d0 eb __ BNE $2038 ; (divmod + 14)
204d : 85 05 __ STA WORK + 2 
204f : 60 __ __ RTS
2050 : a5 1b __ LDA ACCU + 0 
2052 : 85 05 __ STA WORK + 2 
2054 : a5 1c __ LDA ACCU + 1 
2056 : 85 06 __ STA WORK + 3 
2058 : a9 00 __ LDA #$00
205a : 85 1b __ STA ACCU + 0 
205c : 85 1c __ STA ACCU + 1 
205e : 60 __ __ RTS
205f : 85 03 __ STA WORK + 0 
2061 : a9 00 __ LDA #$00
2063 : 85 04 __ STA WORK + 1 
2065 : a5 1c __ LDA ACCU + 1 
2067 : f0 c9 __ BEQ $2032 ; (divmod + 8)
2069 : a5 04 __ LDA WORK + 1 
206b : d0 1f __ BNE $208c ; (divmod + 98)
206d : a5 03 __ LDA WORK + 0 
206f : 30 1b __ BMI $208c ; (divmod + 98)
2071 : a9 00 __ LDA #$00
2073 : 85 06 __ STA WORK + 3 
2075 : a2 10 __ LDX #$10
2077 : 06 1b __ ASL ACCU + 0 
2079 : 26 1c __ ROL ACCU + 1 
207b : 2a __ __ ROL
207c : c5 03 __ CMP WORK + 0 
207e : 90 02 __ BCC $2082 ; (divmod + 88)
2080 : e5 03 __ SBC WORK + 0 
2082 : 26 1b __ ROL ACCU + 0 
2084 : 26 1c __ ROL ACCU + 1 
2086 : ca __ __ DEX
2087 : d0 f2 __ BNE $207b ; (divmod + 81)
2089 : 85 05 __ STA WORK + 2 
208b : 60 __ __ RTS
208c : a9 00 __ LDA #$00
208e : 85 05 __ STA WORK + 2 
2090 : 85 06 __ STA WORK + 3 
2092 : a0 10 __ LDY #$10
2094 : 18 __ __ CLC
2095 : 26 1b __ ROL ACCU + 0 
2097 : 26 1c __ ROL ACCU + 1 
2099 : 26 05 __ ROL WORK + 2 
209b : 26 06 __ ROL WORK + 3 
209d : 38 __ __ SEC
209e : a5 05 __ LDA WORK + 2 
20a0 : e5 03 __ SBC WORK + 0 
20a2 : aa __ __ TAX
20a3 : a5 06 __ LDA WORK + 3 
20a5 : e5 04 __ SBC WORK + 1 
20a7 : 90 04 __ BCC $20ad ; (divmod + 131)
20a9 : 86 05 __ STX WORK + 2 
20ab : 85 06 __ STA WORK + 3 
20ad : 88 __ __ DEY
20ae : d0 e5 __ BNE $2095 ; (divmod + 107)
20b0 : 26 1b __ ROL ACCU + 0 
20b2 : 26 1c __ ROL ACCU + 1 
20b4 : 60 __ __ RTS
--------------------------------------------------------------------
mods16: ; mods16
20b5 : 24 1c __ BIT ACCU + 1 
20b7 : 10 10 __ BPL $20c9 ; (mods16 + 20)
20b9 : 20 0e 20 JSR $200e ; (negaccu + 0)
20bc : 24 04 __ BIT WORK + 1 
20be : 10 03 __ BPL $20c3 ; (mods16 + 14)
20c0 : 20 1c 20 JSR $201c ; (negtmp + 0)
20c3 : 20 2a 20 JSR $202a ; (divmod + 0)
20c6 : 4c fe 20 JMP $20fe ; (negtmpb + 0)
20c9 : 24 04 __ BIT WORK + 1 
20cb : 10 03 __ BPL $20d0 ; (mods16 + 27)
20cd : 20 1c 20 JSR $201c ; (negtmp + 0)
20d0 : 4c 2a 20 JMP $202a ; (divmod + 0)
20d3 : 60 __ __ RTS
--------------------------------------------------------------------
negtmpb: ; negtmpb
20fe : 38 __ __ SEC
20ff : a9 00 __ LDA #$00
2101 : e5 05 __ SBC WORK + 2 
2103 : 85 05 __ STA WORK + 2 
2105 : a9 00 __ LDA #$00
2107 : e5 06 __ SBC WORK + 3 
2109 : 85 06 __ STA WORK + 3 
210b : 60 __ __ RTS
--------------------------------------------------------------------
f32_to_i16: ; f32_to_i16
210c : 20 6f 1d JSR $1d6f ; (freg + 36)
210f : a5 07 __ LDA WORK + 4 
2111 : c9 7f __ CMP #$7f
2113 : b0 07 __ BCS $211c ; (f32_to_i16 + 16)
2115 : a9 00 __ LDA #$00
2117 : 85 1b __ STA ACCU + 0 
2119 : 85 1c __ STA ACCU + 1 
211b : 60 __ __ RTS
211c : e9 8e __ SBC #$8e
211e : 90 16 __ BCC $2136 ; (f32_to_i16 + 42)
2120 : 24 1e __ BIT ACCU + 3 
2122 : 30 09 __ BMI $212d ; (f32_to_i16 + 33)
2124 : a9 ff __ LDA #$ff
2126 : 85 1b __ STA ACCU + 0 
2128 : a9 7f __ LDA #$7f
212a : 85 1c __ STA ACCU + 1 
212c : 60 __ __ RTS
212d : a9 00 __ LDA #$00
212f : 85 1b __ STA ACCU + 0 
2131 : a9 80 __ LDA #$80
2133 : 85 1c __ STA ACCU + 1 
2135 : 60 __ __ RTS
2136 : aa __ __ TAX
2137 : a5 1c __ LDA ACCU + 1 
2139 : 46 1d __ LSR ACCU + 2 
213b : 6a __ __ ROR
213c : e8 __ __ INX
213d : d0 fa __ BNE $2139 ; (f32_to_i16 + 45)
213f : 24 1e __ BIT ACCU + 3 
2141 : 10 0e __ BPL $2151 ; (f32_to_i16 + 69)
2143 : 38 __ __ SEC
2144 : 49 ff __ EOR #$ff
2146 : 69 00 __ ADC #$00
2148 : 85 1b __ STA ACCU + 0 
214a : a9 00 __ LDA #$00
214c : e5 1d __ SBC ACCU + 2 
214e : 85 1c __ STA ACCU + 1 
2150 : 60 __ __ RTS
2151 : 85 1b __ STA ACCU + 0 
2153 : a5 1d __ LDA ACCU + 2 
2155 : 85 1c __ STA ACCU + 1 
2157 : 60 __ __ RTS
--------------------------------------------------------------------
sint16_to_float: ; sint16_to_float
2158 : 24 1c __ BIT ACCU + 1 
215a : 30 03 __ BMI $215f ; (sint16_to_float + 7)
215c : 4c 76 21 JMP $2176 ; (uint16_to_float + 0)
215f : 38 __ __ SEC
2160 : a9 00 __ LDA #$00
2162 : e5 1b __ SBC ACCU + 0 
2164 : 85 1b __ STA ACCU + 0 
2166 : a9 00 __ LDA #$00
2168 : e5 1c __ SBC ACCU + 1 
216a : 85 1c __ STA ACCU + 1 
216c : 20 76 21 JSR $2176 ; (uint16_to_float + 0)
216f : a5 1e __ LDA ACCU + 3 
2171 : 09 80 __ ORA #$80
2173 : 85 1e __ STA ACCU + 3 
2175 : 60 __ __ RTS
--------------------------------------------------------------------
uint16_to_float: ; uint16_to_float
2176 : a5 1b __ LDA ACCU + 0 
2178 : 05 1c __ ORA ACCU + 1 
217a : d0 05 __ BNE $2181 ; (uint16_to_float + 11)
217c : 85 1d __ STA ACCU + 2 
217e : 85 1e __ STA ACCU + 3 
2180 : 60 __ __ RTS
2181 : a2 8e __ LDX #$8e
2183 : a5 1c __ LDA ACCU + 1 
2185 : 30 06 __ BMI $218d ; (uint16_to_float + 23)
2187 : ca __ __ DEX
2188 : 06 1b __ ASL ACCU + 0 
218a : 2a __ __ ROL
218b : 10 fa __ BPL $2187 ; (uint16_to_float + 17)
218d : 0a __ __ ASL
218e : 85 1d __ STA ACCU + 2 
2190 : a5 1b __ LDA ACCU + 0 
2192 : 85 1c __ STA ACCU + 1 
2194 : 8a __ __ TXA
2195 : 4a __ __ LSR
2196 : 85 1e __ STA ACCU + 3 
2198 : a9 00 __ LDA #$00
219a : 85 1b __ STA ACCU + 0 
219c : 66 1d __ ROR ACCU + 2 
219e : 60 __ __ RTS
--------------------------------------------------------------------
divmod32: ; divmod32
21bd : a9 00 __ LDA #$00
21bf : 85 07 __ STA WORK + 4 
21c1 : 85 08 __ STA WORK + 5 
21c3 : 85 09 __ STA WORK + 6 
21c5 : 85 0a __ STA WORK + 7 
21c7 : a5 05 __ LDA WORK + 2 
21c9 : 05 06 __ ORA WORK + 3 
21cb : f0 4b __ BEQ $2218 ; (divmod32 + 91)
21cd : a0 10 __ LDY #$10
21cf : a5 1e __ LDA ACCU + 3 
21d1 : 85 08 __ STA WORK + 5 
21d3 : a5 1d __ LDA ACCU + 2 
21d5 : 85 07 __ STA WORK + 4 
21d7 : a9 00 __ LDA #$00
21d9 : 85 1d __ STA ACCU + 2 
21db : 85 1e __ STA ACCU + 3 
21dd : 18 __ __ CLC
21de : 26 1b __ ROL ACCU + 0 
21e0 : 26 1c __ ROL ACCU + 1 
21e2 : 26 07 __ ROL WORK + 4 
21e4 : 26 08 __ ROL WORK + 5 
21e6 : 26 09 __ ROL WORK + 6 
21e8 : 26 0a __ ROL WORK + 7 
21ea : a5 07 __ LDA WORK + 4 
21ec : c5 03 __ CMP WORK + 0 
21ee : a5 08 __ LDA WORK + 5 
21f0 : e5 04 __ SBC WORK + 1 
21f2 : a5 09 __ LDA WORK + 6 
21f4 : e5 05 __ SBC WORK + 2 
21f6 : aa __ __ TAX
21f7 : a5 0a __ LDA WORK + 7 
21f9 : e5 06 __ SBC WORK + 3 
21fb : 90 11 __ BCC $220e ; (divmod32 + 81)
21fd : 86 09 __ STX WORK + 6 
21ff : 85 0a __ STA WORK + 7 
2201 : a5 07 __ LDA WORK + 4 
2203 : e5 03 __ SBC WORK + 0 
2205 : 85 07 __ STA WORK + 4 
2207 : a5 08 __ LDA WORK + 5 
2209 : e5 04 __ SBC WORK + 1 
220b : 85 08 __ STA WORK + 5 
220d : 38 __ __ SEC
220e : 88 __ __ DEY
220f : d0 cd __ BNE $21de ; (divmod32 + 33)
2211 : 26 1b __ ROL ACCU + 0 
2213 : 26 1c __ ROL ACCU + 1 
2215 : a4 02 __ LDY $02 
2217 : 60 __ __ RTS
2218 : a5 1d __ LDA ACCU + 2 
221a : 05 1e __ ORA ACCU + 3 
221c : d0 0c __ BNE $222a ; (divmod32 + 109)
221e : 20 2a 20 JSR $202a ; (divmod + 0)
2221 : a5 05 __ LDA WORK + 2 
2223 : 85 07 __ STA WORK + 4 
2225 : a5 06 __ LDA WORK + 3 
2227 : 85 08 __ STA WORK + 5 
2229 : 60 __ __ RTS
222a : a0 20 __ LDY #$20
222c : a5 04 __ LDA WORK + 1 
222e : d0 27 __ BNE $2257 ; (divmod32 + 154)
2230 : 18 __ __ CLC
2231 : 26 1b __ ROL ACCU + 0 
2233 : 26 1c __ ROL ACCU + 1 
2235 : 26 1d __ ROL ACCU + 2 
2237 : 26 1e __ ROL ACCU + 3 
2239 : 2a __ __ ROL
223a : 90 05 __ BCC $2241 ; (divmod32 + 132)
223c : e5 03 __ SBC WORK + 0 
223e : 38 __ __ SEC
223f : b0 06 __ BCS $2247 ; (divmod32 + 138)
2241 : c5 03 __ CMP WORK + 0 
2243 : 90 02 __ BCC $2247 ; (divmod32 + 138)
2245 : e5 03 __ SBC WORK + 0 
2247 : 88 __ __ DEY
2248 : d0 e7 __ BNE $2231 ; (divmod32 + 116)
224a : 85 07 __ STA WORK + 4 
224c : 26 1b __ ROL ACCU + 0 
224e : 26 1c __ ROL ACCU + 1 
2250 : 26 1d __ ROL ACCU + 2 
2252 : 26 1e __ ROL ACCU + 3 
2254 : a4 02 __ LDY $02 
2256 : 60 __ __ RTS
2257 : a5 1e __ LDA ACCU + 3 
2259 : d0 10 __ BNE $226b ; (divmod32 + 174)
225b : a6 1d __ LDX ACCU + 2 
225d : 86 1e __ STX ACCU + 3 
225f : a6 1c __ LDX ACCU + 1 
2261 : 86 1d __ STX ACCU + 2 
2263 : a6 1b __ LDX ACCU + 0 
2265 : 86 1c __ STX ACCU + 1 
2267 : 85 1b __ STA ACCU + 0 
2269 : a0 18 __ LDY #$18
226b : 18 __ __ CLC
226c : 26 1b __ ROL ACCU + 0 
226e : 26 1c __ ROL ACCU + 1 
2270 : 26 1d __ ROL ACCU + 2 
2272 : 26 1e __ ROL ACCU + 3 
2274 : 26 07 __ ROL WORK + 4 
2276 : 26 08 __ ROL WORK + 5 
2278 : 90 0c __ BCC $2286 ; (divmod32 + 201)
227a : a5 07 __ LDA WORK + 4 
227c : e5 03 __ SBC WORK + 0 
227e : aa __ __ TAX
227f : a5 08 __ LDA WORK + 5 
2281 : e5 04 __ SBC WORK + 1 
2283 : 38 __ __ SEC
2284 : b0 0c __ BCS $2292 ; (divmod32 + 213)
2286 : 38 __ __ SEC
2287 : a5 07 __ LDA WORK + 4 
2289 : e5 03 __ SBC WORK + 0 
228b : aa __ __ TAX
228c : a5 08 __ LDA WORK + 5 
228e : e5 04 __ SBC WORK + 1 
2290 : 90 04 __ BCC $2296 ; (divmod32 + 217)
2292 : 86 07 __ STX WORK + 4 
2294 : 85 08 __ STA WORK + 5 
2296 : 88 __ __ DEY
2297 : d0 d3 __ BNE $226c ; (divmod32 + 175)
2299 : 26 1b __ ROL ACCU + 0 
229b : 26 1c __ ROL ACCU + 1 
229d : 26 1d __ ROL ACCU + 2 
229f : 26 1e __ ROL ACCU + 3 
22a1 : a4 02 __ LDY $02 
22a3 : 60 __ __ RTS
--------------------------------------------------------------------
freg@proxy: ; freg@proxy
22a4 : a9 00 __ LDA #$00
22a6 : 85 03 __ STA WORK + 0 
22a8 : a9 00 __ LDA #$00
22aa : 85 04 __ STA WORK + 1 
22ac : a9 20 __ LDA #$20
22ae : 85 05 __ STA WORK + 2 
22b0 : a9 41 __ LDA #$41
22b2 : 85 06 __ STA WORK + 3 
22b4 : 4c 5f 1d JMP $1d5f ; (freg + 20)
--------------------------------------------------------------------
freg@proxy: ; freg@proxy
22b7 : a9 00 __ LDA #$00
22b9 : 85 03 __ STA WORK + 0 
22bb : a9 00 __ LDA #$00
22bd : 85 04 __ STA WORK + 1 
22bf : a5 43 __ LDA $43 
22c1 : 85 1b __ STA ACCU + 0 
22c3 : a5 44 __ LDA $44 
22c5 : 85 1c __ STA ACCU + 1 
22c7 : a5 45 __ LDA $45 
22c9 : 85 1d __ STA ACCU + 2 
22cb : a5 46 __ LDA $46 
22cd : 85 1e __ STA ACCU + 3 
22cf : 4c 5f 1d JMP $1d5f ; (freg + 20)
--------------------------------------------------------------------
freg@proxy: ; freg@proxy
22d2 : a5 43 __ LDA $43 
22d4 : 85 1b __ STA ACCU + 0 
22d6 : a5 44 __ LDA $44 
22d8 : 85 1c __ STA ACCU + 1 
22da : a5 45 __ LDA $45 
22dc : 85 1d __ STA ACCU + 2 
22de : a5 46 __ LDA $46 
22e0 : 85 1e __ STA ACCU + 3 
22e2 : 4c 4f 1d JMP $1d4f ; (freg + 4)
--------------------------------------------------------------------
divmod32@proxy: ; divmod32@proxy
22e5 : a9 00 __ LDA #$00
22e7 : 85 05 __ STA WORK + 2 
22e9 : a9 00 __ LDA #$00
22eb : 85 06 __ STA WORK + 3 
22ed : 4c bd 21 JMP $21bd ; (divmod32 + 0)
--------------------------------------------------------------------
spentry:
22f0 : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
start_x:
22f1 : __ __ __ BYT 0a 00 1c 00 0e 00 18 00                         : ........
--------------------------------------------------------------------
flood_sp:
22f9 : __ __ __ BSS	2
--------------------------------------------------------------------
start_y:
2300 : __ __ __ BYT 06 00 07 00 10 00 0f 00                         : ........
--------------------------------------------------------------------
start_vx:
2308 : __ __ __ BYT 01 00 ff ff 01 00 ff ff                         : ........
--------------------------------------------------------------------
start_vy:
2310 : __ __ __ BYT 01 00 01 00 ff ff ff ff                         : ........
--------------------------------------------------------------------
fround5:
2318 : __ __ __ BYT 00 00 00 3f cd cc 4c 3d 0a d7 a3 3b 6f 12 03 3a : ...?..L=...;o..:
2328 : __ __ __ BYT 17 b7 51 38 ac c5 a7 36 bd 37 06 35             : ..Q8...6.7.5
--------------------------------------------------------------------
grid:
2334 : __ __ __ BSS	920
--------------------------------------------------------------------
flood:
26cc : __ __ __ BSS	920
--------------------------------------------------------------------
stack_x:
2a64 : __ __ __ BSS	920
--------------------------------------------------------------------
stack_y:
2dfc : __ __ __ BSS	920
