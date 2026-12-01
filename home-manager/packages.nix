{ pkgs, lib,... }:
{
  home.packages = with pkgs; [
    # # Adds the 'hello' command to your environment. It prints a friendly
    # # "Hello, world!" when run.
    # hello

    htop
    fastfetch
    zoxide
    fzf
    fd
    ripgrep
    tmux

    pandoc
    marktext
    hunspell

    wpsoffice-cn

    wayvnc

    # packettracer
    cisco-packet-tracer_9

    # epub reader
    # thorium-reader This has been deprecated
    foliate

    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')

    # flash card manager
    anki

    # video cut
    losslesscut-bin
  ];
    services.kdeconnect = {
        enable = true;
        package = pkgs.kdePackages.kdeconnect-kde; 
    };
}
