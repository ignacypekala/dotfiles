{ config, ... }:

let
    unstable = import <nixos-unstable> { config = config.nixpkgs.config; };
in
{
    imports = [
        ./hardware-configuration.nix
        ../../common.nix
        ../../modules/desktop.nix
        ../../modules/steam.nix
        ../../modules/nvidia.nix
        ../../modules/quiet-boot.nix
    ];
    _module.args.unstable = unstable;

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
