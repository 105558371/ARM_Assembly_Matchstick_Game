main:
      BL name_input
      BL matchsticks_input
start_game:
      LDR R2, matchsticks_initial 
      BL print_setup
      BL update_graphics 
game_loop:
      BL print_human_info
      BL human_turn
      BL update_graphics 
      BL logic_inspection_human 
      BL print_computer_info
      MOV R0, #2        // Pass 2 for delaying before computer's turn
      BL delay 
      BL computer_turn
      BL update_graphics 
      BL logic_inspection_computer 
      B game_loop
update_graphics:
      PUSH {R0, R1, R3, R4, R5, R6, LR}
      STR R0, .ClearScreen // Clear screen after each player's turn 
// Setup
      MOV R4, R2        // R2: current matchsticks
      CMP R4, #0
      BEQ draw_done 
      MOV R3, #.Pixel0 
      MOV R5, #0 
      MOV R6, #0 
      MOV R1, #.red 
draw_loop:
      STR R1, [R3, R5]  // Draw each stick as a single pixel 
      ADD R5, R5, #8    // Move 2 pixels to create the 1-pixel gap
      ADD R6, R6, #1 
      CMP R6, #10       // Draw 10 sticks/row
      BNE next_iteration
      MOV R6, #0        // Reset column counter
      ADD R5, R5, #176  // Reach the end of the current row (256 - 80 = 176)
next_iteration:
      SUB R4, R4, #1 
      CMP R4, #0
      BGT draw_loop 
draw_done:
      POP {R0, R1, R3, R4, R5, R6, LR}
      RET
name_input:
      PUSH {LR}
      MOV R0, #get_name
      STR R0, .WriteString
      MOV R0, #name
      STR R0, .ReadString
      MOV R1, #name 
      POP {LR}
      RET
matchsticks_input:
      PUSH {LR}
matchsticks_loop:
      MOV R0, #get_matchsticks
      STR R0, .WriteString
      LDR R2, .InputNum
      CMP R2, #10
      BLT matchsticks_loop
      CMP R2, #100
      BGT matchsticks_loop
      STR R2, matchsticks_initial 
      POP {LR}
      RET
human_turn:
      PUSH {LR}
human_loop:
      MOV R0, #player
      STR R0, .WriteString
      MOV R0, R1
      STR R0, .WriteString
      MOV R0, #remove
      STR R0, .WriteString
      LDR R3, .InputNum
      CMP R3, #1
      BLT human_loop
      CMP R3, #7
      BGT human_loop
      CMP R3, R2
      BGT human_loop
      SUB R2, R2, R3
      POP {LR}
      RET
computer_turn:
      PUSH {LR}
computer_loop:
      LDR R3, .Random
      AND R3, R3, #7 
      CMP R3, #1
      BLT computer_loop
      CMP R3, R2
      BGT computer_loop
      SUB R2, R2, R3
      POP {LR}
      RET
print_setup:
      PUSH {LR}
      MOV R0, #print_name
      STR R0, .WriteString
      MOV R0, R1
      STR R0, .WriteString
      MOV R0, #print_matchsticks
      STR R0, .WriteString
      LDR R0, matchsticks_initial
      STR R0, .WriteUnsignedNum
      POP {LR}
      RET
print_human_info:
      PUSH {LR}
      MOV R0, #player
      STR R0, .WriteString
      MOV R0, R1
      STR R0, .WriteString
      MOV R0, #there_are
      STR R0, .WriteString
      MOV R0, R2
      STR R0, .WriteUnsignedNum
      MOV R0, #remaining
      STR R0, .WriteString
      POP {LR}
      RET
print_computer_info:
      PUSH {LR}
      MOV R0, #computer
      STR R0, .WriteString
      POP {LR}
      RET
logic_inspection_human:
      CMP R2, #1
      BEQ human_win
      CMP R2, #0
      BEQ draw_game
      RET
logic_inspection_computer:
      CMP R2, #1
      BEQ computer_win
      CMP R2, #0
      BEQ draw_game
      RET
human_win:
      MOV R0, #player
      STR R0, .WriteString
      MOV R0, R1
      STR R0, .WriteString
      MOV R0, #win
      STR R0, .WriteString
      B ask_rematch
computer_win:
      MOV R0, #player
      STR R0, .WriteString
      MOV R0, R1
      STR R0, .WriteString
      MOV R0, #lose
      STR R0, .WriteString
      B ask_rematch
draw_game:
      MOV R0, #draw
      STR R0, .WriteString
      B ask_rematch
ask_rematch:
      MOV R0, #rematch
      STR R0, .WriteString
      MOV R0, #yes_no_input
      STR R0, .ReadString 
      LDRB R0, [R0] 
      CMP R0, #121 
      BEQ start_game
      CMP R0, #110 
      BEQ end_program
      B ask_rematch 
delay:
      PUSH {R3, R4, R5, R6, LR}
      MOV R3, R0        // R3: 2 seconds
      LDR R4, .Time     // R4: start time 
timer:
      LDR R5, .Time     // R5: current time
      SUB R6, R5, R4    // R6: elapsed time (current - start)
      CMP R6, R3        // Has 2 seconds passed?
      BLT timer         // If not, keep checking
      POP {R3, R4, R5, R6, LR}
      RET
end_program:
      HALT
matchsticks_initial: .WORD 0
yes_no_input: .BLOCK 4
name: .BLOCK 128
get_name: .ASCIZ "Please enter your name.\n"
get_matchsticks: .ASCIZ "How many matchsticks (10-100)?\n"
print_name: .ASCIZ "Player 1 is "
print_matchsticks: .ASCIZ "\nMatchsticks: "
player: .ASCIZ "\nPlayer "
there_are: .ASCIZ ", there are "
remaining: .ASCIZ " matchsticks remaining."
remove: .ASCIZ ", how many do you want to remove (1-7)?"
computer: .ASCIZ "\nComputer Player’s turn."
win:  .ASCIZ ", YOU WIN!\n"
lose: .ASCIZ ", YOU LOSE!\n"
draw: .ASCIZ "\nIt's a draw!\n"
rematch: .ASCIZ "Play again (y/n)? "