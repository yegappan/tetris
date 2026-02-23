vim9script
# Tetris Game Plugin for Vim9
# Classic block-stacking puzzle game - complete rows to earn points
# Requires: Vim 9.0+ with +popupwin and +timers

if exists('g:loaded_tetris')
  finish
endif
g:loaded_tetris = 1

import autoload '../autoload/tetris.vim' as Tetris

# Command to start the game
command! Tetris call Tetris.Start()
