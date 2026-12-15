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
080e : 8e 0a 11 STX $110a ; (spentry + 0)
0811 : a2 11 __ LDX #$11
0813 : a0 8f __ LDY #$8f
0815 : a9 00 __ LDA #$00
0817 : 85 19 __ STA IP + 0 
0819 : 86 1a __ STX IP + 1 
081b : e0 1c __ CPX #$1c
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
083b : a9 fe __ LDA #$fe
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
; 371, "C:/projects/c64-dev/tetris-dev/tetris.c"
.s4:
0880 : a9 ff __ LDA #$ff
0882 : 8d 02 dc STA $dc02 
0885 : a9 00 __ LDA #$00
0887 : 8d 03 dc STA $dc03 
088a : a9 ff __ LDA #$ff
088c : 8d 00 dc STA $dc00 
088f : a9 00 __ LDA #$00
0891 : aa __ __ TAX
.l59:
0892 : 9d 00 d4 STA $d400,x 
0895 : e0 18 __ CPX #$18
0897 : e8 __ __ INX
0898 : 90 f8 __ BCC $0892 ; (main.l59 + 0)
.s58:
089a : a9 0f __ LDA #$0f
089c : 8d 18 d4 STA $d418 
089f : 20 a7 0a JSR $0aa7 ; (video_init.s4 + 0)
08a2 : 20 e3 0b JSR $0be3 ; (reset_game.s4 + 0)
08a5 : a9 00 __ LDA #$00
08a7 : 85 50 __ STA T4 + 0 
08a9 : 85 51 __ STA T5 + 0 
08ab : 85 52 __ STA T6 + 0 
.l5:
08ad : 20 6c 0c JSR $0c6c ; (render_frame.s4 + 0)
08b0 : a9 f9 __ LDA #$f9
.l72:
08b2 : cd 12 d0 CMP $d012 
08b5 : 90 fb __ BCC $08b2 ; (main.l72 + 0)
.l73:
08b7 : cd 12 d0 CMP $d012 
08ba : b0 fb __ BCS $08b7 ; (main.l73 + 0)
.s6:
08bc : ad 4f 11 LDA $114f ; (nfx_timer + 0)
08bf : f0 0d __ BEQ $08ce ; (main.s7 + 0)
.s55:
08c1 : ce 4f 11 DEC $114f ; (nfx_timer + 0)
08c4 : d0 08 __ BNE $08ce ; (main.s7 + 0)
.s56:
08c6 : ad 0b d4 LDA $d40b 
08c9 : 29 fe __ AND #$fe
08cb : 8d 0b d4 STA $d40b 
.s7:
08ce : ad 50 11 LDA $1150 ; (sfx_active + 0)
08d1 : f0 13 __ BEQ $08e6 ; (main.s8 + 0)
.s37:
08d3 : ad 51 11 LDA $1151 ; (sfx_timer + 0)
08d6 : f0 03 __ BEQ $08db ; (main.s38 + 0)
08d8 : 4c 18 0a JMP $0a18 ; (main.s39 + 0)
.s38:
08db : 8d 50 11 STA $1150 ; (sfx_active + 0)
08de : ad 04 d4 LDA $d404 
08e1 : 29 fe __ AND #$fe
08e3 : 8d 04 d4 STA $d404 
.s8:
08e6 : a9 fd __ LDA #$fd
08e8 : 8d 00 dc STA $dc00 
08eb : ad 01 dc LDA $dc01 
08ee : a2 fb __ LDX #$fb
08f0 : 8e 00 dc STX $dc00 
08f3 : 49 ff __ EOR #$ff
08f5 : a8 __ __ TAY
08f6 : 29 04 __ AND #$04
08f8 : f0 02 __ BEQ $08fc ; (main.s9 + 0)
.s36:
08fa : a9 01 __ LDA #$01
.s9:
08fc : 85 4f __ STA T2 + 0 
08fe : 98 __ __ TYA
08ff : 29 20 __ AND #$20
0901 : f0 06 __ BEQ $0909 ; (main.s10 + 0)
.s35:
0903 : a5 4f __ LDA T2 + 0 
0905 : 09 04 __ ORA #$04
0907 : 85 4f __ STA T2 + 0 
.s10:
0909 : 98 __ __ TYA
090a : 29 02 __ AND #$02
090c : f0 06 __ BEQ $0914 ; (main.s11 + 0)
.s34:
090e : a5 4f __ LDA T2 + 0 
0910 : 09 08 __ ORA #$08
0912 : 85 4f __ STA T2 + 0 
.s11:
0914 : ad 01 dc LDA $dc01 
0917 : a2 7f __ LDX #$7f
0919 : 8e 00 dc STX $dc00 
091c : 49 ff __ EOR #$ff
091e : 29 04 __ AND #$04
0920 : f0 06 __ BEQ $0928 ; (main.s12 + 0)
.s33:
0922 : a5 4f __ LDA T2 + 0 
0924 : 09 02 __ ORA #$02
0926 : 85 4f __ STA T2 + 0 
.s12:
0928 : ad 01 dc LDA $dc01 
092b : 85 4d __ STA T0 + 0 
092d : a9 ff __ LDA #$ff
092f : 8d 00 dc STA $dc00 
0932 : 45 4d __ EOR T0 + 0 
0934 : 29 10 __ AND #$10
0936 : f0 06 __ BEQ $093e ; (main.s13 + 0)
.s32:
0938 : a5 4f __ LDA T2 + 0 
093a : 09 08 __ ORA #$08
093c : 85 4f __ STA T2 + 0 
.s13:
093e : a5 51 __ LDA T5 + 0 
0940 : f0 05 __ BEQ $0947 ; (main.s14 + 0)
.s31:
0942 : c6 51 __ DEC T5 + 0 
0944 : 4c 73 09 JMP $0973 ; (main.s16 + 0)
.s14:
0947 : a5 4f __ LDA T2 + 0 
0949 : 4a __ __ LSR
094a : 90 03 __ BCC $094f ; (main.s15 + 0)
094c : 4c 00 0a JMP $0a00 ; (main.s29 + 0)
.s15:
094f : a5 4f __ LDA T2 + 0 
0951 : 29 02 __ AND #$02
0953 : f0 1e __ BEQ $0973 ; (main.s16 + 0)
.s25:
0955 : ae 61 19 LDX $1961 ; (cur_x + 0)
0958 : e8 __ __ INX
0959 : 86 0d __ STX P0 
095b : 20 10 0e JSR $0e10 ; (check_collision@proxy + 0)
095e : aa __ __ TAX
095f : d0 0e __ BNE $096f ; (main.s28 + 0)
.s26:
0961 : ad 61 19 LDA $1961 ; (cur_x + 0)
0964 : 18 __ __ CLC
0965 : 69 01 __ ADC #$01
.s27:
0967 : 8d 61 19 STA $1961 ; (cur_x + 0)
096a : a9 01 __ LDA #$01
096c : 20 8b 0e JSR $0e8b ; (sfx_play.s4 + 0)
.s28:
096f : a9 06 __ LDA #$06
0971 : 85 51 __ STA T5 + 0 
.s16:
0973 : a5 4f __ LDA T2 + 0 
0975 : 29 08 __ AND #$08
0977 : f0 22 __ BEQ $099b ; (main.s17 + 0)
.s22:
0979 : a5 52 __ LDA T6 + 0 
097b : 29 08 __ AND #$08
097d : d0 1c __ BNE $099b ; (main.s17 + 0)
.s23:
097f : ad 60 19 LDA $1960 ; (cur_rot + 0)
0982 : 18 __ __ CLC
0983 : 69 01 __ ADC #$01
0985 : 29 03 __ AND #$03
0987 : 85 4d __ STA T0 + 0 
0989 : 85 0f __ STA P2 
098b : 20 fd 10 JSR $10fd ; (check_collision@proxy + 0)
098e : aa __ __ TAX
098f : d0 0a __ BNE $099b ; (main.s17 + 0)
.s24:
0991 : a5 4d __ LDA T0 + 0 
0993 : 8d 60 19 STA $1960 ; (cur_rot + 0)
0996 : a9 02 __ LDA #$02
0998 : 20 8b 0e JSR $0e8b ; (sfx_play.s4 + 0)
.s17:
099b : a5 4f __ LDA T2 + 0 
099d : 85 52 __ STA T6 + 0 
099f : 29 04 __ AND #$04
09a1 : f0 02 __ BEQ $09a5 ; (main.s65 + 0)
.s66:
09a3 : a9 1b __ LDA #$1b
.s65:
09a5 : 49 19 __ EOR #$19
09a7 : 85 4d __ STA T0 + 0 
09a9 : e6 50 __ INC T4 + 0 
09ab : a5 50 __ LDA T4 + 0 
09ad : c5 4d __ CMP T0 + 0 
09af : b0 03 __ BCS $09b4 ; (main.s18 + 0)
09b1 : 4c ad 08 JMP $08ad ; (main.l5 + 0)
.s18:
09b4 : ad 61 19 LDA $1961 ; (cur_x + 0)
09b7 : 85 0d __ STA P0 
09b9 : ae 62 19 LDX $1962 ; (cur_y + 0)
09bc : e8 __ __ INX
09bd : 86 0e __ STX P1 
09bf : ad 60 19 LDA $1960 ; (cur_rot + 0)
09c2 : 85 0f __ STA P2 
09c4 : 20 1a 0e JSR $0e1a ; (check_collision.s4 + 0)
09c7 : a2 00 __ LDX #$00
09c9 : 86 50 __ STX T4 + 0 
09cb : aa __ __ TAX
09cc : d0 06 __ BNE $09d4 ; (main.s20 + 0)
.s19:
09ce : ee 62 19 INC $1962 ; (cur_y + 0)
09d1 : 4c ad 08 JMP $08ad ; (main.l5 + 0)
.s20:
09d4 : 20 8d 0f JSR $0f8d ; (lock_piece.s4 + 0)
09d7 : 20 fe 0f JSR $0ffe ; (clear_lines.s4 + 0)
09da : c9 00 __ CMP #$00
09dc : f0 04 __ BEQ $09e2 ; (main.s68 + 0)
.s70:
09de : a9 04 __ LDA #$04
09e0 : b0 02 __ BCS $09e4 ; (main.s69 + 0)
.s68:
09e2 : a9 03 __ LDA #$03
.s69:
09e4 : 20 8b 0e JSR $0e8b ; (sfx_play.s4 + 0)
09e7 : 20 05 0c JSR $0c05 ; (spawn_piece.s4 + 0)
09ea : ad 61 19 LDA $1961 ; (cur_x + 0)
09ed : 85 0d __ STA P0 
09ef : 20 10 0e JSR $0e10 ; (check_collision@proxy + 0)
09f2 : aa __ __ TAX
09f3 : f0 dc __ BEQ $09d1 ; (main.s19 + 3)
.s21:
09f5 : a9 05 __ LDA #$05
09f7 : 20 8b 0e JSR $0e8b ; (sfx_play.s4 + 0)
09fa : 20 e3 0b JSR $0be3 ; (reset_game.s4 + 0)
09fd : 4c ad 08 JMP $08ad ; (main.l5 + 0)
.s29:
0a00 : ae 61 19 LDX $1961 ; (cur_x + 0)
0a03 : ca __ __ DEX
0a04 : 86 0d __ STX P0 
0a06 : 20 10 0e JSR $0e10 ; (check_collision@proxy + 0)
0a09 : aa __ __ TAX
0a0a : f0 03 __ BEQ $0a0f ; (main.s30 + 0)
0a0c : 4c 6f 09 JMP $096f ; (main.s28 + 0)
.s30:
0a0f : ad 61 19 LDA $1961 ; (cur_x + 0)
0a12 : 18 __ __ CLC
0a13 : 69 ff __ ADC #$ff
0a15 : 4c 67 09 JMP $0967 ; (main.s27 + 0)
.s39:
0a18 : a0 00 __ LDY #$00
0a1a : 2c 55 11 BIT $1155 ; (sfx_slide + 1)
0a1d : 10 01 __ BPL $0a20 ; (main.s62 + 0)
.s61:
0a1f : 88 __ __ DEY
.s62:
0a20 : ad 54 11 LDA $1154 ; (sfx_slide + 0)
0a23 : 18 __ __ CLC
0a24 : 6d 52 11 ADC $1152 ; (sfx_freq + 0)
0a27 : 85 4d __ STA T0 + 0 
0a29 : ad 55 11 LDA $1155 ; (sfx_slide + 1)
0a2c : 6d 53 11 ADC $1153 ; (sfx_freq + 1)
0a2f : 85 4e __ STA T0 + 1 
0a31 : 98 __ __ TYA
0a32 : 69 00 __ ADC #$00
0a34 : aa __ __ TAX
0a35 : 90 01 __ BCC $0a38 ; (main.s64 + 0)
.s63:
0a37 : c8 __ __ INY
.s64:
0a38 : ce 51 11 DEC $1151 ; (sfx_timer + 0)
0a3b : ad 50 11 LDA $1150 ; (sfx_active + 0)
0a3e : c9 04 __ CMP #$04
0a40 : d0 07 __ BNE $0a49 ; (main.s40 + 0)
.s49:
0a42 : ad 51 11 LDA $1151 ; (sfx_timer + 0)
0a45 : 29 03 __ AND #$03
0a47 : f0 39 __ BEQ $0a82 ; (main.s50 + 0)
.s40:
0a49 : 98 __ __ TYA
0a4a : d0 32 __ BNE $0a7e ; (main.s57 + 0)
.s47:
0a4c : 8a __ __ TXA
0a4d : d0 1f __ BNE $0a6e ; (main.s41 + 0)
.s48:
0a4f : a5 4e __ LDA T0 + 1 
0a51 : d0 1b __ BNE $0a6e ; (main.s41 + 0)
.s46:
0a53 : a9 01 __ LDA #$01
0a55 : a0 00 __ LDY #$00
.s60:
0a57 : 84 4d __ STY T0 + 0 
0a59 : 85 4e __ STA T0 + 1 
.s42:
0a5b : a5 4d __ LDA T0 + 0 
0a5d : 8d 52 11 STA $1152 ; (sfx_freq + 0)
0a60 : 8d 00 d4 STA $d400 
0a63 : a5 4e __ LDA T0 + 1 
0a65 : 8d 53 11 STA $1153 ; (sfx_freq + 1)
0a68 : 8d 01 d4 STA $d401 
0a6b : 4c e6 08 JMP $08e6 ; (main.s8 + 0)
.s41:
0a6e : 98 __ __ TYA
0a6f : d0 07 __ BNE $0a78 ; (main.s43 + 0)
.s44:
0a71 : 8a __ __ TXA
0a72 : d0 04 __ BNE $0a78 ; (main.s43 + 0)
.s45:
0a74 : 24 4e __ BIT T0 + 1 
0a76 : 10 e3 __ BPL $0a5b ; (main.s42 + 0)
.s43:
0a78 : a9 7f __ LDA #$7f
0a7a : a0 ff __ LDY #$ff
0a7c : d0 d9 __ BNE $0a57 ; (main.s60 + 0)
.s57:
0a7e : 10 ee __ BPL $0a6e ; (main.s41 + 0)
0a80 : 30 d1 __ BMI $0a53 ; (main.s46 + 0)
.s50:
0a82 : 98 __ __ TYA
0a83 : 49 80 __ EOR #$80
0a85 : c9 7f __ CMP #$7f
0a87 : d0 0a __ BNE $0a93 ; (main.s54 + 0)
.s52:
0a89 : e0 ff __ CPX #$ff
0a8b : d0 06 __ BNE $0a93 ; (main.s54 + 0)
.s53:
0a8d : a5 4e __ LDA T0 + 1 
0a8f : c9 fd __ CMP #$fd
0a91 : f0 04 __ BEQ $0a97 ; (main.s51 + 0)
.s54:
0a93 : 90 be __ BCC $0a53 ; (main.s46 + 0)
.s71:
0a95 : a5 4e __ LDA T0 + 1 
.s51:
0a97 : 18 __ __ CLC
0a98 : 69 04 __ ADC #$04
0a9a : 85 4e __ STA T0 + 1 
0a9c : 8a __ __ TXA
0a9d : 69 00 __ ADC #$00
0a9f : aa __ __ TAX
0aa0 : 98 __ __ TYA
0aa1 : 69 00 __ ADC #$00
0aa3 : d0 d3 __ BNE $0a78 ; (main.s43 + 0)
0aa5 : f0 ca __ BEQ $0a71 ; (main.s44 + 0)
--------------------------------------------------------------------
video_init: ; video_init()->void
; 227, "C:/projects/c64-dev/tetris-dev/tetris.c"
.s4:
0aa7 : a9 00 __ LDA #$00
0aa9 : 85 1f __ STA ADDR + 0 
0aab : 8d 20 d0 STA $d020 
0aae : 8d 21 d0 STA $d021 
0ab1 : 85 1b __ STA ACCU + 0 
0ab3 : a9 04 __ LDA #$04
0ab5 : 85 1c __ STA ACCU + 1 
0ab7 : a9 8f __ LDA #$8f
0ab9 : 85 43 __ STA T1 + 0 
0abb : a9 11 __ LDA #$11
0abd : 85 44 __ STA T1 + 1 
0abf : a9 77 __ LDA #$77
0ac1 : 85 45 __ STA T2 + 0 
0ac3 : a9 15 __ LDA #$15
0ac5 : 85 46 __ STA T2 + 1 
.l19:
0ac7 : 18 __ __ CLC
0ac8 : a5 1c __ LDA ACCU + 1 
0aca : 69 d4 __ ADC #$d4
0acc : 85 20 __ STA ADDR + 1 
0ace : a9 01 __ LDA #$01
0ad0 : a4 1b __ LDY ACCU + 0 
0ad2 : 91 1f __ STA (ADDR + 0),y 
0ad4 : a0 00 __ LDY #$00
0ad6 : 91 45 __ STA (T2 + 0),y 
0ad8 : a9 20 __ LDA #$20
0ada : 91 43 __ STA (T1 + 0),y 
0adc : 91 1b __ STA (ACCU + 0),y 
0ade : e6 43 __ INC T1 + 0 
0ae0 : d0 02 __ BNE $0ae4 ; (video_init.s22 + 0)
.s21:
0ae2 : e6 44 __ INC T1 + 1 
.s22:
0ae4 : e6 1b __ INC ACCU + 0 
0ae6 : d0 02 __ BNE $0aea ; (video_init.s24 + 0)
.s23:
0ae8 : e6 1c __ INC ACCU + 1 
.s24:
0aea : e6 45 __ INC T2 + 0 
0aec : d0 02 __ BNE $0af0 ; (video_init.s26 + 0)
.s25:
0aee : e6 46 __ INC T2 + 1 
.s26:
0af0 : a5 45 __ LDA T2 + 0 
0af2 : c9 5f __ CMP #$5f
0af4 : d0 d1 __ BNE $0ac7 ; (video_init.l19 + 0)
.s18:
0af6 : a5 46 __ LDA T2 + 1 
0af8 : c9 19 __ CMP #$19
0afa : d0 cb __ BNE $0ac7 ; (video_init.l19 + 0)
.s5:
0afc : a9 50 __ LDA #$50
0afe : 85 1b __ STA ACCU + 0 
0b00 : a9 ed __ LDA #$ed
0b02 : 85 43 __ STA T1 + 0 
0b04 : a9 11 __ LDA #$11
0b06 : 85 44 __ STA T1 + 1 
0b08 : a9 90 __ LDA #$90
0b0a : 85 47 __ STA T3 + 0 
0b0c : a2 00 __ LDX #$00
.l6:
0b0e : a9 66 __ LDA #$66
0b10 : a0 00 __ LDY #$00
0b12 : d1 43 __ CMP (T1 + 0),y 
0b14 : d0 14 __ BNE $0b2a ; (video_init.s17 + 0)
.s7:
0b16 : a9 85 __ LDA #$85
0b18 : 85 45 __ STA T2 + 0 
0b1a : 8a __ __ TXA
0b1b : 18 __ __ CLC
0b1c : 69 15 __ ADC #$15
0b1e : 85 46 __ STA T2 + 1 
0b20 : a9 0c __ LDA #$0c
0b22 : a4 1b __ LDY ACCU + 0 
0b24 : d1 45 __ CMP (T2 + 0),y 
0b26 : f0 2e __ BEQ $0b56 ; (video_init.s8 + 0)
.s31:
0b28 : a0 00 __ LDY #$00
.s17:
0b2a : a5 1b __ LDA ACCU + 0 
0b2c : 85 45 __ STA T2 + 0 
0b2e : 8a __ __ TXA
0b2f : 18 __ __ CLC
0b30 : 69 04 __ ADC #$04
0b32 : 85 46 __ STA T2 + 1 
0b34 : a9 66 __ LDA #$66
0b36 : 91 43 __ STA (T1 + 0),y 
0b38 : a0 0e __ LDY #$0e
0b3a : 91 45 __ STA (T2 + 0),y 
0b3c : 8a __ __ TXA
0b3d : 18 __ __ CLC
0b3e : 69 d8 __ ADC #$d8
0b40 : 85 46 __ STA T2 + 1 
0b42 : a9 0c __ LDA #$0c
0b44 : 91 45 __ STA (T2 + 0),y 
0b46 : a9 85 __ LDA #$85
0b48 : 85 45 __ STA T2 + 0 
0b4a : 8a __ __ TXA
0b4b : 18 __ __ CLC
0b4c : 69 15 __ ADC #$15
0b4e : 85 46 __ STA T2 + 1 
0b50 : a9 0c __ LDA #$0c
0b52 : a4 1b __ LDY ACCU + 0 
0b54 : 91 45 __ STA (T2 + 0),y 
.s8:
0b56 : a9 a8 __ LDA #$a8
0b58 : 85 45 __ STA T2 + 0 
0b5a : 8a __ __ TXA
0b5b : 18 __ __ CLC
0b5c : 69 11 __ ADC #$11
0b5e : 85 46 __ STA T2 + 1 
0b60 : b1 45 __ LDA (T2 + 0),y 
0b62 : c9 66 __ CMP #$66
0b64 : d0 0c __ BNE $0b72 ; (video_init.s16 + 0)
.s9:
0b66 : 8a __ __ TXA
0b67 : 18 __ __ CLC
0b68 : 69 15 __ ADC #$15
0b6a : 85 48 __ STA T3 + 1 
0b6c : b1 47 __ LDA (T3 + 0),y 
0b6e : c9 0c __ CMP #$0c
0b70 : f0 2c __ BEQ $0b9e ; (video_init.s10 + 0)
.s16:
0b72 : a9 66 __ LDA #$66
0b74 : 91 45 __ STA (T2 + 0),y 
0b76 : 84 45 __ STY T2 + 0 
0b78 : 8a __ __ TXA
0b79 : 18 __ __ CLC
0b7a : 69 04 __ ADC #$04
0b7c : 85 46 __ STA T2 + 1 
0b7e : a9 66 __ LDA #$66
0b80 : a0 19 __ LDY #$19
0b82 : 91 45 __ STA (T2 + 0),y 
0b84 : 8a __ __ TXA
0b85 : 18 __ __ CLC
0b86 : 69 d8 __ ADC #$d8
0b88 : 85 46 __ STA T2 + 1 
0b8a : a9 0c __ LDA #$0c
0b8c : 91 45 __ STA (T2 + 0),y 
0b8e : a9 90 __ LDA #$90
0b90 : 85 45 __ STA T2 + 0 
0b92 : 8a __ __ TXA
0b93 : 18 __ __ CLC
0b94 : 69 15 __ ADC #$15
0b96 : 85 46 __ STA T2 + 1 
0b98 : a9 0c __ LDA #$0c
0b9a : a4 1b __ LDY ACCU + 0 
0b9c : 91 45 __ STA (T2 + 0),y 
.s10:
0b9e : 18 __ __ CLC
0b9f : a5 43 __ LDA T1 + 0 
0ba1 : 69 28 __ ADC #$28
0ba3 : 85 43 __ STA T1 + 0 
0ba5 : 90 03 __ BCC $0baa ; (video_init.s28 + 0)
.s27:
0ba7 : e6 44 __ INC T1 + 1 
0ba9 : 18 __ __ CLC
.s28:
0baa : 98 __ __ TYA
0bab : 69 28 __ ADC #$28
0bad : 85 1b __ STA ACCU + 0 
0baf : 90 01 __ BCC $0bb2 ; (video_init.s30 + 0)
.s29:
0bb1 : e8 __ __ INX
.s30:
0bb2 : e0 03 __ CPX #$03
0bb4 : f0 03 __ BEQ $0bb9 ; (video_init.s15 + 0)
0bb6 : 4c 0e 0b JMP $0b0e ; (video_init.l6 + 0)
.s15:
0bb9 : c9 70 __ CMP #$70
0bbb : d0 f9 __ BNE $0bb6 ; (video_init.s30 + 4)
.s11:
0bbd : a2 00 __ LDX #$00
.l20:
0bbf : bd 0d 15 LDA $150d,x ; (last_ch[0] + 894)
0bc2 : c9 66 __ CMP #$66
0bc4 : d0 07 __ BNE $0bcd ; (video_init.s14 + 0)
.s12:
0bc6 : bd f5 18 LDA $18f5,x ; (last_col[0] + 894)
0bc9 : c9 0c __ CMP #$0c
0bcb : f0 10 __ BEQ $0bdd ; (video_init.s13 + 0)
.s14:
0bcd : a9 66 __ LDA #$66
0bcf : 9d 0d 15 STA $150d,x ; (last_ch[0] + 894)
0bd2 : 9d 7e 07 STA $077e,x 
0bd5 : a9 0c __ LDA #$0c
0bd7 : 9d 7e db STA $db7e,x 
0bda : 9d f5 18 STA $18f5,x ; (last_col[0] + 894)
.s13:
0bdd : e8 __ __ INX
0bde : e0 0c __ CPX #$0c
0be0 : 90 dd __ BCC $0bbf ; (video_init.l20 + 0)
.s3:
0be2 : 60 __ __ RTS
--------------------------------------------------------------------
reset_game: ; reset_game()->void
; 361, "C:/projects/c64-dev/tetris-dev/tetris.c"
.s4:
0be3 : a9 00 __ LDA #$00
.l5:
0be5 : 85 43 __ STA T0 + 0 
0be7 : a8 __ __ TAY
0be8 : a9 00 __ LDA #$00
0bea : aa __ __ TAX
.l8:
0beb : 99 00 1a STA $1a00,y ; (board[0][0] + 0)
0bee : c8 __ __ INY
0bef : e8 __ __ INX
0bf0 : e0 0a __ CPX #$0a
0bf2 : d0 f7 __ BNE $0beb ; (reset_game.l8 + 0)
.s7:
0bf4 : 18 __ __ CLC
0bf5 : a5 43 __ LDA T0 + 0 
0bf7 : 69 0a __ ADC #$0a
0bf9 : c9 c8 __ CMP #$c8
0bfb : d0 e8 __ BNE $0be5 ; (reset_game.l5 + 0)
.s6:
0bfd : a9 00 __ LDA #$00
0bff : 8d 0b 11 STA $110b ; (score + 0)
0c02 : 8d 0c 11 STA $110c ; (score + 1)
--------------------------------------------------------------------
spawn_piece: ; spawn_piece()->void
; 354, "C:/projects/c64-dev/tetris-dev/tetris.c"
.s4:
0c05 : a9 00 __ LDA #$00
0c07 : 8d 60 19 STA $1960 ; (cur_rot + 0)
0c0a : 8d 62 19 STA $1962 ; (cur_y + 0)
0c0d : a9 03 __ LDA #$03
0c0f : 8d 61 19 STA $1961 ; (cur_x + 0)
0c12 : ad 0e 11 LDA $110e ; (rng_state + 1)
0c15 : aa __ __ TAX
0c16 : 4a __ __ LSR
0c17 : 85 1c __ STA ACCU + 1 
0c19 : ad 04 dc LDA $dc04 
0c1c : 4d 0d 11 EOR $110d ; (rng_state + 0)
0c1f : 85 43 __ STA T0 + 0 
0c21 : 6a __ __ ROR
0c22 : 85 1b __ STA ACCU + 0 
0c24 : 8d 0d 11 STA $110d ; (rng_state + 0)
0c27 : 8a __ __ TXA
0c28 : 4a __ __ LSR
0c29 : 85 45 __ STA T2 + 1 
0c2b : a5 43 __ LDA T0 + 0 
0c2d : 6a __ __ ROR
0c2e : 46 45 __ LSR T2 + 1 
0c30 : 6a __ __ ROR
0c31 : 45 43 __ EOR T0 + 0 
0c33 : 85 44 __ STA T2 + 0 
0c35 : 8a __ __ TXA
0c36 : 4a __ __ LSR
0c37 : 85 47 __ STA T3 + 1 
0c39 : a5 43 __ LDA T0 + 0 
0c3b : 6a __ __ ROR
0c3c : 46 47 __ LSR T3 + 1 
0c3e : 6a __ __ ROR
0c3f : 46 47 __ LSR T3 + 1 
0c41 : 6a __ __ ROR
0c42 : 45 44 __ EOR T2 + 0 
0c44 : 85 44 __ STA T2 + 0 
0c46 : a5 43 __ LDA T0 + 0 
0c48 : 86 43 __ STX T0 + 0 
0c4a : 0a __ __ ASL
0c4b : 26 43 __ ROL T0 + 0 
0c4d : 0a __ __ ASL
0c4e : 26 43 __ ROL T0 + 0 
0c50 : 0a __ __ ASL
0c51 : a5 43 __ LDA T0 + 0 
0c53 : 2a __ __ ROL
0c54 : 45 44 __ EOR T2 + 0 
0c56 : 29 01 __ AND #$01
0c58 : 4a __ __ LSR
0c59 : 6a __ __ ROR
0c5a : 05 1c __ ORA ACCU + 1 
0c5c : 85 1c __ STA ACCU + 1 
0c5e : 8d 0e 11 STA $110e ; (rng_state + 1)
0c61 : a9 07 __ LDA #$07
0c63 : 20 a7 10 JSR $10a7 ; (divmod + 53)
0c66 : a5 05 __ LDA WORK + 2 
0c68 : 8d 5f 19 STA $195f ; (cur_type + 0)
.s3:
0c6b : 60 __ __ RTS
--------------------------------------------------------------------
render_frame: ; render_frame()->void
; 272, "C:/projects/c64-dev/tetris-dev/tetris.c"
.s4:
0c6c : a9 00 __ LDA #$00
.l5:
0c6e : 85 43 __ STA T0 + 0 
0c70 : a9 00 __ LDA #$00
0c72 : a8 __ __ TAY
.l6:
0c73 : 18 __ __ CLC
0c74 : 65 43 __ ADC T0 + 0 
0c76 : 85 1c __ STA ACCU + 1 
0c78 : aa __ __ TAX
0c79 : bd 00 1a LDA $1a00,x ; (board[0][0] + 0)
0c7c : 85 48 __ STA T5 + 0 
0c7e : f0 04 __ BEQ $0c84 ; (render_frame.s7 + 0)
.s31:
0c80 : a9 a0 __ LDA #$a0
0c82 : d0 02 __ BNE $0c86 ; (render_frame.s32 + 0)
.s7:
0c84 : a9 20 __ LDA #$20
.s32:
0c86 : 9d 00 1b STA $1b00,x ; (comp_ch[0][0] + 0)
0c89 : a6 48 __ LDX T5 + 0 
0c8b : bd 0f 11 LDA $110f,x ; (PIECE_COLORS[0] + 0)
0c8e : a6 1c __ LDX ACCU + 1 
0c90 : 9d 00 1c STA $1c00,x ; (comp_col[0][0] + 0)
0c93 : c8 __ __ INY
0c94 : 98 __ __ TYA
0c95 : c0 0a __ CPY #$0a
0c97 : d0 da __ BNE $0c73 ; (render_frame.l6 + 0)
.s8:
0c99 : 18 __ __ CLC
0c9a : a5 43 __ LDA T0 + 0 
0c9c : 69 0a __ ADC #$0a
0c9e : c9 c8 __ CMP #$c8
0ca0 : d0 cc __ BNE $0c6e ; (render_frame.l5 + 0)
.s9:
0ca2 : ad 60 19 LDA $1960 ; (cur_rot + 0)
0ca5 : 0a __ __ ASL
0ca6 : 85 1c __ STA ACCU + 1 
0ca8 : a9 00 __ LDA #$00
0caa : 85 1b __ STA ACCU + 0 
0cac : ae 5f 19 LDX $195f ; (cur_type + 0)
0caf : 8a __ __ TXA
0cb0 : 0a __ __ ASL
0cb1 : 0a __ __ ASL
0cb2 : 0a __ __ ASL
0cb3 : 18 __ __ CLC
0cb4 : 65 1c __ ADC ACCU + 1 
0cb6 : bc 10 11 LDY $1110,x ; (PIECE_COLORS[0] + 1)
0cb9 : aa __ __ TAX
0cba : bd 17 11 LDA $1117,x ; (PIECES[0][0] + 0)
0cbd : 85 43 __ STA T0 + 0 
0cbf : bd 18 11 LDA $1118,x ; (PIECES[0][0] + 1)
0cc2 : 85 44 __ STA T0 + 1 
.l10:
0cc4 : a5 1b __ LDA ACCU + 0 
0cc6 : 0a __ __ ASL
0cc7 : 0a __ __ ASL
0cc8 : 85 1c __ STA ACCU + 1 
0cca : a9 00 __ LDA #$00
0ccc : 85 45 __ STA T3 + 0 
.l11:
0cce : a6 1c __ LDX ACCU + 1 
0cd0 : bd 6f 11 LDA $116f,x ; (bitshift[0] + 24)
0cd3 : 25 43 __ AND T0 + 0 
0cd5 : d0 07 __ BNE $0cde ; (render_frame.s28 + 0)
.s33:
0cd7 : bd 77 11 LDA $1177,x ; (bitshift[0] + 32)
0cda : 25 44 __ AND T0 + 1 
0cdc : f0 2b __ BEQ $0d09 ; (render_frame.s12 + 0)
.s28:
0cde : ad 62 19 LDA $1962 ; (cur_y + 0)
0ce1 : 18 __ __ CLC
0ce2 : 65 1b __ ADC ACCU + 0 
0ce4 : c9 14 __ CMP #$14
0ce6 : b0 21 __ BCS $0d09 ; (render_frame.s12 + 0)
.s29:
0ce8 : 85 46 __ STA T4 + 0 
0cea : ad 61 19 LDA $1961 ; (cur_x + 0)
0ced : 65 45 __ ADC T3 + 0 
0cef : c9 0a __ CMP #$0a
0cf1 : b0 16 __ BCS $0d09 ; (render_frame.s12 + 0)
.s30:
0cf3 : 85 48 __ STA T5 + 0 
0cf5 : a5 46 __ LDA T4 + 0 
0cf7 : 0a __ __ ASL
0cf8 : 0a __ __ ASL
0cf9 : 65 46 __ ADC T4 + 0 
0cfb : 0a __ __ ASL
0cfc : 18 __ __ CLC
0cfd : 65 48 __ ADC T5 + 0 
0cff : aa __ __ TAX
0d00 : 98 __ __ TYA
0d01 : 9d 00 1c STA $1c00,x ; (comp_col[0][0] + 0)
0d04 : a9 a0 __ LDA #$a0
0d06 : 9d 00 1b STA $1b00,x ; (comp_ch[0][0] + 0)
.s12:
0d09 : e6 1c __ INC ACCU + 1 
0d0b : e6 45 __ INC T3 + 0 
0d0d : a5 45 __ LDA T3 + 0 
0d0f : c9 04 __ CMP #$04
0d11 : d0 bb __ BNE $0cce ; (render_frame.l11 + 0)
.s13:
0d13 : e6 1b __ INC ACCU + 0 
0d15 : c5 1b __ CMP ACCU + 0 
0d17 : d0 ab __ BNE $0cc4 ; (render_frame.l10 + 0)
.s14:
0d19 : a9 00 __ LDA #$00
0d1b : 85 44 __ STA T0 + 1 
0d1d : 85 1b __ STA ACCU + 0 
0d1f : a9 50 __ LDA #$50
0d21 : 85 43 __ STA T0 + 0 
0d23 : a9 77 __ LDA #$77
0d25 : 85 4a __ STA T6 + 0 
.l15:
0d27 : a9 00 __ LDA #$00
0d29 : 85 1c __ STA ACCU + 1 
0d2b : a9 0f __ LDA #$0f
0d2d : 85 45 __ STA T3 + 0 
.l16:
0d2f : 18 __ __ CLC
0d30 : a5 1c __ LDA ACCU + 1 
0d32 : 65 1b __ ADC ACCU + 0 
0d34 : aa __ __ TAX
0d35 : bd 00 1c LDA $1c00,x ; (comp_col[0][0] + 0)
0d38 : 85 4c __ STA T7 + 0 
0d3a : 18 __ __ CLC
0d3b : a5 45 __ LDA T3 + 0 
0d3d : 65 43 __ ADC T0 + 0 
0d3f : 85 46 __ STA T4 + 0 
0d41 : a8 __ __ TAY
0d42 : a5 44 __ LDA T0 + 1 
0d44 : 69 00 __ ADC #$00
0d46 : 85 47 __ STA T4 + 1 
0d48 : a9 8f __ LDA #$8f
0d4a : 85 48 __ STA T5 + 0 
0d4c : 18 __ __ CLC
0d4d : a9 11 __ LDA #$11
0d4f : 65 47 __ ADC T4 + 1 
0d51 : 85 49 __ STA T5 + 1 
0d53 : bd 00 1b LDA $1b00,x ; (comp_ch[0][0] + 0)
0d56 : aa __ __ TAX
0d57 : d1 48 __ CMP (T5 + 0),y 
0d59 : d0 0d __ BNE $0d68 ; (render_frame.s27 + 0)
.s17:
0d5b : 18 __ __ CLC
0d5c : a9 15 __ LDA #$15
0d5e : 65 47 __ ADC T4 + 1 
0d60 : 85 4b __ STA T6 + 1 
0d62 : a5 4c __ LDA T7 + 0 
0d64 : d1 4a __ CMP (T6 + 0),y 
0d66 : f0 2b __ BEQ $0d93 ; (render_frame.s18 + 0)
.s27:
0d68 : 8a __ __ TXA
0d69 : 91 48 __ STA (T5 + 0),y 
0d6b : 84 48 __ STY T5 + 0 
0d6d : 18 __ __ CLC
0d6e : a5 47 __ LDA T4 + 1 
0d70 : 69 04 __ ADC #$04
0d72 : 85 49 __ STA T5 + 1 
0d74 : 8a __ __ TXA
0d75 : a0 00 __ LDY #$00
0d77 : 91 48 __ STA (T5 + 0),y 
0d79 : 18 __ __ CLC
0d7a : a5 47 __ LDA T4 + 1 
0d7c : 69 d8 __ ADC #$d8
0d7e : 85 49 __ STA T5 + 1 
0d80 : 18 __ __ CLC
0d81 : a9 77 __ LDA #$77
0d83 : 65 46 __ ADC T4 + 0 
0d85 : 85 46 __ STA T4 + 0 
0d87 : a9 15 __ LDA #$15
0d89 : 65 47 __ ADC T4 + 1 
0d8b : 85 47 __ STA T4 + 1 
0d8d : a5 4c __ LDA T7 + 0 
0d8f : 91 48 __ STA (T5 + 0),y 
0d91 : 91 46 __ STA (T4 + 0),y 
.s18:
0d93 : e6 1c __ INC ACCU + 1 
0d95 : e6 45 __ INC T3 + 0 
0d97 : a5 45 __ LDA T3 + 0 
0d99 : c9 19 __ CMP #$19
0d9b : d0 92 __ BNE $0d2f ; (render_frame.l16 + 0)
.s19:
0d9d : a5 1b __ LDA ACCU + 0 
0d9f : 69 09 __ ADC #$09
0da1 : 85 1b __ STA ACCU + 0 
0da3 : 18 __ __ CLC
0da4 : a5 43 __ LDA T0 + 0 
0da6 : 69 28 __ ADC #$28
0da8 : 85 43 __ STA T0 + 0 
0daa : a5 44 __ LDA T0 + 1 
0dac : 69 00 __ ADC #$00
0dae : 85 44 __ STA T0 + 1 
0db0 : c9 03 __ CMP #$03
0db2 : f0 03 __ BEQ $0db7 ; (render_frame.s26 + 0)
0db4 : 4c 27 0d JMP $0d27 ; (render_frame.l15 + 0)
.s26:
0db7 : a5 43 __ LDA T0 + 0 
0db9 : c9 70 __ CMP #$70
0dbb : d0 f7 __ BNE $0db4 ; (render_frame.s19 + 23)
.s20:
0dbd : a9 04 __ LDA #$04
0dbf : 85 48 __ STA T5 + 0 
0dc1 : ad 0c 11 LDA $110c ; (score + 1)
0dc4 : ae 0b 11 LDX $110b ; (score + 0)
.l21:
0dc7 : 86 43 __ STX T0 + 0 
0dc9 : 86 1b __ STX ACCU + 0 
0dcb : 85 44 __ STA T0 + 1 
0dcd : 85 1c __ STA ACCU + 1 
0dcf : a9 0a __ LDA #$0a
0dd1 : 20 a7 10 JSR $10a7 ; (divmod + 53)
0dd4 : 18 __ __ CLC
0dd5 : a5 05 __ LDA WORK + 2 
0dd7 : 69 30 __ ADC #$30
0dd9 : aa __ __ TAX
0dda : a4 48 __ LDY T5 + 0 
0ddc : d9 e1 11 CMP $11e1,y ; (last_ch[0] + 82)
0ddf : d0 07 __ BNE $0de8 ; (render_frame.s25 + 0)
.s22:
0de1 : b9 c9 15 LDA $15c9,y ; (last_col[0] + 82)
0de4 : c9 01 __ CMP #$01
0de6 : f0 0f __ BEQ $0df7 ; (render_frame.s23 + 0)
.s25:
0de8 : 8a __ __ TXA
0de9 : 99 e1 11 STA $11e1,y ; (last_ch[0] + 82)
0dec : 99 52 04 STA $0452,y 
0def : a9 01 __ LDA #$01
0df1 : 99 52 d8 STA $d852,y 
0df4 : 99 c9 15 STA $15c9,y ; (last_col[0] + 82)
.s23:
0df7 : c6 48 __ DEC T5 + 0 
0df9 : 30 14 __ BMI $0e0f ; (render_frame.s3 + 0)
.s24:
0dfb : a5 43 __ LDA T0 + 0 
0dfd : 85 1b __ STA ACCU + 0 
0dff : a5 44 __ LDA T0 + 1 
0e01 : 85 1c __ STA ACCU + 1 
0e03 : a9 0a __ LDA #$0a
0e05 : 20 a7 10 JSR $10a7 ; (divmod + 53)
0e08 : a5 1c __ LDA ACCU + 1 
0e0a : a6 1b __ LDX ACCU + 0 
0e0c : 4c c7 0d JMP $0dc7 ; (render_frame.l21 + 0)
.s3:
0e0f : 60 __ __ RTS
--------------------------------------------------------------------
check_collision@proxy: ; check_collision@proxy
0e10 : ad 62 19 LDA $1962 ; (cur_y + 0)
0e13 : 85 0e __ STA P1 
0e15 : ad 60 19 LDA $1960 ; (cur_rot + 0)
0e18 : 85 0f __ STA P2 
--------------------------------------------------------------------
check_collision: ; check_collision(i8,i8,u8)->bool
; 297, "C:/projects/c64-dev/tetris-dev/tetris.c"
.s4:
0e1a : 06 0f __ ASL P2 ; (nrot + 0)
0e1c : ad 5f 19 LDA $195f ; (cur_type + 0)
0e1f : 0a __ __ ASL
0e20 : 0a __ __ ASL
0e21 : 0a __ __ ASL
0e22 : 65 0f __ ADC P2 ; (nrot + 0)
0e24 : aa __ __ TAX
0e25 : bd 17 11 LDA $1117,x ; (PIECES[0][0] + 0)
0e28 : 85 0f __ STA P2 ; (nrot + 0)
0e2a : bd 18 11 LDA $1118,x ; (PIECES[0][0] + 1)
0e2d : 85 1c __ STA ACCU + 1 
0e2f : a2 00 __ LDX #$00
.l5:
0e31 : 86 1b __ STX ACCU + 0 
0e33 : 8a __ __ TXA
0e34 : 0a __ __ ASL
0e35 : 0a __ __ ASL
0e36 : 85 1d __ STA ACCU + 2 
0e38 : a9 00 __ LDA #$00
0e3a : 85 44 __ STA T6 + 0 
0e3c : 18 __ __ CLC
.l6:
0e3d : 65 1d __ ADC ACCU + 2 
0e3f : a8 __ __ TAY
0e40 : b9 6f 11 LDA $116f,y ; (bitshift[0] + 24)
0e43 : 25 0f __ AND P2 ; (nrot + 0)
0e45 : d0 07 __ BNE $0e4e ; (check_collision.s10 + 0)
.s16:
0e47 : b9 77 11 LDA $1177,y ; (bitshift[0] + 32)
0e4a : 25 1c __ AND ACCU + 1 
0e4c : f0 2a __ BEQ $0e78 ; (check_collision.s7 + 0)
.s10:
0e4e : 18 __ __ CLC
0e4f : a5 0d __ LDA P0 ; (nx + 0)
0e51 : 65 44 __ ADC T6 + 0 
0e53 : 30 33 __ BMI $0e88 ; (check_collision.s15 + 0)
.s11:
0e55 : c9 0a __ CMP #$0a
0e57 : b0 2f __ BCS $0e88 ; (check_collision.s15 + 0)
.s12:
0e59 : 85 1e __ STA ACCU + 3 
0e5b : a5 0e __ LDA P1 ; (ny + 0)
0e5d : 65 1b __ ADC ACCU + 0 
0e5f : 85 43 __ STA T4 + 0 
0e61 : 30 04 __ BMI $0e67 ; (check_collision.s13 + 0)
.s17:
0e63 : c9 14 __ CMP #$14
0e65 : b0 21 __ BCS $0e88 ; (check_collision.s15 + 0)
.s13:
0e67 : a8 __ __ TAY
0e68 : 30 0e __ BMI $0e78 ; (check_collision.s7 + 0)
.s14:
0e6a : 0a __ __ ASL
0e6b : 0a __ __ ASL
0e6c : 65 43 __ ADC T4 + 0 
0e6e : 0a __ __ ASL
0e6f : 18 __ __ CLC
0e70 : 65 1e __ ADC ACCU + 3 
0e72 : a8 __ __ TAY
0e73 : b9 00 1a LDA $1a00,y ; (board[0][0] + 0)
0e76 : d0 10 __ BNE $0e88 ; (check_collision.s15 + 0)
.s7:
0e78 : e6 44 __ INC T6 + 0 
0e7a : a5 44 __ LDA T6 + 0 
0e7c : c9 04 __ CMP #$04
0e7e : 90 bd __ BCC $0e3d ; (check_collision.l6 + 0)
.s8:
0e80 : e8 __ __ INX
0e81 : e0 04 __ CPX #$04
0e83 : 90 ac __ BCC $0e31 ; (check_collision.l5 + 0)
.s9:
0e85 : a9 00 __ LDA #$00
.s3:
0e87 : 60 __ __ RTS
.s15:
0e88 : a9 01 __ LDA #$01
0e8a : 60 __ __ RTS
--------------------------------------------------------------------
sfx_play: ; sfx_play(u8)->void
; 152, "C:/projects/c64-dev/tetris-dev/tetris.c"
.s4:
0e8b : 8d 50 11 STA $1150 ; (sfx_active + 0)
0e8e : c9 03 __ CMP #$03
0e90 : d0 40 __ BNE $0ed2 ; (sfx_play.s5 + 0)
.s16:
0e92 : a9 05 __ LDA #$05
0e94 : 8d 53 11 STA $1153 ; (sfx_freq + 1)
0e97 : a9 50 __ LDA #$50
0e99 : 8d 54 11 STA $1154 ; (sfx_slide + 0)
0e9c : a9 ff __ LDA #$ff
0e9e : 8d 55 11 STA $1155 ; (sfx_slide + 1)
0ea1 : a9 10 __ LDA #$10
0ea3 : 8d 56 11 STA $1156 ; (sfx_wave + 0)
0ea6 : a9 00 __ LDA #$00
0ea8 : 8d 52 11 STA $1152 ; (sfx_freq + 0)
0eab : 8d 05 d4 STA $d405 
0eae : a9 03 __ LDA #$03
0eb0 : 8d 06 d4 STA $d406 
0eb3 : 8d 4f 11 STA $114f ; (nfx_timer + 0)
0eb6 : a9 00 __ LDA #$00
0eb8 : 8d 07 d4 STA $d407 
0ebb : a9 18 __ LDA #$18
0ebd : 8d 08 d4 STA $d408 
0ec0 : a9 00 __ LDA #$00
0ec2 : 8d 0c d4 STA $d40c 
0ec5 : a9 02 __ LDA #$02
0ec7 : 8d 0d d4 STA $d40d 
0eca : a9 81 __ LDA #$81
0ecc : 8d 0b d4 STA $d40b 
0ecf : 4c 63 0f JMP $0f63 ; (sfx_play.s14 + 0)
.s5:
0ed2 : 90 66 __ BCC $0f3a ; (sfx_play.s11 + 0)
.s6:
0ed4 : c9 05 __ CMP #$05
0ed6 : b0 25 __ BCS $0efd ; (sfx_play.s7 + 0)
.s10:
0ed8 : a9 0e __ LDA #$0e
0eda : 8d 51 11 STA $1151 ; (sfx_timer + 0)
0edd : a9 10 __ LDA #$10
0edf : 8d 53 11 STA $1153 ; (sfx_freq + 1)
0ee2 : a9 40 __ LDA #$40
0ee4 : 8d 54 11 STA $1154 ; (sfx_slide + 0)
0ee7 : a9 01 __ LDA #$01
0ee9 : 8d 55 11 STA $1155 ; (sfx_slide + 1)
0eec : a9 20 __ LDA #$20
0eee : 8d 56 11 STA $1156 ; (sfx_wave + 0)
0ef1 : a9 00 __ LDA #$00
0ef3 : 8d 52 11 STA $1152 ; (sfx_freq + 0)
0ef6 : 8d 05 d4 STA $d405 
0ef9 : a9 06 __ LDA #$06
0efb : 90 25 __ BCC $0f22 ; (sfx_play.s17 + 0)
.s7:
0efd : d0 3a __ BNE $0f39 ; (sfx_play.s3 + 0)
.s8:
0eff : a9 1c __ LDA #$1c
0f01 : 8d 51 11 STA $1151 ; (sfx_timer + 0)
0f04 : a9 18 __ LDA #$18
0f06 : 8d 53 11 STA $1153 ; (sfx_freq + 1)
0f09 : a9 90 __ LDA #$90
0f0b : 8d 54 11 STA $1154 ; (sfx_slide + 0)
0f0e : a9 ff __ LDA #$ff
0f10 : 8d 55 11 STA $1155 ; (sfx_slide + 1)
0f13 : a9 20 __ LDA #$20
0f15 : 8d 56 11 STA $1156 ; (sfx_wave + 0)
0f18 : a9 00 __ LDA #$00
0f1a : 8d 52 11 STA $1152 ; (sfx_freq + 0)
0f1d : 8d 05 d4 STA $d405 
0f20 : a9 08 __ LDA #$08
.s17:
0f22 : 8d 06 d4 STA $d406 
.s9:
0f25 : ad 53 11 LDA $1153 ; (sfx_freq + 1)
0f28 : 8d 01 d4 STA $d401 
0f2b : ad 52 11 LDA $1152 ; (sfx_freq + 0)
0f2e : 8d 00 d4 STA $d400 
0f31 : ad 56 11 LDA $1156 ; (sfx_wave + 0)
0f34 : 09 01 __ ORA #$01
0f36 : 8d 04 d4 STA $d404 
.s3:
0f39 : 60 __ __ RTS
.s11:
0f3a : c9 01 __ CMP #$01
0f3c : f0 2c __ BEQ $0f6a ; (sfx_play.s15 + 0)
.s12:
0f3e : c9 02 __ CMP #$02
0f40 : d0 f7 __ BNE $0f39 ; (sfx_play.s3 + 0)
.s13:
0f42 : a9 0c __ LDA #$0c
0f44 : 8d 53 11 STA $1153 ; (sfx_freq + 1)
0f47 : a9 80 __ LDA #$80
0f49 : 8d 54 11 STA $1154 ; (sfx_slide + 0)
0f4c : a9 02 __ LDA #$02
0f4e : 8d 55 11 STA $1155 ; (sfx_slide + 1)
0f51 : a9 40 __ LDA #$40
0f53 : 8d 56 11 STA $1156 ; (sfx_wave + 0)
0f56 : a9 00 __ LDA #$00
0f58 : 8d 52 11 STA $1152 ; (sfx_freq + 0)
0f5b : 8d 05 d4 STA $d405 
0f5e : a9 03 __ LDA #$03
0f60 : 8d 06 d4 STA $d406 
.s14:
0f63 : a9 04 __ LDA #$04
0f65 : 8d 51 11 STA $1151 ; (sfx_timer + 0)
0f68 : d0 bb __ BNE $0f25 ; (sfx_play.s9 + 0)
.s15:
0f6a : a9 00 __ LDA #$00
0f6c : 8d 05 d4 STA $d405 
0f6f : 8d 52 11 STA $1152 ; (sfx_freq + 0)
0f72 : a9 08 __ LDA #$08
0f74 : 8d 53 11 STA $1153 ; (sfx_freq + 1)
0f77 : a9 80 __ LDA #$80
0f79 : 8d 54 11 STA $1154 ; (sfx_slide + 0)
0f7c : a9 01 __ LDA #$01
0f7e : 8d 55 11 STA $1155 ; (sfx_slide + 1)
0f81 : a9 10 __ LDA #$10
0f83 : 8d 56 11 STA $1156 ; (sfx_wave + 0)
0f86 : a9 02 __ LDA #$02
0f88 : 8d 51 11 STA $1151 ; (sfx_timer + 0)
0f8b : d0 95 __ BNE $0f22 ; (sfx_play.s17 + 0)
--------------------------------------------------------------------
lock_piece: ; lock_piece()->void
; 312, "C:/projects/c64-dev/tetris-dev/tetris.c"
.s4:
0f8d : ad 60 19 LDA $1960 ; (cur_rot + 0)
0f90 : 0a __ __ ASL
0f91 : 85 1e __ STA ACCU + 3 
0f93 : a9 00 __ LDA #$00
0f95 : 85 1d __ STA ACCU + 2 
0f97 : ad 5f 19 LDA $195f ; (cur_type + 0)
0f9a : aa __ __ TAX
0f9b : 0a __ __ ASL
0f9c : 0a __ __ ASL
0f9d : 0a __ __ ASL
0f9e : 18 __ __ CLC
0f9f : 65 1e __ ADC ACCU + 3 
0fa1 : a8 __ __ TAY
0fa2 : b9 17 11 LDA $1117,y ; (PIECES[0][0] + 0)
0fa5 : 85 1b __ STA ACCU + 0 
0fa7 : b9 18 11 LDA $1118,y ; (PIECES[0][0] + 1)
0faa : 85 1c __ STA ACCU + 1 
0fac : e8 __ __ INX
.l5:
0fad : a5 1d __ LDA ACCU + 2 
0faf : 0a __ __ ASL
0fb0 : 0a __ __ ASL
0fb1 : 85 1e __ STA ACCU + 3 
0fb3 : a9 00 __ LDA #$00
0fb5 : 85 43 __ STA T4 + 0 
.l6:
0fb7 : a4 1e __ LDY ACCU + 3 
0fb9 : b9 6f 11 LDA $116f,y ; (bitshift[0] + 24)
0fbc : 25 1b __ AND ACCU + 0 
0fbe : d0 07 __ BNE $0fc7 ; (lock_piece.s9 + 0)
.s12:
0fc0 : b9 77 11 LDA $1177,y ; (bitshift[0] + 32)
0fc3 : 25 1c __ AND ACCU + 1 
0fc5 : f0 26 __ BEQ $0fed ; (lock_piece.s7 + 0)
.s9:
0fc7 : ad 62 19 LDA $1962 ; (cur_y + 0)
0fca : 18 __ __ CLC
0fcb : 65 1d __ ADC ACCU + 2 
0fcd : c9 14 __ CMP #$14
0fcf : b0 1c __ BCS $0fed ; (lock_piece.s7 + 0)
.s10:
0fd1 : 85 44 __ STA T5 + 0 
0fd3 : ad 61 19 LDA $1961 ; (cur_x + 0)
0fd6 : 65 43 __ ADC T4 + 0 
0fd8 : c9 0a __ CMP #$0a
0fda : b0 11 __ BCS $0fed ; (lock_piece.s7 + 0)
.s11:
0fdc : 85 45 __ STA T6 + 0 
0fde : a5 44 __ LDA T5 + 0 
0fe0 : 0a __ __ ASL
0fe1 : 0a __ __ ASL
0fe2 : 65 44 __ ADC T5 + 0 
0fe4 : 0a __ __ ASL
0fe5 : 18 __ __ CLC
0fe6 : 65 45 __ ADC T6 + 0 
0fe8 : a8 __ __ TAY
0fe9 : 8a __ __ TXA
0fea : 99 00 1a STA $1a00,y ; (board[0][0] + 0)
.s7:
0fed : e6 1e __ INC ACCU + 3 
0fef : e6 43 __ INC T4 + 0 
0ff1 : a5 43 __ LDA T4 + 0 
0ff3 : c9 04 __ CMP #$04
0ff5 : d0 c0 __ BNE $0fb7 ; (lock_piece.l6 + 0)
.s8:
0ff7 : e6 1d __ INC ACCU + 2 
0ff9 : c5 1d __ CMP ACCU + 2 
0ffb : d0 b0 __ BNE $0fad ; (lock_piece.l5 + 0)
.s3:
0ffd : 60 __ __ RTS
--------------------------------------------------------------------
clear_lines: ; clear_lines()->u8
; 327, "C:/projects/c64-dev/tetris-dev/tetris.c"
.s4:
0ffe : a9 00 __ LDA #$00
1000 : 85 1c __ STA ACCU + 1 
1002 : a9 13 __ LDA #$13
1004 : 85 1d __ STA ACCU + 2 
.l5:
1006 : 0a __ __ ASL
1007 : 0a __ __ ASL
1008 : 65 1d __ ADC ACCU + 2 
100a : 0a __ __ ASL
100b : 85 1b __ STA ACCU + 0 
100d : a9 00 __ LDA #$00
100f : a8 __ __ TAY
1010 : 18 __ __ CLC
.l6:
1011 : 65 1b __ ADC ACCU + 0 
1013 : aa __ __ TAX
1014 : bd 00 1a LDA $1a00,x ; (board[0][0] + 0)
1017 : f0 54 __ BEQ $106d ; (clear_lines.s7 + 0)
.s10:
1019 : c8 __ __ INY
101a : 98 __ __ TYA
101b : c0 0a __ CPY #$0a
101d : 90 f2 __ BCC $1011 ; (clear_lines.l6 + 0)
.s11:
101f : ad 0b 11 LDA $110b ; (score + 0)
1022 : 69 09 __ ADC #$09
1024 : 8d 0b 11 STA $110b ; (score + 0)
1027 : 90 03 __ BCC $102c ; (clear_lines.s19 + 0)
.s18:
1029 : ee 0c 11 INC $110c ; (score + 1)
.s19:
102c : e6 1c __ INC ACCU + 1 
102e : a5 1d __ LDA ACCU + 2 
1030 : f0 2a __ BEQ $105c ; (clear_lines.s12 + 0)
.s13:
1032 : 85 1e __ STA ACCU + 3 
1034 : a6 1b __ LDX ACCU + 0 
.l14:
1036 : 18 __ __ CLC
1037 : a9 f6 __ LDA #$f6
1039 : 65 1b __ ADC ACCU + 0 
103b : 85 43 __ STA T1 + 0 
103d : a9 19 __ LDA #$19
103f : 69 00 __ ADC #$00
1041 : 85 44 __ STA T1 + 1 
1043 : a0 00 __ LDY #$00
.l16:
1045 : b1 43 __ LDA (T1 + 0),y 
1047 : 9d 00 1a STA $1a00,x ; (board[0][0] + 0)
104a : e8 __ __ INX
104b : c8 __ __ INY
104c : c0 0a __ CPY #$0a
104e : d0 f5 __ BNE $1045 ; (clear_lines.l16 + 0)
.s15:
1050 : 18 __ __ CLC
1051 : a5 1b __ LDA ACCU + 0 
1053 : 69 f6 __ ADC #$f6
1055 : 85 1b __ STA ACCU + 0 
1057 : aa __ __ TAX
1058 : c6 1e __ DEC ACCU + 3 
105a : d0 da __ BNE $1036 ; (clear_lines.l14 + 0)
.s12:
105c : a9 00 __ LDA #$00
105e : a2 09 __ LDX #$09
.l17:
1060 : 9d 00 1a STA $1a00,x ; (board[0][0] + 0)
1063 : ca __ __ DEX
1064 : 10 fa __ BPL $1060 ; (clear_lines.l17 + 0)
.s8:
1066 : a5 1d __ LDA ACCU + 2 
1068 : 10 9c __ BPL $1006 ; (clear_lines.l5 + 0)
.s9:
106a : a5 1c __ LDA ACCU + 1 
.s3:
106c : 60 __ __ RTS
.s7:
106d : c6 1d __ DEC ACCU + 2 
106f : 4c 66 10 JMP $1066 ; (clear_lines.s8 + 0)
--------------------------------------------------------------------
divmod: ; divmod
1072 : a5 1c __ LDA ACCU + 1 
1074 : d0 3b __ BNE $10b1 ; (divmod + 63)
1076 : a5 04 __ LDA WORK + 1 
1078 : d0 1e __ BNE $1098 ; (divmod + 38)
107a : 85 06 __ STA WORK + 3 
107c : a2 04 __ LDX #$04
107e : 06 1b __ ASL ACCU + 0 
1080 : 2a __ __ ROL
1081 : c5 03 __ CMP WORK + 0 
1083 : 90 02 __ BCC $1087 ; (divmod + 21)
1085 : e5 03 __ SBC WORK + 0 
1087 : 26 1b __ ROL ACCU + 0 
1089 : 2a __ __ ROL
108a : c5 03 __ CMP WORK + 0 
108c : 90 02 __ BCC $1090 ; (divmod + 30)
108e : e5 03 __ SBC WORK + 0 
1090 : 26 1b __ ROL ACCU + 0 
1092 : ca __ __ DEX
1093 : d0 eb __ BNE $1080 ; (divmod + 14)
1095 : 85 05 __ STA WORK + 2 
1097 : 60 __ __ RTS
1098 : a5 1b __ LDA ACCU + 0 
109a : 85 05 __ STA WORK + 2 
109c : a5 1c __ LDA ACCU + 1 
109e : 85 06 __ STA WORK + 3 
10a0 : a9 00 __ LDA #$00
10a2 : 85 1b __ STA ACCU + 0 
10a4 : 85 1c __ STA ACCU + 1 
10a6 : 60 __ __ RTS
10a7 : 85 03 __ STA WORK + 0 
10a9 : a9 00 __ LDA #$00
10ab : 85 04 __ STA WORK + 1 
10ad : a5 1c __ LDA ACCU + 1 
10af : f0 c9 __ BEQ $107a ; (divmod + 8)
10b1 : a5 04 __ LDA WORK + 1 
10b3 : d0 1f __ BNE $10d4 ; (divmod + 98)
10b5 : a5 03 __ LDA WORK + 0 
10b7 : 30 1b __ BMI $10d4 ; (divmod + 98)
10b9 : a9 00 __ LDA #$00
10bb : 85 06 __ STA WORK + 3 
10bd : a2 10 __ LDX #$10
10bf : 06 1b __ ASL ACCU + 0 
10c1 : 26 1c __ ROL ACCU + 1 
10c3 : 2a __ __ ROL
10c4 : c5 03 __ CMP WORK + 0 
10c6 : 90 02 __ BCC $10ca ; (divmod + 88)
10c8 : e5 03 __ SBC WORK + 0 
10ca : 26 1b __ ROL ACCU + 0 
10cc : 26 1c __ ROL ACCU + 1 
10ce : ca __ __ DEX
10cf : d0 f2 __ BNE $10c3 ; (divmod + 81)
10d1 : 85 05 __ STA WORK + 2 
10d3 : 60 __ __ RTS
10d4 : a9 00 __ LDA #$00
10d6 : 85 05 __ STA WORK + 2 
10d8 : 85 06 __ STA WORK + 3 
10da : a0 10 __ LDY #$10
10dc : 18 __ __ CLC
10dd : 26 1b __ ROL ACCU + 0 
10df : 26 1c __ ROL ACCU + 1 
10e1 : 26 05 __ ROL WORK + 2 
10e3 : 26 06 __ ROL WORK + 3 
10e5 : 38 __ __ SEC
10e6 : a5 05 __ LDA WORK + 2 
10e8 : e5 03 __ SBC WORK + 0 
10ea : aa __ __ TAX
10eb : a5 06 __ LDA WORK + 3 
10ed : e5 04 __ SBC WORK + 1 
10ef : 90 04 __ BCC $10f5 ; (divmod + 131)
10f1 : 86 05 __ STX WORK + 2 
10f3 : 85 06 __ STA WORK + 3 
10f5 : 88 __ __ DEY
10f6 : d0 e5 __ BNE $10dd ; (divmod + 107)
10f8 : 26 1b __ ROL ACCU + 0 
10fa : 26 1c __ ROL ACCU + 1 
10fc : 60 __ __ RTS
--------------------------------------------------------------------
check_collision@proxy: ; check_collision@proxy
10fd : ad 61 19 LDA $1961 ; (cur_x + 0)
1100 : 85 0d __ STA P0 
1102 : ad 62 19 LDA $1962 ; (cur_y + 0)
1105 : 85 0e __ STA P1 
1107 : 4c 1a 0e JMP $0e1a ; (check_collision.s4 + 0)
--------------------------------------------------------------------
spentry:
110a : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
score:
110b : __ __ __ BYT 00 00                                           : ..
--------------------------------------------------------------------
rng_state:
110d : __ __ __ BYT e1 ac                                           : ..
--------------------------------------------------------------------
PIECE_COLORS:
110f : __ __ __ BYT 00 03 06 08 07 05 04 02                         : ........
--------------------------------------------------------------------
PIECES:
1117 : __ __ __ BYT 00 0f 22 22 f0 00 44 44 00 8e 40 64 20 0e c0 44 : ..""..DD..@d ..D
1127 : __ __ __ BYT 00 2e 60 44 80 0e 40 c4 00 66 00 66 00 66 00 66 : ..`D..@..f.f.f.f
1137 : __ __ __ BYT 00 6c 20 46 c0 06 40 8c 00 4e 40 46 40 0e 40 4c : .l F..@..N@F@.@L
1147 : __ __ __ BYT 00 c6 40 26 60 0c 80 4c                         : ..@&`..L
--------------------------------------------------------------------
nfx_timer:
114f : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
sfx_active:
1150 : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
sfx_timer:
1151 : __ __ __ BYT 00                                              : .
--------------------------------------------------------------------
sfx_freq:
1152 : __ __ __ BYT 00 00                                           : ..
--------------------------------------------------------------------
sfx_slide:
1154 : __ __ __ BYT 00 00                                           : ..
--------------------------------------------------------------------
sfx_wave:
1156 : __ __ __ BYT 10                                              : .
--------------------------------------------------------------------
bitshift:
1157 : __ __ __ BYT 00 00 00 00 00 00 00 00 01 02 04 08 10 20 40 80 : ............. @.
1167 : __ __ __ BYT 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 : ................
1177 : __ __ __ BYT 80 40 20 10 08 04 02 01 00 00 00 00 00 00 00 00 : .@ .............
1187 : __ __ __ BYT 00 00 00 00 00 00 00 00                         : ........
--------------------------------------------------------------------
last_ch:
118f : __ __ __ BSS	1000
--------------------------------------------------------------------
last_col:
1577 : __ __ __ BSS	1000
--------------------------------------------------------------------
cur_type:
195f : __ __ __ BSS	1
--------------------------------------------------------------------
cur_rot:
1960 : __ __ __ BSS	1
--------------------------------------------------------------------
cur_x:
1961 : __ __ __ BSS	1
--------------------------------------------------------------------
cur_y:
1962 : __ __ __ BSS	1
--------------------------------------------------------------------
board:
1a00 : __ __ __ BSS	200
--------------------------------------------------------------------
comp_ch:
1b00 : __ __ __ BSS	200
--------------------------------------------------------------------
comp_col:
1c00 : __ __ __ BSS	200
