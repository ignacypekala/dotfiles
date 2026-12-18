{...}:
{
    xdg.terminal-exec = {
        enable = true;
        settings = {
            default = [
                "ghostty.desktop"
            ];
        };
    };
    xdg.mime = {
        enable = true;
        defaultApplications = {
            "text/html" = "librewolf.desktop";
            "x-scheme-handler/http" = "librewolf.desktop";
            "x-scheme-handler/https" = "librewolf.desktop";
            "x-scheme-handler/about" = "librewolf.desktop";
            "x-scheme-handler/unknown" = "librewolf.desktop";

            "application/pdf" = "librewolf.desktop";
            "text/markdown" = "librewolf.desktop";

            "text/plain" = "org.neovim.nvim.desktop";

            "image/png" = "qimgv.desktop";
            "image/jpeg" = "qimgv.desktop";
            "image/webp" = "qimgv.desktop";
            "image/gif" = "qimgv.desktop";
            "image/avif" = "qimgv.desktop";
            "image/bmp" = "qimgv.desktop";
            "image/svg+xml" = "qimgv.desktop";

            "video/mp4" = "mpv.desktop";
            "video/mov" = "mpv.desktop";
            "video/mkv" = "mpv.desktop";
            "video/webm" = "mpv.desktop";
            "video/x-matroska" = "mpv.desktop";
            "video/quicktime" = "mpv.desktop";
            "audio/flac" = "mpv.desktop";
            "audio/ogg" = "mpv.desktop";
            "audio/wav" = "mpv.desktop";
            "audio/mp4" = "mpv.desktop";
        };
    };
}
