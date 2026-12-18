local combo = require('utils.combo')
local mod = require('preferences').mainMod
local run_cmd = require('utils.run_cmd')
local notify_cmd = require('utils.notify_cmd')
local layer = require('utils.layer')

local common_programs = {
    {
        class = "vesktop",
        app = "vesktop",
        key = "D"
    },
    {
        class = "steam",
        app = "steam",
        key = "S"
    },
    {
        class = "librewolf",
        app = "librewolf",
        key = "W" -- Web
    },
    {
        class = "tidal-hifi",
        app = "tidal-hifi",
        key = "M" -- Music
    },
    {
        class = "com.danklinux.dankcalendar",
        app = "dcal",
        key = "C"
    }
}

local bindings = {}
for _, program in ipairs(common_programs) do
    bindings[program.key] = function()
        local window = hl.get_window("class:" .. program.class)
        if window ~= nil then
            hl.dispatch(hl.dsp.focus({
                window = window
            }))
        else
            hl.dispatch(hl.dsp.exec_cmd(run_cmd(program.app)))
            hl.dispatch(hl.dsp.exec_cmd(notify_cmd("Launching " .. program.class)))
        end
    end
end

layer({
    name = "quick_access",
    trigger = combo(mod, "O"),
    bindings = bindings,
})
