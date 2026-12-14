# TicTacToessembly — Classic Tic-Tac-Toe in x86 Assembly

A two-player console Tic-Tac-Toe game written in **x86 Assembly Language (MASM)** using the **Irvine32** library. Developed as a **Computer Organisation & Assembly Language** project at **Bahria University, Pakistan**.

## Project Details

- **Course:** Computer Organisation & Assembly Language
- **Submitted To:** Ma'am Asma Basit
- **Group Members:**
  - Umair Ali (`01-134231-094`)
  - Muhammad Haroon (`01-134231-052`)

---

## Features

- **Animated Welcome Screen:** Line-by-line ASCII `WELCOME` banner rendered with timed delays before game start.
- **Two-Player Gameplay:** Turn-based local play alternating between `X` and `O` on a 3×3 numbered console grid (`1`–`9`).
- **Input & Occupancy Validation:** Rejects out-of-range entries (`< 1` or `> 9`) and already-occupied squares with immediate re-prompting.
- **Win & Draw Detection:** Checks all 3 rows, 3 columns, and 2 diagonals for a three-in-a-row win, or detects a full board (`Cats!`) draw.
- **Session Scoreboard & Replay Loop:** Tracks `X wins`, `O wins`, and `Cats` counts across rounds and prompts to play again (`y/n`).

---

## Logical Flow Diagram

```mermaid
flowchart TD
    Start(["Start"]) --> PrintIntro["Print Intro"]
    PrintIntro --> ClearBoard["Clear Board"]
    ClearBoard --> PrintBoard1["Print Board"]
    PrintBoard1 --> ChooseSqr["Choose Sqr"]
    ChooseSqr --> PrintBoard2["Print Board"]
    PrintBoard2 --> CheckWinner{"Check winner"}
    CheckWinner -- "no win or draw" --> SwitchPlayers["Switch Players"]
    SwitchPlayers --> ChooseSqr
    CheckWinner -- "Draw" --> ProcessDraw["Process Draw"]
    CheckWinner -- "Winner Found" --> ProcessWinner["Process Winner"]
    ProcessDraw --> DisplayResults["Display Results"]
    ProcessWinner --> DisplayResults
    DisplayResults --> PlayAgain{"Ask for another round"}
    PlayAgain -- "YES" --> ClearBoard
    PlayAgain -- "NO" --> PrintOutro["Print Outro"]
    PrintOutro --> End(["End"])
```

---

## Console Output Preview

### 1. Animated Welcome Banner
```text
             ________              ______    _______              ________
|        |  |          |          /      \  /       \  |\      /|  |        
|   /\   |  |          |          |         |       |  | \    / |  |        
|  /  \  |  |-----     |          |         |       |  |  \  /  |  |-----
| /    \ |  |          |          |         |       |  |   \/   |  |
|/      \|  |________  |________  \______/  \_______/  |        |  |________
                       Press any key to Start the game
```

### 2. Initial Game Board
```text
Welcome to TicTacToessembly!

 1      |2      |3      
        |       |       
        |       |       
 -------+-------+-------
 4      |5      |6      
        |       |       
        |       |       
 -------+-------+-------
 7      |8      |9      
        |       |       
        |       |       
X's turn. Choose a square: 
```

### 3. Win & Scoreboard Output
```text
 1      |2      |3      
    O   |   X   |       
        |       |       
 -------+-------+-------
 4      |5      |6      
    O   |   X   |       
        |       |       
 -------+-------+-------
 7      |8      |9      
        |   X   |       
        |       |       
X wins!
X wins: 1
O wins: 0
Cats: 0
Play again (y/n)? 
```

---

## Code Architecture

All game logic resides in [`src/TicTacToe.asm`](src/TicTacToe.asm) and uses stack-frame parameter passing (`ebp` offsets) across procedures:

| Procedure | Responsibility |
| :--- | :--- |
| `main` | Prints animated `WELCOME` banner, waits for keypress, and runs the main round/replay loop. |
| `printIntro` | Displays `"Welcome to TicTacToessembly!"`. |
| `clearBoard` | Resets the 9 board cell byte offsets (`30, 38, 46, 134, 142, 150, 238, 246, 254`) to `' '`. |
| `printBoard` | Prints the formatted 3×3 ASCII board string. |
| `chooseSquare` | Reads decimal input (`1`–`9`), validates bounds and cell emptiness, and places `X` or `O`. |
| `checkWinner` | Scans rows, columns, and diagonals for 3 matching marks (`1`), checks for draw (`2`), or continues (`0`). |
| `processWinner` | Announces the round winner, increments `playerXwins` or `playerOwins`, and prints the scoreboard. |
| `processCats` | Announces `"Cats!"`, increments `catsCount`, and prints the scoreboard. |
| `switchPlayer` | Toggles `currentPlayer` between `'X'` and `'O'`. |
| `printOutro` | Prints `"Thanks for playing!"` before exiting. |

---

## Repository Structure

```text
.
├── src/
│   └── TicTacToe.asm       # Extracted x86 MASM + Irvine32 source code
├── docs/
│   └── PROJECT_REPORT.md   # Full project report in Markdown
├── build.bat               # Windows CLI assemble & link script (MASM + Irvine32)
├── .gitignore              # Visual Studio / MASM build & IDE exclusions
└── README.md
```

---

## Getting Started (Windows)

### Prerequisites
- **Windows OS** (required by `Irvine32`)
- **Microsoft Macro Assembler (`ml.exe`)** via Visual Studio (Desktop Development with C++ workload)
- **Irvine32 Library** ([Kip Irvine's Assembly Language Resources](https://asmirvine.com/)), typically extracted to `C:\Irvine`

### Option 1: Build via Visual Studio
1. Open Visual Studio and create an **Empty Project** (`Win32` / `x86` configuration).
2. Enable MASM build customizations: right-click the project -> **Build Dependencies** -> **Build Customizations...** -> check **masm (.targets, .props)**.
3. Add `src/TicTacToe.asm` to **Source Files**.
4. Configure Irvine32 paths in **Project Properties**:
   - **Microsoft Macro Assembler -> General -> Include Paths:** `C:\Irvine`
   - **Linker -> General -> Additional Library Directories:** `C:\Irvine`
   - **Linker -> Input -> Additional Dependencies:** `Irvine32.lib;Kernel32.lib;User32.lib;%(AdditionalDependencies)`
   - **Linker -> System -> SubSystem:** `Console (/SUBSYSTEM:CONSOLE)`
5. Build and run (`Ctrl+F5`) in **x86 (32-bit)** mode.

### Option 2: Build via Command Line (`build.bat`)
Open **x86 Native Tools Command Prompt for VS**, set `IRVINE_DIR` if not in `C:\Irvine`, and run:

```bat
set IRVINE_DIR=C:\Irvine
build.bat
build\TicTacToe.exe
```

---

## Limitations & Future Work

As documented in [`docs/PROJECT_REPORT.md`](docs/PROJECT_REPORT.md):
- **Current Limitations:** Windows/Irvine32 platform dependency, console-only interface, local 2-player gameplay without AI or networking, fixed 3×3 board layout, and no audio or screen-reader support.
- **Planned Enhancements:** Minimax/AI opponent, GUI implementation (OpenGL/DirectX), networked multiplayer, Irvine32 sound effects, customizable themes/boards (`4×4`, `5×5`), and persistent scoreboards.

---

## Note on Extracted Code

The source file [`src/TicTacToe.asm`](src/TicTacToe.asm) was extracted directly from the project report, preserving the original implementation and adding the missing `,0` null terminator on the `instructions` string so `WriteString` terminates reliably across linker layouts.
