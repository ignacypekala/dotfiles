local combo = require('utils.combo')
local default_mod = require('preferences').mainMod

--- Defines a one-shot ("reset") submap layer triggered by `opts.trigger`.
--- Binds plain, `mod`, `SHIFT`, and `mod + SHIFT` variants for each key
--- (unless the key already specifies modifiers) so rapid chord entry works
--- regardless of modifier release timing.
return function(opts)
    local mod = opts.mod or default_mod
    local mode = opts.mode or "reset"

    hl.define_submap(opts.name, mode, function()
        for key, handler in pairs(opts.bindings) do
            if key:find("%+") then
                hl.bind(key, handler)
            else
                hl.bind(key, handler)
                hl.bind(combo(mod, key), handler)
                hl.bind(combo("SHIFT", key), handler)
                hl.bind(combo(mod, "SHIFT", key), handler)
            end
        end

        if opts.catchall ~= false then
            hl.bind("catchall", function() end)
        end
    end)

    hl.bind(opts.trigger, hl.dsp.submap(opts.name))
end
