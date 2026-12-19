{ config, lib, pkgs, callPackage, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];



  # --- SOFTWARE NON-LIBRE (STALLMAN ME ODEIA) --- #
  nixpkgs.config.allowUnfree = true;
  # --- SOFTWARE NON-LIBRE (STALLMAN ME ODEIA) --- #



  # --- SYSTEMD-BOOT --- #
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  # --- SYSTEMD-BOOT --- #



  # --- KERNEL (RECENTE) --- #
  boot.kernelPackages = pkgs.linuxPackages_latest;
  # --- KERNEL (RECENTE) --- #



  # --- HOSTNAME --- #
  networking.hostName = "nix";
  # --- HOSTNAME --- #



  # --- NETWORKMANAGER --- #
  networking.networkmanager.enable = true;
  # --- NETWORKMANAGER --- #



  # --- FUSO-HORÁRIO --- #
  time.timeZone = "America/Fortaleza";
  # --- FUSO-HORÁRIO --- #



  # --- CONFIGURAR PROXY DE REDE --- #
  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";
  # --- CONFIGURAR PROXY DE REDE --- #



  # --- KEYMAP (TTY) --- #
  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "Lat2-Terminus16";
    # keyMap = "br-abnt2";
    useXkbConfig = true;
  };
  # --- KEYMAP (TTY) --- #



  # --- ATIVAR X11 E XFCE4 --- #
  services.xserver = {
    enable = true;

    desktopManager = {
      xterm.enable = false;
      xfce.enable = true;
    };

    # --- LIGHTDM --- #
    displayManager.lightdm = {
      enable = true;


      background = /nix/store/zqwjhf9bamaii9cr9bq10alkjkhb0bgr-xfdesktop-4.20.2/share/backgrounds/xfce/xfce-shapes.svg;
      greeters.slick = {
        enable = true;



        # --- TEMA GTK --- #
        theme = {
          package = pkgs.gnome-themes-extra;
          name = "Adwaita-dark";
        };
        # --- TEMA GTK --- #



        # --- ÍCONES --- #
        iconTheme = {
          package = pkgs.papirus-icon-theme;
          name = "Papirus-dark";
        };
        # --- ÍCONES --- #



        # --- FONTE --- #
        font = {
          package = pkgs.fira-code;
          name = "FiraCode Nerd Font 11";
        };
        # --- FONTE --- #



        # --- CURSOR --- #
        cursorTheme = {
          package = pkgs.bibata-cursors;
          name = "Bibata-Modern-Classic";
          size = 20;
        };
        # --- CURSOR --- #


        # --- NÃO UTILIZAR WALLPAPER INDIVIDUAL --- #
        draw-user-backgrounds = false;
        # --- NÃO UTILIZAR WALLPAPER INDIVIDUAL --- #



        # --- CONFIGS ADICIONAIS --- #
        extraConfig = ''
          show-clock=true
          show-keyboard=false
          show-a11y=false
          show-power=false
          show-session=false
          show-hostname=false
          show-quit=false
        '';
        # --- CONFIGS ADICIONAIS --- #



      };
    };
    # --- LIGHTDM --- #

  };
  services.displayManager.defaultSession = "xfce";
  # --- ATIVAR X11 E XFCE4 --- #



  # --- FONTES --- #
  fonts.packages = with pkgs; [
    fira-code
    fira-code-symbols
  ];
  # --- FONTES --- #
  


  # --- CURSOR --- #
  environment.variables = {
    XCURSOR_THEME = "Bibata-Modern-Classic";
    XCURSOR_SIZE = "24";
  };
  # --- CURSOR --- #



  # --- KEYMAP (X11) --- #
  services.xserver.xkb.layout = "br";
  services.xserver.xkb.variant = "abnt2";
  # --- KEYMAP (X11) --- #



  # --- CUPS (IMPRESSORAS) --- #
  # services.printing.enable = true;
  # --- CUPS (IMPRESSORAS) --- #



  # --- ARQUIVO DE SWAP --- #
  swapDevices = [{
    device = "/var/lib/swapfile";
    size = 4*1024; # 4 GB :D
  }];
  # --- ARQUIVO DE SWAP --- #



  # --- SOM (PIPEWIRE) --- #
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };
  # --- SOM (PIPEWIRE) --- #



  # --- SUPORTE PARA TOUCHPAD --- #
  services.libinput.enable = true;
  # --- SUPORTE PARA TOUCHPAD --- #



  # --- USUÁRIOS (LARRY) --- #
  users.users.larry = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ]; # sudo e internet (nmtui)
    packages = with pkgs; [
      obsidian
    ];
  };
  # --- USUÁRIOS (LARRY) --- #



  # --- ATIVAR O FIREFOX --- #
  programs.firefox.enable = true;
  # --- ATIVAR O FIREFOX --- #



  # --- PACOTES DO SISTEMA --- #
  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    curl

    pkgs.xfce4-whiskermenu-plugin
    pkgs.xfce4-screenshooter

    papirus-icon-theme # Pack de ícones favorito
    bibata-cursors # Cursor bibata (mint)
  ];
  # --- PACOTES DO SISTEMA --- #



  # --- EXCLUIR PACOTES DO XFCE --- #
  environment.xfce.excludePackages = with pkgs.xfce; [
    pkgs.xfce4-appfinder
  ];
  # --- EXCLUIR PACOTES DO XFCE --- #



  # --- SUID WRAPPERS --- #
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };
  # --- SUID WRAPPERS --- #



  # --- ATIVAR O OPENSSH --- #
  # services.openssh.enable = true;
  # --- ATIVAR O OPENSSH --- #



  # --- COPIAR CONFIG DO SISTEMA (ÚTIL CASO APAGAR ARQUIVO ACIDENTALMENTE) --- #
  system.copySystemConfiguration = true;
  # --- COPIAR CONFIG DO SISTEMA (ÚTIL CASO APAGAR ARQUIVO ACIDENTALMENTE) --- #



  # --- NÃO MEXER --- #
  system.stateVersion = "26.11";
  # --- NÃO MEXER --- #

}

