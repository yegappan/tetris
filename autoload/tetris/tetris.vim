vim9script

# Main Tetris game module

import './game.vim'
import './ui.vim'
import './types.vim'

var tetris_instance: game.Game
var window_instance: ui.GameWindow

export def Initialize(): void
    tetris_instance = new game.Game()
    window_instance = new ui.GameWindow(tetris_instance)
enddef

export def Start(): void
    if !exists('tetris_instance')
        Initialize()
    endif
    tetris_instance->start()
    window_instance->show()
enddef

export def Stop(): void
    if exists('tetris_instance')
        window_instance->hide()
    endif
enddef

export def MoveLeft(): void
    if exists('tetris_instance')
        tetris_instance->move(-1, 0)
    endif
enddef

export def MoveRight(): void
    if exists('tetris_instance')
        tetris_instance->move(1, 0)
    endif
enddef

export def MoveDown(): void
    if exists('tetris_instance')
        tetris_instance->move(0, 1)
    endif
enddef

export def Rotate(): void
    if exists('tetris_instance')
        tetris_instance->rotate_piece()
    endif
enddef

export def Pause(): void
    if exists('tetris_instance')
        tetris_instance->pause()
    endif
enddef

export def NewGame(): void
    if exists('tetris_instance')
        tetris_instance->start()
    endif
enddef

export def GetInstance(): game.Game
    if !exists('tetris_instance')
        Initialize()
    endif
    return tetris_instance
enddef
