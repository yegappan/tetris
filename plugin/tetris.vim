vim9script

# Tetris Game Plugin for Vim
# A modern Tetris game written in Vim9script

if exists('g:loaded_tetris')
    finish
endif
g:loaded_tetris = 1

import autoload '../autoload/tetris.vim'

# Track the game state globally
g:tetris_active = 0

# Command wrappers for user commands
def TetrisStart(): void
    g:tetris_active = 1
    tetris.Start()
enddef

# User commands
command! Tetris call TetrisStart()
