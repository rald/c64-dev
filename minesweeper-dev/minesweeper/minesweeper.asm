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
080e : 8e 4d 0f STX $0f4d ; (spentry + 0)
0811 : a2 0f __ LDX #$0f
0813 : a0 52 __ LDY #$52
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
082a : c0 c8 __ CPY #$c8
082c : d0 f9 __ BNE $0827 ; (startup + 38)
082e : a9 00 __ LDA #$00
0830 : a2 f7 __ LDX #$f7
0832 : d0 03 __ BNE $0837 ; (startup + 54)
0834 : 95 00 __ STA $00,x 
0836 : e8 __ __ INX
0837 : e0 f7 __ CPX #$f7
0839 : d0 f9 __ BNE $0834 ; (startup + 51)
083b : a9 36 __ LDA #$36
083d : 85 23 __ STA SP + 0 
083f : a9 9f __ LDA #$9f
0841 : 85 24 __ STA SP + 1 
0843 : 20 80 08 JSR $0880 ; (main.s4 + 0)
0846 : a9 4c __ LDA #$4c
0848 : 85 54 __ STA $54 
084a : a9 00 __ LDA #$00
084c : 85 13 __ STA P6 
084e : a9 19 __ LDA #$19
0850 : 85 16 __ STA P9 
0852 : 60 __ __ RTS
--------------------------------------------------------------------
main: ; main()->i16
; 234, "C:/projects/c64-dev/minesweeper-dev/minesweeper/minesweeper.c"
.s4:
0880 : a9 0b __ LDA #$0b
0882 : 8d 20 d0 STA $d020 
0885 : a9 00 __ LDA #$00
0887 : 8d 21 d0 STA $d021 
.l5:
088a : 20 ea 0a JSR $0aea ; (clear_screen.s4 + 0)
088d : 20 1e 0b JSR $0b1e ; (seed_rng.s4 + 0)
0890 : 20 43 0b JSR $0b43 ; (init_game.s4 + 0)
.l6:
0893 : 20 3a 0c JSR $0c3a ; (draw_hud.s4 + 0)
0896 : a9 00 __ LDA #$00
0898 : 85 1e __ STA ACCU + 3 
089a : 85 43 __ STA T0 + 0 
089c : ad b6 0f LDA $0fb6 ; (cx + 0)
089f : 85 4c __ STA T11 + 0 
08a1 : a9 ff __ LDA #$ff
08a3 : 85 45 __ STA T1 + 0 
08a5 : a9 04 __ LDA #$04
08a7 : 85 46 __ STA T1 + 1 
08a9 : ad b8 0f LDA $0fb8 ; (game_over + 0)
08ac : 85 4b __ STA T8 + 0 
.l7:
08ae : a9 00 __ LDA #$00
08b0 : 85 1b __ STA ACCU + 0 
08b2 : a6 43 __ LDX T0 + 0 
08b4 : c5 4c __ CMP T11 + 0 
08b6 : d0 0b __ BNE $08c3 ; (main.s99 + 0)
.l89:
08b8 : a5 1e __ LDA ACCU + 3 
08ba : cd b7 0f CMP $0fb7 ; (cy + 0)
08bd : d0 04 __ BNE $08c3 ; (main.s99 + 0)
.s90:
08bf : a0 01 __ LDY #$01
08c1 : d0 02 __ BNE $08c5 ; (main.l9 + 0)
.s99:
08c3 : a0 00 __ LDY #$00
.l9:
08c5 : a9 a0 __ LDA #$a0
08c7 : 85 1c __ STA ACCU + 1 
08c9 : a9 0f __ LDA #$0f
08cb : 85 1d __ STA ACCU + 2 
08cd : a5 4b __ LDA T8 + 0 
08cf : c9 01 __ CMP #$01
08d1 : a9 00 __ LDA #$00
08d3 : 6a __ __ ROR
08d4 : 85 4d __ STA T12 + 0 
08d6 : f0 08 __ BEQ $08e0 ; (main.s10 + 0)
.s87:
08d8 : bd 52 0f LDA $0f52,x ; (mine[0] + 0)
08db : f0 03 __ BEQ $08e0 ; (main.s10 + 0)
08dd : 4c d8 0a JMP $0ad8 ; (main.s88 + 0)
.s10:
08e0 : bd 00 10 LDA $1000,x ; (state[0] + 0)
08e3 : c9 01 __ CMP #$01
08e5 : d0 03 __ BNE $08ea ; (main.s11 + 0)
08e7 : 4c 75 0a JMP $0a75 ; (main.s66 + 0)
.s11:
08ea : c9 02 __ CMP #$02
08ec : d0 08 __ BNE $08f6 ; (main.s12 + 0)
.s65:
08ee : a9 1a __ LDA #$1a
08f0 : 85 1c __ STA ACCU + 1 
08f2 : a9 07 __ LDA #$07
08f4 : 85 1d __ STA ACCU + 2 
.s12:
08f6 : 98 __ __ TYA
08f7 : f0 0a __ BEQ $0903 ; (main.s13 + 0)
.s64:
08f9 : a5 1c __ LDA ACCU + 1 
.s98:
08fb : 49 80 __ EOR #$80
08fd : 85 1c __ STA ACCU + 1 
08ff : a9 01 __ LDA #$01
.s91:
0901 : 85 1d __ STA ACCU + 2 
.s13:
0903 : 18 __ __ CLC
0904 : a5 45 __ LDA T1 + 0 
0906 : 65 1b __ ADC ACCU + 0 
0908 : 85 49 __ STA T6 + 0 
090a : 85 1f __ STA ADDR + 0 
090c : a5 46 __ LDA T1 + 1 
090e : 69 00 __ ADC #$00
0910 : 85 4a __ STA T6 + 1 
0912 : 18 __ __ CLC
0913 : 69 d4 __ ADC #$d4
0915 : 85 20 __ STA ADDR + 1 
0917 : a5 1c __ LDA ACCU + 1 
0919 : a0 00 __ LDY #$00
091b : 91 49 __ STA (T6 + 0),y 
091d : a5 1d __ LDA ACCU + 2 
091f : 91 1f __ STA (ADDR + 0),y 
0921 : e6 1b __ INC ACCU + 0 
0923 : a5 1b __ LDA ACCU + 0 
0925 : c9 0a __ CMP #$0a
0927 : b0 07 __ BCS $0930 ; (main.s14 + 0)
.s8:
0929 : e8 __ __ INX
092a : c5 4c __ CMP T11 + 0 
092c : d0 97 __ BNE $08c5 ; (main.l9 + 0)
092e : f0 88 __ BEQ $08b8 ; (main.l89 + 0)
.s14:
0930 : a5 43 __ LDA T0 + 0 
0932 : 69 09 __ ADC #$09
0934 : 85 43 __ STA T0 + 0 
0936 : 18 __ __ CLC
0937 : a5 45 __ LDA T1 + 0 
0939 : 69 28 __ ADC #$28
093b : 85 45 __ STA T1 + 0 
093d : 90 02 __ BCC $0941 ; (main.s96 + 0)
.s95:
093f : e6 46 __ INC T1 + 1 
.s96:
0941 : e6 1e __ INC ACCU + 3 
0943 : a5 1e __ LDA ACCU + 3 
0945 : c9 0a __ CMP #$0a
0947 : b0 03 __ BCS $094c ; (main.l15 + 0)
0949 : 4c ae 08 JMP $08ae ; (main.l7 + 0)
.l15:
094c : 20 ec 0d JSR $0dec ; (kbhit.s4 + 0)
094f : aa __ __ TAX
0950 : d0 03 __ BNE $0955 ; (main.s17 + 0)
0952 : 4c 67 0a JMP $0a67 ; (main.s16 + 0)
.s17:
0955 : 20 f3 0d JSR $0df3 ; (getch.l4 + 0)
0958 : aa __ __ TAX
0959 : 4d 4e 0f EOR $0f4e ; (rng_mix + 0)
095c : 8d 4e 0f STA $0f4e ; (rng_mix + 0)
095f : e0 72 __ CPX #$72
0961 : d0 03 __ BNE $0966 ; (main.s18 + 0)
0963 : 4c 8a 08 JMP $088a ; (main.l5 + 0)
.s18:
0966 : e0 52 __ CPX #$52
0968 : f0 f9 __ BEQ $0963 ; (main.s17 + 14)
.s19:
096a : 24 4d __ BIT T12 + 0 
096c : 10 03 __ BPL $0971 ; (main.s20 + 0)
096e : 4c 93 08 JMP $0893 ; (main.l6 + 0)
.s20:
0971 : e0 77 __ CPX #$77
0973 : f0 10 __ BEQ $0985 ; (main.s62 + 0)
.s21:
0975 : e0 57 __ CPX #$57
0977 : f0 0c __ BEQ $0985 ; (main.s62 + 0)
.s22:
0979 : e0 69 __ CPX #$69
097b : f0 08 __ BEQ $0985 ; (main.s62 + 0)
.s23:
097d : e0 49 __ CPX #$49
097f : f0 04 __ BEQ $0985 ; (main.s62 + 0)
.s24:
0981 : e0 91 __ CPX #$91
0983 : d0 0d __ BNE $0992 ; (main.s25 + 0)
.s62:
0985 : ad b7 0f LDA $0fb7 ; (cy + 0)
0988 : f0 08 __ BEQ $0992 ; (main.s25 + 0)
.s63:
098a : aa __ __ TAX
098b : ca __ __ DEX
.s61:
098c : 8e b7 0f STX $0fb7 ; (cy + 0)
098f : 4c 93 08 JMP $0893 ; (main.l6 + 0)
.s25:
0992 : e0 73 __ CPX #$73
0994 : f0 10 __ BEQ $09a6 ; (main.s59 + 0)
.s26:
0996 : e0 53 __ CPX #$53
0998 : f0 0c __ BEQ $09a6 ; (main.s59 + 0)
.s27:
099a : e0 6b __ CPX #$6b
099c : f0 08 __ BEQ $09a6 ; (main.s59 + 0)
.s28:
099e : e0 4b __ CPX #$4b
09a0 : f0 04 __ BEQ $09a6 ; (main.s59 + 0)
.s29:
09a2 : e0 11 __ CPX #$11
09a4 : d0 0b __ BNE $09b1 ; (main.s30 + 0)
.s59:
09a6 : ad b7 0f LDA $0fb7 ; (cy + 0)
09a9 : c9 09 __ CMP #$09
09ab : b0 04 __ BCS $09b1 ; (main.s30 + 0)
.s60:
09ad : aa __ __ TAX
09ae : e8 __ __ INX
09af : 90 db __ BCC $098c ; (main.s61 + 0)
.s30:
09b1 : e0 61 __ CPX #$61
09b3 : f0 10 __ BEQ $09c5 ; (main.s57 + 0)
.s31:
09b5 : e0 41 __ CPX #$41
09b7 : f0 0c __ BEQ $09c5 ; (main.s57 + 0)
.s32:
09b9 : e0 6a __ CPX #$6a
09bb : f0 08 __ BEQ $09c5 ; (main.s57 + 0)
.s33:
09bd : e0 4a __ CPX #$4a
09bf : f0 04 __ BEQ $09c5 ; (main.s57 + 0)
.s34:
09c1 : e0 9d __ CPX #$9d
09c3 : d0 0d __ BNE $09d2 ; (main.s35 + 0)
.s57:
09c5 : a5 4c __ LDA T11 + 0 
09c7 : f0 09 __ BEQ $09d2 ; (main.s35 + 0)
.s58:
09c9 : 18 __ __ CLC
09ca : 69 ff __ ADC #$ff
.s56:
09cc : 8d b6 0f STA $0fb6 ; (cx + 0)
09cf : 4c 93 08 JMP $0893 ; (main.l6 + 0)
.s35:
09d2 : e0 64 __ CPX #$64
09d4 : f0 10 __ BEQ $09e6 ; (main.s54 + 0)
.s36:
09d6 : e0 44 __ CPX #$44
09d8 : f0 0c __ BEQ $09e6 ; (main.s54 + 0)
.s37:
09da : e0 6c __ CPX #$6c
09dc : f0 08 __ BEQ $09e6 ; (main.s54 + 0)
.s38:
09de : e0 4c __ CPX #$4c
09e0 : f0 04 __ BEQ $09e6 ; (main.s54 + 0)
.s39:
09e2 : e0 1d __ CPX #$1d
09e4 : d0 0b __ BNE $09f1 ; (main.s40 + 0)
.s54:
09e6 : a5 4c __ LDA T11 + 0 
09e8 : c9 09 __ CMP #$09
09ea : b0 05 __ BCS $09f1 ; (main.s40 + 0)
.s55:
09ec : 69 01 __ ADC #$01
09ee : 4c cc 09 JMP $09cc ; (main.s56 + 0)
.s40:
09f1 : e0 66 __ CPX #$66
09f3 : f0 42 __ BEQ $0a37 ; (main.s48 + 0)
.s41:
09f5 : e0 46 __ CPX #$46
09f7 : f0 3e __ BEQ $0a37 ; (main.s48 + 0)
.s42:
09f9 : e0 67 __ CPX #$67
09fb : f0 04 __ BEQ $0a01 ; (main.s44 + 0)
.s43:
09fd : e0 47 __ CPX #$47
09ff : d0 ce __ BNE $09cf ; (main.s56 + 3)
.s44:
0a01 : a5 4c __ LDA T11 + 0 
0a03 : ae b7 0f LDX $0fb7 ; (cy + 0)
0a06 : 18 __ __ CLC
0a07 : 7d 43 0f ADC $0f43,x ; (__multab10L + 0)
0a0a : a8 __ __ TAY
0a0b : b9 00 10 LDA $1000,y ; (state[0] + 0)
0a0e : d0 bf __ BNE $09cf ; (main.s56 + 3)
.s45:
0a10 : b9 52 0f LDA $0f52,y ; (mine[0] + 0)
0a13 : f0 10 __ BEQ $0a25 ; (main.s46 + 0)
.s47:
0a15 : a9 01 __ LDA #$01
0a17 : 99 00 10 STA $1000,y ; (state[0] + 0)
0a1a : 8d b8 0f STA $0fb8 ; (game_over + 0)
0a1d : a9 00 __ LDA #$00
0a1f : 8d b9 0f STA $0fb9 ; (won + 0)
0a22 : 4c 93 08 JMP $0893 ; (main.l6 + 0)
.s46:
0a25 : a5 4c __ LDA T11 + 0 
0a27 : 85 0d __ STA P0 
0a29 : ad b7 0f LDA $0fb7 ; (cy + 0)
0a2c : 85 0e __ STA P1 
0a2e : 20 00 0e JSR $0e00 ; (reveal_flood.s4 + 0)
0a31 : 20 8f 0e JSR $0e8f ; (check_win.s4 + 0)
0a34 : 4c 93 08 JMP $0893 ; (main.l6 + 0)
.s48:
0a37 : a5 4c __ LDA T11 + 0 
0a39 : ae b7 0f LDX $0fb7 ; (cy + 0)
0a3c : 18 __ __ CLC
0a3d : 7d 43 0f ADC $0f43,x ; (__multab10L + 0)
0a40 : a8 __ __ TAY
0a41 : b9 00 10 LDA $1000,y ; (state[0] + 0)
0a44 : f0 15 __ BEQ $0a5b ; (main.s49 + 0)
.s51:
0a46 : c9 02 __ CMP #$02
0a48 : d0 ea __ BNE $0a34 ; (main.s46 + 15)
.s52:
0a4a : a9 00 __ LDA #$00
0a4c : 99 00 10 STA $1000,y ; (state[0] + 0)
0a4f : ae ba 0f LDX $0fba ; (flags_used + 0)
0a52 : f0 e0 __ BEQ $0a34 ; (main.s46 + 15)
.s53:
0a54 : ca __ __ DEX
.s50:
0a55 : 8e ba 0f STX $0fba ; (flags_used + 0)
0a58 : 4c 93 08 JMP $0893 ; (main.l6 + 0)
.s49:
0a5b : a9 02 __ LDA #$02
0a5d : 99 00 10 STA $1000,y ; (state[0] + 0)
0a60 : ae ba 0f LDX $0fba ; (flags_used + 0)
0a63 : e8 __ __ INX
0a64 : 4c 55 0a JMP $0a55 ; (main.s50 + 0)
.s16:
0a67 : ee 4e 0f INC $0f4e ; (rng_mix + 0)
0a6a : f0 03 __ BEQ $0a6f ; (main.s97 + 0)
0a6c : 4c 4c 09 JMP $094c ; (main.l15 + 0)
.s97:
0a6f : ee 4f 0f INC $0f4f ; (rng_mix + 1)
0a72 : 4c 4c 09 JMP $094c ; (main.l15 + 0)
.s66:
0a75 : bd 64 10 LDA $1064,x ; (adj[0] + 0)
0a78 : d0 10 __ BNE $0a8a ; (main.s69 + 0)
.s67:
0a7a : a9 20 __ LDA #$20
0a7c : c0 00 __ CPY #$00
0a7e : f0 03 __ BEQ $0a83 ; (main.s68 + 0)
0a80 : 4c fb 08 JMP $08fb ; (main.s98 + 0)
.s68:
0a83 : 85 1c __ STA ACCU + 1 
0a85 : a9 0b __ LDA #$0b
0a87 : 4c 01 09 JMP $0901 ; (main.s91 + 0)
.s69:
0a8a : 69 2f __ ADC #$2f
0a8c : 85 1c __ STA ACCU + 1 
0a8e : bd 64 10 LDA $1064,x ; (adj[0] + 0)
0a91 : c9 03 __ CMP #$03
0a93 : d0 0b __ BNE $0aa0 ; (main.s70 + 0)
.s85:
0a95 : 98 __ __ TYA
0a96 : f0 03 __ BEQ $0a9b ; (main.s86 + 0)
0a98 : 4c f9 08 JMP $08f9 ; (main.s64 + 0)
.s86:
0a9b : a9 02 __ LDA #$02
0a9d : 4c 01 09 JMP $0901 ; (main.s91 + 0)
.s70:
0aa0 : 90 1e __ BCC $0ac0 ; (main.s79 + 0)
.s71:
0aa2 : c9 05 __ CMP #$05
0aa4 : b0 08 __ BCS $0aae ; (main.s72 + 0)
.s77:
0aa6 : 98 __ __ TYA
0aa7 : d0 ef __ BNE $0a98 ; (main.s85 + 3)
.s78:
0aa9 : a9 06 __ LDA #$06
0aab : 4c 01 09 JMP $0901 ; (main.s91 + 0)
.s72:
0aae : d0 08 __ BNE $0ab8 ; (main.s73 + 0)
.s75:
0ab0 : 98 __ __ TYA
0ab1 : d0 e5 __ BNE $0a98 ; (main.s85 + 3)
.s76:
0ab3 : a9 08 __ LDA #$08
0ab5 : 4c 01 09 JMP $0901 ; (main.s91 + 0)
.s73:
0ab8 : 98 __ __ TYA
0ab9 : d0 dd __ BNE $0a98 ; (main.s85 + 3)
.s74:
0abb : a9 07 __ LDA #$07
0abd : 4c 01 09 JMP $0901 ; (main.s91 + 0)
.s79:
0ac0 : c9 01 __ CMP #$01
0ac2 : d0 08 __ BNE $0acc ; (main.s80 + 0)
.s83:
0ac4 : 98 __ __ TYA
0ac5 : d0 d1 __ BNE $0a98 ; (main.s85 + 3)
.s84:
0ac7 : a9 0e __ LDA #$0e
0ac9 : 4c 01 09 JMP $0901 ; (main.s91 + 0)
.s80:
0acc : c9 02 __ CMP #$02
0ace : d0 e8 __ BNE $0ab8 ; (main.s73 + 0)
.s81:
0ad0 : 98 __ __ TYA
0ad1 : d0 c5 __ BNE $0a98 ; (main.s85 + 3)
.s82:
0ad3 : a9 05 __ LDA #$05
0ad5 : 4c 01 09 JMP $0901 ; (main.s91 + 0)
.s88:
0ad8 : ad b9 0f LDA $0fb9 ; (won + 0)
0adb : f0 02 __ BEQ $0adf ; (main.s92 + 0)
.s93:
0add : a9 0f __ LDA #$0f
.s92:
0adf : 49 0a __ EOR #$0a
0ae1 : 85 1d __ STA ACCU + 2 
0ae3 : a9 2a __ LDA #$2a
0ae5 : 85 1c __ STA ACCU + 1 
0ae7 : 4c f6 08 JMP $08f6 ; (main.s12 + 0)
--------------------------------------------------------------------
clear_screen: ; clear_screen()->void
; 227, "C:/projects/c64-dev/minesweeper-dev/minesweeper/minesweeper.c"
.s4:
0aea : a9 00 __ LDA #$00
0aec : 85 1b __ STA ACCU + 0 
0aee : 85 1f __ STA ADDR + 0 
0af0 : a9 04 __ LDA #$04
0af2 : 85 1c __ STA ACCU + 1 
0af4 : d0 02 __ BNE $0af8 ; (clear_screen.l6 + 0)
.s7:
0af6 : e6 1c __ INC ACCU + 1 
.l6:
0af8 : a9 20 __ LDA #$20
0afa : a0 00 __ LDY #$00
0afc : 91 1b __ STA (ACCU + 0),y 
0afe : 18 __ __ CLC
0aff : a5 1c __ LDA ACCU + 1 
0b01 : 69 d4 __ ADC #$d4
0b03 : 85 20 __ STA ADDR + 1 
0b05 : a9 0e __ LDA #$0e
0b07 : a4 1b __ LDY ACCU + 0 
0b09 : 91 1f __ STA (ADDR + 0),y 
0b0b : 98 __ __ TYA
0b0c : 18 __ __ CLC
0b0d : 69 01 __ ADC #$01
0b0f : 85 1b __ STA ACCU + 0 
0b11 : b0 e3 __ BCS $0af6 ; (clear_screen.s7 + 0)
.s8:
0b13 : c9 e8 __ CMP #$e8
0b15 : d0 e1 __ BNE $0af8 ; (clear_screen.l6 + 0)
.s5:
0b17 : a5 1c __ LDA ACCU + 1 
0b19 : c9 07 __ CMP #$07
0b1b : d0 db __ BNE $0af8 ; (clear_screen.l6 + 0)
.s3:
0b1d : 60 __ __ RTS
--------------------------------------------------------------------
seed_rng: ; seed_rng()->void
;  81, "C:/projects/c64-dev/minesweeper-dev/minesweeper/minesweeper.c"
.s4:
0b1e : ad 4e 0f LDA $0f4e ; (rng_mix + 0)
0b21 : 4d 04 dc EOR $dc04 
0b24 : 85 1b __ STA ACCU + 0 
0b26 : ad 4f 0f LDA $0f4f ; (rng_mix + 1)
0b29 : 4d 12 d0 EOR $d012 
0b2c : a8 __ __ TAY
0b2d : 05 1b __ ORA ACCU + 0 
0b2f : d0 09 __ BNE $0b3a ; (seed_rng.s5 + 0)
.s6:
0b31 : a9 e1 __ LDA #$e1
0b33 : 8d 50 0f STA $0f50 ; (seed + 0)
0b36 : a0 ac __ LDY #$ac
0b38 : d0 05 __ BNE $0b3f ; (seed_rng.s3 + 0)
.s5:
0b3a : a5 1b __ LDA ACCU + 0 
0b3c : 8d 50 0f STA $0f50 ; (seed + 0)
.s3:
0b3f : 8c 51 0f STY $0f51 ; (seed + 1)
0b42 : 60 __ __ RTS
--------------------------------------------------------------------
init_game: ; init_game()->void
;  88, "C:/projects/c64-dev/minesweeper-dev/minesweeper/minesweeper.c"
.s4:
0b43 : a9 00 __ LDA #$00
0b45 : aa __ __ TAX
.l27:
0b46 : 9d 52 0f STA $0f52,x ; (mine[0] + 0)
0b49 : 9d 00 10 STA $1000,x ; (state[0] + 0)
0b4c : 9d 64 10 STA $1064,x ; (adj[0] + 0)
0b4f : e8 __ __ INX
0b50 : e0 64 __ CPX #$64
0b52 : d0 f2 __ BNE $0b46 ; (init_game.l27 + 0)
.s28:
0b54 : 85 43 __ STA T2 + 0 
0b56 : f0 02 __ BEQ $0b5a ; (init_game.l31 + 0)
.s5:
0b58 : a5 43 __ LDA T2 + 0 
.l31:
0b5a : c9 0a __ CMP #$0a
0b5c : b0 03 __ BCS $0b61 ; (init_game.s6 + 0)
0b5e : 4c 04 0c JMP $0c04 ; (init_game.s25 + 0)
.s6:
0b61 : a9 00 __ LDA #$00
0b63 : 85 1b __ STA ACCU + 0 
.l7:
0b65 : a9 00 __ LDA #$00
0b67 : 85 1c __ STA ACCU + 1 
.l8:
0b69 : a9 00 __ LDA #$00
0b6b : 85 1d __ STA ACCU + 2 
0b6d : a9 ff __ LDA #$ff
0b6f : 85 1e __ STA ACCU + 3 
0b71 : 18 __ __ CLC
.l9:
0b72 : 65 1b __ ADC ACCU + 0 
0b74 : c9 0a __ CMP #$0a
0b76 : b0 38 __ BCS $0bb0 ; (init_game.s10 + 0)
.s14:
0b78 : 85 43 __ STA T2 + 0 
0b7a : a2 ff __ LDX #$ff
0b7c : a5 1e __ LDA ACCU + 3 
0b7e : d0 68 __ BNE $0be8 ; (init_game.l21 + 0)
.s15:
0b80 : 86 44 __ STX T7 + 0 
0b82 : a5 1c __ LDA ACCU + 1 
0b84 : 69 ff __ ADC #$ff
0b86 : c9 0a __ CMP #$0a
0b88 : a6 1d __ LDX ACCU + 2 
0b8a : b0 0c __ BCS $0b98 ; (init_game.s29 + 0)
.l19:
0b8c : a4 43 __ LDY T2 + 0 
0b8e : 79 43 0f ADC $0f43,y ; (__multab10L + 0)
0b91 : a8 __ __ TAY
0b92 : b9 52 0f LDA $0f52,y ; (mine[0] + 0)
0b95 : f0 01 __ BEQ $0b98 ; (init_game.s29 + 0)
.s20:
0b97 : e8 __ __ INX
.s29:
0b98 : a4 44 __ LDY T7 + 0 
.l17:
0b9a : c8 __ __ INY
0b9b : c0 02 __ CPY #$02
0b9d : b0 0f __ BCS $0bae ; (init_game.s30 + 0)
.s18:
0b9f : 98 __ __ TYA
0ba0 : 65 1c __ ADC ACCU + 1 
0ba2 : c0 00 __ CPY #$00
0ba4 : f0 f4 __ BEQ $0b9a ; (init_game.l17 + 0)
.s16:
0ba6 : 84 44 __ STY T7 + 0 
0ba8 : c9 0a __ CMP #$0a
0baa : b0 ee __ BCS $0b9a ; (init_game.l17 + 0)
0bac : 90 de __ BCC $0b8c ; (init_game.l19 + 0)
.s30:
0bae : 86 1d __ STX ACCU + 2 
.s10:
0bb0 : e6 1e __ INC ACCU + 3 
0bb2 : a5 1e __ LDA ACCU + 3 
0bb4 : c9 02 __ CMP #$02
0bb6 : 90 ba __ BCC $0b72 ; (init_game.l9 + 0)
.s11:
0bb8 : a5 1c __ LDA ACCU + 1 
0bba : a6 1b __ LDX ACCU + 0 
0bbc : 18 __ __ CLC
0bbd : 7d 43 0f ADC $0f43,x ; (__multab10L + 0)
0bc0 : aa __ __ TAX
0bc1 : a5 1d __ LDA ACCU + 2 
0bc3 : 9d 64 10 STA $1064,x ; (adj[0] + 0)
0bc6 : e6 1c __ INC ACCU + 1 
0bc8 : a5 1c __ LDA ACCU + 1 
0bca : c9 0a __ CMP #$0a
0bcc : 90 9b __ BCC $0b69 ; (init_game.l8 + 0)
.s12:
0bce : e6 1b __ INC ACCU + 0 
0bd0 : a5 1b __ LDA ACCU + 0 
0bd2 : c9 0a __ CMP #$0a
0bd4 : 90 8f __ BCC $0b65 ; (init_game.l7 + 0)
.s13:
0bd6 : a9 00 __ LDA #$00
0bd8 : 8d b6 0f STA $0fb6 ; (cx + 0)
0bdb : 8d b7 0f STA $0fb7 ; (cy + 0)
0bde : 8d b8 0f STA $0fb8 ; (game_over + 0)
0be1 : 8d b9 0f STA $0fb9 ; (won + 0)
0be4 : 8d ba 0f STA $0fba ; (flags_used + 0)
.s3:
0be7 : 60 __ __ RTS
.l21:
0be8 : 8a __ __ TXA
0be9 : 18 __ __ CLC
0bea : 65 1c __ ADC ACCU + 1 
0bec : c9 0a __ CMP #$0a
0bee : b0 0d __ BCS $0bfd ; (init_game.s22 + 0)
.s23:
0bf0 : a4 43 __ LDY T2 + 0 
0bf2 : 79 43 0f ADC $0f43,y ; (__multab10L + 0)
0bf5 : a8 __ __ TAY
0bf6 : b9 52 0f LDA $0f52,y ; (mine[0] + 0)
0bf9 : f0 02 __ BEQ $0bfd ; (init_game.s22 + 0)
.s24:
0bfb : e6 1d __ INC ACCU + 2 
.s22:
0bfd : e8 __ __ INX
0bfe : e0 02 __ CPX #$02
0c00 : 90 e6 __ BCC $0be8 ; (init_game.l21 + 0)
0c02 : b0 ac __ BCS $0bb0 ; (init_game.s10 + 0)
.s25:
0c04 : ad 51 0f LDA $0f51 ; (seed + 1)
0c07 : 4a __ __ LSR
0c08 : ad 50 0f LDA $0f50 ; (seed + 0)
0c0b : 6a __ __ ROR
0c0c : 4d 51 0f EOR $0f51 ; (seed + 1)
0c0f : 85 1c __ STA ACCU + 1 
0c11 : 6a __ __ ROR
0c12 : 4d 50 0f EOR $0f50 ; (seed + 0)
0c15 : 85 1b __ STA ACCU + 0 
0c17 : 8d 50 0f STA $0f50 ; (seed + 0)
0c1a : 45 1c __ EOR ACCU + 1 
0c1c : 85 1c __ STA ACCU + 1 
0c1e : 8d 51 0f STA $0f51 ; (seed + 1)
0c21 : a9 64 __ LDA #$64
0c23 : 20 ed 0e JSR $0eed ; (divmod + 53)
0c26 : a4 05 __ LDY WORK + 2 
0c28 : b9 52 0f LDA $0f52,y ; (mine[0] + 0)
0c2b : f0 03 __ BEQ $0c30 ; (init_game.s26 + 0)
0c2d : 4c 58 0b JMP $0b58 ; (init_game.s5 + 0)
.s26:
0c30 : a9 01 __ LDA #$01
0c32 : 99 52 0f STA $0f52,y ; (mine[0] + 0)
0c35 : e6 43 __ INC T2 + 0 
0c37 : 4c 58 0b JMP $0b58 ; (init_game.s5 + 0)
--------------------------------------------------------------------
draw_hud: ; draw_hud()->void
; 203, "C:/projects/c64-dev/minesweeper-dev/minesweeper/minesweeper.c"
.s4:
0c3a : a9 0c __ LDA #$0c
0c3c : 85 0d __ STA P0 
0c3e : a9 0d __ LDA #$0d
0c40 : 85 10 __ STA P3 
0c42 : a9 02 __ LDA #$02
0c44 : 85 0e __ STA P1 
0c46 : a9 01 __ LDA #$01
0c48 : 85 11 __ STA P4 
0c4a : a9 84 __ LDA #$84
0c4c : 85 0f __ STA P2 
0c4e : 20 10 0d JSR $0d10 ; (poke_str.s4 + 0)
0c51 : a9 20 __ LDA #$20
0c53 : 8d f6 9f STA $9ff6 ; (status_buf[0] + 8)
0c56 : 8d f7 9f STA $9ff7 ; (status_buf[0] + 9)
0c59 : a9 4d __ LDA #$4d
0c5b : 8d ee 9f STA $9fee ; (status_buf[0] + 0)
0c5e : a9 49 __ LDA #$49
0c60 : 8d ef 9f STA $9fef ; (status_buf[0] + 1)
0c63 : a9 4e __ LDA #$4e
0c65 : 8d f0 9f STA $9ff0 ; (status_buf[0] + 2)
0c68 : a9 45 __ LDA #$45
0c6a : 8d f1 9f STA $9ff1 ; (status_buf[0] + 3)
0c6d : a9 53 __ LDA #$53
0c6f : 8d f2 9f STA $9ff2 ; (status_buf[0] + 4)
0c72 : a9 3a __ LDA #$3a
0c74 : 8d f3 9f STA $9ff3 ; (status_buf[0] + 5)
0c77 : ad ba 0f LDA $0fba ; (flags_used + 0)
0c7a : c9 0b __ CMP #$0b
0c7c : a9 00 __ LDA #$00
0c7e : 8d f8 9f STA $9ff8 ; (status_buf[0] + 10)
0c81 : a9 0f __ LDA #$0f
0c83 : 85 0d __ STA P0 
0c85 : a9 04 __ LDA #$04
0c87 : 85 0e __ STA P1 
0c89 : a9 07 __ LDA #$07
0c8b : 85 11 __ STA P4 
0c8d : 90 04 __ BCC $0c93 ; (draw_hud.s12 + 0)
.s5:
0c8f : a9 00 __ LDA #$00
0c91 : b0 06 __ BCS $0c99 ; (draw_hud.s13 + 0)
.s12:
0c93 : 38 __ __ SEC
0c94 : a9 0a __ LDA #$0a
0c96 : ed ba 0f SBC $0fba ; (flags_used + 0)
.s13:
0c99 : 85 1b __ STA ACCU + 0 
0c9b : a9 00 __ LDA #$00
0c9d : 85 1c __ STA ACCU + 1 
0c9f : a9 0a __ LDA #$0a
0ca1 : 20 ed 0e JSR $0eed ; (divmod + 53)
0ca4 : 18 __ __ CLC
0ca5 : a5 1b __ LDA ACCU + 0 
0ca7 : 69 30 __ ADC #$30
0ca9 : 8d f4 9f STA $9ff4 ; (status_buf[0] + 6)
0cac : 18 __ __ CLC
0cad : a5 05 __ LDA WORK + 2 
0caf : 69 30 __ ADC #$30
0cb1 : 8d f5 9f STA $9ff5 ; (status_buf[0] + 7)
0cb4 : a9 ee __ LDA #$ee
0cb6 : 85 0f __ STA P2 
0cb8 : a9 9f __ LDA #$9f
0cba : 85 10 __ STA P3 
0cbc : 20 10 0d JSR $0d10 ; (poke_str.s4 + 0)
0cbf : a9 12 __ LDA #$12
0cc1 : 85 0e __ STA P1 
0cc3 : ad b8 0f LDA $0fb8 ; (game_over + 0)
0cc6 : d0 13 __ BNE $0cdb ; (draw_hud.s8 + 0)
.s6:
0cc8 : a9 0e __ LDA #$0e
0cca : 85 11 __ STA P4 
0ccc : a9 ca __ LDA #$ca
0cce : 85 0f __ STA P2 
0cd0 : a9 0d __ LDA #$0d
0cd2 : 85 10 __ STA P3 
0cd4 : a9 0d __ LDA #$0d
0cd6 : a0 db __ LDY #$db
0cd8 : 4c fb 0c JMP $0cfb ; (draw_hud.s7 + 0)
.s8:
0cdb : ad b9 0f LDA $0fb9 ; (won + 0)
0cde : d0 0b __ BNE $0ceb ; (draw_hud.s11 + 0)
.s9:
0ce0 : a9 0a __ LDA #$0a
0ce2 : 85 11 __ STA P4 
0ce4 : a9 0d __ LDA #$0d
0ce6 : a0 a8 __ LDY #$a8
0ce8 : 4c f3 0c JMP $0cf3 ; (draw_hud.s10 + 0)
.s11:
0ceb : a9 05 __ LDA #$05
0ced : 85 11 __ STA P4 
0cef : a9 0d __ LDA #$0d
0cf1 : a0 96 __ LDY #$96
.s10:
0cf3 : 84 0f __ STY P2 
0cf5 : 85 10 __ STA P3 
0cf7 : a9 0d __ LDA #$0d
0cf9 : a0 ba __ LDY #$ba
.s7:
0cfb : 84 47 __ STY T0 + 0 
0cfd : 85 48 __ STA T0 + 1 
0cff : 20 10 0d JSR $0d10 ; (poke_str.s4 + 0)
0d02 : e6 0e __ INC P1 
0d04 : a5 47 __ LDA T0 + 0 
0d06 : 85 0f __ STA P2 
0d08 : a5 48 __ LDA T0 + 1 
0d0a : 85 10 __ STA P3 
0d0c : a9 0e __ LDA #$0e
0d0e : 85 11 __ STA P4 
--------------------------------------------------------------------
poke_str: ; poke_str(u8,u8,const u8*,u8)->void
;  40, "C:/projects/c64-dev/minesweeper-dev/minesweeper/minesweeper.c"
.s4:
0d10 : a5 0e __ LDA P1 ; (row_y + 0)
0d12 : 0a __ __ ASL
0d13 : 0a __ __ ASL
0d14 : 65 0e __ ADC P1 ; (row_y + 0)
0d16 : 0a __ __ ASL
0d17 : 0a __ __ ASL
0d18 : 85 43 __ STA T1 + 0 
0d1a : a9 00 __ LDA #$00
0d1c : 85 1d __ STA ACCU + 2 
0d1e : 2a __ __ ROL
0d1f : 06 43 __ ASL T1 + 0 
0d21 : 2a __ __ ROL
0d22 : aa __ __ TAX
0d23 : a5 43 __ LDA T1 + 0 
0d25 : 65 0d __ ADC P0 ; (col_x + 0)
0d27 : 85 43 __ STA T1 + 0 
0d29 : 8a __ __ TXA
0d2a : 69 04 __ ADC #$04
0d2c : 85 44 __ STA T1 + 1 
0d2e : 4c 4f 0d JMP $0d4f ; (poke_str.l5 + 0)
.s11:
0d31 : 98 __ __ TYA
0d32 : 18 __ __ CLC
0d33 : 65 43 __ ADC T1 + 0 
0d35 : 85 45 __ STA T2 + 0 
0d37 : 85 1b __ STA ACCU + 0 
0d39 : a5 44 __ LDA T1 + 1 
0d3b : 69 00 __ ADC #$00
0d3d : 85 46 __ STA T2 + 1 
0d3f : 18 __ __ CLC
0d40 : 69 d4 __ ADC #$d4
0d42 : 85 1c __ STA ACCU + 1 
0d44 : 8a __ __ TXA
0d45 : a0 00 __ LDY #$00
0d47 : 91 45 __ STA (T2 + 0),y 
0d49 : a5 11 __ LDA P4 ; (col + 0)
0d4b : 91 1b __ STA (ACCU + 0),y 
0d4d : e6 1d __ INC ACCU + 2 
.l5:
0d4f : a4 1d __ LDY ACCU + 2 
0d51 : b1 0f __ LDA (P2),y ; (s + 0)
0d53 : d0 01 __ BNE $0d56 ; (poke_str.s6 + 0)
.s3:
0d55 : 60 __ __ RTS
.s6:
0d56 : c9 41 __ CMP #$41
0d58 : aa __ __ TAX
0d59 : 90 17 __ BCC $0d72 ; (poke_str.s8 + 0)
.s16:
0d5b : c9 5b __ CMP #$5b
0d5d : b0 06 __ BCS $0d65 ; (poke_str.s7 + 0)
.s17:
0d5f : 69 c0 __ ADC #$c0
.s18:
0d61 : aa __ __ TAX
0d62 : 4c 31 0d JMP $0d31 ; (poke_str.s11 + 0)
.s7:
0d65 : c9 61 __ CMP #$61
0d67 : 90 09 __ BCC $0d72 ; (poke_str.s8 + 0)
.s14:
0d69 : c9 7b __ CMP #$7b
0d6b : b0 05 __ BCS $0d72 ; (poke_str.s8 + 0)
.s15:
0d6d : 69 a0 __ ADC #$a0
0d6f : 4c 61 0d JMP $0d61 ; (poke_str.s18 + 0)
.s8:
0d72 : e0 30 __ CPX #$30
0d74 : 90 06 __ BCC $0d7c ; (poke_str.s9 + 0)
.s12:
0d76 : e0 3a __ CPX #$3a
0d78 : 90 b7 __ BCC $0d31 ; (poke_str.s11 + 0)
.s13:
0d7a : f0 b5 __ BEQ $0d31 ; (poke_str.s11 + 0)
.s9:
0d7c : e0 2f __ CPX #$2f
0d7e : f0 b1 __ BEQ $0d31 ; (poke_str.s11 + 0)
.s10:
0d80 : a9 20 __ LDA #$20
0d82 : d0 dd __ BNE $0d61 ; (poke_str.s18 + 0)
--------------------------------------------------------------------
0d84 : __ __ __ BYT 4d 49 4e 45 53 57 45 45 50 45 52 20 31 30 58 31 : MINESWEEPER 10X1
0d94 : __ __ __ BYT 30 00                                           : 0.
--------------------------------------------------------------------
0d96 : __ __ __ BYT 59 4f 55 20 57 49 4e 21 20 20 52 3a 4e 45 57 20 : YOU WIN!  R:NEW 
0da6 : __ __ __ BYT 20 00                                           :  .
--------------------------------------------------------------------
0da8 : __ __ __ BYT 42 4f 4f 4d 21 20 20 20 20 20 52 3a 4e 45 57 20 : BOOM!     R:NEW 
0db8 : __ __ __ BYT 20 00                                           :  .
--------------------------------------------------------------------
0dba : __ __ __ BYT 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20 00 :                .
--------------------------------------------------------------------
0dca : __ __ __ BYT 57 41 53 44 20 4d 4f 56 45 20 47 20 46 4c 50 20 : WASD MOVE G FLP 
0dda : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
0ddb : __ __ __ BYT 46 20 20 20 20 46 4c 41 47 20 52 20 52 53 54 20 : F    FLAG R RST 
0deb : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
kbhit: ; kbhit()->u8
;  79, "C:/projects/programs/oscar64/include/conio.h"
.s4:
0dec : a5 c6 __ LDA $c6 
0dee : 85 1b __ STA ACCU + 0 
.s3:
0df0 : a5 1b __ LDA ACCU + 0 
0df2 : 60 __ __ RTS
--------------------------------------------------------------------
getch: ; getch()->u8
;  83, "C:/projects/programs/oscar64/include/conio.h"
.l4:
0df3 : 20 e4 ff JSR $ffe4 
0df6 : aa __ __ TAX
0df7 : f0 fa __ BEQ $0df3 ; (getch.l4 + 0)
.s5:
0df9 : c9 0d __ CMP #$0d
0dfb : d0 02 __ BNE $0dff ; (getch.s3 + 0)
.s6:
0dfd : a9 0a __ LDA #$0a
.s3:
0dff : 60 __ __ RTS
--------------------------------------------------------------------
reveal_flood: ; reveal_flood(u8,u8)->void
; 114, "C:/projects/c64-dev/minesweeper-dev/minesweeper/minesweeper.c"
.s4:
0e00 : a5 0d __ LDA P0 ; (sx + 0)
0e02 : a4 0e __ LDY P1 ; (sy + 0)
0e04 : 18 __ __ CLC
0e05 : 79 43 0f ADC $0f43,y ; (__multab10L + 0)
0e08 : aa __ __ TAX
0e09 : bd 00 10 LDA $1000,x ; (state[0] + 0)
0e0c : f0 01 __ BEQ $0e0f ; (reveal_flood.s5 + 0)
0e0e : 60 __ __ RTS
.s5:
0e0f : 8c 38 9f STY $9f38 ; (stack_y[0] + 0)
0e12 : a5 0d __ LDA P0 ; (sx + 0)
0e14 : 8d 9c 9f STA $9f9c ; (stack_x[0] + 0)
0e17 : a9 01 __ LDA #$01
0e19 : 9d 00 10 STA $1000,x ; (state[0] + 0)
0e1c : 85 43 __ STA T6 + 0 
.l7:
0e1e : c6 43 __ DEC T6 + 0 
0e20 : a6 43 __ LDX T6 + 0 
0e22 : bc 38 9f LDY $9f38,x ; (stack_y[0] + 0)
0e25 : 84 1c __ STY ACCU + 1 
0e27 : bd 9c 9f LDA $9f9c,x ; (stack_x[0] + 0)
0e2a : 85 1b __ STA ACCU + 0 
0e2c : 18 __ __ CLC
0e2d : 79 43 0f ADC $0f43,y ; (__multab10L + 0)
0e30 : aa __ __ TAX
0e31 : bd 64 10 LDA $1064,x ; (adj[0] + 0)
0e34 : d0 54 __ BNE $0e8a ; (reveal_flood.s6 + 0)
.s8:
0e36 : a9 ff __ LDA #$ff
0e38 : 85 44 __ STA T7 + 0 
.l9:
0e3a : a9 ff __ LDA #$ff
0e3c : 85 45 __ STA T8 + 0 
0e3e : 18 __ __ CLC
0e3f : a5 44 __ LDA T7 + 0 
0e41 : 65 1c __ ADC ACCU + 1 
0e43 : 85 1d __ STA ACCU + 2 
0e45 : c9 0a __ CMP #$0a
0e47 : b0 39 __ BCS $0e82 ; (reveal_flood.s10 + 0)
.l11:
0e49 : a5 45 __ LDA T8 + 0 
0e4b : 65 1b __ ADC ACCU + 0 
0e4d : c9 0a __ CMP #$0a
0e4f : b0 29 __ BCS $0e7a ; (reveal_flood.s12 + 0)
.s13:
0e51 : 85 1e __ STA ACCU + 3 
0e53 : a6 1d __ LDX ACCU + 2 
0e55 : 7d 43 0f ADC $0f43,x ; (__multab10L + 0)
0e58 : aa __ __ TAX
0e59 : bd 00 10 LDA $1000,x ; (state[0] + 0)
0e5c : d0 1c __ BNE $0e7a ; (reveal_flood.s12 + 0)
.s14:
0e5e : bd 52 0f LDA $0f52,x ; (mine[0] + 0)
0e61 : d0 17 __ BNE $0e7a ; (reveal_flood.s12 + 0)
.s15:
0e63 : a9 01 __ LDA #$01
0e65 : 9d 00 10 STA $1000,x ; (state[0] + 0)
0e68 : a4 43 __ LDY T6 + 0 
0e6a : c0 64 __ CPY #$64
0e6c : b0 0c __ BCS $0e7a ; (reveal_flood.s12 + 0)
.s16:
0e6e : a5 1e __ LDA ACCU + 3 
0e70 : 99 9c 9f STA $9f9c,y ; (stack_x[0] + 0)
0e73 : a5 1d __ LDA ACCU + 2 
0e75 : 99 38 9f STA $9f38,y ; (stack_y[0] + 0)
0e78 : e6 43 __ INC T6 + 0 
.s12:
0e7a : e6 45 __ INC T8 + 0 
0e7c : a5 45 __ LDA T8 + 0 
0e7e : c9 02 __ CMP #$02
0e80 : 90 c7 __ BCC $0e49 ; (reveal_flood.l11 + 0)
.s10:
0e82 : e6 44 __ INC T7 + 0 
0e84 : a5 44 __ LDA T7 + 0 
0e86 : c9 02 __ CMP #$02
0e88 : 90 b0 __ BCC $0e3a ; (reveal_flood.l9 + 0)
.s6:
0e8a : a5 43 __ LDA T6 + 0 
0e8c : d0 90 __ BNE $0e1e ; (reveal_flood.l7 + 0)
.s3:
0e8e : 60 __ __ RTS
--------------------------------------------------------------------
check_win: ; check_win()->void
; 150, "C:/projects/c64-dev/minesweeper-dev/minesweeper/minesweeper.c"
.s4:
0e8f : a0 00 __ LDY #$00
0e91 : a2 00 __ LDX #$00
0e93 : ad 52 0f LDA $0f52 ; (mine[0] + 0)
0e96 : d0 08 __ BNE $0ea0 ; (check_win.l6 + 0)
.s5:
0e98 : b9 00 10 LDA $1000,y ; (state[0] + 0)
0e9b : c9 01 __ CMP #$01
0e9d : f0 01 __ BEQ $0ea0 ; (check_win.l6 + 0)
.s9:
0e9f : e8 __ __ INX
.l6:
0ea0 : c8 __ __ INY
0ea1 : c0 64 __ CPY #$64
0ea3 : b0 07 __ BCS $0eac ; (check_win.s7 + 0)
.s10:
0ea5 : b9 52 0f LDA $0f52,y ; (mine[0] + 0)
0ea8 : d0 f6 __ BNE $0ea0 ; (check_win.l6 + 0)
0eaa : f0 ec __ BEQ $0e98 ; (check_win.s5 + 0)
.s7:
0eac : 8a __ __ TXA
0ead : d0 08 __ BNE $0eb7 ; (check_win.s3 + 0)
.s8:
0eaf : a9 01 __ LDA #$01
0eb1 : 8d b9 0f STA $0fb9 ; (won + 0)
0eb4 : 8d b8 0f STA $0fb8 ; (game_over + 0)
.s3:
0eb7 : 60 __ __ RTS
--------------------------------------------------------------------
divmod: ; divmod
0eb8 : a5 1c __ LDA ACCU + 1 
0eba : d0 3b __ BNE $0ef7 ; (divmod + 63)
0ebc : a5 04 __ LDA WORK + 1 
0ebe : d0 1e __ BNE $0ede ; (divmod + 38)
0ec0 : 85 06 __ STA WORK + 3 
0ec2 : a2 04 __ LDX #$04
0ec4 : 06 1b __ ASL ACCU + 0 
0ec6 : 2a __ __ ROL
0ec7 : c5 03 __ CMP WORK + 0 
0ec9 : 90 02 __ BCC $0ecd ; (divmod + 21)
0ecb : e5 03 __ SBC WORK + 0 
0ecd : 26 1b __ ROL ACCU + 0 
0ecf : 2a __ __ ROL
0ed0 : c5 03 __ CMP WORK + 0 
0ed2 : 90 02 __ BCC $0ed6 ; (divmod + 30)
0ed4 : e5 03 __ SBC WORK + 0 
0ed6 : 26 1b __ ROL ACCU + 0 
0ed8 : ca __ __ DEX
0ed9 : d0 eb __ BNE $0ec6 ; (divmod + 14)
0edb : 85 05 __ STA WORK + 2 
0edd : 60 __ __ RTS
0ede : a5 1b __ LDA ACCU + 0 
0ee0 : 85 05 __ STA WORK + 2 
0ee2 : a5 1c __ LDA ACCU + 1 
0ee4 : 85 06 __ STA WORK + 3 
0ee6 : a9 00 __ LDA #$00
0ee8 : 85 1b __ STA ACCU + 0 
0eea : 85 1c __ STA ACCU + 1 
0eec : 60 __ __ RTS
0eed : 85 03 __ STA WORK + 0 
0eef : a9 00 __ LDA #$00
0ef1 : 85 04 __ STA WORK + 1 
0ef3 : a5 1c __ LDA ACCU + 1 
0ef5 : f0 c9 __ BEQ $0ec0 ; (divmod + 8)
0ef7 : a5 04 __ LDA WORK + 1 
0ef9 : d0 1f __ BNE $0f1a ; (divmod + 98)
0efb : a5 03 __ LDA WORK + 0 
0efd : 30 1b __ BMI $0f1a ; (divmod + 98)
0eff : a9 00 __ LDA #$00
0f01 : 85 06 __ STA WORK + 3 
0f03 : a2 10 __ LDX #$10
0f05 : 06 1b __ ASL ACCU + 0 
0f07 : 26 1c __ ROL ACCU + 1 
0f09 : 2a __ __ ROL
0f0a : c5 03 __ CMP WORK + 0 
0f0c : 90 02 __ BCC $0f10 ; (divmod + 88)
0f0e : e5 03 __ SBC WORK + 0 
0f10 : 26 1b __ ROL ACCU + 0 
0f12 : 26 1c __ ROL ACCU + 1 
0f14 : ca __ __ DEX
0f15 : d0 f2 __ BNE $0f09 ; (divmod + 81)
0f17 : 85 05 __ STA WORK + 2 
0f19 : 60 __ __ RTS
0f1a : a9 00 __ LDA #$00
0f1c : 85 05 __ STA WORK + 2 
0f1e : 85 06 __ STA WORK + 3 
0f20 : a0 10 __ LDY #$10
0f22 : 18 __ __ CLC
0f23 : 26 1b __ ROL ACCU + 0 
0f25 : 26 1c __ ROL ACCU + 1 
0f27 : 26 05 __ ROL WORK + 2 
0f29 : 26 06 __ ROL WORK + 3 
0f2b : 38 __ __ SEC
0f2c : a5 05 __ LDA WORK + 2 
0f2e : e5 03 __ SBC WORK + 0 
0f30 : aa __ __ TAX
0f31 : a5 06 __ LDA WORK + 3 
0f33 : e5 04 __ SBC WORK + 1 
0f35 : 90 04 __ BCC $0f3b ; (divmod + 131)
0f37 : 86 05 __ STX WORK + 2 
0f39 : 85 06 __ STA WORK + 3 
0f3b : 88 __ __ DEY
0f3c : d0 e5 __ BNE $0f23 ; (divmod + 107)
0f3e : 26 1b __ ROL ACCU + 0 
0f40 : 26 1c __ ROL ACCU + 1 
0f42 : 60 __ __ RTS
--------------------------------------------------------------------
__multab10L:
0f43 : __ __ __ BYT 00 0a 14 1e 28 32 3c 46 50 5a                   : ....(2<FPZ
--------------------------------------------------------------------
spentry:
0f4d : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
rng_mix:
0f4e : __ __ __ BYT e1 ac                                           : ..
--------------------------------------------------------------------
seed:
0f50 : __ __ __ BYT 00 7a                                           : .z
--------------------------------------------------------------------
mine:
0f52 : __ __ __ BSS	100
--------------------------------------------------------------------
cx:
0fb6 : __ __ __ BSS	1
--------------------------------------------------------------------
cy:
0fb7 : __ __ __ BSS	1
--------------------------------------------------------------------
game_over:
0fb8 : __ __ __ BSS	1
--------------------------------------------------------------------
won:
0fb9 : __ __ __ BSS	1
--------------------------------------------------------------------
flags_used:
0fba : __ __ __ BSS	1
--------------------------------------------------------------------
state:
1000 : __ __ __ BSS	100
--------------------------------------------------------------------
adj:
1064 : __ __ __ BSS	100
