nixos_config="$HOME/nixos-config/machines/$HOSTNAME/$HOSTNAME.nix"
alias rebuild="sudo nixos-rebuild -I nixos-config=$nixos_config "
alias upgrade="sudo nixos-rebuild -I nixos-config=$nixos_config --upgrade-all "
alias nshell="nix-shell -p"
alias ndev="nix develop"

start_ssh_agent

export NIXPKGS_ALLOW_UNFREE=1
