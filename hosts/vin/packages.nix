{ pkgs, inputs, ... }:
let
  zen-browser = inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default;
  veadotube-mini = inputs.veadotube-mini.packages.${pkgs.stdenv.hostPlatform.system}.default;
  hytale-launcher = inputs.hytale-launcher.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  environment.systemPackages = with pkgs; [
    zen-browser
    veadotube-mini
    hytale-launcher

    # Java Zzzz
    jdk
    jdk11
    jdk21
    maven
    gradle

    #zig
    zig

    # Go
    go
    wgo
    air
    templ
    cobra-cli

    #Tecladito
    keymapp

    # Droidcam
    v4l-utils
    droidcam

    # Development
    glab
    github-cli
    neovim
    imagemagick
    gcc
    cmake
    scrcpy
    go-mtpfs
    gnumake
    linuxHeaders

    # Tools
    audacity
    appimage-run
    whisper-cpp
    caligula # iso image
    rclone
    cargo
    nil
    rar
    unzip
    bruno
    postman
    openvpn
    ripgrep
    obsidian
    tree-sitter
    texliveFull
    ghostscript
    python311Packages.pylatexenc
    nixfmt
    networkmanager-libreswan
    wg-netmanager

    # Utils
    android-tools
    file
    onlyoffice-desktopeditors
    gpu-screen-recorder
    nautilus
    glib
    gsettings-desktop-schemas

    # owasp
    # zap
    # burpsuite

    # Learning
    mokuro
    codecrafters-cli
    exercism
    python314Packages.manga-ocr
    anki

    foliate

    # Erlang
    # erlang
    gleam
    beamPackages.elixir

    # de juguete
    pnpm
    nodejs
    uv
    python3
    python312Packages.pip
    python312Packages.jupytext
    vscodium

    # La vida
    discord
    vesktop
    protonplus
    sgdboop

    zoom-us
    pulseaudio
    pavucontrol
    prismlauncher
    mcpelauncher-ui-qt
    proton-vpn
    proton-pass
    redland-wayland
    claude-code

    ffmpeg-full
    libva-utils
  ];
}
