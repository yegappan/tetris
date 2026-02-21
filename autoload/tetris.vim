vim9script

# Tetris Game - Main Module
# Public API for game control and initialization

import './tetris/game.vim' as game
import './tetris/ui.vim' as ui
import './tetris/types.vim' as types
import './tetris/constants.vim' as constants

# Singleton instances for the game
var tetris_instance: game.Game
var window_instance: ui.GameWindow
var tetris_initialized: bool = false

# Initialize the game instance (called once)
def Initialize(): void
    if tetris_initialized
        return
    endif
    tetris_instance = game.Game.new()
    window_instance = ui.GameWindow.new(tetris_instance)
    tetris_initialized = true
enddef

# Start the game
export def Start(): void
    # Validate terminal size
    if &columns - 4 < constants.POPUP_CONTENT_WIDTH || &lines - 4 < constants.POPUP_CONTENT_HEIGHT
        echoerr $"Tetris: window too small. Need at least {constants.POPUP_CONTENT_WIDTH + 4}x{constants.POPUP_CONTENT_HEIGHT + 4} characters."
        return
    endif

    Initialize()
    g:tetris_active = 1
    tetris_instance.Start()
    window_instance.Show()
enddef

# Stop the game
export def Stop(): void
    g:tetris_active = 0
    if tetris_initialized
        window_instance.Hide()
    endif
enddef

# Move piece left
export def MoveLeft(): void
    if tetris_initialized
        tetris_instance.Move(-1, 0)
    endif
enddef

# Move piece right
export def MoveRight(): void
    if tetris_initialized
        tetris_instance.Move(1, 0)
    endif
enddef

# Move piece down (soft drop)
export def MoveDown(): void
    if tetris_initialized
        tetris_instance.Move(0, 1)
    endif
enddef

# Rotate piece
export def Rotate(): void
    if tetris_initialized
        tetris_instance.RotatePiece()
    endif
enddef

# Hard drop piece to bottom
export def Drop(): void
    if tetris_initialized
        while tetris_instance.Move(0, 1)
        endwhile
    endif
enddef

# Pause/resume game
export def Pause(): void
    if tetris_initialized
        tetris_instance.Pause()
    endif
enddef

# Start a new game
export def NewGame(): void
    if tetris_initialized
        tetris_instance.Start()
    endif
enddef

# Get the current game instance (for testing/debugging)
export def GetInstance(): game.Game
    Initialize()
    return tetris_instance
enddef
