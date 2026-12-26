{
  self,
  config,
  pkgs,
  home-manager,
  lib,
  ...
}: let
  vars = {
    username = "kot";
    home = "/Users";
    git-username = "Vova Kot";
    email = "volodymyr.kot.ua@gmail.com";
    homebrewPrefix = "/usr/local";
  };
in {
  imports = [
    home-manager.darwinModules.home-manager
  ];
  environment.systemPackages = with pkgs; [neovim comma];

  # Necessary for using flakes on this system.
  nix.settings.experimental-features = "nix-command flakes";

  # Because I use Determinate System's installer
  nix.enable = false;

  nixpkgs.config.allowUnfree = true;

  # Create /etc/zshrc that loads the nix-darwin environment.
  programs.zsh.enable = true;
  programs.fish.enable = true;

  # Set Git commit hash for darwin-version.
  system.configurationRevision = self.rev or self.dirtyRev or null;

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 6;

  # The platform the configuration will be used on.
  nixpkgs.hostPlatform = "x86_64-darwin";

  system = {
    primaryUser = "${vars.username}";
    defaults = {
      dock = {
        autohide = false;
        autohide-delay = 0.0;
        tilesize = 64;
        show-recents = false;
        # group windows by application
        expose-group-apps = true;
        mru-spaces = false;
        launchanim = false;
        persistent-apps = [
          {app = "/Applications/Safari.app";}
          {app = "/System/Applications/Preview.app";}
          {app = "/System/Applications/Notes.app";}
          {app = "/System/Applications/Reminders.app";}
          {app = "/System/Applications/Messages.app";}
          {app = "/Applications/Ghostty.app";}
          {app = "/Applications/Amazon Kindle.app";}
          {app = "/Applications/Obsidian.app";}
        ];
      };
      finder = {
        AppleShowAllExtensions = true;
        # current folder
        FXDefaultSearchScope = "SCcf";
        FXEnableExtensionChangeWarning = false;
        ShowPathbar = true;
      };
      NSGlobalDomain = {
        "com.apple.keyboard.fnState" = true;
        NSAutomaticWindowAnimationsEnabled = false;
        NSWindowShouldDragOnGesture = true;
      };
      CustomUserPreferences = {
        "com.apple.screencapture" = {
          location = "~/Desktop";
          type = "png";
        };
        "com.apple.AdLib" = {
          allowApplePersonalizedAdvertising = false;
        };
        "com.apple.SoftwareUpdate" = {
          AutomaticCheckEnabled = true;
          ScheduleFrequency = 1;
          AutomaticDownload = 1;
          CriticalUpdateInstall = 1;
        };
      };
    };
    keyboard = {
      enableKeyMapping = true;
      remapCapsLockToControl = true;
    };
  };

  homebrew = {
    enable = true;
    global.autoUpdate = false;
    onActivation.cleanup = "uninstall";

    taps = [];
    brews = [
      "mas"
      "node"
      "pipx"
      {
        name = "syncthing";
        restart_service = "changed";
      }
    ];
    casks = [
      "balenaetcher"
      "docker-desktop"
      "ghostty"
      "libreoffice"
      "librewolf"
      "macs-fan-control"
      "microsoft-auto-update"
      "microsoft-teams"
      "nextdns-app"
      "obsidian"
      "teamviewer"
    ];
    masApps = {
      "Keynote" = 409183694;
      "Kindle" = 302584613;
      "Microsoft Excel" = 462058435;
      "Microsoft Word" = 462054704;
      "Numbers" = 409203825;
      "Pages" = 409201541;
      "Xcode" = 497799835;
    };
  };

  services = {
    jankyborders = {
      enable = true;
      # blue
      active_color = "0xff0000ff";
      # invisible
      inactive_color = "0x00ffffff";
    };
  };

  security.pam.services.sudo_local = {
    enable = true;
    touchIdAuth = true;
  };

  fonts.packages = [
    pkgs.jetbrains-mono
    pkgs.nerd-fonts.jetbrains-mono
  ];

  users.users.${vars.username} = {
    name = "${vars.username}";
    home = "${vars.home}/${vars.username}";
  };

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.users.${vars.username} = import ./home.nix {
    inherit config pkgs lib vars;
  };
}
