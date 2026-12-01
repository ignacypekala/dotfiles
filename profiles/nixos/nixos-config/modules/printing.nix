{ pkgs, ... }:

{
    # printing
    services.avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
    };
    services.printing = {
        enable = true;
        drivers = with pkgs; [
            cups-filters
            cups-browsed

            pkgs.epson-escpr
            pkgs.epson-escpr2
        ];
    };
    users.users."ignacy".extraGroups = [ "lp" ];
}
