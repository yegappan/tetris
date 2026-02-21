vim9script

# Main Tetris game logic
# Handles game state, piece movement, collision detection, and scoring

import './types.vim' as types
import './piece.vim' as piece
import './board.vim' as board
import './constants.vim' as constants

# Game class managing all game logic
export class Game
    var board: board.Board
    var current_piece: piece.Piece
    var next_piece: piece.Piece
    var state: types.GameState
    var score: number
    var lines_cleared: number
    var level: number
    var fall_speed: number
    var frame_counter: number

    # Create a random piece from the available tetromino types
    def CreateRandomPiece(): piece.Piece
        var piece_types = [
            types.PieceType.I,
            types.PieceType.O,
            types.PieceType.T,
            types.PieceType.S,
            types.PieceType.Z,
            types.PieceType.J,
            types.PieceType.L,
        ]
        var random_type = piece_types[rand() % len(piece_types)]
        return piece.Piece.new(random_type, constants.SPAWN_X, constants.SPAWN_Y)
    enddef

    # Initialize a new game instance
    def new()
        this.board = board.Board.new()
        this.state = types.GameState.IDLE
        this.score = 0
        this.lines_cleared = 0
        this.level = 1
        this.fall_speed = constants.INITIAL_FALL_SPEED - (this.level - 1) * constants.FALL_SPEED_DECREMENT_PER_LEVEL
        this.frame_counter = 0
        this.current_piece = this.CreateRandomPiece()
        this.next_piece = this.CreateRandomPiece()
    enddef

    def CanMove(p: piece.Piece, dx: number, dy: number): bool
        var test_piece = p.Copy()
        test_piece.x = test_piece.x + dx
        test_piece.y = test_piece.y + dy
        return this.board.CanPlace(test_piece.GetBlocks())
    enddef

    def Move(dx: number, dy: number): bool
        if this.CanMove(this.current_piece, dx, dy)
            this.current_piece.x = this.current_piece.x + dx
            this.current_piece.y = this.current_piece.y + dy
            return true
        endif
        return false
    enddef

    # Attempt to rotate current piece with wall-kick fallback
    def RotatePiece(): bool
        this.current_piece.Rotate()
        if this.board.CanPlace(this.current_piece.GetBlocks())
            return true
        endif

        # Wall-kick: try small horizontal/vertical offsets when rotation fails
        for kick in constants.WALL_KICK_OFFSETS
            if this.CanMove(this.current_piece, kick[0], kick[1])
                this.current_piece.x = this.current_piece.x + kick[0]
                this.current_piece.y = this.current_piece.y + kick[1]
                return true
            endif
        endfor

        this.current_piece.RotateBack()
        return false
    enddef

    # Lock the current piece in place and calculate scoring
    def LockPiece(): void
        this.board.PlacePiece(this.current_piece.GetBlocks(), this.current_piece.type)
        var filled_rows = this.board.GetFilledRows()
        if len(filled_rows) > 0
            this.board.ClearRows(filled_rows)
            this.lines_cleared += len(filled_rows)
            
            # Score calculation: points based on lines cleared, multiplied by level
            if len(filled_rows) <= 4
                this.score += constants.SCORING_RULES[len(filled_rows)] * this.level
            endif
            
            # Update level every 10 lines
            this.level = 1 + (this.lines_cleared / constants.LINES_PER_LEVEL)
            var next_speed = constants.INITIAL_FALL_SPEED - (this.level - 1) * constants.FALL_SPEED_DECREMENT_PER_LEVEL
            this.fall_speed = max([1, next_speed])
        endif

        this.current_piece = this.next_piece
        this.next_piece = this.CreateRandomPiece()

        # Check if game is over (new piece can't be placed)
        if !this.board.CanPlace(this.current_piece.GetBlocks())
            this.state = types.GameState.GAME_OVER
        endif
    enddef

    def Update(): void
        if this.state != types.GameState.PLAYING
            return
        endif

        this.frame_counter += 1
        if this.frame_counter >= this.fall_speed
            this.frame_counter = 0
            if !this.Move(0, 1)
                this.LockPiece()
            endif
        endif
    enddef

    # Start or restart the game
    def Start(): void
        this.board.Clear()
        this.score = 0
        this.lines_cleared = 0
        this.level = 1
        this.fall_speed = constants.INITIAL_FALL_SPEED
        this.frame_counter = 0
        this.current_piece = this.CreateRandomPiece()
        this.next_piece = this.CreateRandomPiece()
        this.state = types.GameState.PLAYING
    enddef

    def Pause(): void
        if this.state == types.GameState.PLAYING
            this.state = types.GameState.PAUSED
        elseif this.state == types.GameState.PAUSED
            this.state = types.GameState.PLAYING
        endif
    enddef

    def GetBoardDisplay(): list<string>
        return this.board.GetGridDisplayWithBlocks(this.current_piece.GetBlocks())
    enddef
endclass
