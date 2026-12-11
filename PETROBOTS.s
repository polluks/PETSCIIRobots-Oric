; da65 V2.19 - Git d8a486acd
; Created:    2026-12-11 11:55:31
; Input file: PETROBOTS.COM
; Page:       1


        .setcpu "6502"

L0000           := $0000
L0003           := $0003
L0018           := $0018
L0020           := $0020
L0021           := $0021
TILE            := $0023                        ; The tile number to be plotted
TEMP_X          := $0024                        ; Temporarily used for loops
TEMP_Y          := $0025                        ; Temporarily used for loops
MAP_X           := $0026                        ; Current X location on map
MAP_Y           := $0027                        ; Current Y location on map
MAP_WINDOW_X    := $0028                        ; Top left location of what is displayed in map window
MAP_WINDOW_Y    := $0029                        ; Top left location of what is displayed in map window
DECNUM          := $002A                        ; a decimal number to be displayed onscreen as 3 digits.
ATTRIB          := $002B                        ; Tile attribute value
UNIT            := $002C                        ; Current unit being processed
TEMP_A          := $002D                        ; used within some routines
TEMP_B          := $002E                        ; used within some routines
TEMP_C          := $002F                        ; used within some routines
TEMP_D          := $0030                        ; used within some routines
CURSOR_X        := $0031                        ; For on-screen cursor
CURSOR_Y        := $0032                        ; For on-screen cursor
CURSOR_ON       := $0033                        ; Is cursor active or not? 1=yes 0=no
REDRAW_WINDOW   := $0034                        ; 1=yes 0=no
MOVE_RESULT     := $0035                        ; 1=Move request success, 0=fail.
UNIT_FIND       := $0036                        ; 255=no unit present.
MOVE_TYPE       := $0037                        ; %00000001=WALK %00000010=HOVER
PRECALC_COUNT   := $0039                        ; part of screen draw routine
CUR_PATTERN_L   := $003A                        ; stores the memory location of the current
CUR_PATTERN_H   := $003B                        ; musical pattern being played.
L0045           := $0045
L00BD           := $00BD
STATUS          := $026A
KEYBUF          := $02DF
VIA_PRB         := $0300                        ; Port Register B
VIA_PRA         := $0301                        ; Port Register A
VIA_DDRB        := $0302                        ; Data Direction Register B
VIA_DDRA        := $0303                        ; Data Direction Register A
VIA_T1          := $0304                        ; Timer 1
VIA_T1L         := $0306                        ; Timer 1 Latch
VIA_T2          := $0308                        ; Timer 2
VIA_SR          := $030A                        ; Shift Register
VIA_ACR         := $030B                        ; Auxiliary Control Register
VIA_PCR         := $030C                        ; Peripheral Control Register
VIA_IFR         := $030D                        ; Interrupt Flags Register
VIA_IER         := $030E                        ; Interrupt Enable Register
VIA_PRA2        := $030F                        ; Port Register A without handshaking
FDC_CMD         := $0310                        ; FDC command / status register
FDC_TRK         := $0311                        ; FDC track register
FDC_SEC         := $0312                        ; FDC sector register
FDC_DATA        := $0313                        ; FDC data register
FDC_CTRL        := $0314                        ; FDC control register
FDC_DRQ         := $0318                        ; FDC DRQ status
ACIA_DATA       := $031C
ACIA_STATUS     := $031D
ACIA_CMD        := $031E                        ; Command register
ACIA_CTRL       := $031F                        ; Control register
L0320           := $0320
BASIC           := $0401                        ; unused
INIT_GAME       := $043C
TILENAME        := $0478
MAPNAME         := $0483
SNDNAME         := $048A                        ; unused
LOADMSG1        := $0492
LOADMSG2        := $04A3                        ; unused
KEYS            := $04B3
AMMO_PISTOL     := $04B4
AMMO_PLASMA     := $04B5
INV_BOMBS       := $04B6
INV_EMP         := $04B7
INV_MEDKIT      := $04B8
INV_MAGNET      := $04B9
SELECTED_WEAPON := $04BA
SELECTED_ITEM   := $04BB
SELECT_TIMEOUT  := $04BC
ANIMATE         := $04BD
BIG_EXP_ACT     := $04BE
MAGNET_ACT      := $04BF
PLASMA_ACT      := $04C0
RANDOM          := $04C1
BORDER          := $04C2
SCREEN_SHAKE    := $04C3
CONTROL         := $04C4
BASICROM        := $04C5
INTRO_MESSAGE   := $04C6
L04F2           := $04F2
MSG_CANTMOVE    := $050C
MSG_BLOCKED     := $051D
MSG_SEARCHING   := $0526
MSG_NOTFOUND    := $0530
MSG_FOUNDKEY    := $0544
MSG_FOUNDGUN    := $055A
MSG_FOUNDEMP    := $056E
L0585           := $0585
MSG_FOUNDBOMB   := $0587
MSG_FOUNDPLAS   := $059D
MSG_FOUNDMED    := $05B5
MSG_FOUNDMAG    := $05C9
MSG_MUCHBET     := $05DD
MSG_EMPUSED     := $05F0
MSG_TERMINATED  := $061C
L0629           := $0629
MSG_TRANS1      := $062F
MSG_ELEVATOR    := $0669
MSG_LEVELS      := $069C
MSG_PAUSED      := $06B5
MSG_MUSICON     := $06D2
MSG_MUSICOFF    := $06DC
SELECTED_MAP    := $06E7
MAP_NAMES       := $06E8
TEMPO_TIMER     := $07C8
TEMPO           := $07C9
DATA_LINE       := $07CA
ARP_MODE        := $07CB
CHORD_ROOT      := $07CC
MUSIC_ON        := $07CD
SOUND_EFFECT    := $07CE
DETECT_ROM_VERSION:= $07CF
DET0            := $07E8
DET1            := $07EA
DET2            := $07F8
DETECTMSG       := $07F9
DESTRUCT_PATH   := $5000                        ; Destruct path array (256 bytes)
L5049           := $5049
L5053           := $5053
L5055           := $5055
TILE_ATTRIB     := $5100                        ; Tile attrib array (256 bytes)
TILE_DATA_TL    := $5200                        ; Tile character top-left (256 bytes)
L5220           := $5220
L5241           := $5241
L5242           := $5242
L524F           := $524F
TILE_DATA_TM    := $5300                        ; Tile character top-middle (256 bytes)
L5345           := $5345
L5355           := $5355
TILE_DATA_TR    := $5400                        ; Tile character top-right (256 bytes)
L5449           := $5449
L5453           := $5453
TILE_DATA_ML    := $5500                        ; Tile character middle-left (256 bytes)
L5544           := $5544
L5546           := $5546
L554D           := $554D
TILE_DATA_MM    := $5600                        ; Tile character middle-middle (256 bytes)
L5645           := $5645
TILE_DATA_MR    := $5700                        ; Tile character middle-right (256 bytes)
L5753           := $5753
TILE_DATA_BL    := $5800                        ; Tile character bottom-left (256 bytes)
TILE_DATA_BM    := $5900                        ; Tile character bottom-middle (256 bytes)
L5942           := $5942
TILE_DATA_BR    := $5A00                        ; Tile character bottom-right (256 bytes)
UNIT_TIMER_A    := $5B00                        ; Primary timer for units (64 bytes)
UNIT_TIMER_B    := $5B40                        ; Secondary timer for units (64 bytes)
UNIT_TILE       := $5B80                        ; Current tile assigned to unit (32 bytes)
EXP_BUFFER      := $5C00                        ; Explosion Buffer (16 bytes)
MAP_PRECALC     := $5C10                        ; Stores pre-calculated objects for map window (77 bytes)
SNES_B          := $5C5D
SNES_Y          := $5C5E                        ; unused
SNES_SELECT     := $5C5F
SNES_START      := $5C60                        ; unused
SNES_UP         := $5C61
SNES_DOWN       := $5C62
SNES_LEFT       := $5C63
SNES_RIGHT      := $5C64
SNES_A          := $5C65                        ; unused
SNES_X          := $5C66                        ; unused
SNES_BACK_L     := $5C67                        ; unused
SNES_BACK_R     := $5C68                        ; unused
LAST_B          := $5C69
LAST_Y          := $5C6A                        ; unused
LAST_SELECT     := $5C6B                        ; unused
LAST_START      := $5C6C                        ; unused
LAST_UP         := $5C6D                        ; unused
LAST_DOWN       := $5C6E                        ; unused
LAST_LEFT       := $5C6F                        ; unused
LAST_RIGHT      := $5C70                        ; unused
LAST_A          := $5C71                        ; unused
LAST_X          := $5C72                        ; unused
LAST_BACK_L     := $5C73                        ; unused
LAST_BACK_R     := $5C74                        ; unused
NEW_B           := $5C75
NEW_Y           := $5C76
NEW_SELECT      := $5C77                        ; unused
NEW_START       := $5C78
NEW_UP          := $5C79
NEW_DOWN        := $5C7A
NEW_LEFT        := $5C7B
NEW_RIGHT       := $5C7C
NEW_A           := $5C7D
NEW_X           := $5C7E
NEW_BACK_L      := $5C7F
NEW_BACK_R      := $5C80
KEY_MOVE_UP     := $5C81
KEY_MOVE_DOWN   := $5C82
KEY_MOVE_LEFT   := $5C83
KEY_MOVE_RIGHT  := $5C84
KEY_FIRE_UP     := $5C85
KEY_FIRE_DOWN   := $5C86
KEY_FIRE_LEFT   := $5C87
KEY_FIRE_RIGHT  := $5C88
KEY_CYCLE_WEAPONS:= $5C89
KEY_CYCLE_ITEMS := $5C8A
KEY_USE         := $5C8B
KEY_SEARCH      := $5C8C
KEY_MOVE        := $5C8D
UNIT_TYPE       := $5D00                        ; Unit type 0=none (64 bytes)
L5D0B           := $5D0B
UNIT_LOC_X      := $5D40                        ; Unit X location (64 bytes)
UNIT_LOC_Y      := $5D80                        ; Unit X location (64 bytes)
UNIT_A          := $5DC0
UNIT_B          := $5E00
UNIT_C          := $5E40
UNIT_D          := $5E80
UNIT_HEALTH     := $5EC0                        ; Unit health (0 to 11) (64 bytes)
MAP             := $6000                        ; Location of MAP (8K)
L6027           := $6027
L7048           := $7048
L9000           := $9000
L9773           := $9773
HIRES_SCREEN    := $A000                        ; HIRES screen memory base
LAD27           := $AD27
SCREEN          := $BB80
GETLINE         := $C592
LDFF9           := $DFF9
LE4A8           := $E4A8
LE804           := $E804
LEB78           := $EB78
TEXT            := $EC21
HIRES           := $EC33
LEE20           := $EE20
CURSET          := $F0C8
CURMOV          := $F0FD
DRAW            := $F110
CHAR            := $F12D
POINT           := $F1C8
PAPER           := $F204
INK             := $F210
LF4D0           := $F4D0
PRINT           := $F77C
PING1           := $FA85
SHOOT1          := $FA9B
PING            := $FA9F
EXPLODE1        := $FAB1
SHOOT           := $FAB5
ZAP1            := $FAC7
EXPLODE         := $FACB
ZAP             := $FAE1
TICK1           := $FAFA
TOCK1           := $FB10
TICK            := $FB14
TOCK            := $FB2A
        jsr     L0867
        jsr     L43BE
        jsr     L43CA
        jsr     L0BCB
        jsr     L43D0
DISPLAY_LOAD_MESSAGE1:
        .byte   $20
L0810:  .byte   $DC
DLM1:   .byte   $43
        jsr     L3E9C
        jsr     L3EA8
        jsr     L08E3
        .byte   $20
        pha
DISPLAY_LOAD_MESSAGE2:
        .byte   $0D
        .byte   $4C
DLM2:   ldx     #$09
        lda     #$00
        sta     L45F3
        jsr     L2871
        jsr     L176D
        .byte   $20
DLM3:   cpy     #$3E
        jsr     L3EAE
        jsr     L176D
        jsr     L28A4
LOAD_MSG2:
        jsr     L237E
        jsr     L17FD
        jsr     L2414
        jsr     L26A1
SETUP_INTERRUPT:
        jsr     L25EA
        lda     #$01
        sta     UNIT_TYPE
        lda     #$F3
        sta     UNIT_TILE
        lda     #$01
        sta     L1DD2
        jsr     L1C6C
        jsr     L094C
        .byte   $20
; unused
IRQ20:  ldy     $A923,x
        asl     L4B8D,x
        ora     #$4C
        .byte   $47
        .byte   $0F
L0867:  lda     #$0A
        sta     STATUS
        lda     CURSOR_X
        cmp     #$28
        bne     IRQ31
        lda     #$06
        .byte   $8D
IRQ1:   lsr     $A902
        .byte   $03
        sta     $024F
        lda     $E87B
IRQ30:  cmp     #$AD
        bne     L0888
        lda     #$01
        sta     L455E
L0888:  rts

IRQ31:  lda     #$05
        .byte   $8D
BGTIMER1:
        .byte   $BD
BGTIMER2:
        php
KEYTIMER:
        .byte   $A9
UPDATE_GAME_CLOCK:
        sbc     #$8D
        ldx     $A908,y
        .byte   $3F
        sta     L08C1
        lda     #$F7
        sta     L08C2
        lda     #$6C
        sta     L08DA
        lda     #$FA
        sta     L08DB
        lda     #$49
        sta     L08DF
        lda     #$00
        sta     L08E0
        lda     #$28
        sta     L08E1
        lda     #$02
        sta     L08E2
        rts

L08BC:  jsr     LEB78
        rts

        .byte   $20
L08C1:  .byte   $7C
L08C2:  .byte   $F7
        rts

L08C4:  lda     CURSOR_X
        cmp     #$28
        .byte   $D0
UGC5:   .byte   $04
HOURS:  .byte   $20
MINUTES:.byte   $5B
SECONDS:inx
CYCLES: rts

CLOCK_ACTIVE:
        .byte   $20
SNES_CONTROLER_READ:
        dex
        .byte   $E6
SNCL:   jsr     LE4A8
        jsr     LE804
        rts

        rts

L08D9:  .byte   $20
L08DA:  .byte   $86
L08DB:  .byte   $FA
        rts

        .byte   $7F
        .byte   $02
L08DF:  .byte   $93
L08E0:  .byte   $02
L08E1:  .byte   $44
L08E2:  .byte   $02
L08E3:  sei
        lda     L08E1
        .byte   $85
SRLOOP: cpy     #$AD
        .byte   $E2
        php
        sta     $C1
        ldy     #$01
        lda     ($C0),y
        sta     L0947
        iny
SRL1:   lda     ($C0),y
SRL5:   sta     L0948
        ldy     #$01
        lda     #$08
        sta     ($C0),y
        lda     #$09
        iny
        sta     ($C0),y
        cli
        rts

        pha
        txa
        pha
        tya
SRL09:  pha
        lda     L48F4
        beq     L0915
        jsr     L5D0B
L0915:  jsr     L3BB2
        jsr     L0962
        jsr     L19BF
        lda     #$01
        sta     L0949
        lda     L094A
SRL10:  cmp     #$00
        beq     L092D
        .byte   $CE
        lsr     a
CLEAR_SNES_PAD:
        .byte   $09
L092D:  lda     L094B
        cmp     #$00
        beq     L0937
        dec     L094B
L0937:  lda     L45F2
        cmp     #$00
        beq     L0941
        dec     L45F2
L0941:  pla
        tay
        pla
        tax
        pla
        .byte   $4C
L0947:  brk
L0948:  brk
L0949:  brk
L094A:  brk
L094B:  brk
L094C:  .byte   $A9
SET_INITIAL_TIMERS:
        ora     ($8D,x)
        lda     ($09,x)
        ldx     #$01
L0953:  txa
SIT1:   sta     UNIT_TIMER_A,x
        lda     #$00
        sta     UNIT_TIMER_B,x
        inx
        cpx     #$30
        bne     L0953
        rts

L0962:  .byte   $AD
; unused
MG0A:   lda     ($09,x)
        cmp     #$01
        bne     L099C
        inc     L09A0
        lda     L09A0
        cmp     #$64
        bne     L099C
MG00:   lda     #$00
        sta     L09A0
        inc     L099F
        .byte   $AD
        .byte   $9F
KY01:   ora     #$C9
        .byte   $3C
        bne     L099C
        lda     #$00
        sta     L099F
        inc     MG02
        .byte   $AD
        .byte   $9E
; unused
MG01:   ora     #$C9
        .byte   $3C
        .byte   $D0
MG01A:  .byte   $0B
        lda     #$00
        sta     L099F
        sta     MG02
        inc     L099D
L099C:  rts

L099D:  brk
MG02:   brk
L099F:  brk
L09A0:  brk
L09A1:  brk
MG02A:  jsr     L0C16
        jsr     L0DE5
        jsr     L0E24
        jsr     L3B69
        .byte   $20
        .byte   $19
MG03:   asl     a
        lda     #$00
        .byte   $8D
MG03A:  adc     $0E,x
        jsr     L0DB2
        jsr     L23F4
        lda     #$0A
        sta     L094A
L09C1:  .byte   $AD
MG04:   lsr     a
        ora     #$C9
        brk
MG04A:  bne     L09CB
        jsr     L0A5E
L09CB:  jsr     L08BC
        cmp     #$00
        beq     L09C1
        cmp     #$0A
MG05:   bne     L09DC
        jsr     L0A47
        jmp     L09C1

L09DC:  cmp     #$0B
        bne     L09E6
        .byte   $20
        .byte   $30
MG06:   asl     a
        jmp     L09C1

L09E6:  cmp     #$20
        bne     L09ED
        jmp     L0B79

L09ED:  cmp     KEY_MOVE_UP
MG07:   bne     L09F8
        jsr     L0A30
        jmp     L09C1

L09F8:  cmp     KEY_MOVE_DOWN
        bne     L0A03
        .byte   $20
MG08:   .byte   $47
        asl     a
        jmp     L09C1

L0A03:  cmp     #$0D
        bne     L0A0F
        lda     #$0F
        jsr     L3BC8
MG09:   .byte   $4C
L0A0D:  .byte   $79
        .byte   $0B
L0A0F:  cmp     #$4D
        bne     L0A16
        jsr     L3B92
L0A16:  jmp     L09C1

L0A19:  .byte   $A9
MG10:   .byte   $C2
        sta     $04
        lda     #$45
        sta     $05
        .byte   $20
MG11:   iny
        .byte   $23
        lda     #$D6
        sta     $04
        lda     #$45
MG12:   sta     $05
        jsr     L23C8
        rts

L0A30:  .byte   $AD
        .byte   $75
MG13:   asl     a:$C9
        bne     L0A38
        rts

L0A38:  .byte   $20
        .byte   $B2
MG14:   ora     $75CE
        asl     $B220
        ora     L0FA9
        jsr     L3BC8
        rts

L0A47:  lda     L0E75
MG15:   cmp     #$03
        bne     L0A4F
        rts

L0A4F:  jsr     L0DB2
        inc     L0E75
        jsr     L0DB2
        lda     #$0F
MG16:   jsr     L3BC8
        rts

L0A5E:  ldx     L0B78
        ldy     #$00
L0A63:  lda     L0A78,x
        sta     $BFB9,y
        inx
MG17:   iny
        cpy     #$27
        bne     L0A63
        inc     L0B78
        lda     #$0A
        sta     L094A
        rts

L0A78:  eor     ($54,x)
MG18:   .byte   $54
        eor     ($43,x)
        .byte   $4B
        jsr     L464F
MG19:   jsr     L4854
        eor     L0020
        bvc     L0ACD
        .byte   $54
        .byte   $53
        .byte   $43
MG20:   eor     #$49
        jsr     L4F52
        .byte   $42
        .byte   $4F
        .byte   $54
        .byte   $53
        jsr     L4544
        .byte   $56
MG21:   eor     $4C
        .byte   $4F
        bvc     L0AE2
        .byte   $44
        .byte   $20
MG22:   .byte   $42
        .byte   $59
        .byte   $20
SC01:   .byte   $44
        eor     ($56,x)
        eor     #$44
        .byte   $20
        .byte   $4D
L0AA9:  eor     $52,x
        .byte   $52
        eor     ($59,x)
        .byte   $20
SC02:   .byte   $32
        bmi     L0AE4
        bmi     L0AD4
        .byte   $5C
        jsr     L524F
        eor     #$43
        jsr     L4F50
        .byte   $52
        .byte   $54
        jsr     L5942
        jsr     L5544
        .byte   $53
        eor     ($4E,x)
        jsr     L5453
        .byte   $52
; unused
SC05:   .byte   $41
L0ACD:  .byte   $4B
        jmp     L4120

        lsr     L2044
L0AD4:  .byte   $53
        eor     #$4D
        .byte   $4F
        lsr     L4C20
        eor     $43,x
        eor     L0020
        .byte   $5C
        .byte   $20
        .byte   $41
L0AE2:  .byte   $52
        .byte   $52
L0AE4:  .byte   $4F
SC06:   .byte   $57
        .byte   $53
        jsr     L5055
        jsr     L4E41
        .byte   $44
        jsr     L4F44
        .byte   $57
        .byte   $4E
SC10:   jsr     RMO1
        .byte   $53
        bvc     L0B3A
        .byte   $43
        eor     L0020
        .byte   $54
        .byte   $4F
        jsr     L4843
        eor     ($4E,x)
        .byte   $47
        eor     L0020
        .byte   $5C
        .byte   $20
SC20:   eor     L4320
        pha
        eor     ($4E,x)
        .byte   $47
        eor     L0020
        .byte   $54
        eor     $4E,x
        eor     L0020
        .byte   $5C
        jsr     L4E49
        jsr     L4147
SC30:   eor     L2045
        .byte   $43
        .byte   $54
        .byte   $52
        jmp     L4C20

        jsr     L4F46
        .byte   $52
        jsr     L414D
        bvc     L0B4F
        .byte   $5C
        .byte   $20
        .byte   $53
SC35:   eor     ($55),y
        eor     ($52,x)
        .byte   $45
SC40:   jsr     L5242
L0B3A:  eor     ($43,x)
        .byte   $4B
        eor     $54
        .byte   $53
        jsr     L5753
        eor     #$54
        .byte   $43
SC45:   pha
        jsr     L4557
        eor     ($50,x)
        .byte   $4F
        .byte   $4E
        .byte   $53
L0B4F:  jsr     L4E41
        .byte   $44
        .byte   $20
        .byte   $49
SC50:   .byte   $54
        eor     $4D
        .byte   $53
        jsr     RMO1
        eor     L4D20
        .byte   $4F
        lsr     L0045,x
        .byte   $20
        .byte   $5C
SC55:   jsr     L205A
        .byte   $53
        eor     $41
        .byte   $52
        .byte   $43
        pha
        jsr     L2E2E
        rol     L2E2E
SC60:   rol     L2E2E
        .byte   $2E
        .byte   $20
L0B78:  brk
L0B79:  lda     L0E75
        cmp     #$00
        bne     L0B8F
        jsr     L0DB2
        jsr     L0BEE
        .byte   $20
SC62:   adc     ($0C),y
        .byte   $20
SC63:   pha
        ora     L214C
        php
L0B8F:  cmp     #$02
        bne     L0BAD
        .byte   $EE
SC65:   .byte   $7A
        asl     $7AAD
        asl     $03C9
        bne     L0BA2
        lda     #$00
        sta     L0E7A
L0BA2:  jsr     L0E24
        lda     #$0F
        .byte   $20
SC67:   iny
        .byte   $3B
        .byte   $4C
SC68:   cmp     ($09,x)
L0BAD:  cmp     #$01
        bne     L0BBC
        lda     #$0F
        .byte   $20
        iny
SC70:   .byte   $3B
        jsr     L0D01
        jmp     L09C1

L0BBC:  cmp     #$03
        bne     L0BC8
        jsr     L0D14
        lda     #$0F
        jsr     L3BC8
L0BC8:  .byte   $4C
SC75:   cmp     ($09,x)
L0BCB:  lda     #$01
        sta     $021F
        lda     #$1E
        .byte   $8D
SC80:   .byte   $DF
        .byte   $BF
        jsr     L0BEE
        ldx     #$78
        lda     #$20
L0BDC:  sta     $BF68,x
        dex
SC81:   bne     L0BDC
        lda     #$02
        sta     $BF68
SC82:   sta     $BF90
AFTER_MOVE_SNES:
        sta     $BFB8
        rts

L0BEE:  lda     #$00
L0BF0:  sta     $02
        lda     #$A0
        sta     L0003
AMS01:  ldx     #$28
        ldy     #$00
L0BFA:  lda     #$40
        sta     ($02),y
        iny
        cpy     #$C8
        bne     L0BFA
        lda     $02
        clc
        adc     #$C8
        sta     $02
AMS02:  lda     L0003
        adc     #$00
        sta     L0003
        ldy     #$00
        dex
        bne     L0BFA
        rts

L0C16:  lda     #$00
        sta     $04
        sta     L0C4E
AMS03:  lda     #$80
        .byte   $85
TOGGLE_MUSIC:
        ora     $A9
        ldy     #$8D
        .byte   $4F
        .byte   $0C
        ldy     #$00
L0C28:  lda     ($04),y
        bpl     L0C43
        and     #$7F
        sta     L0C70
        iny
        bne     L0C36
        inc     $05
L0C36:  lda     ($04),y
        iny
        bne     L0C3D
        inc     $05
L0C3D:  .byte   $AE
TGMUS1: bvs     L0C4C
        jmp     L0C4D

L0C43:  ldx     #$01
        iny
        bne     L0C4A
        inc     $05
L0C4A:  .byte   $4C
        .byte   $4D
L0C4C:  .byte   $0C
L0C4D:  .byte   $8D
L0C4E:  brk
L0C4F:  ldy     #$EE
        .byte   $4E
START_IN_GAME_MUSIC:
        .byte   $0C
        bne     L0C58
        inc     L0C4F
L0C58:  dex
        bne     L0C4D
        lda     L0C4F
        cmp     #$BF
        beq     L0C65
        jmp     L0C28

L0C65:  lda     L0C4E
        cmp     #$40
        bne     L0C6D
        rts

L0C6D:  jmp     L0C28

L0C70:  brk
L0C71:  lda     #$1A
SIGM1:  sta     $BFDF
        jsr     L0C7F
        lda     #$00
        sta     $021F
        rts

L0C7F:  lda     #$00
        sta     $04
        sta     $06
        lda     #$98
        sta     $05
        lda     #$B4
        sta     $07
        ldx     #$08
LEVEL_MUSIC:
        ldy     #$00
L0C91:  lda     ($04),y
        sta     ($06),y
        iny
        bne     L0C91
        inc     $05
        inc     $07
        dex
CHEATER:bne     L0C91
        rts

L0CA0:  pha
        and     #$7F
        sta     $06
        pla
        and     #$80
        sta     L0D00
        sty     L0CFF
        lda     #$00
        sta     $07
        asl     $06
        rol     $07
        asl     $06
        rol     $07
        asl     $06
        rol     $07
        lda     #$98
        clc
        adc     $07
        sta     $07
        lda     $02
        .byte   $8D
PAUSE_GAME:
        sbc     $A50C,x
        .byte   $03
        sta     L0CFE
        ldy     #$00
L0CD1:  lda     ($06),y
        ora     #$40
        ora     L0D00
        sta     ($02),y
        lda     $02
        clc
        adc     #$27
        sta     $02
        bcc     PG0
        inc     L0003
PG0:    iny
        cpy     #$08
        bne     L0CD1
        lda     L0CFD
        clc
        .byte   $69
PG1:    ora     ($85,x)
        .byte   $02
        lda     L0CFE
        adc     #$00
        sta     L0003
        ldy     L0CFF
        rts

L0CFD:  brk
L0CFE:  brk
L0CFF:  brk
L0D00:  brk
L0D01:  inc     L4823
        .byte   $AD
PG5:    .byte   $23
        pha
        cmp     #$0D
        bne     L0D10
        lda     #$00
        sta     L4823
L0D10:  jsr     L0DE5
        rts

L0D14:  lda     #$CB
        sta     $02
        lda     #$A5
        sta     L0003
        lda     #$00
PG6:    sta     L3B5B
        inc     L45F4
        lda     L45F4
        cmp     #$02
        bne     L0D30
CLEAR_KEY_BUFFER:
        lda     #$00
        sta     L45F4
L0D30:  ldy     L45F4
        lda     L0E99,y
USE_ITEM:
        tay
        ldx     #$00
L0D39:  lda     L0E7B,y
        ora     #$80
UI01:   jsr     L0CA0
        inx
        iny
        cpx     #$0A
        bne     L0D39
        rts

UI02:   lda     L45F4
        cmp     #$01
        bne     L0D53
UI03:   jsr     L0D61
        rts

L0D53:  ldy     #$00
L0D55:  .byte   $B9
UI04:   .byte   $5C
        .byte   $3B
        sta     KEY_MOVE_UP,y
        iny
        .byte   $C0
UI05:   .byte   $0D
USE_BOMB:
        bne     L0D55
        rts

L0D61:  lda     L3B5B
        cmp     #$00
        beq     BM30
        rts

BM30:   jsr     L18D5
        jsr     L1902
        lda     #$E3
        .byte   $85
BM3A:   .byte   $04
        lda     #$49
BM31:   sta     $05
BOMB1:  jsr     L1954
        lda     #$00
        sta     $C0
        lda     #$BC
        sta     L0003
        lda     #$D3
BOMB2:  sta     $02
L0D86:  jsr     L08BC
        cmp     #$00
        beq     L0D86
        ldy     $C0
        sta     KEY_MOVE_UP,y
        sta     L00BD
        jsr     L2735
        lda     $02
        clc
        adc     #$28
        sta     $02
        lda     L0003
        adc     #$00
        sta     L0003
        inc     $C0
        lda     $C0
        cmp     #$0D
        bne     L0D86
        lda     #$01
        sta     L3B5B
        rts

L0DB2:  ldy     L0E75
        .byte   $B9
        .byte   $E1
USE_MAGNET:
        ora     $0285
        lda     L0DDD,y
        sta     L0003
MG32:   ldx     #$08
L0DC1:  ldy     #$00
L0DC3:  lda     ($02),y
        eor     #$80
        sta     ($02),y
        iny
MG31:   cpy     #$0A
MAG1:   bne     L0DC3
        lda     $02
        clc
        adc     #$28
        sta     $02
        bcc     MAG2
        inc     L0003
MAG2:   dex
        bne     L0DC1
        rts

L0DDD:  ldx     #$A3
        ldy     $A5
        .byte   $0B
        .byte   $4B
        .byte   $8B
        .byte   $CB
L0DE5:  jsr     L0DFB
        lda     #$AA
        sta     L0003
        lda     #$2B
        sta     $02
L0DF0:  lda     ($04),y
        jsr     L0CA0
        iny
        cpy     #$10
        bne     L0DF0
        rts

L0DFB:  lda     L4823
        sta     $04
        lda     #$00
        sta     $05
        asl     $04
        rol     $05
        asl     $04
        rol     $05
        asl     $04
        rol     $05
        .byte   $06
BOMB_MAGNET_COMMON1:
        .byte   $04
        rol     $05
        lda     $04
        clc
        adc     #$24
        sta     $04
        lda     $05
        adc     #$48
        sta     $05
        ldy     #$00
        rts

L0E24:  lda     #$74
        sta     $02
        lda     #$AC
        sta     L0003
        lda     #$9F
        sta     $04
        lda     #$0E
        sta     $05
        ldy     L0E7A
        lda     L0E9C,y
BOMB_MAGNET_COMMON2:
        clc
        adc     $04
        sta     $04
        lda     $05
        adc     #$00
        sta     $05
        ldx     #$0E
        ldy     #$00
L0E49:  lda     ($04),y
USE_EMP:ora     #$40
        sta     ($02),y
        iny
        lda     ($04),y
        ora     #$40
        sta     ($02),y
        iny
        lda     ($04),y
        ora     #$40
        sta     ($02),y
        iny
        .byte   $B1
EMP1:   .byte   $04
        ora     #$40
        sta     ($02),y
        iny
        lda     $02
        clc
        adc     #$24
        sta     $02
        bcc     L0E70
        inc     L0003
L0E70:  dex
        bne     L0E49
        rts

        brk
L0E75:  brk
        .byte   $54
        .byte   $7C
        ldy     $CC
L0E7A:  .byte   $01
L0E7B:  .byte   $4B
        eor     $59
        .byte   $42
        .byte   $4F
        eor     ($52,x)
        .byte   $44
        jsr     L4320
        eor     $53,x
        .byte   $54
        .byte   $4F
        eor     L4B20
        eor     $59
        .byte   $53
        lsr     L5345
        jsr     L4150
        .byte   $44
        .byte   $20
        .byte   $20
L0E99:  brk
        asl     a
        .byte   $14
L0E9C:  brk
        sec
        bvs     L0EA0
L0EA0:  asl     a:$1C
        ora     ($3E,x)
        .byte   $1F
        jsr     L300F
        .byte   $03
        .byte   $3C
        asl     a:L0000
        .byte   $1C
        brk
        brk
        brk
EMP5:   brk
        .byte   $03
        sec
        .byte   $07
        bmi     L0EBC
        .byte   $04
        php
        php
        .byte   $09
L0EBC:  .byte   $32
        .byte   $13
        bit     $0B
        .byte   $3A
        .byte   $17
        .byte   $34
        .byte   $0B
        .byte   $3A
        .byte   $17
        .byte   $34
        .byte   $0B
USE_MEDKIT:
        .byte   $3A
        .byte   $17
        .byte   $34
        ora     #$32
        .byte   $13
        bit     $04
UMK1:   .byte   $04
        php
        php
        .byte   $03
        sec
        .byte   $07
        bmi     L0EE7
        rol     L3C1F,x
        .byte   $0F
        rol     L3C1F,x
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
L0EE7:  brk
        brk
        brk
        brk
        .byte   $03
        sec
        .byte   $07
        bmi     L0EF4
        .byte   $04
UMK2:   php
        php
        .byte   $09
L0EF4:  .byte   $32
        .byte   $13
        bit     $0B
        .byte   $3A
        .byte   $17
        .byte   $34
        .byte   $0B
        .byte   $3A
        .byte   $17
        .byte   $34
        .byte   $0B
UMK3:   .byte   $3A
        .byte   $17
        .byte   $34
L0F03:  ora     #$32
        .byte   $13
        bit     $04
        .byte   $04
        php
        php
        .byte   $03
        sec
        .byte   $07
        bmi     L0F16
        brk
        brk
        clc
        .byte   $07
        brk
        brk
L0F16:  sec
FIRE_UP:.byte   $03
        jsr     L3001
        ora     (TEMP_D,x)
        .byte   $03
        .byte   $20
FRU0:   brk
        sec
        .byte   $07
        brk
        .byte   $03
        .byte   $3C
        .byte   $0F
FRU1:   bmi     L0F2C
        .byte   $0E
FIRE_UP_PISTOL:
        .byte   $1C
        php
        php
L0F2C:  rol     $041F,x
        ora     #$3E
FU00:   .byte   $1F
        .byte   $24
FU01:   ora     #$3E
        .byte   $1F
        bit     $09
        .byte   $3C
        .byte   $0F
        bit     $08
        .byte   $3C
        .byte   $0F
        .byte   $04
        .byte   $04
FU02:   php
        .byte   $04
        php
        .byte   $03
        bmi     L0F49
        .byte   $30
L0F47:  .byte   $20
        .byte   $14
L0F49:  .byte   $1B
        jsr     L27E5
        lda     UNIT_TYPE
        cmp     #$01
        beq     FIRE_UP_PLASMA
        jmp     L15B6

FIRE_UP_PLASMA:
        lda     L45F4
        cmp     #$02
        bne     L0F5E
L0F5E:  jsr     L08BC
        cmp     #$00
        beq     L0F47
        ldx     #$05
        .byte   $8E
L0F68:  .byte   $4B
        ora     #$C9
        .byte   $1D
FUP3:   .byte   $D0
FUP0:   .byte   $13
L0F6E:  .byte   $A9
FUP1:   ora     ($8D,x)
        .byte   $D2
        ora     a:$A9,x
        sta     $BF
        lda     #$01
        sta     $CA
        .byte   $20
FUP2:   ora     L4C3A
        .byte   $89
        ora     $C9,x
        sta     L13D0,x
L0F85:  lda     #$04
        sta     L1DD2
        lda     #$00
        sta     $BF
        lda     #$01
        sta     $CA
        jsr     L3A45
        .byte   $4C
FIRE_DOWN:
        .byte   $89
        ora     $C9,x
        ora     ($D0),y
        .byte   $13
L0F9C:  lda     #$02
FRD0:   sta     L1DD2
        lda     #$00
        sta     $BF
FRD1:   lda     #$01
        .byte   $85
FIRE_DOWN_PISTOL:
        dex
L0FA9:  jsr     L3A7D
        jmp     L1589

        .byte   $C9
FD00:   sta     ($D0),y
FD01:   .byte   $13
L0FB3:  lda     #$08
        sta     L1DD2
        lda     #$00
        sta     $BF
        lda     #$01
        .byte   $85
FD02:   dex
        jsr     L3AB5
        jmp     L1589

        cmp     KEY_CYCLE_WEAPONS
        bne     L0FD4
        jsr     L25D0
        jsr     L3B4F
        jmp     L0F47

L0FD4:  .byte   $CD
        txa
FIRE_DOWN_PLASMA:
        .byte   $5C
        bne     L0FE2
        jsr     L2446
        jsr     L3B4F
        jmp     L0F47

L0FE2:  cmp     KEY_MOVE
        bne     L0FF0
        jsr     L21E2
        .byte   $20
FDP3:   .byte   $4F
FDP0:   .byte   $3B
        .byte   $4C
FDP1:   .byte   $47
        .byte   $0F
L0FF0:  cmp     KEY_SEARCH
        bne     L0FFE
        jsr     L1FD2
        jsr     L3B4F
FDP2:   jmp     L0F47

L0FFE:  cmp     KEY_USE
        bne     L100C
        jsr     L13A8
        jsr     L3B4F
        jmp     L0F47

L100C:  cmp     KEY_MOVE_LEFT
        .byte   $D0
L1010:  .byte   $03
        jmp     L0F85

L1014:  .byte   $CD
FIRE_LEFT:
        .byte   $82
        .byte   $5C
        bne     L101C
        jmp     L0F9C

L101C:  .byte   $CD
FRL0:   sty     $5C
        .byte   $D0
L1020:  .byte   $03
        jmp     L0F6E

FRL1:   cmp     KEY_MOVE_UP
FIRE_LEFT_PISTOL:
        bne     L102C
        jmp     L0FB3

L102C:  cmp     KEY_FIRE_UP
FL00:   .byte   $D0
L1030:  .byte   $0B
FL01:   jsr     L10EB
        lda     #$14
        sta     L094B
        jmp     L0F47

L103C:  .byte   $CD
        .byte   $87
FL02:   .byte   $5C
        bne     L104C
        jsr     L11E9
        lda     #$14
        sta     L094B
        jmp     L0F47

L104C:  cmp     KEY_FIRE_DOWN
        bne     L105C
        jsr     L116A
        .byte   $A9
FIRE_LEFT_PLASMA:
        .byte   $14
        sta     L094B
        jmp     L0F47

L105C:  cmp     KEY_FIRE_RIGHT
        bne     L106C
        jsr     L1268
        lda     #$14
        sta     L094B
        .byte   $4C
FLP3:   .byte   $47
FLP0:   .byte   $0F
L106C:  .byte   $C9
FLP1:   .byte   $1B
        bne     L1073
        jmp     L1345

L1073:  cmp     #$03
        bne     L107D
        jsr     L1319
FLP2:   jmp     L0F47

L107D:  cmp     #$0D
        bne     L108A
        jsr     L15B5
        jsr     L3B4F
        jmp     L0F47

L108A:  cmp     #$0C
        bne     L1091
        jsr     L426E
L1091:  jmp     L0F47

FIRE_RIGHT:
        jsr     L08BC
        .byte   $C9
L1098:  .byte   $03
        bne     L109E
        .byte   $4C
FRR0:   eor     $13
L109E:  cmp     #$CD
        bne     L10AB
        .byte   $20
FRR1:   lda     $15,x
        .byte   $20
FIRE_RIGHT_PISTOL:
        .byte   $4F
        .byte   $3B
        jmp     L0F47

L10AB:  cmp     #$13
        .byte   $D0
FR00:   .byte   $03
        .byte   $20
FR01:   ror     L4C42
        .byte   $47
        .byte   $0F
        lda     $C8
        cmp     #$01
        bne     L10C1
        .byte   $20
        .byte   $6C
FR02:   .byte   $1C
        jsr     L237E
L10C1:  lda     L15B4
        cmp     #$00
        bne     L10D5
        lda     #$0F
        sta     L094B
        lda     #$01
        sta     L15B4
        .byte   $4C
        inx
FIRE_RIGHT_PLASMA:
        .byte   $10
L10D5:  lda     #$06
        sta     L094B
        lda     #$00
        sta     NEW_UP
        sta     NEW_DOWN
        sta     NEW_LEFT
        sta     NEW_RIGHT
        .byte   $4C
FRP3:   .byte   $47
FRP0:   .byte   $0F
L10EB:  .byte   $AD
FRP1:   nop
        eor     $C9
        brk
        bne     L10F3
        rts

L10F3:  cmp     #$01
        bne     L10FA
        .byte   $4C
        .byte   $FD
FRP2:   .byte   $10
L10FA:  jmp     L112B

        lda     L45E4
        cmp     #$00
        bne     L1105
        rts

L1105:  ldx     #$1C
L1107:  lda     UNIT_TYPE,x
        cmp     #$00
        beq     L1114
        inx
        cpx     #$20
        bne     L1107
AFTER_FIRE:
        rts

L1114:  lda     #$0C
        sta     UNIT_TYPE,x
        lda     #$F4
        sta     UNIT_TILE,x
        lda     #$03
        sta     UNIT_A,x
        lda     #$00
        sta     UNIT_B,x
        jmp     L12E7

L112B:  lda     L45EE
        cmp     #$01
        beq     L1140
        lda     L45F0
        cmp     #$01
        beq     L1140
AF01:   lda     L45E5
        cmp     #$00
        bne     L1141
L1140:  rts

L1141:  ldx     #$1C
L1143:  .byte   $BD
        brk
KEY_REPEAT:
        eor     a:$C9,x
        beq     L1150
        inx
        cpx     #$20
        bne     L1143
        rts

L1150:  lda     #$0C
        sta     UNIT_TYPE,x
        lda     #$F0
        sta     UNIT_TILE,x
        lda     #$03
KEYR1:  sta     UNIT_A,x
        lda     #$01
        sta     UNIT_B,x
        .byte   $8D
        .byte   $F0
KEYR2:  .byte   $45
AFTER_MOVE:
        jmp     L12E7

L116A:  lda     L45EA
        cmp     #$00
        bne     L1172
        rts

L1172:  .byte   $C9
AM01:   ora     ($D0,x)
        .byte   $03
        jmp     L117C

        jmp     L11AA

L117C:  lda     L45E4
        cmp     #$00
        .byte   $D0
; unused
KEYR4:  ora     ($60,x)
        .byte   $A2
KEYR3:  .byte   $1C
L1186:  lda     UNIT_TYPE,x
        cmp     #$00
        beq     L1193
KEY_FAST:
        inx
SEARCH_OBJECT:
        cpx     #$20
        bne     L1186
        rts

L1193:  lda     #$0D
; unused
CHS1:   sta     UNIT_TYPE,x
        lda     #$F4
        sta     UNIT_TILE,x
        lda     #$03
        sta     UNIT_A,x
        lda     #$00
        sta     UNIT_B,x
        jmp     L12E7

L11AA:  lda     L45EE
CHS2:   cmp     #$01
        beq     L11BF
        lda     L45F0
        cmp     #$01
        beq     L11BF
        lda     L45E5
        cmp     #$00
        .byte   $D0
CHS2B:  .byte   $01
L11BF:  rts

        ldx     #$1C
L11C2:  lda     UNIT_TYPE,x
        .byte   $C9
CHS2C:  brk
        beq     L11CF
        inx
        cpx     #$20
        bne     L11C2
        rts

L11CF:  lda     #$0D
        sta     UNIT_TYPE,x
        lda     #$F0
SOBJ1:  sta     UNIT_TILE,x
        lda     #$03
SOBJ2:  sta     UNIT_A,x
        lda     #$01
        sta     UNIT_B,x
        sta     L45F0
        jmp     L12E7

L11E9:  lda     L45EA
        cmp     #$00
        bne     L11F1
        rts

L11F1:  cmp     #$01
        bne     L11F8
        jmp     L11FB

L11F8:  jmp     L1229

L11FB:  lda     L45E4
        cmp     #$00
        bne     L1203
        rts

L1203:  ldx     #$1C
L1205:  lda     UNIT_TYPE,x
        cmp     #$00
        beq     L1212
        inx
CHS3:   cpx     #$20
        bne     L1205
L1211:  rts

L1212:  lda     #$0E
        sta     UNIT_TYPE,x
        lda     #$F5
SOBJ5:  sta     UNIT_TILE,x
        lda     #$05
        sta     UNIT_A,x
        lda     #$00
        sta     UNIT_B,x
        jmp     L12E7

L1229:  lda     L45EE
        cmp     #$01
        beq     L123E
        lda     L45F0
        cmp     #$01
        beq     L123E
        .byte   $AD
SOBJ10: sbc     L0045
        cmp     #$00
        bne     L123F
L123E:  rts

L123F:  ldx     #$1C
L1241:  lda     UNIT_TYPE,x
        cmp     #$00
        beq     L124E
        inx
SOBJK1: cpx     #$20
        bne     L1241
        rts

L124E:  lda     #$0E
        sta     UNIT_TYPE,x
        lda     #$F1
        sta     UNIT_TILE,x
SOBJK2: lda     #$05
        sta     UNIT_A,x
        lda     #$01
        .byte   $9D
SOBJ12: brk
        lsr     $F08D,x
        eor     $4C
        .byte   $E7
        .byte   $12
L1268:  lda     L45EA
        cmp     #$00
        bne     L1270
SOBJ15: rts

L1270:  cmp     #$01
        bne     L1277
        jmp     L127A

L1277:  jmp     L12A8

L127A:  lda     L45E4
        cmp     #$00
        bne     L1282
        rts

L1282:  ldx     #$1C
L1284:  lda     UNIT_TYPE,x
        cmp     #$00
        beq     L1291
SOBJ17: inx
        cpx     #$20
        bne     L1284
        rts

L1291:  lda     #$0F
        sta     UNIT_TYPE,x
        lda     #$F5
        sta     UNIT_TILE,x
        lda     #$05
        sta     UNIT_A,x
        lda     #$00
        sta     UNIT_B,x
        .byte   $4C
        .byte   $E7
SOBJ20: .byte   $12
L12A8:  lda     L45EE
        cmp     #$01
        beq     L12BD
        lda     L45F0
        cmp     #$01
        beq     L12BD
        lda     L45E5
        cmp     #$00
SOBJ2A: bne     L12BE
L12BD:  rts

L12BE:  ldx     #$1C
        lda     UNIT_TYPE,x
        cmp     #$00
        beq     L12CD
        inx
        .byte   $E0
SOBJ21: jsr     LF4D0
        rts

L12CD:  lda     #$0F
        sta     UNIT_TYPE,x
        lda     #$F1
        sta     UNIT_TILE,x
        lda     #$05
        sta     UNIT_A,x
        lda     #$01
        sta     UNIT_B,x
        sta     L45F0
SOBJ22: jmp     L12E7

L12E7:  lda     #$00
        sta     UNIT_TIMER_A,x
        lda     UNIT_LOC_X
        sta     UNIT_LOC_X,x
        lda     UNIT_LOC_Y
        sta     UNIT_LOC_Y,x
        stx     $BF
        lda     L45EA
        cmp     #$02
SOBJ23: beq     L130D
        lda     #$09
        jsr     L3BC8
        dec     L45E4
        jsr     L25EA
        rts

L130D:  lda     #$08
        jsr     L3BC8
        dec     L45E5
        jsr     L25EA
        rts

L1319:  rts

SOBJ99: .byte   $A9
SEARCHBAR:
        .byte   $07
CALC_COORDINATES:
        sta     L45E3
        lda     #$64
        sta     L45E4
        sta     L45E5
        sta     L45E6
        .byte   $8D
USER_SELECT_OBJECT:
        .byte   $E7
        eor     $8D
        inx
        eor     $8D
        sbc     #$45
        lda     #$01
        sta     L45EA
        sta     L45EB
        jsr     L26A1
        .byte   $20
MV01:   nop
        and     L0020
        .byte   $72
        bit     $60
L1345:  lda     #$0F
        jsr     L3BC8
        lda     #$00
        sta     L09A1
        .byte   $20
        .byte   $F4
MVCONT: .byte   $23
        lda     #$F3
        sta     $04
        lda     #$47
        sta     $05
        .byte   $20
MV01A:  iny
        .byte   $23
        lda     #$00
        sta     L0949
MV02:   lda     L0949
        cmp     #$01
        bne     MV02
MV03:   jsr     L3B4F
L136C:  jsr     L08BC
        .byte   $C9
MV04:   brk
        beq     L136C
        cmp     #$03
        beq     L1382
MV05:   cmp     #$4E
        beq     L1382
        cmp     #$59
        .byte   $F0
MV06:   .byte   $1C
        jmp     L136C

L1382:  jsr     L23F4
        .byte   $20
MV07:   .byte   $F4
        .byte   $23
        jsr     L23F4
        jsr     L3B4F
MV08:   lda     #$01
        sta     L09A1
        lda     #$0F
        .byte   $20
MV09:   iny
        .byte   $3B
        jmp     L0F47

        lda     #$00
        .byte   $8D
MV0A:   brk
        .byte   $5D
        .byte   $A9
MVSNES: .byte   $0F
        jsr     L3BC8
        jmp     L1621

L13A8:  lda     L45EC
        cmp     #$00
        beq     L13B0
        rts

L13B0:  lda     L45EB
MVS03:  cmp     #$01
        bne     L13BA
        jmp     L13D0

L13BA:  cmp     #$02
        bne     L13C1
        jmp     L14BD

L13C1:  .byte   $C9
MVS04:  .byte   $03
        bne     L13C8
        jmp     L153A

L13C8:  .byte   $C9
L13C9:  .byte   $04
        bne     L13CF
        jmp     L1429

L13CF:  rts

L13D0:  .byte   $20
MVS05:  .byte   $6F
        and     (L0020,x)
        .byte   $83
        .byte   $14
        beq     L13DB
        jmp     L13E4

L13DB:  jsr     L3AED
        lda     $C9
MVS06:  cmp     #$FF
        .byte   $F0
MOVE_OBJECT:
        .byte   $03
L13E4:  jmp     L14AC

        .byte   $A2
; unused
MV10:   .byte   $1C
L13E9:  lda     UNIT_TYPE,x
        cmp     #$00
        beq     L13F6
        inx
        cpx     #$20
        bne     L13E9
        rts

L13F6:  lda     #$06
        sta     UNIT_TYPE,x
        lda     #$82
        sta     UNIT_TILE,x
        lda     $B9
        sta     UNIT_LOC_X,x
        lda     $BA
        sta     UNIT_LOC_Y,x
        lda     #$64
        sta     UNIT_TIMER_A,x
        lda     #$00
        sta     UNIT_A,x
        dec     L45E6
        jsr     L2472
MV11:   lda     #$01
        sta     $C7
        lda     #$03
        sta     L45EC
        lda     #$06
        jsr     L3BC8
        rts

L1429:  lda     L45EF
        cmp     #$00
        beq     L1431
MV15:   rts

L1431:  jsr     L216F
        jsr     L1483
        beq     L143C
        jmp     L14AC

L143C:  ldx     #$1C
L143E:  lda     UNIT_TYPE,x
        .byte   $C9
MVCONT2:brk
        beq     L144B
        inx
        cpx     #$20
        bne     L143E
        rts

L144B:  .byte   $A9
MV15B:  .byte   $14
        sta     UNIT_TYPE,x
        lda     #$86
        .byte   $9D
; unused
MV16:   .byte   $80
        .byte   $5B
        lda     $B9
        sta     UNIT_LOC_X,x
        lda     $BA
MV17:   sta     UNIT_LOC_Y,x
        lda     #$01
        sta     UNIT_TIMER_A,x
        .byte   $A9
MV18:   .byte   $FF
        sta     UNIT_TIMER_B,x
        lda     #$03
        sta     UNIT_A,x
MV19:   lda     #$01
        sta     L45EF
        dec     L45E9
        .byte   $20
MV20:   .byte   $72
        bit     $A9
        ora     ($85,x)
        .byte   $C7
        lda     #$06
        .byte   $20
        iny
MV2A:   .byte   $3B
        rts

L1483:  lda     #$00
        sta     $C6
        jsr     L17FD
        .byte   $A5
MV2B:   cpy     L0018
        adc     $BB
        sta     $B9
        sta     L237C
        .byte   $A5
MV2C:   cmp     L0018
        adc     $BC
        sta     $BA
        sta     L237D
        .byte   $20
MV2D:   .byte   $47
        .byte   $39
        .byte   $A5
SMV30:  ldx     $A8,y
        lda     TILE_ATTRIB,y
        and     #$01
        cmp     #$01
        rts

L14AC:  lda     #$59
        sta     $04
        lda     #$46
        sta     $05
        .byte   $20
        iny
SMV31:  .byte   $23
        lda     #$0B
        jsr     L3BC8
        rts

L14BD:  jsr     L19B4
        lda     #$00
        sta     $C7
        lda     #$03
        .byte   $20
SMV32:  iny
        .byte   $3B
        dec     L45E7
        jsr     L2472
        ldx     #$01
L14D1:  lda     UNIT_TYPE,x
        cmp     #$00
        beq     L1524
SMV33:  lda     UNIT_LOC_X,x
        cmp     $BB
        bcc     L1524
        lda     $BB
        clc
        adc     #$0A
        cmp     UNIT_LOC_X,x
        bcc     L1524
SMV34:  lda     UNIT_LOC_Y,x
MV25:   cmp     $BC
        bcc     L1524
        lda     $BC
        clc
        adc     #$06
        cmp     UNIT_LOC_Y,x
        bcc     L1524
        lda     #$FF
        sta     UNIT_TIMER_A,x
        lda     UNIT_LOC_X,x
        sta     $B9
        lda     UNIT_LOC_Y,x
        sta     $BA
        jsr     L3947
        lda     $B6
        cmp     #$CC
        bne     L1524
        lda     #$05
        sta     UNIT_TYPE,x
        .byte   $9D
        brk
MV30:   .byte   $5B
        lda     #$3C
        sta     UNIT_A,x
        .byte   $A9
L1520:  .byte   $8C
        .byte   $9D
MV3A:   .byte   $80
        .byte   $5B
L1524:  inx
        cpx     #$1C
        bne     L14D1
        lda     #$2D
        sta     $04
        lda     #$47
        sta     $05
        .byte   $20
        iny
MV31:   .byte   $23
        lda     #$03
        sta     L45EC
        rts

L153A:  lda     UNIT_HEALTH
        cmp     #$0C
        bne     L1542
        rts

L1542:  lda     #$0C
        sec
        sbc     UNIT_HEALTH
        sta     $C0
        lda     L45E8
        sec
        sbc     $C0
        bcc     L1563
        lda     #$0C
        sta     UNIT_HEALTH
        lda     L45E8
MV31A:  sec
        sbc     $C0
        sta     L45E8
        jmp     L1572

L1563:  lda     L45E8
        clc
        .byte   $6D
MV32:   cpy     #$5E
        sta     UNIT_HEALTH
        lda     #$00
        sta     L45E8
L1572:  jsr     L2414
        jsr     L2472
MOVTEMP_O:
        .byte   $A9
MOVTEMP_D:
        .byte   $02
MOVTEMP_X:
        .byte   $20
MOVTEMP_Y:
        iny
MOVTEMP_U:
        .byte   $3B
MOVTEMP_UX:
        .byte   $A9
MOVTEMP_UY:
        .byte   $19
CACULATE_AND_REDRAW:
        sta     $04
        lda     #$47
        sta     $05
        jsr     L23C8
        rts

L1589:  lda     $C8
        cmp     #$01
        bne     L159A
        lda     #$10
        jsr     L3BC8
MAP_PRE_CALCULATE:
        jsr     L1C6C
        .byte   $20
PREC0:  .byte   $7E
        .byte   $23
L159A:  lda     L15B4
        cmp     #$00
        bne     L15AC
        lda     #$0D
        .byte   $8D
        .byte   $4B
PREC1:  ora     #$EE
        ldy     $15,x
L15A9:  jmp     L0F47

L15AC:  lda     #$06
        sta     L094B
        jmp     L0F47

L15B4:  brk
L15B5:  rts

L15B6:  lda     #$00
        sta     L09A1
        lda     #$00
        sta     L48F4
        lda     UNIT_TYPE
        cmp     #$00
        bne     L15D9
        lda     #$10
        sta     L1DD2
        lda     #$01
PREC2:  sta     L1DD3
        jsr     L1C6C
        lda     #$64
        sta     L094B
L15D9:  jsr     L1B14
        jsr     L27E5
        lda     L094B
        cmp     #$00
        bne     L15D9
        ldx     #$00
L15E8:  lda     L1648,x
PREC4:  sta     $BCF4,x
PREC5:  lda     L1657,x
        sta     $BD1C,x
PREC6:  lda     L1666,x
        sta     $BD44,x
        inx
        cpx     #$0F
        bne     L15E8
        lda     #$64
PRECALC_ROWS:
        sta     L094B
L1604:  lda     L094B
        .byte   $C9
DRAW_MAP_WINDOW:
        brk
        bne     L1604
        lda     #$00
        jsr     L3B5A
L1610:  jsr     L3B5A
        .byte   $AD
        .byte   $75
DM01:   .byte   $5C
        cmp     #$01
        beq     L1621
        jsr     L08BC
        cmp     #$00
        beq     L1610
L1621:  lda     #$00
        jsr     L3B5A
        lda     #$00
        sta     L48F4
        jsr     L16A7
        jsr     L1675
L1631:  jsr     L3B5A
        lda     NEW_B
        cmp     #$01
        beq     L1642
        jsr     L08BC
        cmp     #$00
        beq     L1631
L1642:  jsr     L0BCB
        jmp     MG02A

L1648:  php
        .byte   $02
        .byte   $3C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        rol     $0709,x
L1657:  php
        .byte   $02
        and     #$47
        eor     ($4D,x)
        eor     L0020
        .byte   $4F
        lsr     L0045,x
        .byte   $52
        and     #$09
        .byte   $07
L1666:  php
        .byte   $02
        and     $5C5C,x
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $3B
        ora     #$07
L1675:  ldx     #$00
        lda     UNIT_TYPE
        .byte   $C9
DM02:   brk
        beq     L168A
L167E:  lda     L1696,x
        sta     $BC08,x
        inx
; unused
DM03:   cpx     #$08
        bne     L167E
        rts

L168A:  lda     L169E,x
        sta     $BC08,x
        inx
        cpx     #$09
        .byte   $D0
DM04:   sbc     $60,x
L1696:  eor     $554F,y
        jsr     L4957
        .byte   $4E
        .byte   $21
L169E:  eor     $554F,y
        .byte   $20
        .byte   $4C
DM10:   .byte   $4F
PLOT_TILE:
        .byte   $53
        eor     L0021
L16A7:  jsr     L18D5
        jsr     L1902
        lda     #$28
        sta     $04
        lda     #$4B
        sta     $05
        jsr     L1954
        jsr     L0DFB
L16BB:  lda     ($04),y
        sta     $BCAE,y
        iny
        cpy     #$10
        bne     L16BB
        lda     L099D
        sta     L00BD
        lda     #$BC
        sta     L0003
        lda     #$FD
        sta     $02
        jsr     L2735
        lda     MG02
        sta     L00BD
        lda     #$BD
        sta     L0003
        lda     #$00
PLOT_TRANSPARENT_TILE:
        sta     $02
        jsr     L2735
        lda     L099F
        sta     L00BD
        lda     #$BD
        .byte   $85
PTT01:  .byte   $03
        lda     #$03
        sta     $02
        jsr     L2735
        lda     #$04
PTT02:  sta     $BCFD
        lda     #$3A
        sta     $BD00
        .byte   $8D
        .byte   $03
PTT03:  lda     $01A2,x
        lda     #$00
        sta     L00BD
L1708:  lda     UNIT_TYPE,x
        .byte   $C9
PTT04:  brk
        beq     L1711
        inc     L00BD
L1711:  inx
        cpx     #$1C
        bne     L1708
PTT05:  lda     #$BD
        sta     L0003
        lda     #$4E
        sta     $02
        .byte   $20
        .byte   $35
PTT06:  .byte   $27
        lda     #$00
        sta     L00BD
        ldx     #$30
L1727:  lda     UNIT_TYPE,x
        .byte   $C9
PTT07:  brk
        beq     L1730
        .byte   $E6
L172F:  .byte   $BD
L1730:  inx
        cpx     #$40
        bne     L1727
PTT08:  lda     #$BD
        sta     L0003
        lda     #$9E
        sta     $02
        .byte   $20
        .byte   $35
PTT09:  .byte   $27
REVERSE_TILE:
        ldy     L0E7A
        lda     L176A,y
        tay
        ldx     #$00
L1749:  lda     L1759,y
        cmp     #$00
        beq     L1758
        sta     $BDEE,x
        iny
        inx
        jmp     L1749

L1758:  rts

L1759:  eor     $41
        .byte   $53
        eor     L4E00,y
        .byte   $4F
        .byte   $52
        eor     L4C41
        brk
        pha
        eor     ($52,x)
        .byte   $44
        brk
L176A:  brk
        ora     $0C
L176D:  lda     #$09
        jsr     L18D5
        lda     #$B4
        sta     $04
        lda     #$4B
        sta     $05
        jsr     L1954
        lda     #$02
        sta     $BF68
        sta     $BF90
        sta     $BFB8
        rts

        lda     #$00
        ldy     #$00
L178D:  sta     MAP_PRECALC,y
        iny
        cpy     #$4D
        bne     L178D
        ldx     #$00
        jmp     L17C3

L179A:  lda     UNIT_TYPE,x
        cmp     #$00
CHECK_FOR_WINDOW_REDRAW:
        beq     DEC4
        lda     UNIT_LOC_X,x
        cmp     $BB
        bcc     DEC4
        lda     $BB
        clc
        adc     #$0A
        cmp     UNIT_LOC_X,x
        bcc     DEC4
        lda     UNIT_LOC_Y,x
        cmp     $BC
        bcc     DEC4
        lda     $BC
        clc
        adc     #$06
        cmp     UNIT_LOC_Y,x
        bcc     DEC4
L17C3:  lda     UNIT_LOC_Y,x
        sec
CFR1:   .byte   $E5
DECWRITE:
        ldy     $BDA8,x
        rti

        eor     $E538,x
        .byte   $BB
        clc
        .byte   $79
        .byte   $F6
DEC1:   .byte   $17
        tay
        .byte   $BD
        .byte   $80
DEC2:   .byte   $5B
        cmp     #$82
        beq     L17E9
        cmp     #$86
        .byte   $F0
DEC3:   .byte   $09
L17E0:  sta     MAP_PRECALC,y
DEC4:   inx
        cpx     #$20
        bne     L179A
        rts

L17E9:  lda     MAP_PRECALC,y
        cmp     #$00
        bne     DEC4
        lda     UNIT_TILE,x
        jmp     L17E0

        brk
        .byte   $0B
        asl     L0021,x
        bit     L4237
L17FD:  .byte   $20
        .byte   $89
DECA:   .byte   $17
        lda     #$00
DECB:   .byte   $85
SCREENPOS:
        .byte   $C7
DECTEMP:.byte   $85
TILE_LOAD_ROUTINE:
        .byte   $B7
        sta     $B8
        sta     $CB
L180A:  ldy     #$00
        lda     $B8
        clc
        adc     $BC
        ror     a
        php
        clc
        adc     #$60
        sta     $FE
        .byte   $A9
LDR1:   brk
        plp
        ror     a
L181C:  clc
MAP_LOAD_ROUTINE:
        adc     $B7
        adc     $BB
        sta     $FD
        lda     ($FD),y
        sta     $B6
        ldx     $B8
        lda     L19A6,x
        sta     $04
        lda     L19AD,x
LDR2:   sta     $05
        lda     $B7
DISPLAY_GAME_SCREEN:
        asl     a
        clc
        adc     $B7
        adc     $04
        sta     $04
        lda     $05
L183F:  adc     #$00
DISPLAY_INTRO_SCREEN:
        sta     $05
        jsr     L1899
        ldy     $CB
        lda     MAP_PRECALC,y
        cmp     #$00
DISPLAY_ENDGAME_SCREEN:
        beq     L1870
        sta     $B6
        ldx     $B8
        lda     L19A6,x
        sta     $04
        lda     L19AD,x
DEG3:   sta     $05
        lda     $B7
        asl     a
        clc
        adc     $B7
        adc     $04
        sta     $04
        lda     $05
        adc     #$00
        sta     $05
        jsr     L1F13
L1870:  inc     $B7
        inc     $CB
        lda     $B7
        cmp     #$0B
        bne     L180A
        lda     $C6
        cmp     #$01
        bne     L1889
        lda     $B8
        cmp     $C5
        bne     L1889
        jsr     L1F73
L1889:  lda     #$00
        sta     $B7
L188D:  inc     $B8
        lda     $B8
        cmp     #$07
        beq     L1898
        jmp     L180A

L1898:  rts

L1899:  ldx     $B6
        lda     TILE_DATA_TL,x
        ldy     #$00
        sta     ($04),y
        lda     TILE_DATA_TM,x
        iny
        sta     ($04),y
DEG7:   lda     TILE_DATA_TR,x
        iny
        sta     ($04),y
        lda     TILE_DATA_ML,x
DEG8:   ldy     #$28
        sta     ($04),y
        lda     TILE_DATA_MM,x
        iny
        sta     ($04),y
        lda     TILE_DATA_MR,x
        iny
        sta     ($04),y
        lda     TILE_DATA_BL,x
        ldy     #$50
        .byte   $91
DEG9:   .byte   $04
        lda     TILE_DATA_BM,x
        iny
        sta     ($04),y
        .byte   $BD
        brk
DEG10:  .byte   $5A
        iny
        sta     ($04),y
        rts

L18D5:  sta     L1901
        lda     #$80
        sta     $04
        lda     #$BB
        sta     $05
        ldx     #$1C
L18E2:  ldy     #$00
        lda     L1901
        sta     ($04),y
DEG11:  lda     #$20
L18EB:  iny
        sta     ($04),y
        cpy     #$27
        bne     L18EB
        lda     $04
        clc
        adc     #$28
        .byte   $85
DEG12:  .byte   $04
DIFF_LEVEL_WORDS:
        bcc     L18FD
        inc     $05
L18FD:  dex
        bne     L18E2
        rts

L1901:  brk
L1902:  lda     #$80
        sta     $04
        lda     #$BB
        sta     $05
DIFF_LEVEL_LEN:
        ldy     #$00
L190C:  .byte   $B9
DECOMPRESS_SCREEN:
        .byte   $BB
        eor     #$91
        .byte   $04
        iny
        cpy     #$28
        bne     L190C
        .byte   $A9
DGS1:   tay
        sta     $04
        ldx     #$1A
L191C:  .byte   $A0
; unused
DGS2:   brk
        .byte   $A9
DGS4:   .byte   $03
        sta     ($04),y
        ldy     #$01
        lda     #$29
        sta     ($04),y
        ldy     #$27
        sta     ($04),y
DGS3:   lda     $04
        clc
        adc     #$28
        sta     $04
        bcc     L1937
DGS10:  inc     $05
L1937:  dex
        bne     L191C
        ldy     #$00
        lda     #$03
        sta     ($04),y
        lda     #$2C
        iny
DGS11:  sta     ($04),y
        lda     #$5C
L1947:  iny
        sta     ($04),y
        cpy     #$26
        bne     L1947
        lda     #$2A
        iny
        sta     ($04),y
        rts

L1954:  ldy     #$00
        lda     ($04),y
        tax
        lda     L4F31,x
        sta     $02
        .byte   $BD
        .byte   $4D
INC_SOURCE:
        .byte   $4F
        sta     L0003
        iny
        lda     ($04),y
        clc
        adc     $02
        sta     $02
        lda     L0003
        .byte   $69
INC_DEST:
        brk
        sta     L0003
        lda     $04
        clc
        adc     #$02
        sta     $04
        lda     $05
        adc     #$00
RPT:    .byte   $85
DISPLAY_PLAYER_HEALTH:
        ora     $A0
        brk
L1980:  lda     ($04),y
        beq     L198A
        .byte   $91
DPH01:  .byte   $02
        iny
        jmp     L1980

L198A:  iny
        lda     ($04),y
        cmp     #$FF
        beq     L19A0
        tya
DPH02:  clc
        adc     $04
        sta     $04
        lda     $05
        adc     #$00
        sta     $05
        jmp     L1954

L19A0:  rts

DPH03:  brk
L19A2:  brk
L19A3:  brk
        brk
        brk
L19A6:  .byte   $FC
        .byte   $74
        cpx     $DC64
        .byte   $54
        .byte   $CC
L19AD:  .byte   $BB
DPH04:  .byte   $BC
CYCLE_ITEM:
        ldy     $BDBD,x
        .byte   $BE
        .byte   $BE
L19B4:  lda     #$0A
        sta     L45F2
        lda     #$15
        .byte   $20
CYIT0:  .byte   $82
        .byte   $1B
        rts

L19BF:  lda     L45ED
        cmp     #$01
        beq     L19C7
        rts

L19C7:  inc     L1B10
        lda     L1B10
        cmp     #$14
        beq     L19D2
        rts

L19D2:  .byte   $A9
CYIT1:  brk
        sta     L1B10
        lda     $5ACC
        .byte   $8D
DISPLAY_ITEM:
        ora     ($1B),y
        .byte   $AD
DSIT00: cpy     $8D56
        cpy     $8D5A
        .byte   $DD
        .byte   $5A
DSIT01: lda     $52CC
        sta     $56CC
        lda     L1B11
        .byte   $8D
DSIT0A: cpy     $AD52
        cpy     $8D58
        ora     ($1B),y
        lda     $57CC
        sta     $58CC
        sta     $58DD
DSIT02: lda     $53CC
        .byte   $8D
DSIT03: cpy     $AD57
        ora     ($1B),y
        sta     $53CC
        sta     $53DD
        lda     $59CC
        sta     L1B11
DSIT04: lda     $55CC
        .byte   $8D
DSIT05: cpy     $8D59
        cmp     $AD59,x
        cpy     $8D54
        cpy     $AD55
        ora     ($1B),y
        sta     $54CC
DSIT06: sta     $54DD
        .byte   $AD
DSIT07: sty     $54,x
        sta     L1B11
        lda     $5394
        sta     $5494
        lda     $5294
        sta     $5394
DSIT08: lda     L1B11
        .byte   $8D
DSIT09: sty     $52,x
        lda     $5794
        sta     L1B11
        lda     $5694
PRESELECT_ITEM:
        sta     $5794
        lda     $5594
        .byte   $8D
        .byte   $94
PRSI01: lsr     $AD,x
        ora     ($1B),y
        sta     $5594
        lda     $5A94
        sta     L1B11
PRSI02: lda     $5994
        sta     $5A94
        lda     $5894
        sta     $5994
        .byte   $AD
PRSI03: ora     ($1B),y
        sta     $5894
        lda     L1B12
        cmp     #$00
        beq     L1AA3
        .byte   $A9
PRSI04: .byte   $A3
        sta     $56C4
        sta     $52C9
        lda     #$A4
        sta     $55C5
        .byte   $8D
PRSI05: iny
        .byte   $53
        lda     #$A0
        sta     $57C4
        .byte   $8D
        .byte   $C4
DISPLAY_TIMEBOMB:
        .byte   $59
        .byte   $8D
DTB1:   cmp     $58
        sta     $54C8
        lda     #$00
        sta     L1B12
        jmp     DEM1

L1AA3:  lda     #$A0
        sta     $56C4
        sta     $52C9
        sta     $55C5
        sta     $53C8
        lda     #$C7
        sta     $57C4
        sta     $54C8
        lda     #$C5
        sta     $59C4
        sta     $58C5
        lda     #$01
        .byte   $8D
DISPLAY_EMP:
        .byte   $12
        .byte   $1B
DEM1:   lda     #$08
        sta     $5614
        lda     $5515
        sta     $5714
        lda     $5615
        sta     $5515
        lda     $5715
        sta     $5615
        ldy     L1B13
        lda     L48F6,y
        sta     $5715
        lda     #$09
        sta     $5516
        inc     L1B13
        lda     L1B13
        cmp     #$C5
        .byte   $D0
DISPLAY_MEDKIT:
        ora     $A9
DMK1:   brk
        sta     L1B13
        lda     $578F
        cmp     #$A9
        bne     L1B06
        lda     #$BB
        jmp     L1B08

L1B06:  lda     #$A9
L1B08:  sta     $578F
        lda     #$01
        sta     $C7
L1B0F:  rts

L1B10:  brk
L1B11:  brk
L1B12:  brk
L1B13:  brk
L1B14:  lda     L0949
        cmp     #$01
        beq     L1B1C
        rts

L1B1C:  lda     L45EC
        cmp     #$00
        beq     DMG1
        .byte   $CE
DISPLAY_MAGNET:
        .byte   $EC
        .byte   $45
DMG1:   lda     #$11
        jsr     L1B82
        lda     L45F3
        cmp     #$01
        beq     L1B33
        rts

L1B33:  ldy     #$00
        ldx     #$00
        lda     #$FD
        sta     L1B4A
        lda     #$FC
        sta     L1B4D
        lda     #$BB
        sta     L1B4B
        sta     L1B4E
L1B49:  .byte   $BD
L1B4A:  .byte   $FD
L1B4B:  .byte   $BB
        .byte   $9D
L1B4D:  .byte   $FC
L1B4E:  .byte   $BB
        inx
        cpx     #$20
        bne     L1B49
DISPLAY_BLANK_ITEM:
        ldx     #$00
DBI1:   lda     L1B4A
        clc
        adc     #$28
        sta     L1B4A
        lda     L1B4B
        adc     #$00
        sta     L1B4B
        lda     L1B4D
        clc
        adc     #$28
CYCLE_WEAPON:
        sta     L1B4D
        lda     L1B4E
        adc     #$00
        sta     L1B4E
        iny
        .byte   $C0
CYWE0:  ora     $D0,x
        cpy     $01A9
        sta     $C7
        rts

L1B82:  sta     L1BAC
        lda     L45F2
        cmp     #$00
        bne     L1B97
        lda     PRSW02
        cmp     #$00
CYWE1:  beq     L1B96
        jmp     L1BC7

L1B96:  rts

L1B97:  .byte   $AD
        .byte   $EF
DISPLAY_WEAPON:
        .byte   $1B
        cmp     #$01
        bne     L1B9F
        rts

L1B9F:  lda     #$F9
        sta     L1BAE
DSWP01: lda     #$BB
        sta     L1BAF
        ldx     #$15
L1BAB:  .byte   $A9
L1BAC:  ora     ($8D),y
L1BAE:  .byte   $B9
L1BAF:  .byte   $BF
        lda     L1BAE
        clc
        adc     #$28
        .byte   $8D
DSWP02: ldx     $901B
        .byte   $03
DSWP03: inc     L1BAF
        dex
        bne     L1BAB
        lda     #$01
        sta     PRSW02
        rts

L1BC7:  lda     #$F9
        sta     L1BD6
        lda     #$BB
DSWP04: sta     L1BD7
        .byte   $A2
DSWP05: .byte   $15
L1BD3:  lda     #$20
        .byte   $8D
L1BD6:  .byte   $B9
L1BD7:  .byte   $BF
        .byte   $AD
        .byte   $D6
PRESELECT_WEAPON:
        .byte   $1B
        clc
        adc     #$28
        sta     L1BD6
        .byte   $90
PRSW01: .byte   $03
        inc     L1BD7
        dex
        bne     L1BD3
        lda     #$00
        sta     PRSW02
        rts

PRSW02: brk
        cmp     $A0A0
        ldy     #$A0
        dec     $8FA0
        sta     $83,x
        dey
        .byte   $A0
PRSW04: dec     $A0A0
        ldy     #$A0
        cmp     $BFA6
        .byte   $BD
DISPLAY_PLASMA_GUN:
        rti

        .byte   $5B
DW1:    and     #$01
        bne     L1C22
        lda     L1DE0
        clc
        asl     a
        cmp     #$00
        bne     L1C16
        lda     #$FF
L1C16:  sta     L1DE0
        stx     L1C6B
        jsr     L1C6C
        .byte   $AE
L1C20:  .byte   $6B
        .byte   $1C
L1C22:  inc     UNIT_TIMER_B,x
        lda     UNIT_TIMER_B,x
        cmp     #$10
        beq     L1C38
        lda     #$01
        sta     UNIT_TIMER_A,x
        lda     #$01
        sta     $C7
DISPLAY_PISTOL:
        .byte   $4C
        asl     a
DW2:    plp
L1C38:  lda     UNIT_B,x
        cmp     #$01
        beq     L1C4C
        lda     #$02
        sta     UNIT_TYPE
        lda     #$07
        sta     UNIT_TYPE,x
        jmp     L280A

L1C4C:  lda     #$FF
        sta     L1DE0
        lda     UNIT_C,x
        sta     UNIT_LOC_X
        lda     UNIT_D,x
        sta     UNIT_LOC_Y
        lda     #$07
        sta     UNIT_TYPE,x
        jsr     L1C6C
DISPLAY_BLANK_WEAPON:
        .byte   $20
        .byte   $7E
DBW2:   .byte   $23
        jmp     L280A

L1C6B:  brk
L1C6C:  lda     UNIT_LOC_X
        sta     $B9
        lda     UNIT_LOC_Y
        sta     $BA
        jsr     L3947
        ldx     $B6
        lda     TILE_DATA_TL,x
DISPLAY_KEYS:
        sta     L1DD7
        lda     TILE_DATA_TM,x
        sta     L1DD8
        lda     TILE_DATA_TR,x
        sta     L1DD9
        lda     TILE_DATA_ML,x
        sta     L1DDA
        lda     TILE_DATA_MM,x
        sta     L1DDB
        lda     TILE_DATA_MR,x
        sta     L1DDC
        lda     TILE_DATA_BL,x
        sta     L1DDD
        lda     TILE_DATA_BM,x
        sta     WIN_MSG
        lda     TILE_DATA_BR,x
        sta     L1DDF
        lda     #$00
        sta     L1D1A
        lda     #$A0
        sta     L1D1B
        lda     #$E9
        sta     L1D17
        .byte   $A9
DKS1:   lsr     L188D
        ora     a:$A2,x
L1CC7:  lda     L1DD7,x
        and     #$7F
        sta     L1DD4
        lda     #$00
        sta     L1DD5
        asl     L1DD4
        rol     L1DD5
        asl     L1DD4
        .byte   $2E
DKS2:   cmp     $1D,x
        asl     L1DD4
        rol     L1DD5
        lda     L1DD7,x
        bpl     L1CF3
        lda     #$7F
        sta     L1DD6
        jmp     L1CF8

L1CF3:  lda     #$00
        sta     L1DD6
L1CF8:  lda     #$00
        .byte   $85
DKS3:   .byte   $04
GAME_OVER:
        lda     #$B8
        sta     $05
        lda     $04
        clc
        adc     L1DD4
        sta     $04
        lda     $05
        adc     L1DD5
        sta     $05
        ldy     #$00
L1D11:  lda     ($04),y
        eor     L1DD6
        .byte   $39
L1D17:  .byte   $E9
L1D18:  .byte   $4E
        .byte   $99
L1D1A:  brk
L1D1B:  ldy     #$C8
GOM0:   cpy     #$08
        bne     L1D11
        lda     L1D1A
        clc
        adc     #$08
        sta     L1D1A
        .byte   $AD
        .byte   $1B
GOM1:   ora     a:$69,x
        sta     L1D1B
        lda     L1D17
        clc
        adc     #$08
        sta     L1D17
        lda     L1D18
        adc     #$00
        sta     L1D18
        inx
        cpx     #$09
        beq     L1D4B
GOM2:   jmp     L1CC7

L1D4B:  lda     L1DD2
        cmp     #$01
        bne     L1D5D
        lda     #$61
        sta     $04
        .byte   $A9
GOM3:   jmp     L0585

        jmp     L1D96

L1D5D:  cmp     #$02
        bne     L1D6C
        lda     #$F1
        sta     $04
        lda     #$4C
        .byte   $85
GOM4:   ora     $4C
        stx     $1D,y
L1D6C:  cmp     #$04
        bne     GOM5
        lda     #$81
        sta     $04
        lda     #$4D
        sta     $05
        jmp     L1D96

GOM5:   cmp     #$08
        bne     L1D8A
        lda     #$11
        sta     $04
        lda     #$4E
        sta     $05
        jmp     L1D96

L1D8A:  cmp     #$10
GOM6:   bne     L1D96
        .byte   $A9
GAMEOVER1:
        lda     ($85,x)
        .byte   $04
        lda     #$4E
        sta     $05
L1D96:  lda     L1DD3
        .byte   $C9
GAMEOVER2:
        brk
        bne     L1DA7
        lda     #$01
        sta     L1DD3
        lda     #$48
        .byte   $4C
GAMEOVER3:
        .byte   $AC
        .byte   $1D
L1DA7:  lda     #$00
        sta     L1DD3
        clc
        adc     $04
        .byte   $85
DISPLAY_WIN_LOSE:
        .byte   $04
        lda     $05
        adc     #$00
        sta     $05
        lda     #$00
        sta     $06
        .byte   $A9
DWL1:   .byte   $BB
        sta     $07
        ldx     #$48
        ldy     #$00
L1DC3:  lda     ($04),y
        and     L1DE0
        ora     HIRES_SCREEN,y
        sta     ($06),y
DWL5:   iny
        dex
        bne     L1DC3
        rts

L1DD2:  brk
L1DD3:  brk
L1DD4:  brk
L1DD5:  brk
L1DD6:  .byte   $FF
L1DD7:  brk
L1DD8:  brk
L1DD9:  brk
L1DDA:  brk
L1DDB:  brk
L1DDC:  brk
L1DDD:  brk
WIN_MSG:brk
L1DDF:  brk
L1DE0:  .byte   $FF
L1DE1:  jsr     L17FD
        ldx     $BF
LOS_MSG:lda     UNIT_D,x
        sta     L1E9E
        ldy     #$00
        .byte   $A9
PRINT_INTRO_MESSAGE:
        and     ($99),y
        .byte   $BF
        .byte   $BF
        clc
        adc     #$01
        iny
        cpy     L1E9E
        .byte   $D0
PRINT_INFO:
        .byte   $F4
        lda     UNIT_C,x
        sta     L1E9F
        .byte   $20
PI01:   ldy     #$1E
        lda     L45F4
        cmp     #$02
PI02:   bne     L1E0F
        jmp     L1E59

L1E0F:  jsr     L08BC
        cmp     #$00
        beq     L1E0F
        cmp     KEY_MOVE_LEFT
PI03:   bne     L1E21
        jsr     L1EC2
        jmp     L1E0F

L1E21:  .byte   $CD
PI04:   sty     $5C
        bne     L1E2C
PRINTX: .byte   $20
SCROLL_INFO:
        .byte   $AC
        .byte   $1E
SCI1:   jmp     L1E0F

L1E2C:  cmp     #$44
        bne     L1E36
        jsr     L1EC2
        jmp     L1E0F

L1E36:  cmp     #$1D
        bne     L1E40
        jsr     L1EAC
        .byte   $4C
SCI2:   .byte   $0F
        .byte   $1E
L1E40:  cmp     #$11
        bne     L1E51
L1E44:  jsr     L23F4
RESET_KEYS_AMMO:
        jsr     L23F4
        jsr     L23F4
        jsr     L3B4F
        rts

L1E51:  cmp     KEY_MOVE_DOWN
        beq     L1E44
        jmp     L1E0F

L1E59:  jsr     L3B5A
        lda     NEW_LEFT
        cmp     #$01
        bne     L1E6E
        jsr     L1EC2
        lda     #$00
        sta     NEW_LEFT
        jmp     L1E59

L1E6E:  lda     NEW_RIGHT
        cmp     #$01
        bne     L1E80
        jsr     L1EAC
        lda     #$00
INTRO_SCREEN:
        sta     NEW_RIGHT
        jmp     L1E59

L1E80:  lda     NEW_DOWN
        cmp     #$01
        bne     L1E9B
        jsr     L23F4
        jsr     L23F4
        jsr     L23F4
        lda     #$0F
        .byte   $8D
        .byte   $4B
ISLOOP: ora     #$A9
        brk
        sta     NEW_DOWN
        rts

L1E9B:  jmp     L1E59

L1E9E:  brk
L1E9F:  brk
L1EA0:  ldy     L1E9F
        .byte   $B9
        .byte   $BE
IS001:  .byte   $BF
        eor     #$80
        sta     $BFBE,y
        rts

L1EAC:  lda     L1E9F
IS002:  cmp     L1E9E
        bne     L1EB5
        rts

L1EB5:  .byte   $20
IS003:  ldy     #$1E
        inc     L1E9F
        jsr     L1EA0
        jsr     L1ED7
IS004:  rts

L1EC2:  lda     L1E9F
        cmp     #$01
        bne     L1ECA
        rts

L1ECA:  .byte   $20
        .byte   $A0
IS005:  asl     $9FCE,x
        asl     $A020,x
        asl     $D720,x
        .byte   $1E
        rts

L1ED7:  .byte   $A2
IS006:  .byte   $20
L1ED9:  .byte   $BD
        brk
IS011:  eor     L13C9,x
        bne     L1EEB
        lda     UNIT_C,x
        cmp     L1E9F
        bne     L1EEB
        jmp     L1EF1

L1EEB:  inx
        cpx     #$30
        bne     L1ED9
IS012:  rts

L1EF1:  lda     UNIT_LOC_X,x
        sta     UNIT_LOC_X
        sec
        sbc     #$05
        sta     $BB
        lda     UNIT_LOC_Y,x
        sta     UNIT_LOC_Y
IS013:  dec     UNIT_LOC_Y
        sec
        sbc     #$04
        sta     $BC
        jsr     L17FD
        lda     #$11
        .byte   $20
        iny
IS014:  .byte   $3B
        rts

L1F13:  .byte   $A6
MENU_UP:ldx     L00BD,y
        brk
        .byte   $52
        ldy     #$00
        cmp     #$40
MENUP1: beq     L1F20
        sta     ($04),y
L1F20:  lda     TILE_DATA_TM,x
        iny
        cmp     #$40
        beq     L1F2A
        sta     ($04),y
L1F2A:  .byte   $BD
MENU_DOWN:
        brk
        .byte   $54
        iny
        cmp     #$40
        beq     L1F34
        .byte   $91
MENDN1: .byte   $04
L1F34:  lda     TILE_DATA_ML,x
        ldy     #$28
        cmp     #$40
        beq     L1F3F
        sta     ($04),y
L1F3F:  lda     TILE_DATA_MM,x
START_INTRO_MUSIC:
        iny
        cmp     #$40
        beq     L1F49
        sta     ($04),y
L1F49:  lda     TILE_DATA_MR,x
        iny
        cmp     #$40
        beq     L1F53
        sta     ($04),y
L1F53:  lda     TILE_DATA_BL,x
        ldy     #$50
        cmp     #$40
EXEC_COMMAND:
        beq     L1F5E
        sta     ($04),y
L1F5E:  lda     TILE_DATA_BM,x
        iny
        cmp     #$40
        beq     L1F68
        sta     ($04),y
L1F68:  lda     TILE_DATA_BR,x
        iny
        cmp     #$40
        beq     EXEC1
        sta     ($04),y
EXEC1:  rts

L1F73:  ldx     $C5
        lda     L19A6,x
        sta     $04
        lda     L19AD,x
        sta     $05
        lda     $C4
        asl     a
        clc
        adc     $C4
EXEC02: adc     $04
        sta     $04
        lda     $05
        adc     #$00
        sta     $05
        .byte   $A0
EXEC05: brk
        lda     ($04),y
        eor     #$80
        sta     ($04),y
        iny
        lda     ($04),y
        eor     #$80
        sta     ($04),y
        iny
EXEC06: lda     ($04),y
        eor     #$80
        sta     ($04),y
        ldy     #$28
        lda     ($04),y
        eor     #$80
EXEC07: sta     ($04),y
        iny
CYCLE_CONTROLS:
        lda     ($04),y
        eor     #$80
        sta     ($04),y
        iny
        lda     ($04),y
        eor     #$80
        sta     ($04),y
        ldy     #$50
        lda     ($04),y
        eor     #$80
        .byte   $91
CCON2:  .byte   $04
        iny
        lda     ($04),y
        eor     #$80
        sta     ($04),y
        iny
CCON3:  lda     ($04),y
        eor     #$80
        sta     ($04),y
        rts

L1FD2:  jsr     L216F
        lda     #$01
        sta     $C7
        .byte   $20
CONTROLTEXT:
        rts

        and     (L0020,x)
        .byte   $47
        and     $B6A6,y
        lda     TILE_ATTRIB,x
        and     #$40
        cmp     #$40
        beq     L1FF1
        lda     #$00
        sta     $C6
        jmp     L2051

L1FF1:  ldx     $B6
        cpx     #$29
        beq     L2002
        .byte   $E0
CONTROLSTART:
        and     $07F0
CYCLE_MAP:
        cpx     #$C7
        beq     L2002
        jmp     CYM1

L2002:  .byte   $BD
L2003:  brk
        bvc     *-121
        ldx     L0020,y
        .byte   $2E
        .byte   $39
CYM1:   lda     #$00
        .byte   $8D
        .byte   $5F
DISPLAY_MAP_NAME:
        and     ($A9,x)
L2010:  .byte   $62
DMN1:   sta     $04
        lda     #$46
        sta     $05
        jsr     L23C8
L201A:  lda     #$12
        sta     L094A
L201F:  .byte   $20
L2020:  .byte   $14
        .byte   $1B
        jsr     L27E5
CALC_MAP_NAME:
        lda     L094A
        cmp     #$00
        bne     L201F
        .byte   $AE
L202D:  .byte   $5F
L202E:  and     ($A9,x)
        rol     $C29D
        .byte   $BF
        inc     L215F
        lda     L215F
L203A:  cmp     #$08
        bne     L201A
        lda     #$00
        .byte   $85
L2041:  dec     L0020
        .byte   $FD
L2044:  .byte   $17
L2045:  .byte   $20
        rts

L2047:  and     (L0020,x)
        ora     (CUR_PATTERN_H),y
        .byte   $A5
L204C:  cmp     #$C9
REVERSE_MENU_OPTION:
        .byte   $FF
        bne     L205D
L2051:  lda     #$6C
L2053:  sta     $04
        lda     #$46
        sta     $05
L2059:  .byte   $20
L205A:  iny
        .byte   $23
RMO1:   rts

L205D:  ldx     $C9
        lda     UNIT_TYPE,x
        sta     $C0
        lda     UNIT_A,x
        .byte   $85
MENUY:  .byte   $C1
MENU_CHART_L:
        lda     #$00
        .byte   $9D
        brk
CHANGE_DIFFICULTY_LEVEL:
        eor     L0AA9,x
        jsr     L3BC8
        lda     $C0
        cmp     #$80
        beq     L207C
        jmp     L20B3

L207C:  lda     $C1
        cmp     #$00
        bne     L208D
        lda     L45E3
        ora     #$01
        sta     L45E3
        jmp     L20A4

L208D:  cmp     #$01
        bne     L209C
        lda     L45E3
        ora     #$02
        sta     L45E3
        jmp     L20A4

L209C:  lda     L45E3
        ora     #$04
        sta     L45E3
L20A4:  lda     #$80
        sta     $04
        lda     #$46
        sta     $05
DIFF_LEVEL:
        .byte   $20
ROBOT_FACE:
        iny
        .byte   $23
        jsr     L26A1
        rts

L20B3:  cmp     #$81
        bne     L20CF
        lda     $C1
        clc
        adc     L45E6
        sta     L45E6
        lda     #$C3
        sta     $04
        .byte   $A9
FACE_LEVEL:
        lsr     $85
        .byte   $05
SET_DIFF_LEVEL:
        jsr     L23C8
        jsr     L2472
        rts

L20CF:  cmp     #$82
        .byte   $D0
SDLE1:  clc
        lda     $C1
        clc
        adc     L45E7
SDLE2:  .byte   $8D
SET_DIFF_EASY:
        .byte   $E7
        .byte   $45
SDE1:   lda     #$AA
        sta     $04
        lda     #$46
        sta     $05
        jsr     L23C8
        jsr     L2472
SDE2:   rts

        cmp     #$83
        bne     L210D
        .byte   $A5
SET_DIFF_HARD:
        cmp     (L0018,x)
SDH1:   adc     L45E4
        sta     L45E4
        bcc     L20FF
        lda     #$FF
        .byte   $8D
SDH2:   cpx     L0045
L20FF:  lda     #$96
        sta     $04
SDH4:   lda     #$46
        sta     $05
        jsr     L23C8
        .byte   $20
MAP_CHART_L:
        nop
        .byte   $25
L210D:  cmp     #$84
        bne     L2128
        .byte   $A5
MAP_CHART_H:
        cmp     (L0018,x)
        adc     L45E5
        .byte   $8D
        .byte   $E5
EMP_FLASH:
        eor     $A9
EMPF1:  cmp     $0485,y
        lda     #$46
L2120:  sta     $05
        jsr     L23C8
        jsr     L25EA
L2128:  cmp     #$85
        bne     L2143
        lda     $C1
        clc
        adc     L45E8
        sta     L45E8
        lda     #$F1
        sta     $04
        lda     #$46
        sta     $05
        jsr     L23C8
        .byte   $20
        .byte   $72
L2142:  .byte   $24
L2143:  cmp     #$86
        bne     L215E
        lda     $C1
        clc
        .byte   $6D
        .byte   $E9
L214C:  eor     $8D
        sbc     #$45
        lda     #$05
        sta     $04
        lda     #$47
        sta     $05
        jsr     L23C8
        jsr     L2472
L215E:  rts

L215F:  brk
L2160:  lda     $C4
        clc
        adc     $BB
        sta     $B9
        lda     $C5
        clc
        adc     $BC
        sta     $BA
        rts

L216F:  lda     #$10
        jsr     L3BC8
        lda     #$05
        sta     $C4
        lda     #$03
        sta     $C5
        lda     #$01
        sta     $C6
        jsr     L1F73
L2183:  jsr     L1B14
        jsr     L27E5
        lda     UNIT_TYPE
        cmp     #$00
        bne     L2195
        lda     #$00
        sta     $C6
        rts

L2195:  lda     L45F4
        cmp     #$02
        bne     L219C
L219C:  jsr     L08BC
        cmp     #$00
        beq     L21A3
L21A3:  cmp     #$1D
        bne     L21AA
        inc     $C4
        rts

L21AA:  cmp     #$9D
        bne     L21B1
        dec     $C4
        rts

L21B1:  cmp     #$11
        bne     L21B8
        inc     $C5
        rts

L21B8:  cmp     #$91
        bne     L21BF
        dec     $C5
        rts

L21BF:  cmp     KEY_MOVE_LEFT
        bne     L21C7
        dec     $C4
        rts

L21C7:  cmp     KEY_MOVE_DOWN
        .byte   $D0
EMPF2:  .byte   $03
ANIMATE_WATER:
        inc     $C5
        rts

        cmp     KEY_MOVE_RIGHT
        bne     L21D7
AW00:   inc     $C4
        rts

L21D7:  cmp     KEY_MOVE_UP
        bne     AW01
        dec     $C5
        rts

AW01:   jmp     L2183

L21E2:  jsr     L216F
        lda     $BF
        lda     #$00
        sta     $C6
        jsr     L17FD
        jsr     L2160
        jsr     L3B11
        lda     $C9
        sta     L237B
        jsr     L3947
        lda     $B6
        tay
        lda     TILE_ATTRIB,y
        and     #$04
        cmp     #$04
        beq     L2219
        lda     #$48
L220A:  sta     $04
        lda     #$46
        sta     $05
        jsr     L23C8
        lda     #$0B
        jsr     L3BC8
        rts

L2219:  lda     $B6
        sta     L2377
        lda     $B9
        sta     L2379
        lda     $BA
        sta     L237A
        lda     #$01
        sta     $C6
        jsr     L1F73
L222F:  jsr     L1B14
        jsr     L27E5
        lda     UNIT_TYPE
        cmp     #$00
        bne     L2241
        lda     #$00
        sta     $C6
        rts

L2241:  lda     L45F4
        cmp     #$02
        bne     L224B
        jmp     L22A1

L224B:  jsr     L08BC
        cmp     #$00
        beq     L222F
        cmp     #$1D
        bne     L225B
        inc     $C4
        jmp     L22EB

L225B:  cmp     #$9D
        bne     L2264
        dec     $C4
        jmp     L22EB

L2264:  cmp     #$11
        bne     L226D
        inc     $C5
        jmp     L22EB

L226D:  cmp     #$91
        bne     L2276
        dec     $C5
        jmp     L22EB

L2276:  cmp     KEY_MOVE_LEFT
        bne     L2280
        dec     $C4
        jmp     L22EB

L2280:  cmp     KEY_MOVE_DOWN
        bne     L228A
        inc     $C5
        jmp     L22EB

L228A:  cmp     KEY_MOVE_RIGHT
        bne     L2294
        inc     $C4
        jmp     L22EB

L2294:  cmp     KEY_MOVE_UP
        bne     L229E
        dec     $C5
        jmp     L22EB

L229E:  jmp     L222F

L22A1:  jsr     L3B5A
        lda     NEW_RIGHT
        cmp     #$01
        bne     L22B5
        inc     $C4
        lda     #$00
        .byte   $8D
HVAC1:  .byte   $7C
        .byte   $5C
        jmp     L22EB

L22B5:  lda     NEW_LEFT
        cmp     #$01
        bne     L22C6
        dec     $C4
        lda     #$00
        sta     NEW_LEFT
        jmp     L22EB

L22C6:  lda     NEW_DOWN
        cmp     #$01
        bne     L22D7
        inc     $C5
        lda     #$00
        .byte   $8D
        .byte   $7A
HVAC2:  .byte   $5C
        jmp     L22EB

L22D7:  lda     NEW_UP
        cmp     #$01
        bne     L22E8
        dec     $C5
        lda     #$00
        sta     NEW_UP
        jmp     L22EB

L22E8:  jmp     L222F

L22EB:  lda     #$00
        sta     $C6
        jsr     L17FD
        lda     $C4
        clc
        adc     $BB
        sta     $B9
        sta     L237C
        lda     $C5
        clc
        adc     $BC
        sta     $BA
        sta     L237D
        jsr     L3947
CINE2:  lda     $B6
        tay
        lda     TILE_ATTRIB,y
        and     #$20
        cmp     #$20
        beq     L2318
CINE3:  .byte   $4C
        .byte   $21
CINE4:  .byte   $23
L2318:  jsr     L3AED
        lda     $C9
        cmp     #$FF
WATER_TIMER:
        .byte   $F0
WATER_TEMP1:
        .byte   $11
HVAC_STATE:
        .byte   $A9
CINEMA_STATE:
        .byte   $59
ELEVATOR_SELECT:
        sta     $04
        lda     #$46
        sta     $05
        jsr     L23C8
        lda     #$0B
        jsr     L3BC8
        rts

ELS1:   lda     #$06
        jsr     L3BC8
        ldy     #$00
        lda     ($FD),y
        sta     ELS8
        lda     L2377
        sta     ($FD),y
        lda     L2379
        sta     $B9
        lda     L237A
        sta     $BA
        jsr     L3947
        .byte   $AD
ELS5:   sei
        .byte   $23
        cmp     #$94
        bne     L2359
        lda     #$09
L2359:  sta     ($FD),y
        lda     #$01
        sta     $C7
        lda     L237B
        .byte   $C9
ELS6:   .byte   $FF
        bne     L2367
        rts

L2367:  ldx     L237B
        lda     L237C
        .byte   $9D
ELS7:   rti

        eor     $7DAD,x
        .byte   $23
        sta     UNIT_LOC_Y,x
        rts

L2377:  brk
ELS8:   brk
L2379:  brk
L237A:  brk
L237B:  brk
L237C:  brk
L237D:  brk
L237E:  lda     UNIT_LOC_X
        sec
ELS9:   sbc     #$05
        sta     $BB
ELS9B:  lda     UNIT_LOC_Y
        sec
        sbc     #$03
        sta     $BC
        lda     #$01
        sta     $C7
        rts

ELS10:  ldx     $BF
        lda     UNIT_LOC_X,x
; unused
ELS11:  cmp     $BB
        .byte   $90
SELS5:  .byte   $1F
        lda     $BB
        clc
        adc     #$0A
        cmp     UNIT_LOC_X,x
        bcc     L23BB
        lda     UNIT_LOC_Y,x
        cmp     $BC
        bcc     L23BB
        lda     $BC
        clc
SELS8:  adc     #$06
        cmp     UNIT_LOC_Y,x
        bcc     L23BB
        lda     #$01
        sta     $C7
L23BB:  rts

        lda     #$F6
        sta     $04
        lda     #$45
SELS9:  sta     $05
        jsr     L23C8
        rts

L23C8:  jsr     L23F4
        ldy     #$00
        sty     L23F3
L23D0:  lda     ($04),y
        cmp     #$00
        bne     L23D7
        rts

L23D7:  cmp     #$FF
        bne     L23E6
        ldx     #$00
SELS10: stx     L23F3
ELEVATOR_MAX_FLOOR:
        .byte   $20
ELEVATOR_CURRENT_FLOOR:
        .byte   $F4
ELEVATOR_INVERT:
        .byte   $23
        jmp     L23EF

L23E6:  ldx     L23F3
        sta     $BFB9,x
        .byte   $EE
        .byte   $F3
ELEVATOR_INC:
        .byte   $23
L23EF:  iny
        jmp     L23D0

L23F3:  brk
L23F4:  ldx     #$00
L23F6:  .byte   $BD
ELVIN1: sta     ($BF),y
        sta     $BF69,x
        lda     $BFB9,x
        sta     $BF91,x
        inx
        .byte   $E0
ELEVATOR_DEC:
        .byte   $27
        bne     L23F6
        ldx     #$00
        lda     #$20
L240B:  .byte   $9D
ELVDE1: lda     $E8BF,y
        cpx     #$27
        bne     L240B
        rts

L2414:  lda     UNIT_HEALTH
        lsr     a
        .byte   $85
ELEVATOR_FIND_XY:
        cpy     #$A0
ELXY1:  brk
L241C:  cpy     $C0
        beq     L2429
        lda     #$7E
        sta     $BBA0,y
        iny
        jmp     L241C

L2429:  lda     UNIT_HEALTH
        .byte   $29
ELXY5:  ora     ($C9,x)
        ora     ($D0,x)
        asl     $A9
ELXY10: adc     $A099,x
        .byte   $BB
        iny
L2438:  cpy     #$06
        beq     L2445
        lda     #$20
        sta     $BBA0,y
        iny
        jmp     L2438

L2445:  rts

L2446:  lda     #$0D
        jsr     L3BC8
        lda     L45EC
        cmp     #$00
        beq     L2453
        rts

L2453:  lda     #$03
SET_CONTROLS:
        sta     L45EC
        lda     #$14
        sta     L094B
        inc     L45EB
SETC1:  .byte   $AD
        .byte   $EB
SETC2:  eor     $C9
        ora     $F0
        .byte   $03
        jmp     L2472

        lda     #$00
        .byte   $8D
        .byte   $EB
STANDARD_CONTROLS:
        eor     $4C
        .byte   $72
        .byte   $24
L2472:  jsr     L24E6
L2475:  lda     L45EB
        cmp     #$00
        .byte   $D0
SET_CUSTOM_KEYS:
        ora     ($60,x)
        cmp     #$05
        bne     L2487
        lda     #$00
SCK00:  sta     L45EB
        rts

L2487:  cmp     #$01
        bne     L249C
        lda     L45E6
        cmp     #$00
        bne     L2498
        inc     L45EB
        jmp     L2475

L2498:  .byte   $20
        .byte   $2B
SCK01:  and     $60
L249C:  cmp     #$02
        bne     L24B1
        lda     L45E7
        cmp     #$00
        bne     L24AD
        inc     L45EB
        jmp     L2475

L24AD:  jsr     L2551
        rts

L24B1:  cmp     #$03
        bne     KEYS_DEFINED
        lda     L45E8
        cmp     #$00
        bne     L24C2
        inc     L45EB
        jmp     L2475

L24C2:  jsr     L2577
        rts

KEYS_DEFINED:
        .byte   $C9
PET_SCREEN_SHAKE:
        .byte   $04
        bne     L24DB
        lda     L45E9
        cmp     #$00
PSS4:   bne     L24D7
        inc     L45EB
        jmp     L24DB

L24D7:  .byte   $20
        .byte   $9D
PSS4A:  and     $60
L24DB:  lda     #$00
        sta     L45EB
        jsr     L24E6
        .byte   $4C
PSS0:   .byte   $72
        .byte   $24
L24E6:  lda     L45EB
        cmp     #$00
        beq     L24EE
        rts

L24EE:  lda     L45E6
        cmp     #$00
        beq     L24FB
        lda     #$01
        sta     L45EB
PSS1:   rts

L24FB:  .byte   $AD
        .byte   $E7
PSS2:   eor     $C9
        brk
        beq     L2508
        lda     #$02
        sta     L45EB
        rts

L2508:  lda     L45E8
        cmp     #$00
        beq     L2515
        lda     #$03
        sta     L45EB
        rts

L2515:  lda     L45E9
        cmp     #$00
        beq     L2522
        lda     #$04
        sta     L45EB
        rts

L2522:  lda     #$00
        sta     L45EB
        jsr     L25C3
        rts

        lda     #$01
        sta     $BB8A
        sta     $BBB2
PET_BORDER_FLASH:
        ldy     #$00
L2535:  lda     $B440,y
        sta     $B748,y
        iny
        cpy     #$40
        bne     L2535
        lda     L45E6
        .byte   $85
PBF5:   .byte   $BD
PBF10:  lda     #$B8
        sta     $04
        lda     #$BB
        sta     $05
PBF11:  .byte   $20
        .byte   $6C
PBF12:  .byte   $27
        rts

L2551:  lda     #$05
        sta     $BB8A
        sta     $BBB2
        ldy     #$00
L255B:  lda     $B4C0,y
        sta     $B748,y
        iny
        cpy     #$40
        bne     L255B
        lda     L45E7
        sta     L00BD
        .byte   $A9
PBF20:  clv
        .byte   $85
PBF21:  .byte   $04
        lda     #$BB
        sta     $05
        jsr     L276C
        rts

L2577:  lda     #$07
        sta     $BB8A
        sta     $BBB2
        ldy     #$00
        lda     $B400,y
FLASH_STATE:
        .byte   $99
OUCH1:  pha
        .byte   $B7
        iny
        cpy     #$40
        .byte   $D0
OUCH2:  sbc     $AD,x
        inx
        eor     $85
        .byte   $BD
OUCH3:  lda     #$B8
        sta     $04
        lda     #$BB
DEMATERIALIZE:
        sta     $05
        jsr     L276C
        rts

        lda     #$06
        sta     $BB8A
        sta     $BBB2
        ldy     #$00
L25A7:  lda     $B480,y
        sta     $B748,y
        iny
        cpy     #$40
        bne     L25A7
        lda     L45E9
        sta     L00BD
        lda     #$B8
        sta     $04
        lda     #$BB
        sta     $05
        jsr     L276C
        rts

L25C3:  ldy     #$00
        lda     #$00
L25C7:  .byte   $99
DEMA1:  pha
        .byte   $B7
        iny
        cpy     #$40
        bne     L25C7
        rts

L25D0:  lda     #$0C
        jsr     L3BC8
        inc     L45EA
        lda     L45EA
        .byte   $C9
DEMA2:  .byte   $02
        bne     L25E2
        jmp     L25EA

L25E2:  lda     #$00
        sta     L45EA
        jmp     L25EA

L25EA:  jsr     L262D
        lda     L45EA
        cmp     #$00
        bne     L25F5
        rts

L25F5:  cmp     #$01
        .byte   $D0
; unused
ANP1:   ora     $AD,x
        cpx     L0045
        lda     #$64
        cmp     #$00
        bne     L260A
        lda     #$00
        .byte   $8D
ANP2:   nop
        eor     $4C
        nop
        .byte   $25
L260A:  .byte   $20
RENDER_MAP:
        ror     MAP_X,x
        rts

        cmp     #$02
        bne     L2625
        lda     L45E5
        cmp     #$00
        bne     L2621
        lda     #$00
        sta     L45EA
        .byte   $4C
        nop
DSMP01: .byte   $25
L2621:  jsr     L2658
        rts

L2625:  lda     #$00
        sta     L45EA
        jmp     L25EA

L262D:  lda     L45EA
        cmp     #$00
        beq     L2635
        rts

L2635:  lda     L45E4
        cmp     #$00
DSMP10: beq     L2642
        lda     #$01
        sta     L45EA
        rts

L2642:  lda     L45E5
        cmp     #$00
        beq     L264F
        lda     #$02
        sta     L45EA
        rts

L264F:  lda     #$00
        sta     L45EA
        jsr     L2694
        rts

L2658:  ldy     #$00
L265A:  lda     $B840,y
DISPLAY_MAP:
        sta     $B708,y
        iny
        cpy     #$40
        bne     L265A
        lda     L45E5
        sta     L00BD
        .byte   $A9
MAP_KEY_WAIT:
        ldx     $0485
        lda     #$BB
        sta     $05
        jsr     L276C
MAPS1:  rts

        ldy     #$00
        lda     $B800,y
        sta     $B708,y
        iny
        cpy     #$40
        .byte   $D0
MAPS2:  sbc     $AD,x
        cpx     L0045
        sta     L00BD
        lda     #$AE
        sta     $04
        lda     #$BB
        sta     $05
        .byte   $20
MAPS3:  jmp     (L6027)

L2694:  ldy     #$00
        lda     #$00
L2698:  sta     $B708,y
        iny
        cpy     #$40
        bne     L2698
MAPS4:  rts

L26A1:  ldy     #$00
        lda     #$00
L26A5:  sta     $B788,y
        iny
        cpy     #$60
        bne     L26A5
        .byte   $AD
        .byte   $E3
MAPS5:  eor     MAP_WINDOW_Y
        ora     ($C9,x)
        ora     ($D0,x)
        ora     a:$A0
L26B8:  lda     $B880,y
        sta     $B788,y
MAPS6:  iny
        cpy     #$20
        bne     L26B8
        lda     L45E3
        and     #$02
        cmp     #$02
        bne     L26D9
        .byte   $A0
MKW1:   brk
L26CE:  lda     $B8A0,y
        sta     $B7A8,y
        iny
        cpy     #$20
        bne     L26CE
L26D9:  lda     L45E3
        and     #$04
        .byte   $C9
MKW2:   .byte   $04
        bne     L26EF
        ldy     #$00
L26E4:  lda     $B8C0,y
        sta     $B7C8,y
MKW3:   iny
        cpy     #$20
        bne     L26E4
L26EF:  rts

        lda     L099F
        .byte   $CD
        .byte   $E4
MKW4:   .byte   $27
        bne     L26F9
        rts

L26F9:  sta     L27E4
        lda     L099D
        .byte   $85
MKW5:   lda     $BFA9,x
        sta     $FC
        lda     #$D7
        sta     $FB
        .byte   $20
MKW6:   jmp     (LAD27)

        .byte   $9E
        ora     #$85
        lda     $BFA9,x
        .byte   $85
MKW7:   .byte   $FC
        lda     #$DB
        sta     $FB
        jsr     L27A3
        .byte   $AD
        .byte   $9F
MKW8:   ora     #$85
        lda     $BFA9,x
        sta     $FC
        lda     #$DE
        .byte   $85
MKW9:   .byte   $FB
        jsr     L27A3
        lda     #$3A
        sta     $BFDA
        .byte   $8D
MKW12:  cmp     $60BF,x
L2735:  lda     #$00
        sta     L27E2
        lda     L00BD
        ldx     #$02
        ldy     #$4C
L2740:  sty     L27E1
        lsr     a
L2744:  rol     a
        bcs     L274C
        cmp     L27DE,x
        bcc     L2750
L274C:  .byte   $FD
TOGGLE_PLAYER_ROBOTS:
        dec     L3827,x
L2750:  rol     L27E1
        bcc     L2744
        sta     L27E3
        lda     L27E1
        ldy     L27E2
        sta     ($02),y
        .byte   $EE
        .byte   $E2
TPR1:   .byte   $27
        lda     L27E3
        ldy     #$13
        dex
        bpl     L2740
        rts

L276C:  lda     #$00
        .byte   $8D
        .byte   $E2
MAP_RIGHT:
        .byte   $27
        lda     L00BD
        ldx     #$02
        ldy     #$4C
L2777:  sty     L27E1
        lsr     a
L277B:  rol     a
        bcs     L2783
        cmp     L27DE,x
        bcc     L2787
L2783:  .byte   $FD
        .byte   $DE
MAPR1:  .byte   $27
MAP_LEFT:
        sec
L2787:  rol     L27E1
        bcc     L277B
        sta     L27E3
        lda     L27E1
        ldy     L27E2
        sta     ($04),y
        inc     L27E2
        .byte   $AD
MAPL1:  .byte   $E3
MAP_UP: .byte   $27
        ldy     #$13
        dex
        bpl     L2777
        rts

L27A3:  lda     #$00
        sta     L27E2
        lda     L00BD
        ldx     #$02
        ldy     #$4C
L27AE:  .byte   $8C
        .byte   $E1
MAPU1:  .byte   $27
MAP_DOWN:
        lsr     a
L27B2:  rol     a
        bcs     L27BA
        cmp     L27DE,x
        bcc     L27BE
L27BA:  sbc     L27DE,x
        sec
L27BE:  rol     L27E1
        bcc     L27B2
        .byte   $8D
        .byte   $E3
MAPD1:  .byte   $27
BLINK_ROBOTS:
        lda     L27E1
        .byte   $E0
BLRB01: .byte   $02
        beq     L27D5
        ldy     L27E2
        sta     ($04),y
        inc     L27E2
L27D5:  lda     L27E3
        ldy     #$13
        dex
        bpl     L27AE
        rts

L27DE:  .byte   $80
        ldy     #$C8
L27E1:  .byte   $01
L27E2:  brk
L27E3:  brk
L27E4:  .byte   $FF
L27E5:  lda     $C7
        cmp     #$01
        bne     L27F9
        lda     L0949
        cmp     #$01
        bne     L27F9
        lda     #$00
        sta     $C7
        jsr     L17FD
L27F9:  lda     L0949
        cmp     #$01
        beq     L2801
        rts

L2801:  lda     #$00
        sta     L0949
        ldx     #$FF
        sta     $BF
L280A:  inc     $BF
        ldx     $BF
        cpx     #$40
L2810:  bne     L2813
        rts

L2813:  lda     UNIT_TYPE,x
        cmp     #$00
        bne     BLRB10
BLRB02: jmp     L280A

BLRB10: lda     UNIT_TIMER_A,x
        cmp     #$00
        beq     L282A
        dec     UNIT_TIMER_A,x
        .byte   $4C
L2828:  asl     a
        plp
L282A:  lda     UNIT_TYPE,x
        .byte   $C9
BLINK_PLAYER:
        clc
        bcs     L280A
        tay
        lda     L2841,y
        sta     L283F
        lda     L2859,y
        .byte   $8D
        rti

BPL5:   plp
        .byte   $4C
L283F:  brk
        brk
L2841:  .byte   $E7
L2842:  .byte   $E7
        rts

        lda     $8A
        adc     L30D7,x
        adc     (L0018),y
        ldx     $B36A
        dec     $04E9
        .byte   $EB
        .byte   $7B
        iny
        bcs     L2862
        bcs     L2842
        .byte   $02
L2859:  plp
        plp
        and     L3339,y
        and     (UNIT),y
        .byte   $2C
        rol     a
L2862:  .byte   $34
        .byte   $34
        .byte   $33
        and     (CURSOR_X),y
        and     (CURSOR_Y),y
        .byte   $2F
        rol     a
        rol     a
        .byte   $37
        rol     a
        and     #$28
        .byte   $1C
L2871:  lda     #$00
        sta     L45E3
        sta     L45E4
        sta     L45E5
        sta     L45E6
        sta     L45E7
        sta     L45E8
        .byte   $8D
        .byte   $E9
BLPL1:  eor     $8D
        nop
        eor     $8D
        .byte   $EB
        eor     $8D
BLPL2:  .byte   $EF
BP_STATUS:
        .byte   $45
BP_ROBOTS:
        .byte   $8D
BIGMAP_X:
        .byte   $F0
BIGMAP_Y:
        .byte   $45
CLEAR_SCREEN:
        sta     L45EE
        .byte   $8D
CS01:   ldy     #$09
        sta     L099F
        sta     MG02
        sta     L099D
        rts

L28A4:  .byte   $AD
        .byte   $7A
CS02:   asl     a:$C9
        bne     L28AE
        jmp     L28B6

L28AE:  .byte   $C9
XLOC:   .byte   $02
; unused
PCHAR:  .byte   $D0
PIXELPLOTFIND:
        .byte   $03
        jmp     L28CC

        rts

L28B6:  ldx     #$30
L28B8:  lda     UNIT_TYPE,x
        cmp     #$00
        beq     L28C6
        cmp     #$80
        beq     L28C6
        asl     UNIT_A,x
L28C6:  inx
        cpx     #$40
        bne     L28B8
        rts

L28CC:  ldx     #$00
L28CE:  lda     UNIT_TYPE,x
PCADR2: cmp     #$02
        beq     L28DF
        cmp     #$03
PP01:   beq     L28DF
L28D9:  inx
        cpx     #$1C
        bne     L28CE
        rts

L28DF:  lda     #$04
        sta     UNIT_TYPE,x
PP02:   jmp     L28D9

        jmp     L280A

        lda     #$00
        ldx     $BF
        lda     UNIT_A,x
        cmp     #$01
        beq     L28F8
PP03:   .byte   $4C
        .byte   $42
PP04:   .byte   $29
L28F8:  jsr     L298C
        lda     UNIT_LOC_X,x
        cmp     UNIT_LOC_X
        bne     L291A
        lda     UNIT_LOC_Y,x
        cmp     UNIT_LOC_Y
PP05:   .byte   $D0
PX:     .byte   $0F
PY:     .byte   $EE
PIXEL:  rti

PIXEL2: .byte   $5D
PIXELPLOT:
        inc     UNIT_LOC_X,x
        jsr     L299E
        jsr     L237E
        jmp     L2923

L291A:  inc     UNIT_LOC_X,x
        jsr     L299E
PIXELUNPLOT:
        jsr     ELS10
L2923:  ldx     $BF
        lda     UNIT_LOC_X,x
        cmp     UNIT_C,x
        beq     L2935
        lda     #$06
        sta     UNIT_TIMER_A,x
        .byte   $4C
        asl     a
LEFTSCREEN_H:
        plp
L2935:  lda     #$64
        sta     UNIT_TIMER_A,x
        lda     #$00
        sta     UNIT_A,x
        jmp     L280A

        jsr     L298C
        lda     UNIT_LOC_X,x
        cmp     UNIT_LOC_X
        bne     L2964
        lda     UNIT_LOC_Y,x
        cmp     UNIT_LOC_Y
        bne     L2964
        dec     UNIT_LOC_X
        dec     UNIT_LOC_X,x
        jsr     L299E
        jsr     L237E
        jmp     L296D

L2964:  .byte   $DE
        rti

LEFTSCREEN_L:
        eor     $9E20,x
        and     #$20
        .byte   $93
        .byte   $23
L296D:  ldx     $BF
        lda     UNIT_LOC_X,x
        cmp     UNIT_B,x
        beq     L297F
        lda     #$06
        sta     UNIT_TIMER_A,x
        jmp     L280A

L297F:  lda     #$64
        sta     UNIT_TIMER_A,x
        lda     #$01
        sta     UNIT_A,x
        jmp     L280A

L298C:  lda     UNIT_LOC_X,x
        sta     $B9
        lda     UNIT_LOC_Y,x
        sta     $BA
        lda     #$CC
PIXELMAP:
        sta     $B6
        jsr     L392E
        rts

L299E:  lda     UNIT_LOC_X,x
        sta     $B9
        lda     UNIT_LOC_Y,x
        sta     $BA
PLAY_SOUND:
        lda     #$F2
        sta     $B6
        jsr     L392E
        rts

        lda     #$01
        sta     $CA
        jsr     L29FE
        lda     L45F1
        and     #$03
        cmp     #$00
        beq     PSND1
        cmp     #$01
        beq     L29D2
        cmp     #$02
        beq     L29D8
        cmp     #$03
        beq     L29DE
PSND1:  jsr     L3AB5
        jmp     L29E1

L29D2:  jsr     L3A7D
        jmp     L29E1

L29D8:  jsr     L3A45
PSND2:  jmp     L29E1

L29DE:  jsr     PRD5
L29E1:  jsr     ELS10
        ldx     $BF
        lda     #$0A
        sta     UNIT_TIMER_A,x
        dec     UNIT_TIMER_B,x
        .byte   $BD
PATTERN_L_TEMP:
        rti

PATTERN_H_TEMP:
        .byte   $5B
DATA_LINE_TEMP:
        .byte   $C9
TEMPO_TEMP:
        brk
SOUND_LIBRARY_L:
        bne     L29FB
        lda     UNIT_D,x
        sta     UNIT_TYPE,x
L29FB:  jmp     L280A

L29FE:  .byte   $AD
L29FF:  sbc     (L0045),y
        beq     L2A06
        asl     a
        bcc     L2A08
L2A06:  .byte   $49
SOUND_LIBRARY_H:
        .byte   $1D
L2A08:  sta     L45F1
        rts

        ldx     $BF
        dec     UNIT_TIMER_B,x
        lda     UNIT_TIMER_B,x
        cmp     #$00
        bne     L2A2F
        dec     UNIT_A,x
MUSIC_ROUTINE:
        lda     UNIT_A,x
        cmp     #$00
L2A20:  bne     L2A2F
L2A22:  ldx     $BF
        lda     #$00
        sta     UNIT_TYPE,x
        .byte   $8D
PS10:   .byte   $EF
        eor     $4C
        asl     a
        plp
L2A2F:  lda     UNIT_LOC_X,x
        sta     $B9
        .byte   $BD
PS15:   .byte   $80
        eor     $BA85,x
        jsr     L3AED
        lda     $C9
        cmp     #$FF
        beq     L2A49
        cmp     #$00
        beq     L2A4C
        .byte   $4C
        .byte   $55
PS20:   rol     a
L2A49:  jmp     L280A

L2A4C:  inc     L45E9
PS21:   jsr     L2472
        jmp     L2A22

        lda     #$04
        jsr     L3BC8
        ldx     $C9
        .byte   $BD
        brk
PS22:   eor     $809D,x
        lsr     L15A9,x
        sta     UNIT_TYPE,x
        lda     #$3C
        sta     UNIT_TIMER_B,x
        ldx     $BF
        .byte   $4C
        .byte   $22
PS23:   rol     a
        ldx     $BF
        lda     #$00
        sta     UNIT_TYPE,x
        jmp     L280A

        ldx     $BF
        lda     #$07
        sta     UNIT_TIMER_A,x
        jsr     L2C07
        ldx     $BF
        lda     UNIT_A,x
        cmp     #$01
        beq     L2AAB
        lda     #$01
        sta     $CA
        jsr     L3AB5
        lda     $C8
STOP_SONG:
        cmp     #$01
        beq     L2ABF
        lda     #$01
        ldx     $BF
        sta     UNIT_A,x
        jsr     L2B15
        jsr     ELS10
        jmp     L280A

L2AAB:  lda     #$01
        sta     $CA
        jsr     L3A7D
STSN1:  lda     $C8
        cmp     #$01
        beq     L2ABF
        lda     #$00
        ldx     $BF
        sta     UNIT_A,x
L2ABF:  jsr     L2B15
        jsr     ELS10
        jmp     L280A

        .byte   $A6
BACKGROUND_TASKS:
        .byte   $BF
        lda     #$07
        sta     UNIT_TIMER_A,x
        jsr     L2C07
        ldx     $BF
        lda     UNIT_A,x
        cmp     #$01
        beq     L2AF8
        lda     #$01
UNIT_AI:sta     $CA
        jsr     L3A45
        lda     $C8
        .byte   $C9
AI000:  ora     ($F0,x)
        bit     $A9
        ora     ($A6,x)
        .byte   $BF
        .byte   $9D
        .byte   $C0
AILP:   eor     L1520,x
        .byte   $2B
        jsr     ELS10
        .byte   $4C
        asl     a
AI001:  plp
L2AF8:  lda     #$01
        sta     $CA
        jsr     PRD5
        .byte   $A5
L2B00:  iny
AI002:  cmp     #$01
L2B03:  beq     L2B0C
        lda     #$00
        ldx     $BF
        sta     UNIT_A,x
L2B0C:  .byte   $20
        .byte   $15
AI003:  .byte   $2B
        jsr     ELS10
        jmp     L280A

L2B15:  lda     UNIT_LOC_X,x
        sta     $C0
        lda     UNIT_LOC_Y,x
        sta     $C1
        lda     UNIT_LOC_Y,x
AI004:  cmp     UNIT_LOC_Y
AI_ROUTINE_CHART_L:
        bne     L2B2A
        jmp     L2B36

L2B2A:  lda     UNIT_LOC_X,x
        cmp     UNIT_LOC_X
        bne     L2B35
        jmp     L2B8F

L2B35:  rts

L2B36:  lda     UNIT_LOC_X,x
        cmp     UNIT_LOC_X
        .byte   $90
AI_ROUTINE_CHART_H:
        .byte   $03
        jmp     L2B44

        jmp     L2B69

L2B44:  lda     UNIT_LOC_X,x
        sec
        sbc     UNIT_LOC_X
        cmp     #$06
        bcc     L2B50
        rts

L2B50:  ldx     #$1C
L2B52:  lda     UNIT_TYPE,x
DUMMY_ROUTINE:
        cmp     #$00
        .byte   $F0
WATER_RAFT_LR:
        asl     $E8
        cpx     #$20
        bne     L2B52
        rts

        lda     #$0E
        sta     UNIT_TYPE,x
        lda     #$F5
RAFT_RIGHT:
        jmp     L2BE7

L2B69:  lda     UNIT_LOC_X
        sec
        sbc     UNIT_LOC_X,x
        cmp     #$06
        bcc     L2B75
        rts

L2B75:  ldx     #$1C
L2B77:  lda     UNIT_TYPE,x
        cmp     #$00
        beq     L2B84
        inx
        cpx     #$20
        bne     L2B77
        rts

L2B84:  lda     #$0F
        .byte   $9D
        brk
WARF05: eor     $F5A9,x
        jmp     L2BE7

        rts

L2B8F:  .byte   $BD
        .byte   $80
WARF5B: eor     $80CD,x
        eor     $0390,x
        jmp     L2B9D

        jmp     L2BC2

L2B9D:  lda     UNIT_LOC_Y,x
        sec
        .byte   $ED
        .byte   $80
WARF06: eor     $04C9,x
        bcc     L2BA9
        rts

L2BA9:  ldx     #$1C
L2BAB:  lda     UNIT_TYPE,x
        cmp     #$00
RAFT_LEFT:
        beq     L2BB8
        inx
        cpx     #$20
        bne     L2BAB
        rts

L2BB8:  lda     #$0C
        sta     UNIT_TYPE,x
        lda     #$F4
        jmp     L2BE7

L2BC2:  lda     UNIT_LOC_Y
        sec
        sbc     UNIT_LOC_Y,x
        cmp     #$04
        bcc     L2BCE
        rts

L2BCE:  ldx     #$1C
        .byte   $BD
        brk
WARF07: eor     a:$C9,x
        beq     L2BDD
        inx
        cpx     #$20
        .byte   $D0
WARF7B: .byte   $F4
        rts

L2BDD:  lda     #$0D
        sta     UNIT_TYPE,x
        lda     #$F4
        jmp     L2BE7

L2BE7:  sta     UNIT_TILE,x
        lda     #$05
        .byte   $9D
WARF08: cpy     #$5D
        lda     #$00
        sta     UNIT_B,x
        sta     UNIT_TIMER_A,x
        lda     $C0
        .byte   $9D
RAFT_DELETE:
        rti

        eor     $C1A5,x
        sta     UNIT_LOC_Y,x
        lda     #$09
        jsr     L3BC8
        rts

L2C07:  lda     UNIT_TIMER_B,x
        cmp     #$00
RAFT_PLOT:
        beq     L2C12
        dec     UNIT_TIMER_B,x
        rts

L2C12:  lda     #$03
        sta     UNIT_TIMER_B,x
        lda     UNIT_TILE,x
        cmp     #$A4
        bne     L2C27
MAGNETIZED_ROBOT:
        lda     #$A5
L2C20:  sta     UNIT_TILE,x
        jsr     ELS10
        rts

L2C27:  lda     #$A4
        sta     UNIT_TILE,x
        jsr     ELS10
        rts

        ldx     $BF
        lda     UNIT_LOC_X,x
        .byte   $CD
L2C36:  rti

        eor     $0BD0,x
MAGRO1: lda     UNIT_LOC_Y,x
        cmp     UNIT_LOC_Y
MAGRO2: bne     L2C45
        jmp     L2C6E

L2C45:  .byte   $BD
MAGRO3: cpy     #$5D
        cmp     #$01
        beq     MAGR10
MAGRO4: jmp     L2CA3

MAGR10: ldx     #$01
L2C51:  lda     UNIT_TYPE,x
        cmp     #$00
        bne     L2C64
        inx
        cpx     #$1C
        bne     L2C51
        ldx     $BF
        lda     #$00
        sta     UNIT_A,x
L2C64:  ldx     $BF
        lda     #$1E
        .byte   $9D
MAGR11: brk
        .byte   $5B
        .byte   $4C
GENERATE_RANDOM_NUMBER:
        asl     a
        plp
L2C6E:  ldx     $BF
        lda     UNIT_A,x
        .byte   $C9
DOEOR:  brk
        .byte   $F0
NOEOR:  .byte   $1A
        lda     #$6D
        .byte   $85
MAGNET: .byte   $04
        lda     #$47
        sta     $05
        jsr     L23C8
        lda     #$0B
        jsr     L3BC8
        ldx     $BF
        lda     #$64
        sta     UNIT_TIMER_A,x
        .byte   $4C
        asl     a
MAGN0:  plp
        lda     #$17
        sta     UNIT_TYPE,x
        lda     #$05
        sta     UNIT_TIMER_A,x
        lda     #$00
MAGN1:  sta     UNIT_TIMER_B,x
        jmp     L280A

L2CA3:  lda     UNIT_TIMER_B,x
        cmp     #$01
        beq     L2CB6
        lda     #$01
        sta     UNIT_TIMER_B,x
        lda     #$1E
        sta     $B6
        jmp     L2CBF

L2CB6:  .byte   $A9
MAGN2:  brk
        .byte   $9D
        rti

MAGN3:  .byte   $5B
        lda     #$1F
        sta     $B6
L2CBF:  lda     UNIT_LOC_X,x
        .byte   $85
MAGN4:  lda     $80BD,y
        eor     $BA85,x
        jsr     L392E
        jsr     ELS10
        lda     #$1E
        sta     UNIT_TIMER_A,x
        jmp     L280A

        ldx     $BF
        lda     UNIT_A,x
        cmp     #$00
        .byte   $D0
DEAD_ROBOT:
        .byte   $03
        jmp     L2CED

        cmp     #$01
        bne     L2CEA
        .byte   $4C
        .byte   $A2
UP_DOWN_ROLLERBOT:
        .byte   $2E
L2CEA:  jmp     L280A

L2CED:  lda     L45EE
        cmp     #$00
        beq     L2CFE
        ldx     $BF
        lda     #$0A
        sta     UNIT_TIMER_A,x
        jmp     L280A

L2CFE:  lda     #$01
        sta     L45EE
        sta     L45F3
        lda     #$00
        jsr     L3BC8
        jsr     L2E71
        jsr     L2E91
        jsr     L2D41
        jsr     L2D65
        .byte   $20
        .byte   $89
UDR01:  and     $AD20
        and     $D120
        and     $F920
        and     L2120
        rol     L4920
        rol     $BFA6
        lda     #$F6
UDR02:  sta     UNIT_TILE,x
        lda     #$01
        sta     UNIT_A,x
        .byte   $A9
LEFT_RIGHT_ROLLERBOT:
        .byte   $0C
        sta     UNIT_TIMER_A,x
        lda     #$01
        sta     $C7
        jmp     L280A

L2D41:  jsr     L2E71
        dec     $BA
        jsr     L2E7E
        beq     L2D4C
        rts

L2D4C:  lda     $B6
        sta     EXP_BUFFER
        jsr     L2E8B
        dec     $BA
        jsr     L2E7E
        beq     L2D5C
        rts

L2D5C:  lda     $B6
        sta     $5C01
        jsr     L2E8B
        rts

L2D65:  .byte   $20
LRR01:  adc     (TEMP_B),y
        inc     $BA
        jsr     L2E7E
        beq     L2D70
        rts

L2D70:  lda     $B6
        sta     $5C02
        jsr     L2E8B
        inc     $BA
LRR02:  jsr     L2E7E
        beq     L2D80
        rts

L2D80:  lda     $B6
        .byte   $8D
ROLLERBOT_FIRE_DETECT:
        .byte   $03
        .byte   $5C
        jsr     L2E8B
        rts

        jsr     L2E71
        inc     $B9
        jsr     L2E7E
        beq     L2D94
        rts

L2D94:  lda     $B6
        .byte   $8D
        .byte   $04
RFDE2:  .byte   $5C
        jsr     L2E8B
        inc     $B9
        jsr     L2E7E
        beq     ROLLERBOT_FIRE_LR
RFDE3:  rts

ROLLERBOT_FIRE_LR:
        lda     $B6
        sta     $5C05
        jsr     L2E8B
        rts

        .byte   $20
        .byte   $71
RBFLR2: rol     $B9C6
ROLLERBOT_FIRE_LEFT:
        jsr     L2E7E
        beq     L2DB8
        rts

L2DB8:  lda     $B6
        sta     $5C06
        .byte   $20
RFL0:   .byte   $8B
        .byte   $2E
RFL1:   dec     $B9
        jsr     L2E7E
        beq     L2DC8
        rts

L2DC8:  lda     $B6
        sta     $5C07
RFL2:   jsr     L2E8B
        rts

        jsr     L2E71
        inc     $B9
        .byte   $C6
ROLLERBOT_FIRE_RIGHT:
        tsx
        jsr     L2E7E
        beq     L2DDE
        rts

L2DDE:  lda     $B6
        sta     $5C08
RFR0:   .byte   $20
        .byte   $8B
RFR1:   rol     $B9E6
        dec     $BA
        jsr     L2E7E
        beq     L2DF0
        rts

L2DF0:  lda     $B6
RFR2:   sta     $5C09
        jsr     L2E8B
        rts

        jsr     L2E71
        .byte   $C6
ROLLERBOT_FIRE_UD:
        lda     $BAC6,y
        jsr     L2E7E
        beq     L2E06
        rts

L2E06:  lda     $B6
RBFUD2: sta     $5C0A
ROLLERBOT_FIRE_UP:
        jsr     L2E8B
        dec     $B9
        dec     $BA
        jsr     L2E7E
        beq     L2E18
RFU0:   rts

L2E18:  .byte   $A5
RFU1:   ldx     $8D,y
        .byte   $0B
        .byte   $5C
        jsr     L2E8B
        rts

        jsr     L2E71
        inc     $B9
RFU2:   inc     $BA
        jsr     L2E7E
        beq     L2E2E
        rts

L2E2E:  lda     $B6
ROLLERBOT_FIRE_DOWN:
        sta     $5C0C
        jsr     L2E8B
        inc     $B9
        inc     $BA
        .byte   $20
        .byte   $7E
RFD0:   .byte   $2E
        .byte   $F0
RFD1:   ora     ($60,x)
        lda     $B6
        sta     $5C0D
        jsr     L2E8B
        rts

        .byte   $20
        .byte   $71
RFD2:   rol     $B9C6
        inc     $BA
        jsr     L2E7E
        .byte   $F0
L2E54:  .byte   $01
ROLLERBOT_AFTER_FIRE:
        rts

L2E56:  lda     $B6
        sta     $5C0E
        jsr     L2E8B
        dec     $B9
        inc     $BA
        jsr     L2E7E
        beq     L2E68
        rts

L2E68:  lda     $B6
        sta     $5C0F
        jsr     L2E8B
        rts

L2E71:  ldx     $BF
        .byte   $BD
        rti

ROLLERBOT_ANIMATE:
        eor     $B985,x
        lda     UNIT_LOC_Y,x
        sta     $BA
        rts

L2E7E:  .byte   $20
        .byte   $47
ROLAN2: and     $B6A4,y
        lda     TILE_ATTRIB,y
        and     #$10
        cmp     #$10
        rts

L2E8B:  lda     #$F6
        ldy     #$00
        sta     ($FD),y
L2E91:  jsr     L3AED
        .byte   $A5
ROLAN1: cmp     #$C9
        .byte   $FF
        beq     L2EA1
        lda     #$0B
        sta     $C0
TRANSPORTER_PAD:
        jsr     L3320
L2EA1:  rts

        jsr     L2E71
        jsr     L3947
        lda     #$F6
        sta     ($FD),y
        lda     $B6
        sta     $C0
        jsr     L2F8F
TRP01:  jsr     L2E71
        dec     $BA
        lda     EXP_BUFFER
        sta     $C0
TRP02:  .byte   $20
        .byte   $8F
TRP03:  .byte   $2F
        dec     $BA
        lda     $5C01
        sta     $C0
        jsr     L2F8F
        jsr     L2E71
        inc     $BA
        lda     $5C02
TRP04:  sta     $C0
        jsr     L2F8F
        inc     $BA
        lda     $5C03
TRANS_PLAYER_PRESENT:
        sta     $C0
        jsr     L2F8F
        jsr     L2E71
        inc     $B9
        lda     $5C04
        sta     $C0
        jsr     L2F8F
        inc     $B9
        lda     $5C05
        sta     $C0
        jsr     L2F8F
        jsr     L2E71
        dec     $B9
        .byte   $AD
        .byte   $06
TRPL1:  .byte   $5C
        sta     $C0
        jsr     L2F8F
        dec     $B9
        lda     $5C07
        sta     $C0
        jsr     L2F8F
        .byte   $20
        .byte   $71
TRANS_ACTIVE:
        rol     $BAC6
        inc     $B9
        lda     $5C08
        sta     $C0
        jsr     L2F8F
        dec     $BA
        inc     $B9
        .byte   $AD
        .byte   $09
TRAC1:  .byte   $5C
        sta     $C0
        jsr     L2F8F
        jsr     L2E71
TRAC2:  dec     $BA
        dec     $B9
        lda     $5C0A
        sta     $C0
        jsr     L2F8F
        dec     $BA
        dec     $B9
        lda     $5C0B
        sta     $C0
        jsr     L2F8F
TIME_BOMB:
        jsr     L2E71
        inc     $BA
        inc     $B9
        lda     $5C0C
        sta     $C0
TB01:   jsr     L2F8F
        inc     $BA
        inc     $B9
TB02:   lda     $5C0D
BIG_EXP_PHASE1:
        sta     $C0
        jsr     L2F8F
        jsr     L2E71
        inc     $BA
        dec     $B9
        lda     $5C0E
        sta     $C0
BEX001: jsr     L2F8F
        inc     $BA
        dec     $B9
        lda     $5C0F
        sta     $C0
        jsr     L2F8F
        lda     #$01
        sta     $C7
        ldx     $BF
        lda     #$00
        sta     UNIT_TYPE,x
        sta     L45EE
        sta     L45F3
        jmp     L280A

L2F8F:  jsr     L3947
        lda     $B6
        cmp     #$F6
        beq     L2F99
        rts

L2F99:  ldy     $C0
        cpy     #$83
        beq     L2FB7
        lda     TILE_ATTRIB,y
        and     #$08
        cmp     #$08
        bne     L2FB0
        lda     DESTRUCT_PATH,y
        ldy     #$00
        sta     ($FD),y
BEX1_NORTH:
        rts

L2FB0:  lda     $C0
        ldy     #$00
        sta     ($FD),y
        rts

L2FB7:  lda     #$87
        .byte   $A0
BEX1N1: brk
        sta     ($FD),y
        ldx     #$1C
        lda     UNIT_TYPE,x
        cmp     #$00
        beq     L2FCC
        inx
        cpx     #$20
        .byte   $D0
BEX1N2: .byte   $F4
        rts

L2FCC:  lda     #$06
        sta     UNIT_TYPE,x
        lda     #$83
BEX1_SOUTH:
        sta     UNIT_TILE,x
        lda     $B9
        sta     UNIT_LOC_X,x
        lda     $BA
        .byte   $9D
BEX1S1: .byte   $80
        eor     L0AA9,x
        sta     UNIT_TIMER_A,x
        lda     #$00
        sta     UNIT_A,x
        rts

        ldx     $BF
        .byte   $BD
BEX1S2: cpy     #$5D
        cmp     #$00
        bne     BEX1_EAST
        jmp     L300F

BEX1_EAST:
        cmp     #$01
        bne     L2FFE
        jmp     L3069

L2FFE:  cmp     #$02
        .byte   $D0
L3001:  .byte   $03
BEX1E1: jmp     L3100

        cmp     #$03
        bne     L300C
        jmp     L3122

L300C:  jmp     L280A

L300F:  .byte   $BD
L3010:  rti

        .byte   $5D
BEX1E2: sta     $B9
        lda     UNIT_LOC_Y,x
        sta     $BA
        .byte   $20
        .byte   $47
BEX1_WEST:
        and     $94C9,y
        bne     L3042
L3020:  iny
        lda     ($FD),y
        cmp     #$94
        .byte   $D0
BEX1W1: .byte   $1B
        lda     #$14
        sta     UNIT_TIMER_A,x
        lda     UNIT_LOC_X,x
        .byte   $85
L3030:  .byte   $B9
        .byte   $BD
L3032:  .byte   $80
        eor     $BA85,x
BEX1W2: jsr     L3AED
        lda     $C9
        cmp     #$FF
        bne     L3042
BEX1_NE:jmp     L280A

L3042:  lda     #$92
        sta     L3179
        lda     #$93
        sta     L317A
BEX1NE1:lda     #$96
        sta     L317B
        lda     #$97
        sta     L317C
        jsr     L314B
        inc     UNIT_A,x
        lda     #$0A
BEX1NE2:sta     UNIT_TIMER_A,x
        lda     #$0E
        jsr     L3BC8
        .byte   $4C
BEX1_NW:asl     a
        plp
L3069:  lda     #$98
        sta     L3179
        lda     #$99
        sta     L317A
        .byte   $A9
BEX1NW1:.byte   $9C
        sta     L317B
        lda     #$9D
        sta     L317C
        jsr     L314B
        inc     UNIT_A,x
        lda     #$32
        .byte   $9D
BEX1NW2:brk
        .byte   $5B
        lda     UNIT_LOC_X,x
        sta     $B9
        .byte   $BD
        .byte   $80
BEX1_SE:eor     $BA85,x
        jsr     L3AED
        lda     $C9
        cmp     #$FF
        bne     L30A9
        .byte   $E6
BEX1SE1:lda     $ED20,y
        .byte   $3A
        lda     $C9
        cmp     #$FF
        bne     L30A9
        jmp     L280A

L30A9:  lda     #$5A
        sta     $04
        .byte   $A9
BEX1SE2:.byte   $47
        sta     $05
        jsr     L23C8
        lda     #$00
        .byte   $20
BEX1_SW:iny
        .byte   $3B
        ldx     $C9
        lda     #$00
        sta     UNIT_TYPE,x
        sta     UNIT_HEALTH,x
        .byte   $A2
BEX1SW1:.byte   $1C
L30C5:  lda     UNIT_TYPE,x
        cmp     #$00
        beq     L30D7
        inx
        cpx     #$20
        bne     L30C5
        jsr     ELS10
        .byte   $4C
        asl     a
BEX1SW2:plp
L30D7:  lda     #$0B
        sta     UNIT_TYPE,x
        lda     #$F8
        .byte   $9D
BEX_PART1:
        .byte   $80
        .byte   $5B
        ldy     $BF
        lda     UNIT_LOC_X,y
        sta     UNIT_LOC_X,x
        lda     UNIT_LOC_Y,y
BEX_PART2:
        sta     UNIT_LOC_Y,x
        lda     $C9
        cmp     #$00
        bne     L30FA
        lda     #$0A
        .byte   $8D
        .byte   $F2
BEX_PART3:
        .byte   $45
L30FA:  jsr     ELS10
        .byte   $4C
        asl     a
BEXCEN: plp
L3100:  lda     #$92
        sta     L3179
        lda     #$93
        sta     L317A
        lda     #$96
        sta     L317B
EPT2:   .byte   $A9
BIG_EXP_PHASE2:
        .byte   $97
        sta     L317C
        jsr     L314B
        inc     UNIT_A,x
        lda     #$0A
        sta     UNIT_TIMER_A,x
        .byte   $4C
L3120:  asl     a
        plp
L3122:  lda     #$90
        sta     L3179
        lda     #$91
        sta     L317A
        lda     #$94
        sta     L317B
        lda     #$94
        sta     L317C
        jsr     L314B
        lda     #$00
        sta     UNIT_A,x
        lda     #$14
        sta     UNIT_TIMER_A,x
        lda     #$0E
        jsr     L3BC8
        jmp     L280A

L314B:  lda     UNIT_LOC_Y,x
        sta     $BA
        dec     $BA
        lda     UNIT_LOC_X,x
        sta     $B9
        lda     L3179
        sta     $B6
        jsr     L392E
        iny
        lda     L317A
        sta     ($FD),y
        tya
        clc
        adc     #$7F
        tay
        lda     L317B
        sta     ($FD),y
        lda     L317C
        iny
        sta     ($FD),y
        jsr     ELS10
        rts

L3179:  brk
L317A:  brk
L317B:  brk
L317C:  brk
        ldx     $BF
        inc     UNIT_TILE,x
        lda     UNIT_TILE,x
        cmp     #$8F
        bne     L318E
        lda     #$8C
        sta     UNIT_TILE,x
L318E:  dec     UNIT_A,x
        lda     UNIT_A,x
        cmp     #$00
        beq     L319E
        jsr     ELS10
        jmp     L280A

L319E:  lda     #$08
        sta     UNIT_TYPE,x
        lda     #$FF
        sta     UNIT_TIMER_A,x
        lda     #$73
        sta     UNIT_TILE,x
        jsr     ELS10
        jmp     L280A

        ldx     $BF
        lda     UNIT_A,x
        cmp     #$00
        bne     L31C2
        jsr     L321F
        jmp     L31C8

L31C2:  dec     UNIT_LOC_Y,x
        jmp     L3234

L31C8:  jsr     ELS10
        jmp     L280A

        ldx     $BF
        lda     UNIT_A,x
        cmp     #$00
        bne     L31DD
        jsr     L321F
        jmp     L31E3

L31DD:  inc     UNIT_LOC_Y,x
        jmp     L3234

L31E3:  jsr     ELS10
        jmp     L280A

        ldx     $BF
        lda     UNIT_A,x
        cmp     #$00
        bne     L31F8
        jsr     L321F
        jmp     L31FE

L31F8:  dec     UNIT_LOC_X,x
        .byte   $4C
        .byte   $34
RESTORE_TILE:
        .byte   $32
L31FE:  jsr     ELS10
        jmp     L280A

        ldx     $BF
        .byte   $BD
REST0:  cpy     #$5D
        cmp     #$00
        bne     L3213
        jsr     L321F
        jmp     L3219

L3213:  inc     UNIT_LOC_X,x
        jmp     L3234

L3219:  jsr     ELS10
        .byte   $4C
        asl     a
REST2:  plp
L321F:  lda     #$00
        sta     UNIT_TYPE,x
        .byte   $BD
REST3:  brk
        lsr     $01C9,x
        bne     L3233
        lda     #$00
REST4:  sta     UNIT_B,x
L3230:  sta     L45F0
L3233:  rts

L3234:  lda     UNIT_B,x
        cmp     #$00
        .byte   $F0
REST5:  .byte   $03
        jmp     L32C1

        dec     UNIT_A,x
        lda     UNIT_LOC_X,x
        sta     $B9
        lda     UNIT_LOC_Y,x
        sta     $BA
        jsr     L3947
        ldy     $B6
        cmp     #$83
        bne     TC_OPEN_STATE
        lda     #$87
        ldy     #$00
        .byte   $91
TRASH_COMPACTOR:
        sbc     $BFA6,x
        lda     #$06
        sta     UNIT_TYPE,x
        lda     #$83
        .byte   $9D
        .byte   $80
TRS01:  .byte   $5B
        lda     $B9
        sta     UNIT_LOC_X,x
        .byte   $A5
TRS02:  tsx
        sta     UNIT_LOC_Y,x
        lda     #$05
        .byte   $9D
TRS03:  brk
        .byte   $5B
        lda     #$00
        sta     UNIT_A,x
TRS04:  jmp     L280A

TC_OPEN_STATE:
        lda     TILE_ATTRIB,y
        and     #$10
        cmp     #$10
        beq     L3296
        lda     #$0B
        sta     UNIT_TYPE,x
        lda     #$F8
        .byte   $9D
; unused
TRS10:  .byte   $80
        .byte   $5B
        jsr     ELS10
        jmp     L280A

L3296:  jsr     L3AED
        lda     $C9
        cmp     #$FF
        bne     L32A5
        jsr     ELS10
        jmp     L280A

L32A5:  ldx     $BF
        lda     #$0B
        sta     UNIT_TYPE,x
        lda     #$F8
        .byte   $9D
        .byte   $80
TRS15:  .byte   $5B
        lda     #$01
        sta     $C0
        jsr     L3320
        jsr     L330C
        jsr     ELS10
        jmp     L280A

L32C1:  dec     UNIT_A,x
        lda     UNIT_LOC_X,x
        sta     $B9
        lda     UNIT_LOC_Y,x
        sta     $BA
        jsr     L3947
        ldy     $B6
        cpy     #$83
        beq     L32F2
TC_MID_CLOSING:
        lda     TILE_ATTRIB,y
        and     #$10
        cmp     #$10
        beq     L32E3
        jmp     L32F2

L32E3:  jsr     L3AED
        lda     $C9
        cmp     #$FF
        bne     L32F2
        jsr     ELS10
        jmp     L280A

L32F2:  ldx     $BF
        lda     #$06
        sta     UNIT_TYPE,x
        lda     #$01
        sta     UNIT_TIMER_A,x
        lda     #$00
        sta     UNIT_A,x
        sta     L45F0
        jsr     ELS10
        jmp     L280A

L330C:  ldx     $C9
        lda     UNIT_TYPE,x
        cmp     #$02
        beq     L331A
        cmp     #$03
TCMC1:  beq     L331A
        rts

L331A:  lda     #$04
        sta     UNIT_TYPE,x
        rts

L3320:  ldx     $C9
        lda     UNIT_HEALTH,x
        sec
        sbc     $C0
        sta     UNIT_HEALTH,x
        bcc     L333E
        cmp     #$00
        .byte   $F0
L3330:  .byte   $0D
L3331:  cpx     #$00
TCMC2:  bne     L333D
        jsr     L2414
        .byte   $A9
L3339:  asl     a
        sta     L45F2
L333D:  rts

L333E:  lda     #$00
        sta     UNIT_HEALTH,x
        cpx     #$00
TCMC3:  beq     L335C
        lda     #$08
        cmp     UNIT_TYPE,x
        beq     L335B
        sta     UNIT_TYPE,x
        lda     #$FF
        sta     UNIT_TIMER_A,x
        lda     #$73
        sta     UNIT_TILE,x
L335B:  rts

L335C:  lda     #$00
        sta     UNIT_TYPE,x
        jsr     L2414
        lda     #$0A
        .byte   $8D
        .byte   $F2
TCMC4:  eor     $60
        lda     #$00
        .byte   $9D
        brk
TC_CLOSED_STATE:
        .byte   $5B
        inc     UNIT_TILE,x
        lda     UNIT_TILE,x
        cmp     #$FC
        beq     L337F
        jsr     ELS10
        jmp     L280A

L337F:  lda     #$00
        sta     UNIT_TYPE,x
        jsr     ELS10
        jmp     L280A

        ldx     $BF
        lda     #$00
        .byte   $9D
        rti

TC_MID_OPENING:
        .byte   $5B
        jsr     L39EA
        lda     #$07
        sta     UNIT_TIMER_A,x
        lda     #$02
        sta     $CA
        lda     UNIT_LOC_X,x
        cmp     UNIT_LOC_X
        beq     L33B0
        bcc     L33AD
        jsr     L3A45
        jmp     L33B0

L33AD:  jsr     PRD5
L33B0:  lda     UNIT_LOC_Y,x
        cmp     UNIT_LOC_Y
        beq     L33C3
        .byte   $90
DRAW_TRASH_COMPACTOR:
        asl     L0020
        lda     CUR_PATTERN_L,x
        jmp     L33C3

        jsr     L3A7D
L33C3:  jsr     L373B
        lda     L37AF
        cmp     #$01
        bne     TCPIECE1
        lda     #$01
        sta     $C0
        lda     #$00
        sta     $C9
        jsr     L3320
        jsr     L33ED
        lda     #$07
        jsr     L3BC8
        ldx     $BF
        lda     #$1E
        sta     UNIT_TIMER_A,x
TCPIECE1:
        .byte   $20
TCPIECE2:
        .byte   $93
TCPIECE3:
        .byte   $23
TCPIECE4:
        .byte   $4C
WATER_DROID:
        asl     a
        plp
L33ED:  ldx     #$1C
L33EF:  lda     UNIT_TYPE,x
        cmp     #$00
        beq     WD01
        inx
        cpx     #$20
        bne     L33EF
        rts

WD01:   lda     #$0B
        sta     UNIT_TYPE,x
        lda     #$F8
        sta     UNIT_TILE,x
        lda     #$01
        sta     UNIT_TIMER_A,x
        .byte   $AD
WD02:   rti

        eor     L409D,x
        eor     $80AD,x
        eor     $809D,x
        eor     $A660,x
        .byte   $BF
        lda     #$05
        sta     UNIT_TIMER_A,x
        .byte   $BD
        .byte   $80
PISTOL_FIRE_UP:
        .byte   $5B
        cmp     #$64
        bne     L342C
        inc     UNIT_TILE,x
        jmp     L3445

L342C:  cmp     #$65
        bne     PFU05
PFU02:  inc     UNIT_TILE,x
        jmp     L3445

PFU05:  cmp     #$66
        bne     L3440
        .byte   $FE
        .byte   $80
PISTOL_FIRE_DOWN:
        .byte   $5B
        jmp     L3445

L3440:  lda     #$64
        sta     UNIT_TILE,x
L3445:  lda     UNIT_TIMER_B,x
        cmp     #$00
        .byte   $F0
PFD02:  ora     #$DE
        rti

        .byte   $5B
        .byte   $20
        .byte   $93
PFD05:  .byte   $23
        jmp     L280A

        lda     #$01
PISTOL_FIRE_LEFT:
        sta     UNIT_TIMER_B,x
        lda     #$01
        sta     $CA
        lda     UNIT_LOC_X,x
        cmp     UNIT_LOC_X
        beq     L3471
PFL02:  bcc     L346E
        jsr     L3A45
        .byte   $4C
PFL05:  adc     (REDRAW_WINDOW),y
L346E:  jsr     PRD5
L3471:  .byte   $BD
PISTOL_FIRE_RIGHT:
        .byte   $80
        eor     $80CD,x
        eor     L0BF0,x
        bcc     PFR02
        jsr     L3AB5
        jmp     L3484

PFR02:  jsr     L3A7D
L3484:  jsr     L373B
PFR05:  lda     L37AF
        cmp     #$01
        .byte   $D0
DEACTIVATE_WEAPON:
        .byte   $1A
        lda     #$05
        sta     $C0
        lda     #$00
        sta     $C9
        jsr     L3320
        jsr     L33ED
        lda     #$07
        jsr     L3BC8
DEW1:   .byte   $A6
PISTOL_AI_COMMON:
        .byte   $BF
        lda     #$0F
        sta     UNIT_TIMER_A,x
        jsr     ELS10
        .byte   $4C
PAIC02: asl     a
        plp
        ldx     $BF
        lda     UNIT_B,x
        cmp     #$06
        bcs     L34C7
        tay
        lda     L34CA,y
        sta     L34C5
        lda     L34D0,y
        sta     L34C6
        .byte   $4C
L34C5:  brk
L34C6:  brk
L34C7:  jmp     L280A

L34CA:  dec     $16,x
        lsr     $CC,x
        .byte   $0C
        .byte   $4C
L34D0:  .byte   $34
        and     MOVE_RESULT,x
        and     UNIT_FIND,x
        rol     L00BD,x
        cpy     #$5D
        cmp     #$01
        beq     L34F2
        lda     #$58
        sta     AIDB_L
        lda     #$59
        sta     L3739
        lda     #$56
        .byte   $8D
        .byte   $3A
PAIC04: .byte   $37
        jsr     L3717
        jmp     PAIC05

L34F2:  lda     #$46
        sta     AIDB_L
        lda     #$4A
        sta     L3739
        lda     #$4E
        sta     L373A
        jsr     L36DE
PAIC05: ldy     $BF
        lda     #$01
        sta     UNIT_B,x
        lda     #$05
        sta     UNIT_TIMER_A,x
        jsr     ELS10
PAIC06: jmp     L280A

        lda     UNIT_A,x
        cmp     #$01
        beq     L3532
        lda     #$11
        .byte   $8D
L3520:  sec
        .byte   $37
        lda     #$09
        sta     L3739
        lda     #$5B
        sta     L373A
        jsr     L3717
PLASMA_AI_COMMON:
        jmp     L3544

L3532:  lda     #$1B
        sta     AIDB_L
        lda     #$09
        sta     L3739
        lda     #$0F
        sta     L373A
        jsr     L36DE
L3544:  ldx     $BF
        lda     #$02
        sta     UNIT_B,x
        lda     #$1E
        sta     UNIT_TIMER_A,x
        .byte   $20
PLAI05: .byte   $93
        .byte   $23
        jmp     L280A

        ldx     $BF
        .byte   $20
        .byte   $75
; unused
PLAI10: .byte   $37
        lda     L37AF
        cmp     #$01
PLAI11: bne     L356A
        lda     #$1E
        sta     UNIT_TIMER_B,x
        jmp     L280A

L356A:  lda     UNIT_LOC_X,x
        sta     $B9
        lda     UNIT_LOC_Y,x
        sta     $BA
        jsr     L3947
        lda     $B6
        .byte   $C9
ALTER_AI:
        ora     #$F0
        php
        lda     #$23
        sta     UNIT_TIMER_A,x
        jmp     L280A

        lda     #$0E
        .byte   $20
ATKMOD: iny
        .byte   $3B
        ldx     $BF
        .byte   $BD
        .byte   $C0
INFLICT_DAMAGE:
        eor     $01C9,x
        beq     L35A8
        lda     #$58
        sta     AIDB_L
        lda     #$59
        sta     L3739
        lda     #$56
        sta     L373A
        jsr     L3717
        jmp     L35BA

L35A8:  lda     #$46
        .byte   $8D
IND1:   sec
UNIT_DEAD:
        .byte   $37
        lda     #$4A
        sta     L3739
        lda     #$4E
        sta     L373A
        jsr     L36DE
L35BA:  ldy     $BF
        lda     #$03
        sta     UNIT_B,x
        lda     #$05
        sta     UNIT_TIMER_A,x
        jsr     ELS10
UD0A:   .byte   $4C
UD01:   asl     a
        plp
        lda     UNIT_A,x
        cmp     #$01
        beq     L35E8
        lda     #$54
        sta     AIDB_L
SMALL_EXPLOSION:
        lda     #$55
        sta     L3739
        lda     #$56
        sta     L373A
        jsr     L3717
        jmp     L35FA

L35E8:  lda     #$45
        sta     AIDB_L
SEXP1:  lda     #$49
        sta     L3739
        lda     #$4D
        sta     L373A
        .byte   $20
HOVER_ATTACK:
        .byte   $DE
        .byte   $36
L35FA:  ldy     $BF
        lda     #$04
        sta     UNIT_B,x
        lda     #$05
        sta     UNIT_TIMER_A,x
        jsr     ELS10
        jmp     L280A

        lda     UNIT_A,x
        cmp     #$01
        beq     L3628
        lda     #$50
        sta     AIDB_L
        lda     #$51
        .byte   $8D
HOAT12: and     $A937,y
HOAT13: .byte   $52
        sta     L373A
        jsr     L3717
        jmp     L363A

L3628:  lda     #$44
        sta     AIDB_L
        .byte   $A9
HOAT14: pha
        .byte   $8D
        .byte   $39
HOAT20: .byte   $37
        lda     #$4C
        sta     L373A
        jsr     L36DE
L363A:  ldy     $BF
        lda     #$05
        sta     UNIT_B,x
        lda     #$05
        sta     UNIT_TIMER_A,x
        jsr     ELS10
        jmp     L280A

        ldx     $BF
        jsr     L3775
        lda     L37AF
        .byte   $C9
HOAT21: brk
        bne     L3660
L3658:  lda     #$14
        .byte   $9D
CREATE_PLAYER_EXPLOSION:
        brk
        .byte   $5B
TE01:   jmp     L280A

L3660:  lda     UNIT_C,x
        cmp     #$00
        beq     L3697
        cmp     #$01
        .byte   $D0
TE02:   .byte   $0C
        lda     L45E3
        and     #$01
        cmp     #$01
        beq     L3697
        jmp     L3658

        cmp     #$02
        bne     L3687
        lda     L45E3
        and     #$02
        cmp     #$02
        beq     L3697
        .byte   $4C
        cli
EVILBOT:.byte   $36
L3687:  cmp     #$03
        bne     L3658
        lda     L45E3
        and     #$04
        cmp     #$04
        beq     L3697
        jmp     L3658

L3697:  lda     #$0E
        .byte   $20
EVIL1:  iny
        .byte   $3B
        ldx     $BF
        lda     UNIT_A,x
        cmp     #$01
        .byte   $F0
EVIL2:  ora     $A9,x
        .byte   $54
        sta     AIDB_L
        lda     #$55
        .byte   $8D
        .byte   $39
EVIL3:  .byte   $37
        lda     #$56
        .byte   $8D
        .byte   $3A
EVIL10: .byte   $37
        jsr     L3717
        jmp     L36CC

        lda     #$45
        sta     AIDB_L
        lda     #$49
        .byte   $8D
        .byte   $39
EVIL11: .byte   $37
        lda     #$4D
        sta     L373A
        jsr     L36DE
L36CC:  ldy     $BF
        lda     #$00
        sta     UNIT_B,x
        lda     #$05
        sta     UNIT_TIMER_A,x
        jsr     ELS10
        .byte   $4C
EVIL12: asl     a
        plp
L36DE:  .byte   $BD
EVIL13: .byte   $80
        eor     $BA85,x
        dec     $BA
        lda     UNIT_LOC_X,x
        sta     $B9
        lda     AIDB_L
        sta     $B6
EVIL14: jsr     L392E
EVIL20: lda     $FD
        clc
        adc     #$80
        sta     $FD
        lda     $FE
        adc     #$00
        sta     $FE
        lda     L3739
        sta     ($FD),y
        lda     $FD
        clc
        adc     #$80
        sta     $FD
        lda     $FE
        adc     #$00
        sta     $FE
        lda     L373A
        sta     ($FD),y
EVIL21: rts

L3717:  lda     UNIT_LOC_X,x
        sta     $B9
AI_DOOR:dec     $B9
        lda     UNIT_LOC_Y,x
        sta     $BA
        lda     AIDB_L
        sta     $B6
        jsr     L392E
        iny
        lda     L3739
        .byte   $91
L3730:  .byte   $FD
        iny
DOORJ:  lda     L373A
DOORA:  sta     ($FD),y
        rts

AIDB_L: brk
L3739:  brk
L373A:  brk
L373B:  lda     UNIT_LOC_X,x
AIDB_H: sec
        sbc     UNIT_LOC_X
        bcc     L3747
DOOR_OPEN_A:
        jmp     L374B

L3747:  eor     #$FF
        adc     #$01
L374B:  cmp     #$01
        bcc     L3755
        lda     #$00
        sta     L37AF
        rts

L3755:  lda     UNIT_LOC_Y,x
        sec
        sbc     UNIT_LOC_Y
        bcc     L3761
        .byte   $4C
        .byte   $65
DOA1:   .byte   $37
L3761:  eor     #$FF
        adc     #$01
        cmp     #$01
        bcc     L376F
        lda     #$00
        sta     L37AF
        rts

L376F:  lda     #$01
        .byte   $8D
DOA2:   .byte   $AF
        .byte   $37
        rts

L3775:  lda     UNIT_LOC_X,x
        sec
        sbc     UNIT_LOC_X
        bcc     L3781
        jmp     L3785

L3781:  eor     #$FF
        .byte   $69
DOOR_OPEN_B:
        .byte   $01
L3785:  cmp     #$02
        bcc     L378F
        lda     #$00
        sta     L37AF
        rts

L378F:  lda     UNIT_LOC_Y,x
        sec
        sbc     UNIT_LOC_Y
        bcc     L379B
        jmp     L379F

L379B:  eor     #$FF
        adc     #$01
L379F:  .byte   $C9
DOB1:   .byte   $02
        bcc     L37A9
        lda     #$00
        sta     L37AF
        rts

L37A9:  lda     #$01
        sta     L37AF
        rts

L37AF:  brk
        ldx     $BF
DOB2:   lda     UNIT_B,x
        cmp     #$06
        bcs     L37C9
        tay
        lda     L37CC,y
        sta     L37C7
        lda     L37D2,y
        .byte   $8D
DOOR_OPEN_FULL:
        iny
        .byte   $37
        .byte   $4C
L37C7:  brk
        brk
L37C9:  jmp     L280A

L37CC:  cld
        .byte   $FC
        jsr     L9773
        .byte   $BE
L37D2:  .byte   $37
        .byte   $37
        sec
        sec
        sec
        sec
DOF1:   lda     #$B5
        sta     AIDB_L
        lda     #$59
        sta     L3739
        lda     #$AD
        sta     L373A
        jsr     L3717
        ldy     $BF
        lda     #$01
        sta     UNIT_B,x
        lda     #$05
DOFB:   sta     UNIT_TIMER_A,x
        jsr     ELS10
        jmp     L280A

        lda     #$B6
        sta     AIDB_L
        lda     #$09
        sta     L3739
        lda     #$AC
        sta     L373A
        jsr     L3717
        ldx     $BF
        lda     #$02
        sta     UNIT_B,x
        .byte   $A9
DOF2:   .byte   $32
        sta     UNIT_TIMER_A,x
        jsr     ELS10
        jmp     L280A

        ldx     $BF
        lda     UNIT_LOC_X,x
        sta     $B9
L3827:  .byte   $BD
DOF3:   .byte   $80
        eor     $BA85,x
        jsr     L3947
        .byte   $A5
L3830:  ldx     $C9,y
        ora     #$F0
        php
L3835:  lda     #$23
        sta     UNIT_TIMER_A,x
DOOR_CLOSE_A:
        jmp     L280A

L383D:  jsr     L3AED
        ldx     $BF
        lda     $C9
        cmp     #$FF
        bne     L3835
        lda     #$0E
        jsr     L3BC8
        ldx     $BF
        lda     #$B5
        sta     AIDB_L
        lda     #$59
DCA2:   sta     L3739
        lda     #$AD
        sta     L373A
        jsr     L3717
        ldx     $BF
        lda     #$03
        sta     UNIT_B,x
DCA3:   lda     #$05
        sta     UNIT_TIMER_A,x
        jsr     ELS10
        jmp     L280A

        lda     #$54
        sta     AIDB_L
        lda     #$55
DOOR_CLOSE_B:
        sta     L3739
        lda     #$AD
        sta     L373A
        jsr     L3717
        ldy     $BF
        lda     #$04
        sta     UNIT_B,x
        lda     #$05
        sta     UNIT_TIMER_A,x
        jsr     ELS10
        .byte   $4C
        asl     a
DCB2:   plp
        lda     #$50
        sta     AIDB_L
        lda     #$51
        sta     L3739
        lda     #$AE
        sta     L373A
        .byte   $20
        .byte   $17
DCB3:   .byte   $37
        ldy     $BF
        lda     #$05
        sta     UNIT_B,x
        lda     #$05
        sta     UNIT_TIMER_A,x
        jsr     ELS10
        .byte   $20
        .byte   $FD
DOOR_CLOSE_FULL:
        sec
        jmp     L280A

        ldx     $BF
        jsr     L3775
        lda     L37AF
DCF0:   cmp     #$00
        bne     L38D2
        lda     #$14
        .byte   $9D
        brk
DCF1:   .byte   $5B
        jmp     L280A

L38D2:  lda     #$0E
        jsr     L3BC8
        ldx     $BF
        lda     #$54
        sta     AIDB_L
        lda     #$55
        sta     L3739
        lda     #$AD
DCFB:   sta     L373A
        jsr     L3717
        ldy     $BF
        lda     #$00
        sta     UNIT_B,x
        lda     #$05
        .byte   $9D
DCFC:   brk
        .byte   $5B
        jsr     ELS10
        jmp     L280A

        ldx     $BF
        lda     UNIT_LOC_X,x
        cmp     UNIT_LOC_X
DCFZ:   beq     L3908
        rts

L3908:  lda     UNIT_LOC_Y,x
        sec
        sbc     #$01
        cmp     UNIT_LOC_Y
        beq     L3914
        rts

L3914:  lda     #$A7
        sta     $04
        lda     #$47
        sta     $05
        jsr     L23C8
        lda     #$DA
        sta     $04
        lda     #$47
        sta     $05
        .byte   $20
DCF2:   iny
        .byte   $23
        jsr     L1DE1
        rts

L392E:  ldy     #$00
        lda     $BA
        clc
        ror     a
        php
        clc
        adc     #$60
        sta     $FE
DCF3:   lda     #$00
        plp
        ror     a
        ora     $B9
        sta     $FD
        lda     $B6
        sta     ($FD),y
        rts

L3947:  ldy     #$00
        lda     $BA
        clc
DRAW_VERTICAL_DOOR:
        ror     a
        php
        clc
        adc     #$60
        sta     $FE
        lda     #$00
        plp
        ror     a
        ora     $B9
        sta     $FD
        lda     ($FD),y
        sta     $B6
        rts

        ldx     $BF
        jsr     L39EA
        lda     #$0A
        sta     UNIT_TIMER_A,x
        lda     UNIT_A,x
        cmp     #$01
        beq     L398B
        lda     #$02
        sta     $CA
        jsr     L3A45
        lda     $C8
        cmp     #$01
        beq     L399F
        lda     #$01
        ldx     $BF
        sta     UNIT_A,x
DRAW_HORIZONTAL_DOOR:
        jsr     ELS10
        jmp     L280A

L398B:  lda     #$02
        sta     $CA
        jsr     PRD5
        lda     $C8
        cmp     #$01
        beq     L399F
        lda     #$00
        ldx     $BF
        sta     UNIT_A,x
L399F:  jsr     ELS10
        jmp     L280A

        .byte   $A6
DOORPIECE1:
        .byte   $BF
DOORPIECE2:
        .byte   $20
DOORPIECE3:
        nop
ROBOT_ATTACK_RANGE:
        and     L0AA9,y
        sta     UNIT_TIMER_A,x
        lda     UNIT_A,x
        cmp     #$01
        .byte   $F0
RAR1:   .byte   $1A
        lda     #$02
        .byte   $85
RAR2:   dex
        jsr     L3AB5
        lda     $C8
        cmp     #$01
        beq     L39E4
RAR3:   lda     #$01
        ldx     $BF
        sta     UNIT_A,x
        jsr     ELS10
        .byte   $4C
        asl     a
RAR4:   plp
        lda     #$02
        .byte   $85
RAR5:   dex
        jsr     L3A7D
        lda     $C8
        cmp     #$01
        beq     L39E4
RAR6:   lda     #$00
        ldx     $BF
        .byte   $9D
        .byte   $C0
DOOR_CHECK_PROXIMITY:
        .byte   $5D
L39E4:  jsr     ELS10
        jmp     L280A

L39EA:  lda     UNIT_TIMER_B,x
        cmp     #$00
PRD1:   beq     L39F5
        .byte   $DE
        rti

PRD2:   .byte   $5B
        rts

L39F5:  lda     #$03
        sta     UNIT_TIMER_B,x
        lda     UNIT_TILE,x
PRD3:   cmp     #$62
        bne     L3A07
        lda     #$63
        sta     UNIT_TILE,x
        rts

L3A07:  lda     #$62
PRD4:   sta     UNIT_TILE,x
        rts

PRD5:   ldy     $BF
        lda     UNIT_LOC_X,y
        cmp     #$7A
        beq     ELDB_H
        .byte   $85
PRD6:   lda     $B9E6,y
        lda     UNIT_LOC_Y,y
PROX_DETECT:
        .byte   $85
ELEVATOR:
        tsx
        jsr     L3947
        ldy     $B6
        lda     TILE_ATTRIB,y
        and     $CA
        cmp     $CA
        bne     ELDB_H
        jsr     L3AED
        lda     $C9
        cmp     #$FF
ELEVJ:  bne     ELDB_H
        .byte   $A6
ELEVA:  .byte   $BF
        .byte   $FE
        rti

ELDB_L: eor     $01A9,x
        sta     $C8
        rts

ELDB_H: lda     #$00
        sta     $C8
        rts

L3A45:  .byte   $A4
ELEV_OPEN_A:
        .byte   $BF
        lda     UNIT_LOC_X,y
        cmp     #$05
        beq     L3A78
        sta     $B9
        dec     $B9
        .byte   $B9
L3A53:  .byte   $80
        eor     $BA85,x
        jsr     L3947
        ldy     $B6
        lda     TILE_ATTRIB,y
        and     $CA
        cmp     $CA
        bne     L3A78
        jsr     L3AED
        lda     $C9
ELEV_OPEN_B:
        cmp     #$FF
        bne     L3A78
        ldx     $BF
        dec     UNIT_LOC_X,x
        lda     #$01
        sta     $C8
        rts

L3A78:  lda     #$00
        sta     $C8
        rts

L3A7D:  ldy     $BF
        lda     UNIT_LOC_Y,y
        cmp     #$3C
        beq     L3AB0
        sta     $BA
        inc     $BA
        lda     UNIT_LOC_X,y
        .byte   $85
ELEV_OPEN_FULL:
        .byte   $B9
        .byte   $20
; unused
EVOF1:  .byte   $47
        and     $B6A4,y
        lda     TILE_ATTRIB,y
        and     $CA
        cmp     $CA
        bne     L3AB0
        jsr     L3AED
        lda     $C9
        .byte   $C9
EVOF2:  .byte   $FF
        bne     L3AB0
        ldx     $BF
        inc     UNIT_LOC_Y,x
EVOF3:  lda     #$01
        sta     $C8
        rts

L3AB0:  lda     #$00
        sta     $C8
        rts

L3AB5:  .byte   $A4
; unused
EVOFB:  .byte   $BF
        lda     UNIT_LOC_Y,y
        cmp     #$03
        beq     L3AE8
        sta     $BA
        dec     $BA
        lda     UNIT_LOC_X,y
        sta     $B9
        jsr     L3947
        ldy     $B6
        lda     TILE_ATTRIB,y
        and     $CA
        cmp     $CA
        bne     L3AE8
        jsr     L3AED
        lda     $C9
        cmp     #$FF
        bne     L3AE8
        ldx     $BF
        .byte   $DE
ELEV_CLOSE_A:
        .byte   $80
        eor     $01A9,x
        sta     $C8
        rts

L3AE8:  lda     #$00
        sta     $C8
        rts

L3AED:  ldx     #$00
L3AEF:  lda     UNIT_TYPE,x
        cmp     #$00
        bne     L3B00
L3AF6:  inx
        cpx     #$1C
        bne     L3AEF
        lda     #$FF
        sta     $C9
        rts

L3B00:  lda     UNIT_LOC_X,x
        cmp     $B9
ELEV_CLOSE_B:
        bne     L3AF6
        lda     UNIT_LOC_Y,x
        cmp     $BA
        bne     L3AF6
        stx     $C9
        rts

L3B11:  ldx     #$30
L3B13:  lda     UNIT_TYPE,x
        cmp     #$00
        bne     L3B24
L3B1A:  inx
        cpx     #$40
        bne     L3B13
        lda     #$FF
        sta     $C9
        rts

L3B24:  lda     UNIT_LOC_X,x
        cmp     $B9
        beq     L3B38
        .byte   $90
ELEV_CLOSE_FULL:
        .byte   $03
        jmp     L3B1A

        clc
        adc     UNIT_C,x
        cmp     $B9
        bcc     L3B1A
L3B38:  lda     UNIT_LOC_Y,x
        cmp     $BA
        beq     L3B4C
        .byte   $90
EVF1:   .byte   $03
        jmp     L3B1A

        clc
        adc     UNIT_D,x
        cmp     $BA
        bcc     L3B1A
L3B4C:  stx     $C9
        rts

L3B4F:  lda     #$00
        sta     KEYBUF
        lda     #$14
        sta     L094B
        rts

L3B5A:  rts

L3B5B:  brk
        .byte   $0B
        asl     a
        php
        ora     #$57
        .byte   $53
        eor     ($44,x)
        .byte   $5B
        eor     $5A20,x
        .byte   $4D
L3B69:  .byte   $20
        sei
ELEVATOR_PANEL:
        .byte   $3B
        jsr     L3B84
        lda     #$01
        sta     L48F4
        .byte   $20
        brk
ELPN1:  eor     $A960,x
        lda     ($85),y
        .byte   $04
        lda     #$45
        sta     $05
        .byte   $20
        iny
ELPN2:  .byte   $23
        rts

L3B84:  lda     L48F5
        adc     #$30
        sta     L454E
        lda     #$04
        jsr     L43E2
        rts

L3B92:  jsr     L23F4
        jsr     L0A19
        lda     #$00
        .byte   $8D
        .byte   $F4
PLOT_TILE_TO_MAP:
        pha
        jsr     L3C32
        lda     L48F5
        clc
        adc     #$01
        cmp     #$02
        bmi     L3BAC
        lda     #$00
L3BAC:  sta     L48F5
        jmp     L3B69

L3BB2:  lda     L48F4
GET_TILE_FROM_MAP:
        bne     L3C31
        ldy     L3C80
        cpy     #$FF
        beq     L3C31
        lda     L3C83
        cmp     #$01
        beq     L3BE9
        jmp     L3BFF

L3BC8:  ldx     L48F4
        cpx     #$00
        .byte   $D0
LEFT_RIGHT_DROID:
        .byte   $62
        cpy     #$FF
        beq     L3C31
        cmp     L3C80
        bcc     L3BDB
        beq     L3BDB
        rts

L3BDB:  sta     L3C80
        tay
        lda     L3C84,y
        sta     $CC
        lda     L3C98,y
        sta     $CD
L3BE9:  jsr     L3C46
        ldy     #$08
        lda     ($CC),y
        sta     L3C7F
        ldx     #$AC
        ldy     #$3C
        .byte   $20
        .byte   $D9
LRD01:  php
        lda     #$00
        sta     L3C83
L3BFF:  ldy     L3C7F
        dey
        sty     L3C7F
        cpy     #$00
        bne     L3C31
        ldy     #$09
        .byte   $B1
LRD02:  cpy     $FFC9
        bne     L3C2C
        clc
UP_DOWN_DROID:
        lda     $CC
        adc     #$0A
        sta     $CC
        bcc     L3C1D
        .byte   $E6
L3C1C:  .byte   $CD
L3C1D:  ldy     #$08
L3C1F:  lda     ($CC),y
        sta     L3C7F
        lda     #$01
        sta     L3C83
        jmp     L3C31

L3C2C:  ldy     #$FF
        .byte   $8C
        .byte   $80
L3C30:  .byte   $3C
L3C31:  rts

L3C32:  lda     #$00
        ldx     #$0E
L3C36:  dex
        .byte   $9D
L3C38:  ldy     $E03C
        brk
        bne     L3C36
UDD01:  ldx     #$AC
        ldy     #$3C
        jsr     L08D9
        rts

L3C46:  ldy     #$00
        lda     ($CC),y
        sta     L3CAC
        ldy     #$01
        lda     ($CC),y
        .byte   $8D
UDD02:  lda     $A03C
        .byte   $02
        lda     ($CC),y
HOVERBOT_ANIMATE:
        sta     L3CB2
        ldy     #$03
        lda     ($CC),y
        sta     REQUEST_WALK_LEFT
        .byte   $A0
HOVAN2: .byte   $04
        lda     ($CC),y
        sta     L3CB4
        ldy     #$05
        lda     ($CC),y
        sta     L3CB7
        ldy     #$06
        lda     ($CC),y
        .byte   $8D
HOVAN1: clv
        .byte   $3C
        ldy     #$07
        lda     ($CC),y
REQUEST_WALK_RIGHT:
        sta     L3CB9
        rts

L3C7F:  brk
L3C80:  .byte   $FF
        brk
        brk
L3C83:  brk
L3C84:  tsx
        tsx
        cpy     $EC
        .byte   $14
        bvc     L3CE5
        bvc     L3CF1
        stx     $C8,y
        .byte   $04
        clc
        rti

        pla
        .byte   $72
        bcc     L3C1C
        txs
        .byte   $9B
L3C98:  .byte   $3C
        .byte   $3C
        .byte   $3C
        .byte   $3C
        and     L3D3D,x
        and     L3D3D,x
        and     L3E3E,x
        rol     L3E3E,x
        rol     L3E3E,x
        .byte   $3E
L3CAC:  brk
        brk
MGR01:  brk
        brk
        brk
        brk
L3CB2:  brk
REQUEST_WALK_LEFT:
        brk
L3CB4:  brk
        brk
        brk
L3CB7:  brk
        brk
L3CB9:  brk
        brk
        brk
        .byte   $1F
        .byte   $07
        bpl     L3CC0
L3CC0:  clc
        brk
        bmi     L3CC4
L3CC4:  .byte   $32
        brk
        brk
        ror     $E810,x
        .byte   $03
        brk
        ora     #$FF
        .byte   $1E
        brk
L3CD0:  brk
        ror     $E810,x
        .byte   $03
        brk
        ora     #$FF
        .byte   $32
        brk
        brk
        ror     $E810,x
        .byte   $03
        brk
        ora     #$FF
        asl     a:L0000,x
L3CE5:  .byte   $7E
MGL01:  bpl     L3CD0
        .byte   $03
        brk
        .byte   $09
REQUEST_WALK_DOWN:
        brk
        jsr     L0003
        .byte   $7E
        .byte   $10
L3CF1:  .byte   $64
        brk
        asl     a
        ora     #$FF
        cli
        .byte   $02
        brk
        ror     $6410,x
        brk
        asl     a
L3CFE:  ora     #$FF
        bcc     L3D03
        brk
L3D03:  ror     $6410,x
        brk
        asl     a
        ora     #$FF
        iny
        brk
        brk
        ror     $E810,x
        .byte   $04
        ora     #$03
        brk
        bpl     L3D16
L3D16:  brk
        ror     $D010,x
        .byte   $07
        brk
        ora     #$FF
MGD01:  .byte   $14
        brk
        brk
        .byte   $7E
        .byte   $10
REQUEST_WALK_UP:
        bne     L3D2C
        brk
        ora     #$FF
        php
        brk
        brk
        .byte   $7E
L3D2C:  bpl     L3CFE
        .byte   $07
        brk
        ora     #$FF
        jsr     L0000
        ror     $D010,x
        .byte   $07
        brk
        ora     #$FF
        .byte   $15
L3D3D:  brk
        brk
        ror     $D010,x
        .byte   $07
        brk
        ora     #$FF
        .byte   $12
        brk
        brk
        ror     $D010,x
        .byte   $07
        brk
        ora     #$00
        brk
        brk
        .byte   $1F
        .byte   $07
        bpl     MGU01
MGU01:  clc
        brk
        ora     L0000
        .byte   $56
CHECK_FOR_UNIT:
        brk
        brk
CFU00:  ror     L2010,x
        .byte   $03
        brk
        bpl     CFU01
CFU01:  pla
        brk
        .byte   $1F
        ror     $10,x
        jsr     L0003
        ora     ($FF,x)
CFU02:  cli
        brk
        .byte   $1F
        ror     $10,x
        jsr     L0003
        ora     ($FF,x)
        pha
        brk
        .byte   $1F
        ror     $10,x
        .byte   $20
        .byte   $03
CHECK_FOR_HIDDEN_UNIT:
        brk
        .byte   $01
CFH00:  .byte   $FF
        sec
        brk
        .byte   $1F
        ror     $10,x
        .byte   $20
CFH01:  .byte   $03
        brk
        ora     ($FF,x)
        plp
        brk
        .byte   $1F
        ror     $10,x
        .byte   $20
CFH02:  .byte   $03
        brk
        ora     (L0000,x)
        plp
        brk
        .byte   $1F
        ror     $10,x
        jsr     L0003
CFH03:  .byte   $02
        .byte   $FF
        sec
        brk
        .byte   $1F
        ror     $10,x
        .byte   $20
CFH05:  .byte   $03
        brk
        .byte   $02
        .byte   $FF
        pha
        brk
        .byte   $1F
        ror     $10,x
        jsr     L0003
CFH06:  .byte   $02
        .byte   $FF
        cli
        brk
        .byte   $1F
        ror     $10,x
        .byte   $20
CFH10:  .byte   $03
        brk
        .byte   $02
INTRO_TEXT:
        .byte   $FF
        pla
        brk
        .byte   $1F
        ror     $10,x
        jsr     L0003
        .byte   $02
        brk
        bcc     L3DCB
        brk
L3DCB:  ror     L2010,x
        .byte   $03
        brk
        .byte   $03
        .byte   $FF
        cli
        ora     (L0000,x)
        ror     L2010,x
        .byte   $03
        brk
        .byte   $03
        .byte   $FF
        bcc     L3DDF
        brk
L3DDF:  ror     L2010,x
        .byte   $03
        brk
        .byte   $03
        .byte   $FF
        cli
        ora     (L0000,x)
        ror     L2010,x
        .byte   $03
        brk
        .byte   $03
        .byte   $FF
        bcc     L3DF3
        brk
L3DF3:  ror     L2010,x
        .byte   $03
        brk
        .byte   $03
        .byte   $FF
        cli
        ora     (L0000,x)
        ror     L2010,x
        .byte   $03
        brk
        .byte   $03
        brk
        bcc     L3E07
        brk
L3E07:  ror     $9010,x
        ora     ($09,x)
        .byte   $10
L3E0D:  .byte   $FF
        cli
        .byte   $02
        brk
        ror     $9010,x
        ora     ($09,x)
        jsr     L9000
        ora     (L0000,x)
        ror     L2010,x
        .byte   $03
        brk
        .byte   $02
        .byte   $FF
        bit     a:$01
        ror     L2010,x
        .byte   $03
        brk
        .byte   $02
        .byte   $FF
        iny
        brk
        brk
        ror     L2010,x
        .byte   $03
        brk
        .byte   $02
        .byte   $FF
        .byte   $64
        brk
        brk
        ror     L2010,x
        .byte   $03
        brk
L3E3E:  .byte   $02
        brk
        bcc     L3E43
        brk
L3E43:  ror     L2010,x
        .byte   $03
        brk
        .byte   $02
        .byte   $FF
        bit     a:$01
        ror     L2010,x
        .byte   $03
        brk
        .byte   $02
        .byte   $FF
        iny
        brk
        brk
        ror     L2010,x
        .byte   $03
        brk
        .byte   $02
        .byte   $FF
        .byte   $64
        brk
        brk
        ror     L2010,x
        .byte   $03
        brk
        .byte   $02
        brk
        lsr     L0000
        .byte   $1F
        ror     $10,x
        jsr     L0F03
        bpl     L3E72
L3E72:  cli
        brk
        brk
        ror     L2010,x
        .byte   $03
        brk
        .byte   $04
        .byte   $FF
        pla
        brk
        brk
        ror     L2010,x
        .byte   $03
        brk
        .byte   $02
        brk
        lsr     L0000,x
        brk
        ror     L2010,x
        .byte   $03
        brk
        beq     L3E90
L3E90:  brk
        brk
        ora     ($77,x)
        bpl     L3EA0
        brk
        ora     #$01
        brk
        brk
        brk
L3E9C:  lda     #$67
        sta     $04
L3EA0:  lda     #$45
        sta     $05
        jsr     L23C8
        rts

L3EA8:  lda     #$00
        jsr     L43E2
        rts

L3EAE:  lda     #$00
        sta     L48F4
        jsr     L3C32
        lda     L4823
        clc
        adc     #$40
        jsr     L43E2
        rts

        lda     #$7A
        sta     $04
        lda     #$45
        sta     $05
        jsr     L23C8
        jsr     L0DFB
L3ECE:  lda     ($04),y
        sta     $BFC6,y
        iny
        cpy     #$10
        bne     L3ECE
        rts

L3ED9:  ldx     L19A3
        lda     L4F69,x
        sta     $02
        lda     L4FA9,x
        sta     L0003
        lda     L19A2
        lsr     a
        clc
        adc     $02
        sta     $02
        lda     L0003
        adc     #$00
        sta     L0003
        ldy     L426D
        lda     L3F45,y
        tax
        lda     $B9
        lsr     a
        bcc     L3F23
        ldy     #$00
        lda     ($02),y
        and     #$78
        ora     L4045,x
        sta     ($02),y
        ldy     #$28
        lda     ($02),y
        and     #$78
        ora     L404D,x
        sta     ($02),y
        ldy     #$50
        lda     ($02),y
        and     #$78
        .byte   $1D
        .byte   $55
L3F1F:  rti

        sta     ($02),y
        rts

L3F23:  ldy     #$00
        lda     ($02),y
        and     #$47
        ora     L405D,x
        sta     ($02),y
        ldy     #$28
L3F30:  lda     ($02),y
        and     #$47
        ora     L4065,x
        sta     ($02),y
        ldy     #$50
        lda     ($02),y
        .byte   $29
L3F3E:  .byte   $47
L3F3F:  ora     L406D,x
        sta     ($02),y
        rts

L3F45:  brk
        brk
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($04,x)
        ora     ($01,x)
        ora     ($01,x)
        brk
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        .byte   $02
        .byte   $03
        ora     ($01,x)
        ora     ($01,x)
        ora     L0003
        .byte   $03
        ora     $05
        .byte   $03
        ora     $05
        ora     $04
        ora     $05
        ora     $05
        ora     $05
        asl     $06
        ora     $01
        ora     ($01,x)
        .byte   $03
        ora     (L0003,x)
        brk
        brk
        ora     (L0000,x)
        brk
        brk
        brk
        brk
        brk
        asl     $01
        ora     ($06,x)
        asl     $01
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($02,x)
        .byte   $02
        brk
        brk
        brk
        brk
        brk
        brk
        ora     ($01,x)
        ora     ($06,x)
        brk
        brk
        brk
        brk
        ora     ($01,x)
        ora     (L0000,x)
        brk
        brk
        ora     ($01,x)
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $02
        .byte   $02
        ora     ($01,x)
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $03
        ora     ($01,x)
        ora     ($01,x)
        brk
        brk
        brk
        brk
        brk
        ora     (L0000,x)
        brk
        ora     (L0000,x)
        brk
        brk
        .byte   $02
        .byte   $02
        brk
        brk
        brk
        brk
        ora     (L0000,x)
        brk
        brk
        ora     (L0000,x)
        ora     ($01,x)
        ora     (L0000,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     (L0000,x)
        ora     ($01,x)
        ora     ($01,x)
        ora     ($05,x)
        ora     (L0003,x)
        ora     ($01,x)
        ora     ($01,x)
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        .byte   $03
        ora     L0003
        .byte   $07
        brk
        brk
        brk
        ora     $05
        ora     $05
        ora     $05
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        asl     L0000
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
L4033:  brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
L4045:  brk
        .byte   $07
        ora     $07
        .byte   $06
SCR_TEXT:
        brk
        brk
        .byte   $01
L404D:  brk
        .byte   $07
        .byte   $02
        ora     $04
        .byte   $02
        asl     $02
L4055:  brk
        .byte   $07
        ora     $07
        brk
        brk
        .byte   $03
        .byte   $04
L405D:  brk
        sec
        plp
        sec
        bmi     L4063
L4063:  brk
        php
L4065:  brk
        sec
        bpl     L4091
        jsr     L3010
        .byte   $10
L406D:  brk
        sec
        plp
        sec
        brk
        brk
        clc
        .byte   $20
L4075:  jsr     L0BEE
        lda     #$05
        sta     HIRES_SCREEN
        sta     $A028
        lda     #$01
        sta     $A050
        sta     $A078
        sta     $A0A0
        lda     #$03
        sta     $A0C8
        .byte   $8D
L4091:  beq     L4033
        lda     #$07
        sta     $02
        lda     #$A0
        sta     L0003
        ldx     #$00
L409D:  lda     L4233,x
        jsr     L0CA0
        inx
        cpx     #$19
        bne     L409D
        lda     #$4C
        sta     $04
        lda     #$42
        sta     $05
        jsr     L23C8
        lda     #$00
        sta     L19A2
        sta     L19A3
        lda     L43BC
        sta     $B9
        sta     $BA
L40C2:  lda     L19A2
        clc
        adc     L43BC
        sta     $B9
L40CB:  jsr     L3947
        ldx     $B6
        lda     TILE_ATTRIB,x
        and     #$03
        sta     $BE
        stx     L426D
        jsr     L3ED9
        inc     $B9
        inc     L19A2
        .byte   $AD
SCR_ENDGAME:
        ldx     #$19
        cmp     #$50
        bne     L40CB
        lda     #$00
        sta     L19A2
        inc     L19A3
        lda     L19A3
        sta     $BA
        cmp     #$40
        bne     L40C2
        rts

L40FB:  lda     L43BC
        cmp     #$30
        bne     L4103
        rts

L4103:  ldy     #$00
        ldx     #$00
        lda     #$41
        sta     L411A
        lda     #$40
        sta     L411D
        lda     #$A1
        sta     L411B
        sta     L411E
L4119:  .byte   $BD
L411A:  .byte   $41
L411B:  lda     ($9D,x)
L411D:  rti

L411E:  lda     ($E8,x)
L4120:  cpx     #$27
        bne     L4119
        ldx     #$00
        lda     L411A
        clc
        adc     #$28
        sta     L411A
        lda     L411B
        adc     #$00
        sta     L411B
        lda     L411D
        clc
        adc     #$28
        sta     L411D
        lda     L411E
L4143:  adc     #$00
L4145:  .byte   $8D
        .byte   $1E
L4147:  eor     ($C8,x)
        cpy     #$C0
        .byte   $D0
L414C:  .byte   $CC
L414D:  .byte   $EE
        .byte   $BC
L414F:  .byte   $43
L4150:  inc     L43BC
        lda     #$00
        sta     L19A3
        sta     $BA
        lda     #$4E
        sta     L19A2
L415F:  lda     L19A2
        clc
        adc     L43BC
        sta     $B9
L4168:  jsr     L3947
        ldx     $B6
        lda     TILE_ATTRIB,x
        and     #$03
        sta     $BE
        stx     L426D
        jsr     L3ED9
        inc     $B9
        inc     L19A2
        lda     L19A2
        cmp     #$50
        bne     L4168
        lda     #$4E
        sta     L19A2
        inc     L19A3
        lda     L19A3
        sta     $BA
        cmp     #$40
        bne     L415F
        rts

L4198:  lda     L43BC
        cmp     #$00
        bne     L41A0
        rts

L41A0:  ldy     #$00
        ldx     #$26
        lda     #$40
        sta     L41B7
        lda     #$41
        sta     L41BA
        lda     #$A1
        sta     L41B8
        sta     L41BB
L41B6:  .byte   $BD
L41B7:  rti

L41B8:  lda     ($9D,x)
L41BA:  .byte   $41
L41BB:  lda     ($CA,x)
        cpx     #$FF
        bne     L41B6
        ldx     #$26
        lda     L41B7
        clc
        adc     #$28
        sta     L41B7
        lda     L41B8
        adc     #$00
        .byte   $8D
        clv
SCR_CUSTOM_KEYS:
        eor     ($AD,x)
        tsx
        eor     (L0018,x)
        adc     #$28
        sta     L41BA
        lda     L41BB
        adc     #$00
        sta     L41BB
        iny
        cpy     #$C0
        bne     L41B6
        dec     L43BC
        dec     L43BC
        lda     #$00
        sta     L19A3
        sta     $BA
        sta     L19A2
L41FA:  lda     L19A2
        clc
        adc     L43BC
        sta     $B9
L4203:  jsr     L3947
        ldx     $B6
        lda     TILE_ATTRIB,x
        and     #$03
        sta     $BE
        stx     L426D
        jsr     L3ED9
        inc     $B9
        inc     L19A2
        lda     L19A2
        cmp     #$02
        bne     L4203
        lda     #$00
        sta     L19A2
        inc     L19A3
        lda     L19A3
        sta     $BA
        cmp     #$40
        bne     L41FA
        rts

L4233:  eor     ($54,x)
        .byte   $54
        .byte   $41
L4237:  .byte   $43
        .byte   $4B
        jsr     L464F
        jsr     L4854
        eor     L0020
        .byte   $4F
        .byte   $52
        eor     #$43
        jsr     L4F52
        .byte   $42
        .byte   $4F
        .byte   $54
        .byte   $53
        jsr     L2020
L424F:  jsr     L5241
        .byte   $52
        .byte   $4F
        .byte   $57
        .byte   $53
        jsr     L4353
        .byte   $52
        .byte   $4F
        jmp     L204C

        .byte   $5C
        jsr     L5053
        eor     ($43,x)
        eor     L0020
        .byte   $54
        .byte   $4F
        .byte   $47
        .byte   $47
        jmp     L0045

L426D:  brk
L426E:  lda     #$0F
        jsr     L3BC8
        jsr     L0BCB
        jsr     L4075
        jsr     L3B4F
L427C:  lda     L094A
        cmp     #$00
        bne     L4286
        jsr     L4361
L4286:  jsr     L08BC
        cmp     #$00
        beq     L427C
        cmp     KEY_MOVE_RIGHT
        bne     L4298
        jsr     L40FB
        jmp     L427C

L4298:  cmp     KEY_MOVE_LEFT
        bne     L42A3
        jsr     L4198
        jmp     L427C

L42A3:  cmp     #$20
        bne     L42AD
        jsr     L42E2
        jmp     L427C

L42AD:  cmp     #$09
        bne     L42B7
        jsr     L40FB
        jmp     L427C

L42B7:  cmp     #$08
        bne     L42C1
        jsr     L4198
        jmp     L427C

L42C1:  lda     #$0F
        jsr     L3BC8
        jsr     L0C71
        jsr     L176D
        jsr     L1C6C
        jsr     L17FD
        jsr     L2414
        jsr     L26A1
        jsr     L25EA
        jsr     L2472
        jsr     L3B5A
        rts

L42E2:  lda     #$0F
        jsr     L3BC8
        lda     L43BB
        cmp     #$00
        bne     L42F4
        lda     #$01
        sta     L43BB
        rts

L42F4:  lda     #$01
        sta     L43BA
        jsr     L4302
        lda     #$00
        sta     L43BB
        rts

L4302:  lda     #$01
        sta     $BF
L4306:  ldx     $BF
        lda     UNIT_TYPE,x
        cmp     #$00
        beq     L4350
        lda     UNIT_LOC_X,x
        cmp     L43BC
        bcc     L4350
        lda     L43BC
        clc
        adc     #$4F
        cmp     UNIT_LOC_X,x
L4320:  bcc     L4350
        lda     UNIT_LOC_X,x
        sec
        sbc     L43BC
        sta     L19A2
        lda     UNIT_LOC_Y,x
        sec
        sbc     L43BD
        sta     L19A3
        lda     L43BA
        cmp     #$00
        beq     L4348
        lda     #$00
        .byte   $8D
        .byte   $6D
L4341:  .byte   $42
        jsr     L3ED9
        jmp     L4350

L4348:  lda     #$05
        sta     L426D
        .byte   $20
        .byte   $D9
L434F:  .byte   $3E
L4350:  inc     $BF
        .byte   $A5
L4353:  .byte   $BF
        .byte   $C9
L4355:  .byte   $1C
        bne     L4306
        lda     L43BA
        eor     #$01
        .byte   $8D
CINEMA_MESSAGE:
        tsx
        .byte   $43
        rts

L4361:  lda     #$14
        sta     L094A
        lda     L43BB
        cmp     #$00
        beq     L4370
        jmp     L4302

L4370:  lda     UNIT_LOC_X
        cmp     L43BC
        bcc     L43B9
        lda     L43BC
        clc
        adc     #$4F
        cmp     UNIT_LOC_X
        bcc     L43B9
        lda     UNIT_LOC_X
        sec
        sbc     L43BC
        sta     L19A2
        lda     UNIT_LOC_Y
        sec
        sbc     L43BD
        sta     L19A3
        lda     L43BA
        cmp     #$00
        beq     L43AC
        lda     #$00
        sta     L426D
        jsr     L3ED9
        lda     #$00
        sta     L43BA
        rts

L43AC:  lda     #$05
        sta     L426D
        jsr     L3ED9
        lda     #$01
        sta     L43BA
L43B9:  rts

L43BA:  brk
L43BB:  brk
L43BC:  brk
L43BD:  brk
L43BE:  lda     #$87
        sta     $04
        lda     #$45
        sta     $05
        jsr     L23C8
        rts

L43CA:  lda     #$01
        jsr     L43E2
        rts

L43D0:  lda     #$97
        sta     $04
        lda     #$45
        sta     $05
        jsr     L23C8
        rts

        lda     #$02
        jsr     L43E2
        rts

L43E2:  tax
L43E3:  lda     L455E
        cmp     #$01
        beq     L43F4
        cmp     #$02
        beq     TBOMB1C
        jsr     L44C4
        jmp     L43E3

L43F4:  ldy     #$00
        txa
        and     #$40
        bne     L4442
        txa
        and     #$01
        bne     L4418
        txa
        and     #$02
        bne     L4426
        txa
        and     #$04
        bne     L4434
        lda     #$1E
        sta     $C0
        lda     #$45
        sta     $C1
        jsr     L44E8
        jmp     L445B

L4418:  lda     #$2A
        sta     $C0
        lda     #$45
        sta     $C1
L4420:  jsr     L44E8
WEAPON1A:
        jmp     L445B

L4426:  lda     #$34
        .byte   $85
WEAPON1B:
        cpy     #$A9
        eor     $85
        cmp     (L0020,x)
WEAPON1C:
        inx
        .byte   $44
        jmp     L445B

L4434:  .byte   $A9
WEAPON1D:
        eor     #$85
        cpy     #$A9
        eor     $85
PISTOL1A:
        cmp     (L0020,x)
        inx
        .byte   $44
        .byte   $4C
        .byte   $5B
PISTOL1B:
        .byte   $44
L4442:  txa
        and     #$3F
L4445:  adc     #$40
PISTOL1C:
        ldy     #$05
        sta     L453E,y
        .byte   $A0
PISTOL1D:
        brk
L444E:  lda     #$3E
        sta     $C0
        .byte   $A9
TBOMB1A:eor     $85
        cmp     (L0020,x)
        inx
        .byte   $44
TBOMB1B:bne     L444E
L445B:  jsr     L08C4
        rts

TBOMB1C:txa
        and     #$40
        bne     L449F
        txa
TBOMB1D:and     #$01
        bne     L447E
        txa
        .byte   $29
EMP1A:  .byte   $02
        bne     MAG1B
        txa
        and     #$04
EMP1B:  bne     L4494
        lda     #$1E
        sta     $E9
EMP1C:  lda     #$45
        sta     $EA
        .byte   $4C
        .byte   $B1
EMP1D:  .byte   $44
L447E:  lda     #$2A
        sta     $E9
        .byte   $A9
MAG1A:  eor     $85
        nop
        jmp     L44B1

MAG1B:  lda     #$34
        sta     $E9
        lda     #$45
MAG1C:  sta     $EA
        jmp     L44B1

L4494:  .byte   $A9
MAG1D:  eor     #$85
        sbc     #$A9
        eor     $85
MED1A:  nop
        jmp     L44B1

L449F:  txa
        .byte   $29
MED1B:  .byte   $3F
        adc     #$40
        ldy     #$05
        .byte   $99
MED1C:  rol     $A945,x
        rol     $E985,x
MED1D:  lda     #$45
        sta     $EA
L44B1:  sei
        .byte   $20
NOTE_FREQ:
        .byte   $F2
        .byte   $04
        lda     #$00
        jsr     LDFF9
        jsr     L04F2
        cli
        lda     $04FD
        ldx     #$00
        rts

L44C4:  lda     L08DF
        sta     $C0
        lda     L08E0
        sta     $C1
        ldy     #$00
L44D0:  lda     ($C0),y
        cmp     L4554,y
        bne     L44E2
        iny
NOTE_OCTAVE:
        cmp     #$00
        bne     L44D0
        lda     #$01
        sta     L455E
        rts

L44E2:  lda     #$02
        sta     L455E
        rts

L44E8:  ldy     #$00
        lda     #$35
        sta     $C2
        sta     $E9
        lda     #$00
        sta     $C3
        sta     $EA
        lda     CURSOR_X
        cmp     #$28
        bne     L4502
        .byte   $A9
SND_EXPLOSION:
        .byte   $22
        sta     ($C2),y
        inc     $C2
L4502:  lda     ($C0),y
        cmp     #$2E
        beq     L450E
        sta     ($C2),y
        iny
        jmp     L4502

L450E:  lda     CURSOR_X
        cmp     #$28
        bne     SND_MEDKIT
        lda     #$22
        sta     ($C2),y
        iny
SND_MEDKIT:
        lda     #$00
        sta     ($C2),y
        rts

SND_EMP:.byte   $54
        eor     #$4C
        eor     $53
        eor     $54
        rol     L4942
        lsr     L4600
        .byte   $4F
        .byte   $4E
SND_MAGNET:
        .byte   $54
        .byte   $53
        rol     L4942
        lsr     TILE_DATA_TR
        eor     #$54
        .byte   $4C
SND_SHOCK:
        eor     TEMP_B
        .byte   $42
        eor     #$4E
        brk
L453E:  jmp     L5645

        .byte   $45
L4542:  .byte   $4C
L4543:  .byte   $41
L4544:  rol     L4942
        .byte   $4E
L4548:  brk
        .byte   $4D
SND_MOVE_OBJ:
        eor     $53,x
L454C:  eor     #$43
L454E:  and     (TEMP_B),y
SND_PLASMA:
        .byte   $42
        .byte   $49
L4552:  .byte   $4E
        brk
L4554:  bvc     L459B
        .byte   $54
L4557:  .byte   $52
        .byte   $4F
        .byte   $42
        .byte   $4F
        .byte   $54
        .byte   $53
        brk
L455E:  brk
        .byte   $70
SND_PISTOL:
        .byte   $64
        .byte   $72
        ror     TEMP_A,x
        bvs     L45CB
        .byte   $74
        .byte   $4C
SND_ITEM_FOUND:
        .byte   $4F
        eor     ($44,x)
        eor     #$4E
        .byte   $47
        jsr     L4954
        jmp     L5345

        .byte   $45
SND_ERROR:
        .byte   $54
        rol     L2E2E
        brk
        jmp     L414F

        .byte   $44
SND_CYCLE_WEAPON:
        eor     #$4E
        .byte   $47
        jsr     L414D
        bvc     L45C0
SND_CYCLE_ITEM:
        brk
        jmp     L414F

        .byte   $44
        eor     #$4E
        .byte   $47
        .byte   $20
SND_DOOR:
        lsr     $4F
        lsr     L2E54
        rol     a:TEMP_B
        .byte   $4C
SND_MENU_BEEP:
        .byte   $4F
        eor     ($44,x)
L459B:  .byte   $49
SND_SHORT_BEEP:
        lsr     L2047
INTRO_MUSIC:
        .byte   $54
        eor     #$54
        jmp     L2045

        .byte   $53
        .byte   $43
        .byte   $52
        eor     L0045
        lsr     L2E2E
        rol     L0A0D
        brk
        jmp     L414F

        .byte   $44
        eor     #$4E
        .byte   $47
        jsr     L554D
        .byte   $53
        eor     #$43
        .byte   $2E
        .byte   $2E
L45C0:  rol     L4F00
        .byte   $52
        eor     #$43
        jsr     SND_PLASMA
        .byte   $54
        .byte   $53
L45CB:  .byte   $43
        eor     #$49
        jsr     L4F52
        .byte   $42
        .byte   $4F
        .byte   $54
        .byte   $53
        brk
        lsr     L0045,x
        .byte   $52
        .byte   $53
        eor     #$4F
        lsr     L3120
        rol     PFU02
        brk
L45E3:  brk
L45E4:  brk
L45E5:  brk
L45E6:  brk
L45E7:  brk
L45E8:  brk
L45E9:  brk
L45EA:  brk
L45EB:  brk
L45EC:  brk
L45ED:  .byte   $01
L45EE:  brk
L45EF:  brk
L45F0:  brk
L45F1:  brk
L45F2:  brk
L45F3:  brk
L45F4:  brk
        .byte   $04
        .byte   $57
        eor     $4C
        .byte   $43
        .byte   $4F
        eor     L2045
        .byte   $54
L45FF:  .byte   $4F
L4600:  jsr     L524F
        eor     #$43
        jsr     L4F52
        .byte   $42
        .byte   $4F
        .byte   $54
        .byte   $53
        .byte   $FF
        .byte   $42
        eor     L4420,y
        eor     ($56,x)
        eor     #$44
        jsr     L554D
        .byte   $52
        .byte   $52
        eor     ($59,x)
        jsr     L3032
        .byte   $32
        .byte   $32
        .byte   $FF
        bvc     L4673
        .byte   $52
        .byte   $54
        eor     $44
        jsr     L5942
        jsr     L5544
        .byte   $53
        eor     ($4E,x)
        jsr     L5453
        .byte   $52
        eor     ($4B,x)
        jmp     L4120

L463A:  lsr     L2044
        .byte   $53
        eor     #$4D
        .byte   $4F
        lsr     L4C20
        .byte   $55
L4645:  .byte   $43
        eor     L0000
        .byte   $43
        eor     ($4E,x)
        .byte   $27
        .byte   $54
        .byte   $20
        .byte   $4D
L464F:  .byte   $4F
        lsr     L0045,x
        jsr     L4854
        eor     ($54,x)
        and     (L0000,x)
        .byte   $42
        jmp     L434F

        .byte   $4B
        eor     $44
        and     (L0000,x)
        .byte   $53
        eor     $41
        .byte   $52
        .byte   $43
        pha
        eor     #$4E
        .byte   $47
        brk
        lsr     $544F
        pha
        eor     #$4E
        .byte   $47
L4673:  jsr     L4F46
        eor     $4E,x
        .byte   $44
        jsr     L4548
        .byte   $52
        eor     TEMP_B
        brk
        eor     $554F,y
        jsr     L4F46
        eor     $4E,x
        .byte   $44
        jsr     L2041
        .byte   $4B
        eor     $59
        jsr     L4143
        .byte   $52
        .byte   $44
        and     (L0000,x)
        eor     $554F,y
        jsr     L4F46
        eor     $4E,x
        .byte   $44
WIN_MUSIC:
        jsr     L2041
        bvc     L46ED
        .byte   $53
        .byte   $54
        .byte   $4F
        jmp     L0021

        eor     $554F,y
        jsr     L4F46
        eor     $4E,x
        .byte   $44
        jsr     L4E41
        jsr     L4D45
        bvc     L46DB
        .byte   $44
        .byte   $45
LOSE_MUSIC:
        lsr     $49,x
        .byte   $43
        eor     L0021
        brk
        eor     $554F,y
        jsr     L4F46
        eor     $4E,x
        .byte   $44
        jsr     L2041
        .byte   $54
        eor     #$4D
        eor     $42
        .byte   $4F
IN_GAME_MUSIC1:
        eor     L2142
        brk
        .byte   $59
        .byte   $4F
L46DB:  eor     L0020,x
        lsr     $4F
        eor     $4E,x
        .byte   $44
        jsr     L2041
        bvc     L4733
        eor     ($53,x)
        eor     L2041
        .byte   $47
L46ED:  eor     $4E,x
        and     (L0000,x)
        eor     $554F,y
        jsr     L4F46
        eor     $4E,x
        .byte   $44
        jsr     L2041
        eor     L4445
        .byte   $4B
        eor     #$54
        and     (L0000,x)
        eor     $554F,y
        jsr     L4F46
        eor     $4E,x
        .byte   $44
        jsr     L2041
        eor     L4741
        lsr     $5445
        and     (L0000,x)
        eor     ($48,x)
        pha
        pha
        pha
        and     (L0020,x)
        eor     L4355
        pha
        jsr     L4542
        .byte   $54
        .byte   $54
        eor     $52
        and     (L0000,x)
        eor     $4D
        bvc     L4751
        eor     ($43,x)
L4733:  .byte   $54
        eor     #$56
        eor     ($54,x)
        eor     $44
        and     ($FF,x)
        lsr     L4145
        .byte   $52
        .byte   $42
L4741:  eor     L5220,y
        .byte   $4F
        .byte   $42
        .byte   $4F
        .byte   $54
        .byte   $53
        jsr     L5241
        eor     L0020
        eor     ($43,x)
        .byte   $54
L4751:  eor     #$56
        eor     ($54,x)
        eor     #$4E
        .byte   $47
        rol     TILE_DATA_BM
        .byte   $4F
        eor     MAP_Y,x
        .byte   $52
        eor     L0020
        .byte   $54
        eor     $52
        eor     L4E49
        eor     ($54,x)
        eor     $44
        and     (L0000,x)
        .byte   $54
        .byte   $52
        eor     ($4E,x)
        .byte   $53
        bvc     L47C3
        .byte   $52
        .byte   $54
        eor     $52
        jsr     L4957
        jmp     L204C

        lsr     $544F
        jsr     L4341
        .byte   $54
        eor     #$56
        eor     ($54,x)
        eor     $FF
        eor     $4E,x
        .byte   $54
        eor     #$4C
        jsr     L4C41
        jmp     L5220

        .byte   $4F
        .byte   $42
        .byte   $4F
        .byte   $54
        .byte   $53
        jsr     L4544
        .byte   $53
        .byte   $54
        .byte   $52
        .byte   $4F
        eor     L4445,y
        rol     L2B00
        jsr     L4C45
        eor     $56
        eor     ($54,x)
        .byte   $4F
        .byte   $52
        jsr     L4150
        lsr     L4C45
        jsr     L202D
        jsr     L4F44
        .byte   $57
        lsr     L29FF
        .byte   $20
        .byte   $20
L47C3:  .byte   $53
        eor     $4C
        eor     $43
        .byte   $54
        jsr     L454C
        lsr     L0045,x
        jmp     L2020

        and     #$20
        .byte   $20
        .byte   $4F
; unused
IN_GAME_MUSIC2:
        bvc     L481C
        lsr     a:$53
        bit     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2A20
        jsr     L4420
        .byte   $4F
        .byte   $4F
        .byte   $52
        brk
        .byte   $47
        eor     ($4D,x)
        eor     L0020
        bvc     L483B
        eor     $53,x
        eor     $44
        rol     L45FF
        cli
        eor     #$54
        jsr     L4147
        eor     L2045
        eor     L4E2F,y
        brk
        eor     L5355
        eor     #$43
        jsr     L4E4F
        rol     L4D00
        eor     $53,x
        .byte   $49
L481C:  .byte   $43
        jsr     L464F
        lsr     TEMP_B
        brk
L4823:  brk
        bmi     L4857
        .byte   $3A
        .byte   $52
        eor     $53
        eor     $41
        .byte   $52
        .byte   $43
        pha
        jsr     L414C
        .byte   $42
        jsr     L3230
        .byte   $3A
        pha
        eor     $41
        .byte   $44
L483B:  eor     ($55),y
        eor     ($52,x)
        .byte   $54
        eor     $52
        .byte   $53
L4843:  jsr     L3330
        .byte   $3A
        .byte   $54
        pha
        eor     L0020
        lsr     $49,x
        jmp     L414C

        .byte   $47
        eor     L0020
        .byte   $20
L4854:  bmi     L488A
        .byte   $3A
L4857:  .byte   $54
        pha
        eor     L0020
        eor     #$53
        jmp     L4E41

        .byte   $44
        .byte   $53
        jsr     L3020
        and     CUR_PATTERN_L,x
        .byte   $44
        .byte   $4F
        .byte   $57
        lsr     L4F54
        .byte   $57
        lsr     L2020
        jsr     L2020
        bmi     L48AC
        .byte   $3A
        bvc     L48C2
        jsr     L4E55
        eor     #$56
        eor     $52
        .byte   $53
        eor     #$54
        eor     L3730,y
        .byte   $3A
        eor     L524F
L488A:  eor     L0020
        eor     #$53
        jmp     L4E41

        .byte   $44
        .byte   $53
        jsr     L3830
        .byte   $3A
        .byte   $52
        .byte   $4F
        .byte   $42
        .byte   $4F
        .byte   $54
        jsr     L4F48
        .byte   $54
        eor     $4C
        jsr     L3020
        and     L463A,y
        .byte   $4F
        .byte   $52
        eor     $53
L48AC:  .byte   $54
        jsr     L4F4D
        .byte   $4F
        lsr     L2020
        and     (TEMP_D),y
        .byte   $3A
        .byte   $44
        eor     $41
        .byte   $54
        pha
        jsr     L4F54
        .byte   $57
        eor     $52
L48C2:  jsr     L3120
        and     (CUR_PATTERN_L),y
        .byte   $42
        eor     $4E,x
        .byte   $4B
        eor     $52
        jsr     L2020
        jsr     L2020
        .byte   $20
        .byte   $31
; unused
IN_GAME_MUSIC3:
        .byte   $32
        .byte   $3A
        .byte   $43
        eor     ($53,x)
        .byte   $54
        jmp     L2045

        .byte   $52
        .byte   $4F
        .byte   $42
        .byte   $4F
        .byte   $54
        jsr     L3331
        .byte   $3A
        .byte   $52
        .byte   $4F
        .byte   $43
        .byte   $4B
        eor     $54
        jsr     L4543
        lsr     L4554
        .byte   $52
L48F4:  brk
L48F5:  brk
L48F6:  .byte   $43
        .byte   $4F
        eor     L4E49
        .byte   $47
        jsr     L4F53
        .byte   $4F
        lsr     L203A
        .byte   $53
        bvc     L4947
        .byte   $43
        eor     L0020
        .byte   $42
        eor     ($4C,x)
        jmp     L2053

        .byte   $32
        jsr     L202D
        .byte   $54
        pha
        eor     L0020
        .byte   $53
        eor     $41
        .byte   $52
        .byte   $43
        pha
        jsr     L4F46
L4920:  .byte   $52
        jsr     L4F4D
        .byte   $52
        eor     L0020
        eor     L4E4F
        eor     $59
        rol     L4120
        .byte   $54
        .byte   $54
        eor     ($43,x)
        .byte   $4B
        jsr     L464F
        jsr     L4854
        eor     L0020
        bvc     L497F
        bvc     L4985
        .byte   $52
L4941:  .byte   $43
L4942:  jmp     L5049

        .byte   $53
        .byte   $3A
L4947:  jsr     L4C43
        eor     #$50
        bvc     L49A7
        .byte   $27
        .byte   $53
        jsr     L4552
        .byte   $56
L4954:  eor     $4E
        .byte   $47
L4957:  eor     TEMP_B
        jsr     L5449
        jsr     L4143
        eor     L2045
        lsr     $52
        .byte   $4F
        eor     $5020
        jmp     L4E41

        eor     $54
        jsr     L4145
        .byte   $52
        .byte   $54
        pha
        rol     L5220
        .byte   $4F
        .byte   $43
        .byte   $4B
        eor     L3520,y
        bmi     L49AE
        .byte   $30
L497F:  rol     L4120
        jmp     L204C

L4985:  eor     L2059
        .byte   $43
        eor     #$52
        .byte   $43
        eor     $49,x
        .byte   $54
        .byte   $53
        jsr     L4854
        eor     L0020
        eor     $564F
        eor     #$45
        rol     L4320
        .byte   $4F
        lsr     L4E41
        jsr     L4854
        eor     L0020
        .byte   $4C
L49A7:  eor     #$42
        .byte   $52
        eor     ($52,x)
        eor     #$41
L49AE:  lsr     L202E
        eor     ($4E,x)
        .byte   $44
        jsr     L4F4D
        .byte   $52
        eor     L0021
        jsr     L2B03
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        eor     $5441,x
        .byte   $54
        eor     ($43,x)
        .byte   $4B
        jsr     L464F
        jsr     L4854
        eor     L0020
        bvc     L4A17
        .byte   $54
        .byte   $53
        .byte   $43
        eor     #$49
        jsr     L4F52
        .byte   $42
        .byte   $4F
        .byte   $54
        .byte   $53
        .byte   $5B
        .byte   $5C
        .byte   $5C
        .byte   $5C
        and     $0503
        .byte   $02
        bvc     L4A3A
        eor     $53
        .byte   $53
        jsr     L4854
        eor     L0020
        .byte   $4B
        eor     $59
        .byte   $53
        jsr     L4F59
        eor     L0020,x
        .byte   $57
        eor     #$53
        pha
        jsr     L4F54
        jsr     L5355
        eor     L0003
        brk
        .byte   $04
        asl     $02
        lsr     $4F
        .byte   $52
        jsr     L4854
        eor     L0020
        lsr     $4F
        jmp     L4F4C

        .byte   $57
L4A17:  eor     #$4E
        .byte   $47
        jsr     L5546
        lsr     $5443
        eor     #$4F
        lsr     $0353
        brk
        php
        ora     #$02
        eor     $564F
        eor     L0020
        eor     $50,x
        .byte   $3A
        .byte   $04
        jsr     L2020
        .byte   $03
        brk
        ora     #$07
        .byte   $02
L4A3A:  eor     $564F
        eor     L0020
        .byte   $44
        .byte   $4F
        .byte   $57
        lsr     $043A
        jsr     L2020
        .byte   $03
        brk
        asl     a
        .byte   $07
        .byte   $02
        eor     $564F
        eor     L0020
        jmp     L4645

        .byte   $54
        .byte   $3A
        .byte   $04
        jsr     L2020
        .byte   $03
        brk
        .byte   $0B
        asl     $02
        eor     $564F
        eor     L0020
        .byte   $52
        eor     #$47
        pha
        .byte   $54
        .byte   $3A
        .byte   $04
        jsr     L2020
        .byte   $03
        brk
        .byte   $0C
        ora     #$02
        lsr     $49
        .byte   $52
        eor     L0020
        eor     $50,x
        .byte   $3A
        .byte   $04
        jsr     L2020
        .byte   $03
        brk
        ora     $0207
        lsr     $49
        .byte   $52
        eor     L0020
        .byte   $44
        .byte   $4F
        .byte   $57
        lsr     $043A
        jsr     L2020
        .byte   $03
        brk
        asl     $0207
        lsr     $49
        .byte   $52
        eor     L0020
        jmp     L4645

        .byte   $54
        .byte   $3A
        .byte   $04
        jsr     L2020
        .byte   $03
        brk
        .byte   $0F
        asl     $02
        lsr     $49
        .byte   $52
        eor     L0020
        .byte   $52
        eor     #$47
        pha
        .byte   $54
        .byte   $3A
        .byte   $04
        jsr     L2020
        .byte   $03
        brk
        bpl     L4AC1
        .byte   $02
        .byte   $43
        .byte   $59
L4AC1:  .byte   $43
        jmp     L2045

        .byte   $57
        eor     $41
        bvc     L4B19
        lsr     L3A53
        .byte   $04
        jsr     L2020
        .byte   $03
        brk
        ora     ($05),y
        .byte   $02
        .byte   $43
        eor     L4C43,y
        eor     L0020
        eor     #$54
        eor     $4D
        .byte   $53
        .byte   $3A
        .byte   $04
        jsr     L2020
        .byte   $03
        brk
        .byte   $12
        .byte   $07
        .byte   $02
        eor     $53,x
        eor     L0020
        eor     #$54
        eor     $4D
        .byte   $53
        .byte   $3A
        .byte   $04
        jsr     L2020
        .byte   $03
        brk
        .byte   $13
        .byte   $03
        .byte   $02
        .byte   $53
        eor     $41
        .byte   $52
        .byte   $43
        pha
        jsr     L4E4F
        lsr     a
        eor     $43
        .byte   $54
        .byte   $3A
        .byte   $04
        jsr     L2020
        .byte   $03
        brk
        .byte   $14
        ora     $02
        eor     $564F
        .byte   $45
L4B19:  jsr     L424F
        lsr     a
        eor     $43
        .byte   $54
L4B20:  .byte   $3A
        .byte   $04
        jsr     L2020
        .byte   $03
        brk
        .byte   $FF
        .byte   $07
        .byte   $0B
        .byte   $02
        .byte   $53
        .byte   $43
        eor     $4E
        eor     ($52,x)
        eor     #$4F
        .byte   $3A
        .byte   $04
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L0003
        ora     #$07
        .byte   $02
        eor     $4C
        eor     ($50,x)
        .byte   $53
        eor     $44
        jsr     L4954
        eor     L3A45
        .byte   $04
        jsr     L2020
        jsr     L2020
        jsr     L0320
        brk
        .byte   $0B
        .byte   $03
        .byte   $02
        .byte   $52
        .byte   $4F
        .byte   $42
        .byte   $4F
        .byte   $54
        .byte   $53
        jsr     L4552
        eor     L4941
        lsr     L4E49
        .byte   $47
        .byte   $3A
        .byte   $04
        jsr     L2020
        .byte   $03
        brk
        ora     $0202
        .byte   $53
        eor     $43
        .byte   $52
        eor     $54
        .byte   $53
        jsr     L4552
        eor     L4941
        .byte   $4E
L4B8D:  eor     #$4E
        .byte   $47
        .byte   $3A
        .byte   $04
        jsr     L2020
        .byte   $03
        brk
        .byte   $0F
        ora     #$02
        .byte   $44
        eor     #$46
        lsr     $49
        .byte   $43
        eor     $4C,x
        .byte   $54
        eor     $043A,y
        jsr     L2020
        jsr     L2020
        jsr     L2020
        jsr     L0320
        brk
        .byte   $FF
        brk
        brk
        .byte   $03
        .byte   $04
        adc     ($62,x)
        .byte   $63
        .byte   $64
        adc     L0020
        .byte   $03
        and     #$20
        adc     #$6A
        .byte   $6B
        jmp     (L2003)

        jsr     L2020
        and     #$06
        adc     ($72),y
        adc     $76,x
        adc     $037A,y
        and     #$02
        jsr     L2020
        jsr     L2020
        jsr     L2020
        brk
        ora     (L0000,x)
        .byte   $03
        .byte   $04
        ror     $67
        pla
        .byte   $03
        jsr     L2020
        and     #$20
        adc     $6F6E
        bvs     L4BF4
        jsr     L2020
L4BF4:  jsr     L0629
        .byte   $73
        .byte   $74
        .byte   $77
        sei
        .byte   $7B
        .byte   $7C
        .byte   $03
        and     #$04
        jsr     L2828
        plp
        plp
        plp
        plp
        jsr     L0020
        .byte   $02
        brk
        .byte   $03
        eor     L4557,x
        eor     ($50,x)
        .byte   $4F
        lsr     $5E5B
        .byte   $5C
        .byte   $5C
        eor     L5449,x
        eor     $4D
        .byte   $5B
        .byte   $5C
        .byte   $5C
L4C20:  lsr     $5D5C,x
        .byte   $4B
        eor     $59
        .byte   $53
        .byte   $5B
        .byte   $5C
        lsr     $5D5C,x
        pha
        eor     $41
        jmp     L4854

        .byte   $5B
        .byte   $5C
        brk
        clc
        brk
        .byte   $03
        .byte   $5C
        .byte   $5D
L4C3A:  eor     #$4E
        lsr     $4F
        .byte   $52
        .byte   $4D
        .byte   $41
L4C41:  .byte   $54
L4C42:  .byte   $49
L4C43:  .byte   $4F
        .byte   $4E
L4C45:  .byte   $5B
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        .byte   $5C
        brk
        .byte   $FF
        brk
        brk
        brk
        .byte   $07
        php
        bpl     L4C88
        jsr     L0000
        brk
        brk
        jsr     L2810
        plp
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        and     (L0021,x)
        .byte   $13
        php
        .byte   $07
        .byte   $07
        .byte   $07
        .byte   $03
        plp
        bit     L3F1F
        .byte   $3F
        .byte   $3F
        .byte   $3C
L4C88:  sec
        brk
        brk
        brk
        bmi     L4CBE
        bmi     L4CC0
        php
        .byte   $03
        ora     (L0000,x)
        brk
        brk
        brk
        brk
        brk
        sec
        sec
        .byte   $34
        .byte   $33
        ora     (L0000,x)
        brk
        brk
        .byte   $04
        .byte   $34
        php
        php
        .byte   $0C
        .byte   $22
        .byte   $22
        .byte   $1C
        brk
        brk
        brk
        .byte   $07
        php
        bpl     L4CD0
        jsr     L0000
        brk
        brk
        jsr     L2810
        plp
        brk
        brk
        brk
        brk
        brk
L4CBE:  brk
        brk
L4CC0:  brk
        and     (L0021,x)
        .byte   $13
        php
        .byte   $07
        .byte   $03
        .byte   $03
        ora     (MAP_WINDOW_X,x)
        plp
        .byte   $1C
        rol     L3F3F,x
        .byte   $3E
L4CD0:  .byte   $3C
        brk
        brk
        brk
        brk
        brk
        brk
        jsr     L0018
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        clc
        rol     MAP_WINDOW_X
        bit     $1B
        brk
        brk
        brk
        php
        rol     CURSOR_X
        and     ($0E),y
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $07
        php
        bpl     L4D18
        jsr     L0000
        brk
        brk
        jsr     L0810
L4D00:  php
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        bit     L172F
        php
        .byte   $07
        .byte   $07
        .byte   $03
        .byte   $03
        php
        plp
        clc
        rol     L3F3F,x
        .byte   $3F
L4D18:  .byte   $3B
        brk
        brk
        brk
        brk
        clc
        bit     TEMP_X
L4D20:  php
        ora     (L0000,x)
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $37
        clc
        .byte   $04
        .byte   $02
        .byte   $02
        .byte   $04
        .byte   $04
        .byte   $03
        php
        bmi     L4D54
        jsr     L1010
        bpl     L4D59
        brk
        brk
        brk
        .byte   $07
        php
        bpl     L4D60
        jsr     L0000
        brk
        brk
L4D45:  jsr     L0810
        php
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        bit     L172F
L4D54:  php
        .byte   $07
        .byte   $07
        .byte   $03
        .byte   $03
L4D59:  php
        plp
        clc
        .byte   $3F
        .byte   $3F
        .byte   $3F
        .byte   $3F
L4D60:  .byte   $3F
        brk
        brk
        brk
        jsr     L3030
        sec
        .byte   $14
        .byte   $03
        ora     ($01,x)
        ora     (L0000,x)
        brk
        brk
        brk
        .byte   $1B
        and     #$2F
        jsr     L0000
        brk
        brk
        .byte   $14
        .byte   $0C
        .byte   $04
        .byte   $32
        .byte   $12
        .byte   $22
        bit     L0018
        brk
        brk
        brk
        .byte   $07
        php
        bpl     L4DA8
        jsr     L0000
        brk
        brk
        jsr     L0810
        php
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        jsr     L1C20
        asl     $0707
        .byte   $07
        .byte   $0B
        asl     L1B0F
        rol     L3F3F,x
        .byte   $3F
L4DA8:  sec
        brk
        brk
        bmi     L4DDD
        brk
        brk
        .byte   $3C
        .byte   $12
        .byte   $0F
        asl     L0000
        brk
        brk
        brk
        brk
        brk
        ora     L1211,y
        ora     #$11
        ora     ($0F),y
        brk
        .byte   $12
        .byte   $02
        .byte   $32
        .byte   $14
        .byte   $0C
        brk
        brk
        brk
        brk
        brk
        brk
        .byte   $07
        php
        bpl     L4DF0
        jsr     L0000
        brk
        brk
        jsr     L0810
        php
        brk
        brk
        brk
        brk
L4DDD:  brk
        brk
        brk
        brk
        jsr     L1C20
        asl     $0107
        ora     (L0000,x)
        php
        .byte   $0C
        asl     L3E3E,x
        .byte   $3E
        .byte   $3D
L4DF0:  and     a:L0000,x
        brk
        brk
        brk
        brk
        brk
        bmi     L4DFA
L4DFA:  brk
        .byte   $03
        .byte   $02
        .byte   $02
        ora     (L0000,x)
L4E00:  brk
        .byte   $1B
        ora     #$2D
        .byte   $13
        .byte   $04
        .byte   $04
        sec
        brk
        php
        php
        php
        php
        bmi     L4E0F
L4E0F:  brk
        brk
        brk
        brk
        brk
        .byte   $07
        php
        bpl     L4E38
        jsr     L0000
        brk
        brk
        jsr     L0810
        php
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        jsr     L1020
        php
        .byte   $07
        .byte   $07
L4E2F:  .byte   $03
        .byte   $03
        php
        php
        clc
        and     L3F3F,x
        .byte   $3F
L4E38:  .byte   $3F
        brk
        brk
        brk
        jsr     L2C20
        .byte   $12
        .byte   $02
L4E41:  ora     (L0000,x)
        brk
        brk
        brk
        brk
        brk
        brk
L4E49:  and     L3C38,y
        .byte   $32
        .byte   $02
        .byte   $02
L4E4F:  .byte   $02
        ora     ($02,x)
        .byte   $3C
        .byte   $20
        .byte   $30
L4E55:  php
        php
        bpl     L4E79
        brk
        brk
        brk
        .byte   $07
        php
        bpl     L4E80
        jsr     L0000
        brk
        brk
        jsr     L0810
        php
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        jsr     L1020
        php
        .byte   $07
        .byte   $07
        .byte   $03
        .byte   $01
L4E79:  php
        php
        clc
        rol     L3F3F,x
        .byte   $3F
L4E80:  rol     a:L0000,x
        brk
        brk
        brk
        jsr     L1030
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        asl     $051F,x
        .byte   $04
        php
        php
        .byte   $07
        brk
        asl     L220A
        .byte   $34
        clc
        jsr     L0000
        brk
        brk
        brk
        .byte   $07
        php
        bpl     L4EC8
        and     (L0000,x)
        brk
        brk
        brk
        jsr     L2810
        plp
        brk
        brk
        brk
        brk
        brk
        brk
        clc
        sec
        .byte   $23
        .byte   $27
        .byte   $17
        php
        .byte   $07
        ora     (L0003,x)
        .byte   $07
        and     #$2B
        .byte   $1F
        rol     L3F3E,x
        .byte   $3E
L4EC8:  .byte   $3C
        bmi     L4EEB
        brk
        brk
        brk
        jsr     L0810
        asl     L181C
        brk
        brk
        brk
        brk
        brk
        ora     $0408,y
        .byte   $03
        ora     (L0000,x)
        brk
        brk
        asl     TEMP_A
        .byte   $1B
        ora     L2C36,x
        .byte   $34
        clc
        .byte   $3F
        .byte   $3F
L4EEB:  .byte   $3F
        sec
        bmi     L4F0F
        brk
        brk
        .byte   $3F
        .byte   $3F
        .byte   $3F
        .byte   $3F
        .byte   $1F
        .byte   $0F
        .byte   $07
        .byte   $07
        .byte   $3F
        .byte   $3F
        .byte   $3F
        .byte   $3F
        .byte   $3F
        .byte   $3F
        .byte   $3F
L4F00:  .byte   $3F
        brk
        brk
        jsr     L3C30
        .byte   $3F
        .byte   $3F
        .byte   $3F
        .byte   $07
        .byte   $07
        .byte   $0F
        .byte   $07
        .byte   $03
        .byte   $01
L4F0F:  brk
        brk
        .byte   $3F
        .byte   $3F
        .byte   $3F
        .byte   $3F
L4F15:  .byte   $3F
        .byte   $3F
        .byte   $3F
        .byte   $0F
L4F19:  .byte   $3F
        .byte   $3F
        .byte   $3F
        .byte   $3F
        .byte   $3F
        .byte   $3F
        .byte   $3F
        .byte   $3F
        brk
        brk
        brk
        brk
        brk
        jsr     L3F30
        ora     ($01,x)
        brk
        brk
L4F2D:  ora     ($01,x)
        ora     ($3F,x)
L4F31:  .byte   $80
        tay
        bne     L4F2D
L4F35:  jsr     L7048
        tya
        cpy     #$E8
        bpl     L4F75
        rts

        dey
        bcs     L4F19
        brk
        plp
        .byte   $50
L4F44:  sei
        .byte   $A0
L4F46:  iny
        .byte   $F0
L4F48:  clc
        rti

        pla
        .byte   $90
L4F4C:  clv
L4F4D:  .byte   $BB
        .byte   $BB
        .byte   $BB
L4F50:  .byte   $BB
L4F51:  .byte   $BC
L4F52:  .byte   $BC
L4F53:  .byte   $BC
L4F54:  ldy     $BCBC,x
        .byte   $BD
        .byte   $BD
L4F59:  lda     $BDBD,x
        lda     $BEBE,x
        ldx     $BEBE,y
        ldx     $BFBE,y
        .byte   $BF
        .byte   $BF
        .byte   $BF
        .byte   $BF
L4F69:  rti

        clv
        bmi     L4F15
L4F6D:  jsr     L1098
        dey
L4F71:  brk
        sei
        beq     L4FDD
L4F75:  cpx     #$58
        bne     L4FC1
        cpy     #$38
L4F7B:  bcs     L4FA5
        ldy     #$18
        bcc     L4F89
        .byte   $80
        sed
        bvs     L4F6D
        rts

        cld
        bvc     L4F51
L4F89:  rti

        clv
        bmi     L4F35
L4F8D:  jsr     L1098
        dey
        brk
        sei
        beq     L4FFD
        cpx     #$58
        bne     L4FE1
        cpy     #$38
        bcs     L4FC5
        ldy     #$18
        bcc     L4FA9
        .byte   $80
        sed
        bvs     L4F8D
L4FA5:  rts

        cld
        bvc     L4F71
L4FA9:  lda     ($A1,x)
        ldx     #$A2
        .byte   $A3
        .byte   $A3
        ldy     $A4
        lda     $A5
        lda     $A6
        ldx     $A7
        .byte   $A7
        tay
        tay
        lda     #$A9
        tax
        tax
        .byte   $AB
        .byte   $AB
        .byte   $AC
L4FC1:  ldy     $ADAC
        .byte   $AD
L4FC5:  ldx     $AFAE
        .byte   $AF
        bcs     L4F7B
        lda     ($B1),y
        .byte   $B2
        .byte   $B2
        .byte   $B3
        .byte   $B3
        ldy     $B4,x
        ldy     $B5,x
        lda     $B6,x
        ldx     $B7,y
        .byte   $B7
        clv
        clv
        .byte   $B9
L4FDD:  lda     $BABA,y
        .byte   $BB
L4FE1:  .byte   $BB
        .byte   $BB
        ldy     $BDBC,x
        lda     $BEBE,x
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
L4FFD:  brk
        brk
        brk
