{ pkgs, inputs, ... }:
{
  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    # need for system
    keyd
    curl
    wget
    vim
    # use original nvim
    neovim
    git
    git-lfs
    nodejs
    pavucontrol
    socat
    nethogs
    tcpdump
    busybox
    alsa-utils
    # ftp client
    filezilla 
    inetutils

    unzip
    zip
    xz
    tailscale
    tlp
    lm_sensors
    vlc

    gcc
    python3

    # bluetooth tui manager
    bluetui

    # Essential standard fonts
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono

    freerdp

    # For IOS mount
    libimobiledevice
    ifuse

    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    # forbid the nixvim for faster rebuild
    # inputs.nixvim.packages.${pkgs.stdenv.hostPlatform.system}.core
    # dotfile manager
    chezmoi

    # distrobox
    distrobox

    obs-studio

    wireshark

    # vncviwer
    tigervnc

    # picutre viewer
    imv
    loupe

  ];
}
