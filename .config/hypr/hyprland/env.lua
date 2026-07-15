-- ░█▀▀░█▀█░█░█░▀█▀░█▀▄░█▀█░█▄█░█▀▀░█▀█░▀█▀
-- ░█▀▀░█░█░▀▄▀░░█░░█▀▄░█░█░█░█░█▀▀░█░█░░█░
-- ░▀▀▀░▀░▀░░▀░░▀▀▀░▀░▀░▀▀▀░▀░▀░▀▀▀░▀░▀░░▀░

terminal       = "ghostty"
fileManager    = "dolphin"
browser        = "firefox"
codeEditor     = "code"
officeSoftware = "libreoffice"
textEditor     = "kate"
volumeMixer    = "pavucontrol"
mediaPlayer    = "foobar2000"
menu           = "wofi --show drun"


hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")


hl.env("GDK_SCALE", "1")
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_SIZE", "16")
hl.env("HYPRCURSOR_SIZE", "24")
