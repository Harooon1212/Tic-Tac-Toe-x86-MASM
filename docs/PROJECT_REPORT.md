# Tic Tac Toe Game — Project Report

**Course:** Computer Organisation & Assembly Language  
**Institution:** Bahria University, Pakistan  
**Submitted To:** Ma'am Asma Basit  
**Group Members:**
- Umair Ali (`01-134231-094`)
- Muhammad Haroon (`01-134231-052`)

---

## 1. Introduction

Tic Tac Toe is a classic and widely recognized game that has been enjoyed by people of all ages for decades. This project develops a digital version of the Tic Tac Toe game using **x86 assembly language** with the **Irvine32 library**. The game is designed to be simple yet engaging, providing an entertaining experience for two players.

This report outlines the development of the Tic Tac Toe game, focusing on:
- Creating an engaging and entertaining experience for players.
- Leveraging assembly language to implement game mechanics and interface.
- Ensuring the game is user-friendly and functional.

### a. Scope
- Developing a two-player Tic Tac Toe game.
- Implementing a text-based user interface for the game.
- Allowing players to input their moves and update the game board accordingly.
- Detecting and announcing the winner or if the game results in a draw.

### b. Objectives
The primary objective of this project is to create a functional Tic Tac Toe game using assembly language:
- Developing the game board and mechanics.
- Implementing user input handling for player moves.
- Checking for win conditions and draws.
- Providing a seamless and interactive experience for players.

---

## 2. Project Planning

The project planning involves several key steps:
1. Define the game mechanics and rules.
2. Create a project plan with tasks and timelines.
3. Select the development environment and tools.
4. Implement the game mechanics in assembly language.
5. Test the game thoroughly for bugs and usability issues.
6. Refine the game based on testing feedback.

---

## 3. Logical Flow Diagram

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

## 4. Game Code

The extracted MASM source code is available in [`../src/TicTacToe.asm`](../src/TicTacToe.asm).

### Board Memory Layout

Each row in the 3×3 ASCII `board` buffer is 24 characters plus `10,13` (`26` bytes per line), placing the center of each square at the following byte offsets from `board`:

| Square | Offset | Square | Offset | Square | Offset |
| :---: | :---: | :---: | :---: | :---: | :---: |
| `1` | `30` | `2` | `38` | `3` | `46` |
| `4` | `134` | `5` | `142` | `6` | `150` |
| `7` | `238` | `8` | `246` | `9` | `254` |

---

## 5. Output Snippets

1. **Welcome Banner:** Displays the animated `WELCOME` ASCII art (`msg1`–`msg6`) followed by `"Press any key to Start the game"`.
2. **Game Start:** Clears the screen, prints `"Welcome to TicTacToessembly!"`, renders the numbered 1–9 grid, and prompts `"X's turn. Choose a square: "`.
3. **Win Detection & Scoreboard:** Displays the updated board with `X` and `O` placements, announces `"X wins!"`, prints cumulative scores (`X wins: 1`, `O wins: 0`, `Cats: 0`), and asks `"Play again (y/n)? "`.

---

## 6. Benefits of Developing a Game

- **Enhancing programming skills:** Working with low-level programming enhances understanding of computer architecture and memory management.
- **Problem-solving:** Implementing game logic helps improve problem-solving abilities.
- **Project management:** Managing the development process improves planning and organizational skills.
- **Understanding game development:** Provides insights into game development processes and challenges.

---

## 7. Future Work

- **a. Enhanced AI Opponent:** Implement algorithms such as minimax or machine learning techniques for an adaptive single-player AI opponent.
- **b. Graphical User Interface (GUI):** Build a graphical version using libraries like OpenGL or DirectX with animated moves.
- **c. Multiplayer Mode:** Implement networked multiplayer over LAN or the internet using a client-server synchronization model.
- **d. Sound Effects and Music:** Integrate sound effects and background music using Irvine32 sound functions or audio libraries.
- **e. Customization Options:** Allow players to customize the game board, symbols, colors, and themes.
- **f. Score Tracking and Leaderboards:** Persist local scores or integrate online leaderboards and statistics.
- **g. Mobile and Web Versions:** Port or adapt the game to mobile and browser platforms.
- **h. Tutorial and Help System:** Add an interactive in-game tutorial explaining rules and strategies.
- **i. Accessibility Features:** Add screen-reader support, customizable font sizes, and colorblind-friendly themes.
- **j. Extended Game Modes:** Support larger grids (`4×4` or `5×5`) or timed challenges.

---

## 8. Limitations

- **a. Limited Graphics and Interface:** Basic text-based console UI provided by assembly language and Irvine32.
- **b. AI Complexity:** Sophisticated AI algorithms (e.g., minimax) are challenging to implement and maintain directly in assembly.
- **c. Platform Dependency:** Depends on the Irvine32 library, restricting execution primarily to Windows platforms.
- **d. Network Capabilities:** Implementing networked multiplayer in assembly requires extensive low-level network programming.
- **e. Scalability:** Expanding to larger boards or more complex rules is difficult without higher-level abstractions.
- **f. Development Complexity:** Assembly programming is more time-consuming to write, debug, and modify than high-level languages.
- **g. Sound and Multimedia Support:** Irvine32 provides limited multimedia capabilities.
- **h. Maintenance and Extensibility:** Low-level code structure makes adding or modifying features more difficult.
- **i. User Accessibility:** Lacks built-in accessibility features such as screen-reader support or customizable display options.

---

## 9. Conclusion

The Tic Tac Toe game project using x86 assembly language with the Irvine32 library demonstrates a fundamental and effective approach to creating an interactive and engaging game. Implementing game mechanics, user input handling, and win/draw detection showcases the practical application of low-level programming concepts while deepening understanding of computer architecture and memory management.
