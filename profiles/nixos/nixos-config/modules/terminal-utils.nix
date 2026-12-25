{ pkgs, ... }:

{
    imports = [
        ./neovim.nix
    ];

    environment.systemPackages = with pkgs; [
        gcc
        gnumake
        cmake
        bash
        gdb
        tree
        file
        zip
        unzip
        pv
        htop

        man-pages
        man-pages-posix

        stow
        bat
        btop

        git
        bear
        fastfetch
        valgrind

        tmux
        fzf
        jq
        ripgrep

        cargo
        nodejs
        python315
        jdk
        typst
    ];

    programs.nix-ld = {
        enable = true;
        libraries = with pkgs; [
            openssl
        ];
    };

    # For some reasonw with the update of python to 3.15 this started to fail:
    # https://github.com/NixOS/nixpkgs/issues/499166
    documentation.doc.enable = false;
}
