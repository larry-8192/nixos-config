{ config, lib, pkgs, callPackage, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];


  # UNFREE SOFTWARE
  nixpkgs.config.allowUnfree = true;
  # UNFREE SOFTWARE


  # BOOTLOADER SYSTEMD-BOOT
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  # BOOTLOADER SYSTEMD-BOOT


  # LATEST KERNEL
  boot.kernelPackages = pkgs.linuxPackages_latest;
  # LATEST KERNEL


  # HOSTNAME
  networking.hostName = "nix";
  # HOSTNAME


  # NETWORKMANAGER
  networking.networkmanager.enable = true;
  # NETWORKMANAGER


  # BLUETOOTH
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  services.blueman.enable = true;
  # BLUETOOTH


  # TIMEZONE
  time.timeZone = "America/Fortaleza";
  # TIMEZONE


  # LOCALE && KEYMAP TTY
  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "Lat2-Terminus16";
    useXkbConfig = true;
  };
  # LOCALE && KEYMAP TTY


  # XSERVER
  services.xserver = {
    enable = true;

    # XFCE4
    desktopManager = {
      xterm.enable = false;
      xfce.enable = true;
    };
    # XFCE4


    # LIGHTDM
    displayManager.lightdm = {
      enable = true;

      background = /nix/store/zqwjhf9bamaii9cr9bq10alkjkhb0bgr-xfdesktop-4.20.2/share/backgrounds/xfce/xfce-shapes.svg;

      # SLICK GREETER
      greeters.slick = {
        enable = true;

        theme = {
          package = pkgs.gnome-themes-extra;
          name = "Adwaita-dark";
        };

        iconTheme = {
          package = pkgs.papirus-icon-theme;
          name = "Papirus-dark";
        };

        font = {
          package = pkgs.fira-code;
          name = "FiraCode Nerd Font 11";
        };

        cursorTheme = {
          package = pkgs.bibata-cursors;
          name = "Bibata-Modern-Classic";
          size = 24;
        };

        draw-user-backgrounds = false;

        extraConfig = ''
          show-clock = true
          show-keyboard = false
          show-a11y = false
          show-power = false
          show-session = false
          show-hostname = false
          show-quit = false
        '';

      };
      # SLICK GREETER

    };
    # LIGHTDM

  };
  # XSERVER
  services.displayManager.defaultSession = "xfce";

  # SYSTEM FONTS
  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
  ];
  # SYSTEM FONTS

  # CURSOR
  environment.variables = {
    XCURSOR_THEME = "Bibata-Modern-Classic";
    XCURSOR_SIZE = "24";
  };
  # CURSOR

  # X11 KEYMAP
  services.xserver.xkb.layout = "br";
  services.xserver.xkb.variant = "abnt2";
  # X11 KEYMAP

  # PIPEWIRE
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };
  # PIPEWIRE

  services.libinput.enable = true;

  # SWAP DEVICES
  swapDevices = [{
    device = "/var/lib/swapfile";
    size = 4*1024;
  }];
  # SWAP DEVICES

  # USERS
  users.users.larry = {
    isNormalUser = true;
    description = "Larry Hurd";
    extraGroups = [ "wheel" "networkmanager" ];
    packages = with pkgs; [
      tree
      obsidian
      fastfetch
    ];
  };
  # USERS

  programs.firefox.enable = true;

  # SYSTEM PACKAGES
  environment.systemPackages = with pkgs; [
    vim
    wget
    curl
    git

    pkgs.xfce4-whiskermenu-plugin
    pkgs.xfce4-screenshooter
    pkgs.pulseaudio

    papirus-icon-theme
    bibata-cursors
  ];
  # SYSTEM PACKAGES

  programs.bash.interactiveShellInit = ''
    export OSH=${builtins.fetchTarball "https://github.com/ohmybash/oh-my-bash/archive/master.tar.gz"}
    export OSH_CACHE_DIR="$HOME/.cache/oh-my-bash"
    mkdir -p "$OSH_CACHE_DIR"

    DISABLE_AUTO_UPDATE=true   # quem atualiza é o Nix
    OSH_THEME="agnoster"
    plugins=(git)
    completions=(git)
    aliases=(general)

    source "$OSH/oh-my-bash.sh"
  '';

  # OPENSSH
  # services.openssh.enable = true;
  # OPENSSH

  system.copySystemConfiguration = true;

  # DON'T TOUCH
  system.stateVersion = "26.11";
  # DON'T TOUCH
}

