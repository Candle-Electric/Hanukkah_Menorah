;=======================;
; Hanukkah Menorah VMU	;
;=======================;

;=======================;
;	Prepare Application	;
;=======================;
    .org	$00
	jmpf	start

	.org	$03
	reti	

	.org	$0b
	reti	
	
	.org	$13
	reti	

	.org	$1b
	jmpf	t1int
	
	.org	$23
	reti	

	.org	$2b
	reti	
	
	.org	$33
	reti	

	.org	$3b
	reti	

	.org	$43
	reti	

	.org	$4b
	clr1	p3int,0
	clr1	p3int,1
    reti

;nop_irq:
;	reti

	.org	$130	
t1int:
	push	ie
	clr1	ie,7
	not1	ext,0
	jmpf	t1int
	pop	ie
	reti

	.org	$1f0

goodbye:	
	not1	ext,0
	jmpf	goodbye

;=======================;
;	Include Libraries	;
;=======================;

.include "./lib/sfr.i"
.include "./lib/libperspective.asm"

;=======================;
;   Define Variables:   ;
;=======================;
p3_pressed              =       $4      ; 1 Byte
p3_last_input           =       $5      ; 1 Byte
gs_bg_address           =       $7      ; 2 Bytes
gs_anim_counter         =       $9      ; 1 Byte
candles12_spr_address   =       $a      ; 2 Bytes
candles34_spr_address   =       $c      ; 2 Bytes
candle5_spr_address     =       $e      ; 2 Bytes
candles67_spr_address   =       $10     ; 2 Bytes
candles89_spr_address   =       $12     ; 2 Bytes
candles_lit             =       $14     ; 1 Byte
;Frame_Counter.         =.      $15 ; 16, 17, 18

;=======================;
;       Constants       ;
;=======================;
T_BTN_SLEEP              equ     7
T_BTN_MODE               equ     6
T_BTN_B1				 equ	 5
T_BTN_A1				 equ	 4
T_BTN_RIGHT1             equ     3
T_BTN_LEFT1              equ     2
T_BTN_DOWN1              equ     1
T_BTN_UP1                equ     0

;=======================;
;VMU Application Header ;
;=======================;
.include "GameHeader.i"
; Credits/Thanks:	
	.org	$680
    .byte   "Happy Hanukkah!!"
    .byte   "Thanks To:      "
    .byte   "Kresna Susila,  "
    .byte   "4 LibPerspective"
    .byte   "Walter Tetzner, "
    .byte   "  For WaterBear,"
    .byte   "Falco Girgis,   "
    .byte   " For ElysianVMU,"
    .byte   "Dmitry Grinberg,"
    .byte   "    For VMU.PDF,"
    .byte   "Marcus Comstedt,"
    .byte   "   For Tetris.S,"
    .byte   "Sebastian Mihai,"
    .byte   "4 RainingSquares"
    .byte   "Tyco, For Chao  "
    .byte   "Editor VMI File,"
    .byte   "Trent,          "
    .byte   "Speud, For  VMU "
    .byte   "Tool/DreamExplr,"
    .byte   "RetroOnyx, For  "
    .byte   "  Coder's Cable,"
    .byte   "Cypress,Progrmng"
    .byte   "Dude,TheCBarpsh,"
    .byte   "  And Many More."
    .byte   "And You,        "
    .byte   "    For Playing!"
    .byte   "HBD,+M.!GBRDDRAA"
    
;=======================;
; Main program
;=======================;
start:
    mov #1, candles_lit
Main_Loop:
	.cnop	0,$200		; Pad To An Even Number Of Blocks
.Get_Input    
	callf Get_Input
    ld p3
    inc candles_lit
.Draw_Candles
	P_Draw_Background_Constant Menorah_BG
    ld candles_lit
    bz .Draw_Graphics
    sub #2 
    bp acc, 7, .Draw_Graphics
.Draw_Helper_Candle
.HC_1
    bp frame_counter, 0,cHC_3 ; .Draw_Candles_12
    mov #<HelperCandle_0, candle5_spr_address
	mov #>HelperCandle_0, candle5_spr_address+1
	jmpf .Candles12_1
.HC_2
    bn frame_counter, 0, .DrHC_3
    mov #HelperCandle_1, <sprite_address
.Candles12_1
	ld candles_lit ; candles_count
	sub #1
	bz .Draw_Graphics
	sub #1
	bz .Draw_Candle1_Only
	sub #1
	bz .Candles12_Both_1
	bp frame_counter, 0, .Candles12_2
	mov #<Candles_Left_1, candles12_spr_address
	mov #>Candles_Left_1, candles12_spr_address+1
	jmpf .Candles34_1
.Candles12_2
	bn frame_Counter, 1, .Candle1_Only
	mov #<Candles_Left_2, candles12_spr_address
	mov #>Candles_Left_2, candles12_spr_address+1
    jmpf
.Draw_Candle1_Only
	bp .frame_counter, 0, Candle1_Only_2
	mov #<OneLeftCandle_1, candles12_spr_address
	mov #>OneLeftCandle_1, candles12_spr_address+1
	jmpf .Candles34_1
.Candle1_Only_2
	bp .frame_counter, 0, Candles34_1
	mov #<OneLeftCandle_2, candles12_spr_address
	mov #>OneLeftCandle_2, candles12_spr_address+1
	jmpf .Candles34_1
.Candles12_Both_1
	bp .frame)counter, 0
	mov #<Candles12Both_1, candles12_spr_address
	mov #>CandlesBoth_1, candles12_spr_address+1
	jmpf .Candles34_1
...Candles12Both_2
	bp .frame_counter, 0, .Candles34_1
	mov #<Candles12Both_2, candles12_spr_address
	mov #>Candles12Both_2, candles12_spr_address+1
.Candles34_1
	ld candles_lit
	sub #3
	bp acc, 7, .Draw_Candles34_Wicks
	mov #<OneleftCandle_1, candles34_spr_address
	mov #>OneleftCandle_2, +1
	jmpf .Draw_Candle_5
.Candles34_2
	bn Animation_Frame
	ld candles_lit ; we've only Branched here if we've already checked the Candle #, so since this is for Animation Frames only, we could Comment.
	mov <#OneLeftCandle_2, Candles34_Spr_Address
	mov #>OneLeftCandle_2, Candles34_Spr_Address
	jmpf .Draw_Candle_5
.Draw_Candles34_Wicks
	ld candles_lit
	sub #3
	bn acc, 7, .Draw_Candle_5
	mov #<Candles34_Normal, candles34_spr_address ; Or Keep The Same?
	mov #>Candles_Left_1, candles34_spr_address ; ... In That they'd Be Instantiated With this Already? Might Need To Do it Before Blit Each Frame, THough.
.Draw_Candles34_Both
	ld candles_lit
	ld frame_number ; bp
    mov #<Candles34_Both_0, candles34_Spr_Address
    mov #>Candles34_Both_1, candles34_Spr_Address+1 ; Just "Candles Both," Since Slots Can Share Graphics.
.Draw_Candles34_Both_2
	mov #<BothCandles_2, candles34_Spr_Address
	mov #> ,
.Draw_Candle_5
	ld candles_lit
    sub #5
    bn acc, 7, .Draw_Candles_67
	mov #<Candle_5/0lir=t`1, Candle5_Spr_Address
	mov #>Candle_5_Wick, Candle5_Spr_Address+1
.Draw_Candle_5_Lit_1
	bp Frame_Number, 0, Draw_Candle_5_Lit_2
	mov #<Candle_5_Lit_1, Candle5_Spr_Address
    >,+
.Draw_Candles_67
	ld candles_lit
	sub #6
	bn acc, 7, .Draw_Candles_89
.Candle6Lit+7Wicks
	;...
	sub #7 ; / *-1+
	ld candles_lit
	sub #6
	bn acc, 7, .Draw_Candle_6_Lit
	add #7
	mov #<2Wicks, Candles67_Sprite_Address ; #<CandleLeftOnly, Candles67_Sprite_Address
	mov #> CandleLeftOnly, Candles67_Sprite_Address+1 ; #>Candles67_
	jmpf .Draw_Candles_89
.Draw_Candle_6_Lit
	ld candles_lit
	sub #7
	bn acc, 7, .Candles67_Both
	mov #<Candle6_Lit, Candles67_Sprite_Address
    mov #>Candle6_Lit, Candles67_Sprite_Address+1
	jmpf .Draw_Candles_89 ;'.=
.Draw_Candle_6_Lit_2
	; bn Frame_Counter, 0, .89  ; 45
.Candles67_Both
	ld candles_lit
	sub #7
	bn acc, 7, .Draw_Candles_89
	bp frame_number, 0, .Draw_Candles_67_Both_2
	mov #<Candles67_Lir, Candles67_Sprite_Address
	mov #>Candles67_Lit, Candles67_Sprite_Address+1
.Draw_Candles_67_Both_2
	bn frame_number, 0, .Draw_Candles89
.Draw_Candles_89
    ld candles_lit
	sub #8
	bn acc, 7, . DrawCandles_89_Wicks
	mov #<Candles89_Wicks, Candles89_Sprite_Address
	mov #>Candles89_Wicks, Candles89_Sprite_Address+1
	jmpf .Draw_Graphics
.Candle_8_Lit
	ld candles_lit
	sub #9
	bn acc, 7, .Draw_Candles_89_Both
	mov #<Candle8_Lit, Candles89_Sprite_Address
	mov #>Candle8_Lit, Candles89_Sprite_Address+1
	jmpf .Draw_Graphics
.Candle8_Lit_2
	; ...
	bn Frame_Number, 0, .Candles89_Both ; 2031
	mov #<>LeftCandle_2, Candles89_Sprite_Address ; (+1)
	mov #>LeftCandleLit_2, Candles89+Sprite_Address+1
	jmpf .Draw_Graphics
.Candles_89_Both
	ld candles_lit
	sub #9
	bnz .Draw_Graphics
	bp frame_number, 0, .Candles89_Both_2
	mov #<Candles_BothLit_1, Candles89_Sprite_Address
	mov #>Candles_BothLit_1, Candles89_Sprite_Address
.Candles_89_Both_2
    ; bp frame_number, 0... , .Draw_Gtaphics
	mov #<Candles_BothLit_2, Canldes89_Sprite_Address
	mov #>Candles_BothLit_2, Candles89_Sprite_Address+1
.Draw_Graphics
	mov #8, b
	mov #8, c
	P_Draw_Sprite candles12_spr_address, b, c
	mov #16, b
	P_Draw_Sprite candles34_spr_address, b, c ; P_Draw..... "" "" ; Check If C Remains After Call To Kresna's P_Draw, Meaning That Candles 1&2 + Candles 3&4 Make it in the Blit.
	mov #24, b
	; Move C,D,R Up For Candle #5.
	P_Draw_Sprite candle5_spr_address, b, c 
	mov #32, b
	mov #8, c ; Also, Move C Back.
	P_Draw_Sprite candles67_spr_address, b, c
	mov #40, b 
	P_Draw_Sprite candles_89_spr_address, b, c
	P_Blit_Screen ; jmpf Back To Main Loop?
	inc Frame_Counter
	jmpf Main_Oop ; ?
