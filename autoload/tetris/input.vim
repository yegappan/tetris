vim9script

# Input handling and key bindings for Tetris
# Centralizes all keyboard input logic and key definitions

# Key binding definitions for readability
export const KEY_LEFT_HJKL = 'h'
export const KEY_LEFT_ARROW = "\<Left>"
export const KEY_RIGHT_HJKL = 'l'
export const KEY_RIGHT_ARROW = "\<Right>"
export const KEY_DOWN_HJKL = 'j'
export const KEY_DOWN_ARROW = "\<Down>"
export const KEY_ROTATE_HJKL = 'k'
export const KEY_ROTATE_ARROW = "\<Up>"
export const KEY_DROP_SPACE = ' '
export const KEY_DROP_ALT = "\<Space>"
export const KEY_PAUSE = 'p'
export const KEY_NEW_GAME = 'n'
export const KEY_QUIT = 'q'

# Map of key aliases (e.g., both hjkl and arrow keys for same action)
export const KEY_ALIASES: dict<string> = {
    [KEY_LEFT_ARROW]: KEY_LEFT_HJKL,
    [KEY_RIGHT_ARROW]: KEY_RIGHT_HJKL,
    [KEY_DOWN_ARROW]: KEY_DOWN_HJKL,
    [KEY_ROTATE_ARROW]: KEY_ROTATE_HJKL,
    [KEY_DROP_ALT]: KEY_DROP_SPACE,
}

# Convert a key to its canonical form
export def NormalizeKey(key: string): string
    return get(KEY_ALIASES, key, key)
enddef
