-- Every Blitbuffer colour the board names exists: a missing constant is nil,
-- and paintRect paints nil as black, silently (docs/dev/PITFALLS.md, UI on
-- e-ink; trafficjam's grid and tictactoe's last move, 2026-12-28).
local DIR = debug.getinfo(1, "S").source:sub(2):match("(.*[/\\])") or "./"

-- KOReader's base/ffi/blitbuffer.lua (BB.COLOR_*), v2026.07.2.
local KNOWN = {}
for _, n in ipairs({ "WHITE", "GRAY_E", "GRAY_D", "LIGHT_GRAY", "GRAY_B", "GRAY", "GRAY_9",
                     "DARK_GRAY", "GRAY_7", "GRAY_6", "GRAY_5", "GRAY_4", "GRAY_3", "GRAY_2",
                     "GRAY_1", "BLACK" }) do
    KNOWN[n] = true
end

describe("board colours", function()
    it("names only Blitbuffer colours that exist", function()
        local src = assert(io.open(DIR .. "board_widget.lua")):read("*a")
        local unknown = {}
        for name in src:gmatch("COLOR_([%w_]+)") do
            if not KNOWN[name] then unknown[#unknown + 1] = name end
        end
        assert.are.same({}, unknown)
    end)
end)
