vim9script

# Type definitions and constants for Tetris game
# Central place for enums, type aliases, and display constants

# Piece types enum - represents the 7 tetromino shapes
export enum PieceType
    I,    # Straight line piece
    O,    # Square piece
    T,    # T-shaped piece
    S,    # S-shaped piece
    Z,    # Z-shaped piece
    J,    # J-shaped piece
    L,    # L-shaped piece
endenum

# Game state transitions
export enum GameState
    IDLE,      # Before game starts
    PLAYING,   # Active gameplay
    PAUSED,    # Temporarily paused
    GAME_OVER  # Game finished
endenum

# 2D shape array (grid of 1s and 0s) - used by Piece class
export type Shape = list<list<number>>

# Unicode block characters for display
export const BLOCK_CHAR = '█'         # Filled block
export const EMPTY_CHAR = '·'         # Empty cell
export const BORDER_CHAR = '│'        # Vertical border
export const BOARD_HORIZONTAL = '─'   # Horizontal border
export const BOARD_TOP_LEFT = '┌'     # Top-left corner
export const BOARD_TOP_RIGHT = '┐'    # Top-right corner
export const BOARD_BOTTOM_LEFT = '└'  # Bottom-left corner
export const BOARD_BOTTOM_RIGHT = '┘' # Bottom-right corner
