vim9script

# Rendering helpers for Tetris UI
# Centralizes display formatting and output generation

import './types.vim' as types
import './constants.vim' as constants

# Format stats line with score, lines, and level
export def FormatStats(score: number, lines_cleared: number, level: number): string
    return $"Score: {score}  Lines: {lines_cleared}  Level: {level}"
enddef

# Create next piece preview display
export def FormatNextPiece(shape: types.Shape): list<string>
    var display = ['Next:']
    for row in shape
        var line = ''
        for cell in row
            line ..= cell == 1 ? types.BLOCK_CHAR : ' '
        endfor
        display->add(line)
    endfor
    return display
enddef

# Create control instructions based on game state
export def FormatControls(game_state: types.GameState): list<string>
    if game_state == types.GameState.PLAYING
        return [
            'Controls: h/l=left/right  j/↓=down  k/↑=rotate',
            '          Space=drop  p=pause  q=quit',
        ]
    elseif game_state == types.GameState.PAUSED
        return ['▐ PAUSED  p=resume  q=quit']
    elseif game_state == types.GameState.GAME_OVER
        return ['GAME OVER  n=new  q=quit']
    else
        return ['Press :Tetris to start']
    endif
enddef

# Build complete display lines for popup window
export def BuildPopupContent(
    header: string,
    board_lines: list<string>,
    stats: string,
    next_piece_lines: list<string>,
    controls: list<string>
): list<string>
    var lines: list<string> = []
    lines->add('')
    lines->add(header)
    lines->add('')
    lines->extend(board_lines)
    lines->add('')
    lines->add(stats)
    lines->add('')
    lines->extend(next_piece_lines)
    lines->add('')
    lines->extend(controls)
    return lines
enddef
