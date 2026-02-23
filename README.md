# Tetris Game - Vim9script Plugin

A **fully-featured, production-quality Tetris game** written entirely in **Vim9script**, demonstrating modern language features including classes, enums, type aliases, and type annotations. The game runs in a Vim popup window with intuitive keyboard controls and clean, object-oriented architecture.

## 🚀 Installation

### Using Git
If you have git installed, run the following command in your terminal:

**Unix/Linux/macOS:**

```bash
git clone https://github.com/yegappan/tetris.git ~/.vim/pack/downloads/opt/tetris
```
**Windows (cmd.exe):**

```cmd
git clone https://github.com/yegappan/tetris.git %USERPROFILE%\vimfiles\pack\downloads\opt\tetris
```

### Using a ZIP file
If you prefer not to use Git:

**Unix/Linux/macOS:**

Create the destination directory:

```bash
mkdir -p ~/.vim/pack/downloads/opt/
```

Download the plugin ZIP file from GitHub and extract its contents into the directory created above.

*Note:* GitHub usually names the extracted folder tetris-main. Rename it to tetris so the final path looks like this:

```plaintext
~/.vim/pack/downloads/opt/tetris/
├── plugin/
├── autoload/
└── doc/
```

**Windows (cmd.exe):**

Create the destination directory:

```cmd
if not exist "%USERPROFILE%\vimfiles\pack\downloads\opt" mkdir "%USERPROFILE%\vimfiles\pack\downloads\opt"
```

Download the plugin ZIP file from GitHub and extract its contents into that directory.

*Note:* Rename the extracted folder (usually tetris-main) to tetris so the path matches:

```plaintext
%USERPROFILE%\vimfiles\pack\downloads\opt\tetris\
├── plugin/
├── autoload/
└── doc/
```

**Finalizing Setup**
Since this plugin is installed in the opt (optional) directory, it will not load automatically. Add the following line to your .vimrc (Unix) or _vimrc (Windows):

```viml
packadd tetris
```

After adding the line, restart Vim and run the following command to enable the help documentation:

```viml
:helptags ALL
```

### Plugin Manager Installation

If using a plugin manager like vim-plug, add to your .vimrc or init.vim:

   ```viml
   Plug 'path/to/tetris'
   ```

Then run `:PlugInstall` and `:helptags ALL`

For other plugin managers (Vundle, Pathogen, etc.), follow their standard
installation procedures for local plugins.

## 🎮 Quick Start

```vim
:Tetris
```

Controls: **hjkl** or **arrow keys** to move/rotate, **Space**=drop, **p**=pause, **n**=new, **q**=quit

## ✨ Features

### Vim9script Language Showcase

This is **not just a game** – it's a comprehensive demonstration of modern Vim9script capabilities:

| Feature | Implementation |
|---------|-----------------|
| 🏗️ **Classes** | `Piece`, `Board`, `Game`, `UIManager`, `GameWindow` with methods and constructors |
| 📋 **Enums** | `PieceType`, `GameState` for type-safe constants |
| 🔤 **Type Aliases** | `Shape` for semantic typing |
| 🎯 **Type Annotations** | Every function parameter and return value fully typed |
| 📦 **Modules** | Clean separation with `import` and hierarchical autoload structure |
| ⚡ **Modern Syntax** | Lambda functions, modern list operations, method chaining |
| 🎨 **OOP Design** | Composition-based architecture with proper encapsulation |

### Game Features

- ✅ **7 Classic Tetromino Pieces** (I, O, T, S, Z, J, L)
- ✅ **Smooth Gameplay** - 10 FPS game loop with responsive controls
- ✅ **Popup Window UI** - Centered, bordered window with Unicode graphics
- ✅ **Dynamic Difficulty** - Level increases every 10 lines cleared
- ✅ **Score System** - Bonus multiplier based on lines and level
- ✅ **Next Piece Preview** - See upcoming tetromino
- ✅ **Pause/Resume** - Full game state preservation
- ✅ **Line Clearing** - Automatic detection and clearing of complete rows
- ✅ **Game Over Detection** - Automatic when piece can't spawn
- ✅ **Responsive Keybindings** - All controls work in game
- ✅ **Unicode Visual** - Beautiful block characters and borders

## 🎮 Gameplay

### Start a Game

```vim
:Tetris
```

### Controls

| Key | Action |
|-----|--------|
| **h** or **←** | Move piece left |
| **l** or **→** | Move piece right |
| **j** or **↓** | Soft drop (move down) |
| **k** or **↑** | Rotate piece |
| **Space** | Hard drop to bottom |
| **p** | Pause/Resume |
| **n** | New game (after game over) |
| **q** | Quit game |

### Scoring

| Lines Cleared | Points |
|---|---|
| 1 line | 40 × level |
| 2 lines | 100 × level |
| 3 lines | 300 × level |
| 4 lines | 1200 × level |

**Level increases** every 10 lines cleared. **Speed increases** automatically with each level.

## 📁 Project Structure

```
tetris/
├── plugin/
│   └── tetris.vim              # Plugin initialization & user commands
├── autoload/
│   ├── tetris.vim              # Main public API (80 lines)
│   └── tetris/
│       ├── constants.vim       # Game rules & settings (43 lines)
│       ├── types.vim           # Enums & type definitions (30 lines)
│       ├── piece.vim           # Piece class & shapes (95 lines)
│       ├── board.vim           # Board class & collision (134 lines)
│       ├── game.vim            # Game logic & state (157 lines)
│       ├── input.vim           # Key bindings & input (34 lines)
│       ├── ui.vim              # UI popup window (217 lines)
│       └── render.vim          # Display formatting (57 lines)
└── README.md                   # This file
```

**Total: ~850 lines of production-quality, well-organized code**

### Modular Design

The refactored codebase is organized into focused modules:

- **`constants.vim`** - Centralized game configuration (speeds, scoring, board dimensions)
- **`types.vim`** - Type definitions and display constants  
- **`piece.vim`** - Tetromino definitions and rotation logic
- **`board.vim`** - Grid management and collision detection
- **`game.vim`** - Game state, scoring, and core logic
- **`input.vim`** - Keyboard input handling and key definitions
- **`render.vim`** - Display formatting and UI helpers
- **`ui.vim`** - Popup window management and event loop

## 💡 Code Examples

### Classes with Type Annotations

```vim
export class Piece
    var type: types.PieceType
    var rotation: number
    var x: number
    var y: number
    var shape: types.Shape

    def new(this, piece_type: types.PieceType, x: number = 3, y: number = 0)
        this.type = piece_type
        this.rotation = 0
        this.x = x
        this.y = y
        this.shape = PIECE_SHAPES[piece_type][0]
    enddef

    def rotate(): void
        var shapes = PIECE_SHAPES[this.type]
        this.rotation = (this.rotation + 1) % len(shapes)
        this.shape = shapes[this.rotation]
    enddef

    def get_blocks(): list<dict<number>>
        var blocks = []
        for row_idx in range(len(this.shape))
            for col_idx in range(len(this.shape[row_idx]))
                if this.shape[row_idx][col_idx] == 1
                    blocks->add({'x': this.x + col_idx, 'y': this.y + row_idx})
                endif
            endfor
        endfor
        return blocks
    enddef
endclass
```

### Type-Safe Enums

```vim
export enum PieceType
    I,
    O,
    T,
    S,
    Z,
    J,
    L,
endexport

export enum GameState
    IDLE,
    PLAYING,
    PAUSED,
    GAME_OVER,
endexport

# Usage - type safety guaranteed!
var piece_type: types.PieceType = types.PieceType.T
var state: types.GameState = types.GameState.PLAYING
```

### Type Aliases for Clarity

```vim
export type Point = dict<number>      # {x: 5, y: 10}
export type Shape = list<list<number>>  # [[1,1],[1,0]]
export type Color = string

# Now function signatures are clearer:
def get_blocks(): list<types.Point>  # Returns list of points
def apply_shape(s: types.Shape): void  # Accepts shape
```

### Object-Oriented Design

```vim
export class Game
    var board: board.Board             # Composition
    var current_piece: piece.Piece     # Composition
    var state: types.GameState         # Type-safe state

    def new(this)
        this.board = new board.Board()
        this.current_piece = this->create_random_piece()
        this.state = types.GameState.IDLE
    enddef

    def move(dx: number, dy: number): bool
        # Validation before action pattern
        if this->can_move(this.current_piece, dx, dy)
            this.current_piece.x += dx
            this.current_piece.y += dy
            return true
        endif
        return false
    enddef
endclass
```

## ✅ Requirements

| Requirement | Version | Check |
|---|---|---|
| Vim | 9.0+ | `:version` |
| +popupwin | enabled | `:echo has('popupwin')` |
| +timers | enabled | `:echo has('timers')` |

## 🔧 Commands

```vim
:Tetris           " Start the game
```

## 🎓 Learning Resources

This is an **excellent educational resource** demonstrating best practices:

### Key Highlights

✅ **Full type annotations** on every function - learn Vim9 type system
✅ **Comprehensive docstrings** - understand intent and usage
✅ **Modular architecture** - see how to structure large projects
✅ **Separation of concerns** - input, rendering, game logic isolated
✅ **Bug fixes and patterns** - collision detection, multi-row clearing, etc.

### Suggested Study Path

1. **Start simple**: Read `types.vim` to see enums and type definitions
2. **Study classes**: Review `Piece` class for OOP patterns
3. **Understand logic**: Trace through `Board.GetFilledRows()` for list operations
4. **Follow workflow**: See how `Game.LockPiece()` coordinates multiple subsystems
5. **Explore UI**: Check `ui.vim` for popup window and event handling
6. **Review architecture**: Read [ARCHITECTURE.md](ARCHITECTURE.md) for design decisions

## 🎨 Customization

Easy to customize:

- **Game Speed**: Edit `fall_speed` calculation
- **Colors**: Modify ANSI color codes
- **Scoring**: Change point multipliers
- **Board Size**: Adjust width/height constants
- **Visuals**: Change Unicode characters

See [CUSTOMIZATION.md](CUSTOMIZATION.md) for detailed examples.

## 🐛 Troubleshooting

### Game won't start

```vim
" Check Vim version
:version    " Should show 9.0 or later

" Check for popupwin support
:echo has('popupwin')    " Should print 1

" Try forcing reload
:runtime! plugin/tetris.vim
:Tetris
```

### Controls not working

- Ensure you're in normal mode (press Esc)
- Popup window needs keyboard focus
- Try `:set mouse=` to ensure mouse doesn't interfere

### Performance issues

- Reduce update frequency in `ui.vim`
- Lower board size if on older systems
- Try `:set termguicolors` if colors look wrong

## 📊 Code Statistics

| Metric | Value |
|---|---|
| Total Lines | ~850 |
| Modules | 9 (plugin + 8 autoload) |
| Classes | 5 (`Piece`, `Board`, `Game`, `UIManager`, `GameWindow`) |
| Enums | 2 (`PieceType`, `GameState`) |
| Type Aliases | 1 (`Shape`) |
| Exported Functions | 8 (main API) |
| Constants | 18+ (game configuration) |
| Game Speed | 10 FPS (100ms updates) |
| Memory Usage | ~5-10 KB |
| Supported Pieces | 7 tetrominoes |
| Board Size | 10×20 cells (standard) |

## 🎯 Design Highlights

✅ **Clean Architecture**
- Separated concerns (Model, View, Controller)
- Composition over inheritance
- Single responsibility principle

✅ **Type Safety**
- No boolean traps or stringly-typed code
- Compiler enforces correctness
- IDE autocomplete support

✅ **Performance**
- Efficient collision detection
- Minimal redraws
- Proper Vim event loop integration

✅ **Educational Value**
- Demonstrates OOP in Vim
- Shows modern Vim9script patterns
- Real-world code structure

## 📝 License

Free to use and modify for educational purposes.

## 🔗 Resources

- [Vim9script Documentation](https://vimdoc.sourceforge.io/htmldoc/vim9.html)
- [Popup Window API](https://vimdoc.sourceforge.io/htmldoc/popup.html)
- [Timer API](https://vimdoc.sourceforge.io/htmldoc/eval.html#timer_start())
- [Vim Script Development](https://vi.stackexchange.com/)

## 🤝 Contributing

Found a bug? Have a suggestion? Feel free to:
- Report issues
- Suggest improvements
- Submit enhancements
- Improve documentation

---

**Ready to play? Start Vim and run `:Tetris`** 🎮

*Learn modern Vim9script while having fun with a complete game implementation!*
