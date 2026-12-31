local module = {}

function module.screenshot(settings)
    hl.bind("PRINT", function()
        hl.dispatch(hl.dsp.exec_cmd("flameshot gui", {
            window = hl.get_active_workspace(),
            fullscreen = true,
            fullscreen_state = 2
        }))
    end)
end

return module