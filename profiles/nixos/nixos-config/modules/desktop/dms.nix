{ pkgs, ... }: 

{
    programs.dux-shell = {
        enable = true;
        systemd = {
            enable = true;
            restartIfChanged = true;
        };
    };
    services.displayManager.dux-greeter = {
        enable = true;
        compositor = {
            name = "hyprland";
            customConfig = ''
                hl.env("DMS_RUN_GREETER", "1")
                hl.config({
                    animations = {
                        enabled = false,
                    },
                    misc = {
                        force_default_wallpaper = 0,
                        disable_hyprland_logo = true,
                        disable_splash_rendering = true,
                        background_color = "#000000"
                    },
                    decoration = { 
                        blur = { enabled = false },
                        shadow = { enabled = false }
                    }
                })
                hl.bind("CTRL + W", hl.dsp.send_shortcut({ mods = "CTRL", key = "BACKSPACE" }))
                hl.monitor({ 
                    output = "desc:Dell Inc. DELL S2522HG FRYK1C3",
                    mode = "1920x1080@239.757",
                    position = "auto", scale = 1, vrr = 0 
                })
                hl.monitor({ 
                    output = "desc:Hewlett Packard HP LA2306 CNC1370SDZ",
                    disabled = true
                })
            '';
        };
        configHome = "/home/ignacy";
        configFiles = [
            "/home/ignacy/.config/dank-greeter/settings.json"
        ];
    };
    programs.dux-calendar = {
        enable = true;
    };
    programs.dux-files = {
        enable = true;
        systemd = {
            enable = true;
            target = "graphical-session.target";
            restartIfChanged = true;
        };
        portal = {
            enable = true;
        };
    };
    programs.dux-search.enable = true;
}
