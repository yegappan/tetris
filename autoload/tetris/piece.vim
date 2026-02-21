vim9script

# Tetris piece definitions and manipulation
# Handles piece shapes, rotation, and movement

import './types.vim' as types

# Define piece shapes for each tetromino
# Indexed by PieceType ordinal: I=0, O=1, T=2, S=3, Z=4, J=5, L=6
export const PIECE_SHAPES: list<list<list<list<number>>>> = [
    [
        [[1, 1, 1, 1]],
        [[1], [1], [1], [1]],
    ],
    [
        [[1, 1], [1, 1]],
    ],
    [
        [[0, 1, 0], [1, 1, 1]],
        [[1, 0], [1, 1], [1, 0]],
        [[1, 1, 1], [0, 1, 0]],
        [[0, 1], [1, 1], [0, 1]],
    ],
    [
        [[0, 1, 1], [1, 1, 0]],
        [[1, 0], [1, 1], [0, 1]],
    ],
    [
        [[1, 1, 0], [0, 1, 1]],
        [[0, 1], [1, 1], [1, 0]],
    ],
    [
        [[1, 0, 0], [1, 1, 1]],
        [[1, 1], [1, 0], [1, 0]],
        [[1, 1, 1], [0, 0, 1]],
        [[0, 1], [0, 1], [1, 1]],
    ],
    [
        [[0, 0, 1], [1, 1, 1]],
        [[1, 0], [1, 0], [1, 1]],
        [[1, 1, 1], [1, 0, 0]],
        [[1, 1], [0, 1], [0, 1]],
    ],
]

# Class representing a Tetris piece
export class Piece
    var type: types.PieceType
    var rotation: number
    public var x: number
    public var y: number
    public var shape: types.Shape

    # Constructor: create piece of given type at spawn position
    def new(piece_type: types.PieceType, x: number = 3, y: number = 0)
        this.type = piece_type
        this.rotation = 0
        this.x = x
        this.y = y
        var type_idx = piece_type.ordinal
        this.shape = PIECE_SHAPES[type_idx][0]
    enddef

    # Rotate piece clockwise
    def Rotate(): void
        var type_idx = this.type.ordinal
        var shapes = PIECE_SHAPES[type_idx]
        this.rotation = (this.rotation + 1) % len(shapes)
        this.shape = shapes[this.rotation]
    enddef

    # Rotate piece counter-clockwise (undo rotation)
    def RotateBack(): void
        var type_idx = this.type.ordinal
        var shapes = PIECE_SHAPES[type_idx]
        this.rotation = (this.rotation - 1 + len(shapes)) % len(shapes)
        this.shape = shapes[this.rotation]
    enddef

    # Get list of block coordinates for this piece at current position
    def GetBlocks(): list<dict<number>>
        var blocks: list<dict<number>> = []
        for row_idx in range(len(this.shape))
            for col_idx in range(len(this.shape[row_idx]))
                if this.shape[row_idx][col_idx] == 1
                    blocks->add({'x': this.x + col_idx, 'y': this.y + row_idx})
                endif
            endfor
        endfor
        return blocks
    enddef

    # Create an independent copy of this piece
    def Copy(): Piece
        var new_piece = Piece.new(this.type, this.x, this.y)
        new_piece.rotation = this.rotation
        new_piece.shape = deepcopy(this.shape)
        return new_piece
    enddef
endclass
