{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ./apple-silicon-support
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = false;

  services.udisks2.enable = true;
  services.gvfs.enable = true;
  services.dbus.enable = true;

  networking.wireless.iwd = {
    enable = true;
    settings.General.EnableNetworkConfiguration = true;
  };

  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  services.blueman.enable = true;

  time.timeZone = "America/Los_Angeles";

  hardware.acpilight.enable = true;

  environment.pathsToLink = [ "/libexec" ];
  services.xserver = {
    dpi = 144;
    enable = true;
    desktopManager = {
      xterm.enable = false;
    };

    windowManager.i3 = {
      enable = true;
      extraPackages = with pkgs; [
        rofi
        i3blocks
      ];
    };
  };
  services.displayManager.defaultSession = "none+i3";
  programs.i3lock.enable = true;

  services.libinput = {
    enable = true;
    touchpad = {
      disableWhileTyping = true;
    };
  };
  
  
  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    audio.enable = true;
    pulse.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
  };
  hardware.asahi.setupAsahiSound = true;
  security.rtkit.enable = true;

  users.users.nixii = {
    isNormalUser = true;
    extraGroups = [ "wheel" "audio" "video" "input" ];
    packages = with pkgs; [
    ];
  };

  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [

    neovim 
    alacritty
    wget
    git
    bluez-tools
    blueman

    playerctl

    brightnessctl #brightness
    wireplumber #audio
  ];

  fonts.packages = with pkgs; [
  ];

  system.stateVersion = "25.11"; 
}
