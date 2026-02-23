# Tetris Game in Vim9script

A fully-featured, production-quality Tetris game written entirely in Vim9script. Drop falling Tetromino pieces, clear complete rows, and race against the clock. Demonstrates modern Vim9 features including classes, enums, type aliases, and strict type checking.

## Features

- **7 Classic Tetromino Pieces**: I, O, T, S, Z, J, L with multiple rotations
- **Smooth Gameplay**: 10 FPS game loop with responsive controls
- **Popup Window UI**: Centered, bordered window with Unicode graphics
- **Dynamic Difficulty**: Level increases every 10 lines cleared
- **Scoring System**: Point bonus multiplier based on lines and level
- **Line Clearing**: Automatic detection and clearing of complete rows
- **Pause/Resume**: Full game state preservation
- **Next Piece Preview**: See upcoming piece before it appears
- **Modern Vim9script**: Demonstrates OOP principles and type safety

## Requirements

- Vim 9.0 or later with Vim9script support
- **NOT compatible with Neovim** (requires Vim9-specific features)

## Installation

### Using Git

**Unix/Linux/macOS:**
```bash
git clone https://github.com/yegappan/tetris.git ~/.vim/pack/downloads/opt/tetris
```

**Windows (cmd.exe):**
```cmd
git clone https://github.com/yegappan/tetris.git %USERPROFILE%\vimfiles\pack\downloads\opt\tetris
```

### Using a ZIP file

**Unix/Linux/macOS:**
```bash
mkdir -p ~/.vim/pack/downloads/opt/
```
Download the ZIP file from GitHub and extract it into the directory above. Rename the extracted folder (usually tetris-main) to `tetris` so the final path matches:

```plaintext
~/.vim/pack/downloads/opt/tetris/
├── plugin/
├── autoload/
└── doc/
```

**Windows (cmd.exe):**
```cmd
if not exist "%USERPROFILE%\vimfiles\pack\downloads\opt" mkdir "%USERPROFILE%\vimfiles\pack\downloads\opt"
```
Download the ZIP file from GitHub and extract it into the directory above. Rename the extracted folder (usually tetris-main) to `tetris` so the final path matches:

```plaintext
%USERPROFILE%\vimfiles\pack\downloads\opt\tetris\
├── plugin/
├── autoload/
└── doc/
```

### Finalizing Setup

Since the plugin is in the `opt` directory, add this to your `.vimrc` (Unix) or `_vimrc` (Windows):
```viml
packadd tetris
```

Then restart Vim and run:
```viml
:helptags ALL
```

### Plugin Manager Installation

If using vim-plug, add to your config:
```viml
Plug 'path/to/tetris'
```
Then run `:PlugInstall` and `:helptags ALL`.

For other plugin managers, follow their standard procedure for local plugins.

## Usage

### Starting the Game

```vim
:Tetris
```

### Controls

| Key | Action |
|-----|--------|
| `h` or `←` | Move piece left |
| `l` or `→` | Move piece right |
| `j` or `↓` | Soft drop (move down) |
| `k` or `↑` | Rotate piece |
| `Space` | Hard drop to bottom |
| `p` | Pause/Resume |
| `n` | New game (after game over) |
| `q` | Quit game |

### Game Rules

- **Objective**: Clear as many lines as possible before pieces reach the top
- **Piece Movement**: Move and rotate falling pieces to fit them together
- **Line Clearing**: When a row is completely filled, it is cleared
- **Acceleration**: Game speed increases every 10 lines cleared
- **Game Over**: When a new piece cannot spawn (board is full)
- **Scoring**: Points increase with lines cleared and game level

### Scoring

| Lines Cleared | Points |
|---|---|
| 1 line | 40 × level |
| 2 lines | 100 × level |
| 3 lines | 300 × level |
| 4 lines (Tetris) | 1200 × level |

Level increases every 10 lines cleared. Speed increases automatically with each level.

## Vim9 Language Features Demonstrated

- **Classes**: `Piece`, `Board`, `Game`, `UIManager`, `GameWindow` with methods and constructors
- **Enums**: `PieceType` (7 pieces), `GameState` (game states) for type safety
- **Type Aliases**: `Shape` type for semantic clarity (rotation states)
- **Type Checking**: Full type annotations on all parameters and returns
- **Composition**: Object composition for game architecture
- **Methods**: Proper OOP design with method chaining and encapsulation
- **Modular Architecture**: Separation of concerns across specialized files
- **Popup Windows**: Modern Vim UI with floating game window

## License

This plugin is licensed under the MIT License. See the LICENSE file in the repository for details.
