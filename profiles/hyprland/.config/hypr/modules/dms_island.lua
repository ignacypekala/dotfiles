local combo = require('utils.combo')
local mod = require('preferences').mainMod
local layer = require('utils.layer')

local overview = hl.dsp.exec_cmd("dms ipc call dash toggle overview")
local player = hl.dsp.exec_cmd("dms ipc call dash toggle media")
local weather = hl.dsp.exec_cmd("dms ipc call island toggle weather")

layer({
    name = "dms_island",
    trigger = combo(mod, "I"),
    bindings = {
        I = overview,
        O = overview,
        A = player,
        M = player,
        W = weather,
    },
})
