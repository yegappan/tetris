vim9script

# Board class for Tetris game
# Manages the game board grid, collision detection, and line clearing

import './types.vim' as types
import './constants.vim' as constants

# Class representing the game board
export class Board
    var grid: list<list<number>>
    var width: number
    var height: number

    # Initialize the board with all-empty cells
    def Clear(): void
        this.grid = []
        for _row in range(this.height)
            var row: list<number> = []
            for _col in range(this.width)
                row->add(0)
            endfor
            this.grid->add(row)
        endfor
    enddef

    # Constructor: initialize board with given dimensions
    def new(width: number = constants.BOARD_WIDTH, height: number = constants.BOARD_HEIGHT)
        this.width = width
        this.height = height
        this.Clear()
    enddef

    def IsValid(x: number, y: number): bool
        return x >= 0 && x < this.width && y >= 0 && y < this.height
    enddef

    def IsOccupied(x: number, y: number): bool
        if !this.IsValid(x, y)
            return true
        endif
        return this.grid[y][x] != 0
    enddef

    def Occupy(x: number, y: number, piece_type: types.PieceType): void
        if this.IsValid(x, y)
            # Store ordinal + 1 to avoid conflict with empty cells (0)
            this.grid[y][x] = piece_type.ordinal + 1
        endif
    enddef

    def CanPlace(blocks: list<dict<number>>): bool
        for block in blocks
            if block.y < 0
                continue
            endif
            if !this.IsValid(block.x, block.y) || this.IsOccupied(block.x, block.y)
                return false
            endif
        endfor
        return true
    enddef

    def PlacePiece(blocks: list<dict<number>>, piece_type: types.PieceType): void
        for block in blocks
            if block.y >= 0
                this.Occupy(block.x, block.y, piece_type)
            endif
        endfor
    enddef

    def GetFilledRows(): list<number>
        var filled_rows = []
        for row_idx in range(this.height)
            var is_filled = true
            for col_idx in range(this.width)
                if this.grid[row_idx][col_idx] == 0
                    is_filled = false
                    break
                endif
            endfor
            if is_filled
                filled_rows->add(row_idx)
            endif
        endfor
        return filled_rows
    enddef

    def ClearRows(rows_to_clear: list<number>): void
        # Sort in descending order to clear from bottom to top
        # This prevents index shifting issues when removing multiple rows
        var sorted_rows = reverse(sort(rows_to_clear, 'n'))
        for row_idx in sorted_rows
            this.grid->remove(row_idx)
        endfor
        
        # Add all cleared rows back as empty rows at the top
        for _i in range(len(rows_to_clear))
            var new_row: list<number> = []
            for _col in range(this.width)
                new_row->add(0)
            endfor
            this.grid->insert(new_row, 0)
        endfor
    enddef

    def GetGridDisplayWithBlocks(blocks: list<dict<number>>): list<string>
        var temp_grid = deepcopy(this.grid)
        for block in blocks
            if block.y < 0
                continue
            endif
            if this.IsValid(block.x, block.y)
                temp_grid[block.y][block.x] = 1
            endif
        endfor

        var display = []
        var top_border = $"{types.BOARD_TOP_LEFT}{repeat(types.BOARD_HORIZONTAL, this.width)}{types.BOARD_TOP_RIGHT}"
        display->add(top_border)
        for row_idx in range(this.height)
            var line = types.BORDER_CHAR
            for col_idx in range(this.width)
                var cell = temp_grid[row_idx][col_idx]
                if cell != 0
                    line = $"{line}{types.BLOCK_CHAR}"
                else
                    line = $"{line}{types.EMPTY_CHAR}"
                endif
            endfor
            line = $"{line}{types.BORDER_CHAR}"
            display->add(line)
        endfor
        var bottom_border = $"{types.BOARD_BOTTOM_LEFT}{repeat(types.BOARD_HORIZONTAL, this.width)}{types.BOARD_BOTTOM_RIGHT}"
        display->add(bottom_border)
        return display
    enddef
endclass
