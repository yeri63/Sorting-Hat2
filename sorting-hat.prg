PROGRAM LIST

*** P0
     “Welcome to” PAUSE          ; Display introduction.
     “Hogwarts!” PAUSE 
     “ ” PAUSE
     “Let the ” PAUSE            ; Sorting is about to begin.
     “sorting ” PAUSE 
     “begin. ” PAUSE 
     MAC                         ; Clear all memory registers. 
     “ ” PAUSE 
     “Are you ” PAUSE            ; Begin questions.
LBL0
     RAN# ✕ 4 + 5 = INT Min00    ; MR00 = random house, 5 .. 8. (4 houses)
     RAN# ✕ 9 = INT Min01        ; MR01 = random trait, 0 .. 8. (9 traits per house)
     + MR00 ✕ 10 = Min02         ; MR02 = trait log, MR50 .. MR89.
     1 MinF IND MR02 x=F GOTO0   ; If trait was asked, pick new trait.
     1 IND Min02                 ; Update trait log in MR50 .. MR89.
     0                           ; Pre-load "No" answer if no input is given.
     IND GSB(0)                  ; Jump to house trait subroutine P5 .. P8 based on MR00.
     HLT                         ; Halt proram for user response, 1=Yes, 0=No.
     “ ” PAUSE                   ; Clear screen.
     IND M+00                    ; Store answer in house (MR05, MR06, MR07, or MR08).
     4 MinF IND MR00 x=F GOTO4   ; If the current house total = 4, stop questions.
     GOTO0                       ; Otherwise, continue.
LBL4
     “You belong” PAUSE          ; Prepare to state house with most points.
     “in” PAUSE 
     IND GOTO0                   ; Jump to house LBL in MR00.
LBL5
     “Hufflepuff” GOTO9
LBL6
     “Gryfindor ” GOTO9
LBL7
     “Ravenclaw ” GOTO9
LBL8
     “Slytherin ”
LBL9
     15 EXP 6 Min00              ; Setup 1.5 second delay
LBL2
     DSZ GOTO2 
     AC                          ; Reset display and end program.

*** P5                           ; Hufflepuff house traits.
     IND GOTO1                   ; Jump to trait LBL in MR01.
LBL0
     “brave? ” GOTO9
LBL1
     “daring? ” GOTO9
LBL2
     “bold? ” GOTO9
LBL3
     “heroic? ” GOTO9
LBL4
     “fearless? ” GOTO9
LBL5
     “lively? ” GOTO9
LBL6
     “selfless? ” GOTO9
LBL7
     “intense? ” GOTO9
LBL8
     “unafraid? ”
LBL9

*** P6                           ; Gryfindor house traits.
     IND GOTO1                   ; Jump to trait LBL in MR01.
LBL0
     “loyal? ” GOTO9
LBL1
     “patient? ” GOTO9
LBL2
     “fair? ” GOTO9
LBL3
     “kind? ” GOTO9
LBL4
     “honest? ” GOTO9
LBL5
     “modest? ” GOTO9
LBL6
     “generous? ” GOTO9
LBL7
     “helpful? ” GOTO9
LBL8
     “humble? ”
LBL9

*** P7                           ; Ravenclaw house traits.
     IND GOTO1                   ; Jump to trait LBL in MR01.
LBL0
     “clever? ” GOTO9
LBL1
     “wise? ” GOTO9
LBL2
     “creative? ” GOTO9
LBL3
     “curious? ” GOTO9
LBL4
     “playful? ” GOTO9
LBL5
     “logical? ” GOTO9
LBL6
     “inventive?” GOTO9
LBL7
     “smart? ” GOTO9
LBL8
     “bright? ”
LBL9

*** P8                           ; Slytherin house traits.
     IND GOTO1                   ; Jump to trait LBL in MR01.
LBL0
     “ambitious?” GOTO9
LBL1
     “devious? ” GOTO9
LBL2
     “tactical? ” GOTO9
LBL3
     “proud? ” GOTO9
LBL4
     “strategic?” GOTO9
LBL5
     “stealthy? ” GOTO9
LBL6
     “sneaky? ” GOTO9
LBL7
     “diligent? ” GOTO9
LBL8
     “focused? ”
LBL9
