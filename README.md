# 🎮 Number Guess Game

A console-based number guessing game written in Lua, featuring multiple difficulty levels, game statistics, personal records, and an interactive menu.

## ✨ Features

- 🎲 **Random Number Generation** — A randomly generated secret number for each game.
- 🎯 **Multiple Difficulty Levels** — Choose between Easy, Normal, and Hard.
- 💡 **Higher/Lower Hints** — Get hints to help you find the correct number.
- 🔢 **Attempt Counter** — Track the number of valid guesses.
- ⏳ **Attempt Limits** — Each difficulty level has a limited number of guesses.
- 🏆 **Performance Rating** — Receive feedback based on your performance.
- 📊 **Game Statistics** — Track completed games, wins, and win percentage.
- 🥇 **Personal Records** — Keep track of your best attempt count for each difficulty.
- 🔄 **Replay System** — Start a new game without restarting the program.
- 🖥️ **Interactive Main Menu** — Start a game, view statistics, or exit the application.
- ✅ **Input Validation** — Handle invalid inputs and out-of-range guesses.
- 🚪 **Quit Option** — Return to the main menu during a game.

## 🎯 Difficulty Levels

| Difficulty | Number Range | Maximum Attempts |
|:---|:---:|:---:|
| Easy | 1–50 | 10 |
| Normal | 1–100 | 7 |
| Hard | 1–500 | 10 |

## 🛠️ Requirements

- Lua 5.3 or later
- A terminal or command-line interface

## 🚀 How to Run

**1. Clone the repository**

```bash
git clone https://github.com/frxzenvoid/Lua-Number-Guess.git
```

**2. Navigate to the project directory**

```bash
cd Number-Guess
```

**3. Run the game**

```bash
lua main.lua
```

## 📁 Project Structure

```text
Number-Guess/
├── main.lua
└── README.md
```

## 📊 Statistics and Records

The game tracks the following statistics during the current session:

- Total completed games
- Total wins
- Win percentage
- Best attempt count for each difficulty level

**Note:** Statistics and personal records are stored in memory and reset when the program closes. Persistent storage is not currently implemented.

## 📌 Version

**Version 2.0**

## 👨‍💻 Author

**frxzenvoid**

## 📄 License

This project is licensed under the MIT License.

---

*Built with Lua as a programming practice project.*
