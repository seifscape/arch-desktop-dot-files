-- Drag-to-edge snapping: SUPER + drag a floating window until the pointer touches the
-- left or right edge of the screen, release, and it fills that half.

local EDGE = 12 -- how close to the edge the pointer must be, in logical pixels

local dragged, start_x, start_y

-- Fill the left or right half of the monitor under the pointer. Global so it can be tested
-- with `hyprctl eval`.
function snap_window(win, side)
    local mon = hl.get_active_monitor()
    if not (win and mon and win.floating) then return end

    local gap    = hl.get_config("general.gaps_out")
    local border = hl.get_config("general.border_size")
    gap = type(gap) == "table" and gap.left or gap

    local r = mon.reserved -- space taken by waybar
    local x = mon.x + r.left + gap
    local y = mon.y + r.top + gap
    local w = mon.width / mon.scale - r.left - r.right - 2 * gap
    local h = mon.height / mon.scale - r.top - r.bottom - 2 * gap
    local half = math.floor((w - gap / 2) / 2)

    if side == "right" then x = x + w - half end

    hl.dispatch(hl.dsp.window.resize({ x = half - 2 * border, y = math.floor(h) - 2 * border, window = win }))
    hl.dispatch(hl.dsp.window.move({ x = math.floor(x) + border, y = math.floor(y) + border, window = win }))
end

-- Remember where the window was, so a plain SUPER + click near the edge doesn't snap it.
hl.bind("SUPER + mouse:272", function()
    dragged = hl.get_active_window()
    if dragged then start_x, start_y = dragged.at.x, dragged.at.y end
end, { non_consuming = true })

-- ignore_mods: still fires if SUPER is let go before the mouse button.
hl.bind("mouse:272", function()
    local win = dragged
    dragged = nil
    if not win then return end

    local now = hl.get_active_window()
    if not now or now.address ~= win.address then return end
    if now.at.x == start_x and now.at.y == start_y then return end

    local mon, cursor = hl.get_active_monitor(), hl.get_cursor_pos()
    local left  = mon.x
    local right = mon.x + mon.width / mon.scale

    if cursor.x <= left + EDGE then
        snap_window(now, "left")
    elseif cursor.x >= right - EDGE then
        snap_window(now, "right")
    end
end, { release = true, non_consuming = true, ignore_mods = true })
