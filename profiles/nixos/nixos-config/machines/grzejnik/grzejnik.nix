{ config, ... }:

{
    imports = [
        ./hardware-configuration.nix
        ../../common.nix
        ../../modules/desktop/desktop.nix
        ../../modules/desktop/steam.nix
        ../../modules/desktop/nvidia.nix
        ../../modules/quiet-boot.nix
    ];

    networking.hostName = "grzejnik";

    boot.loader = {
        systemd-boot = {
            enable = true;
            consoleMode = "max";
        };
        efi.canTouchEfiVariables = true;
    };

    services.pipewire.wireplumber.extraConfig= {
        "50-usb-speakers-no-suspend" = {
            "monitor.alsa.rules" = [ {
                    matches = [ {
                        "node.name" = "alsa_output.usb-C-Media_Electronics_Inc._USB-00.analog-stereo";
                    } ];
                    actions.update-props = {
                        "session.suspend-timeout-seconds" = 0;
                    };
                }
            ];
        };
    };

    system.stateVersion = "26.05";
}
