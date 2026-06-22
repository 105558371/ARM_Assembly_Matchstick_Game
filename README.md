# ARM Assembly Matchstick Game

Written in **ARM assembly** language designed for the **ARMlite** simulator. 

## Game Overview

**Setup:** The player inputs their name and selects the starting pool of matchsticks between 10 and 100.

**Gameplay:** Player and a computer take turns removing between **1 and 7** matchsticks (limited by the remaining count).

**Win/Loss:** If a move forces the opponent to take the **last matchstick**, they must take it and **lose**.

**Draw:** If a player removes the last matchstick leaving exactly **0**, the game ends in a **draw**.

## Quick Start

1. Copy the assembly source code.
2. Open the online [ARMlite Simulator](https://peterhigginson.co.uk/ARMlite/).
3. Click **Edit** and paste the code into the text editor space, then click **Submit**.
4. Click the **Play button** to start the game.
5. Click the **Square button** to stop and restart the match.