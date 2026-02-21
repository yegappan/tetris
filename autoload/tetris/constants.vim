vim9script

# Game constants and configuration
# Centralized place for game rules, dimensions, and scoring

# Board dimensions
export const BOARD_WIDTH: number = 10
export const BOARD_HEIGHT: number = 20

# Game settings
export const INITIAL_FALL_SPEED: number = 18
export const FALL_SPEED_DECREMENT_PER_LEVEL: number = 2
export const INITIAL_LEVEL_SPEED: number = 30
export const LEVEL_SPEED_DECREMENT: number = 3

# Lines affect level progression
export const LINES_PER_LEVEL: number = 10

# Scoring rules (points per line clear, multiplied by level)
export const SCORING_RULES: list<number> = [0, 40, 100, 300, 1200]

# Spawn position for new pieces
export const SPAWN_X: number = 3
export const SPAWN_Y: number = 0

# Piece rotation wall-kick offsets (attempts to adjust position when rotating near walls)
export const WALL_KICK_OFFSETS: list<list<number>> = [
    [-1, 0],
    [1, 0],
    [-2, 0],
    [2, 0],
    [0, -1],
]

# UI dimensions
export const POPUP_BOARD_WIDTH: number = 22  # 10 columns * 2 chars per cell + 2 borders
export const POPUP_BOARD_HEIGHT: number = 22  # 20 rows + 2 borders + spacing
export const POPUP_CONTENT_WIDTH: number = 38  # board_width + 16
export const POPUP_CONTENT_HEIGHT: number = 38  # board_height + 8

# Game update timer (milliseconds between frames)
export const GAME_LOOP_INTERVAL: number = 100
