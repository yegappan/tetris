vim9script

# UI/Popup window management for Tetris
# Handles rendering and user interaction

import './game.vim' as game
import './types.vim' as types
import './input.vim' as input
import './render.vim' as render
import './constants.vim' as constants

# Handle key input directly in the popup window
def PopupFilter(id: number, key: string): bool
    var normalized_key = input.NormalizeKey(key)
    
    if normalized_key == input.KEY_LEFT_HJKL
        tetris#MoveLeft()
        return true
    elseif normalized_key == input.KEY_RIGHT_HJKL
        tetris#MoveRight()
        return true
    elseif normalized_key == input.KEY_DOWN_HJKL
        tetris#MoveDown()
        return true
    elseif normalized_key == input.KEY_ROTATE_HJKL
        tetris#Rotate()
        return true
    elseif normalized_key == input.KEY_DROP_SPACE
        tetris#Drop()
        return true
    elseif key == input.KEY_PAUSE
        tetris#Pause()
        return true
    elseif key == input.KEY_NEW_GAME
        tetris#NewGame()
        return true
    elseif key == input.KEY_QUIT
        tetris#Stop()
        return true
    endif
    return false
enddef

# UI Manager class
export class UIManager
    var game: game.Game
    var popup_id: number
    var buffer_id: number
    var is_visible: bool

    def new(tetris_game: game.Game)
        this.game = tetris_game
        this.popup_id = -1
        this.buffer_id = -1
        this.is_visible = false
    enddef

    def CreatePopup(): void
        if this.is_visible
            return
        endif

        # Create a new buffer
        this.buffer_id = bufnr('tetris-buffer', 1)
        if !bufexists(this.buffer_id)
            this.buffer_id = bufadd('tetris-buffer')
        endif
        
        call setbufvar(this.buffer_id, '&buftype', 'nofile')
        call setbufvar(this.buffer_id, '&bufhidden', 'hide')
        call setbufvar(this.buffer_id, '&swapfile', 0)

        # Calculate popup dimensions using constants
        var win_width = min([constants.POPUP_CONTENT_WIDTH, &columns - 4])
        var win_height = min([constants.POPUP_CONTENT_HEIGHT, &lines - 4])

        # Center the popup within the usable screen area (exclude tabline,
        # statusline, and cmdheight). popup_create uses 1-based coordinates.
        var has_tabline = (&showtabline == 2) || (&showtabline == 1 && tabpagenr('$') > 1)
        var has_statusline = &laststatus > 0
        var top_offset = has_tabline ? 1 : 0
        var usable_lines = &lines - &cmdheight - (has_statusline ? 1 : 0) - top_offset
        if usable_lines < win_height
            usable_lines = win_height
        endif
        var row = top_offset + 1 + ((usable_lines - win_height) / 2)
        var col = ((&columns - win_width) / 2) + 1

        this.popup_id = popup_create(this.buffer_id, {
            'line': row,
            'col': col,
            'minwidth': win_width,
            'maxheight': win_height,
            'border': [1, 1, 1, 1],
            'borderchars': ['─', '│', '─', '│', '╭', '╮', '╰', '╯'],
            'title': ' TETRIS ',
            'highlight': 'Normal',
            'filter': PopupFilter,
            'padding': [0, 1, 0, 1],
        })

        this.is_visible = true
        this.UpdateDisplay()
    enddef


    def Render(): void
        if this.popup_id <= 0 || !this.is_visible
            return
        endif
        this.UpdateDisplay()
    enddef

    def UpdateDisplay(): void
        if this.popup_id <= 0
            return
        endif

        # Build display content
        var board_display = this.game.GetBoardDisplay()
        var stats = render.FormatStats(this.game.score, this.game.lines_cleared, this.game.level)
        var next_piece_display = render.FormatNextPiece(this.game.next_piece.shape)
        var controls = render.FormatControls(this.game.state)
        
        var lines = render.BuildPopupContent(
            '  TETRIS GAME  ',
            board_display,
            stats,
            next_piece_display,
            controls
        )

        # Update the popup buffer
        if this.buffer_id > 0 && bufloaded(this.buffer_id)
            call setbufvar(this.buffer_id, '&modifiable', 1)
            call deletebufline(this.buffer_id, 1, '$')
            call appendbufline(this.buffer_id, 0, lines)
            call setbufvar(this.buffer_id, '&modifiable', 0)
        endif
    enddef

    def Close(): void
        if this.popup_id > 0
            call popup_close(this.popup_id)
            this.popup_id = -1
            this.is_visible = false
        endif
        if this.buffer_id > 0 && bufloaded(this.buffer_id)
            execute $"silent bwipe! {this.buffer_id}"
        endif
    enddef
endclass

export class GameWindow
    var game: game.Game
    var ui: UIManager
    var timer_id: number

    def new(tetris_game: game.Game)
        this.game = tetris_game
        this.ui = UIManager.new(tetris_game)
        this.timer_id = -1
    enddef

    def Show(): void
        this.ui.CreatePopup()
        this.StartUpdateLoop()
    enddef

    def Hide(): void
        this.StopUpdateLoop()
        this.ui.Close()
    enddef

    def StartUpdateLoop(): void
        this.timer_id = timer_start(constants.GAME_LOOP_INTERVAL, (id) => {
            this.game.Update()
            this.ui.Render()
        }, {'repeat': -1})
    enddef

    def StopUpdateLoop(): void
        if this.timer_id >= 0
            call timer_stop(this.timer_id)
            this.timer_id = -1
        endif
    enddef
endclass
