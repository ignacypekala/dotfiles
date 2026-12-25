return {
    mainMod = DEBUG and 'ALT' or 'SUPER',
    programs = {
        terminal    = DEBUG and 'alacritty' or 'ghostty +new-window',
        fileManager = "dfiles",
        browser     = "librewolf",
        imageViewer = "qimgv"
    }
}
