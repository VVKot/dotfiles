args @ {pkgs, ...}: {
  imports = [
    (import ../../modules/home-manager/home.nix args)
    (import ../../modules/home-manager/kubernetes-dev.nix args)
    (import ../../modules/home-manager/rust-dev.nix args)
    (import ../../modules/home-manager/writing.nix args)
    ../../modules/nixos/comms.nix
    ../../modules/nixos/gnome.nix
    ../../modules/nixos/gtk.nix
    ../../modules/nixos/ios-connection.nix
    ../../modules/nixos/keepass.nix
    ../../modules/nixos/librewolf.nix
    ../../modules/nixos/media.nix
    ../../modules/nixos/rust-rover.nix
    ../../modules/nixos/zathura.nix
  ];

  xdg.autostart = {
    enable = true;
    entries = [
      "${pkgs.librewolf}/share/applications/librewolf.desktop"
      "${pkgs.ghostty}/share/applications/com.mitchellh.ghostty.desktop"
    ];
  };

  programs.git = {
    settings = {
      sendemail = {
        smtpServer = "smtp.gmail.com";
        smtpUser = "${args.vars.email}";
        smtpServerPort = 587;
        smtpEncryption = "tls";
      };

      credential = {
        helper = "cache --timeout 3600";
      };
    };
  };

  home.persistence."/persist" = {
    directories = [
      "git"
      "syncthing"
      "Downloads"
      "Music"
      "Pictures"
      "Documents"
      "Videos"
      "VirtualBox VMs"
      {
        directory = ".gnupg";
        mode = "0700";
      }
      {
        directory = ".ssh";
        mode = "0700";
      }
      {
        directory = ".local/share/keyrings";
        mode = "0700";
      }
      {
        directory = ".local/share/nvim/lazy/";
        mode = "0700";
      }
      ".cache/gsconnect"
      ".cache/keepassxc"
      ".cache/librewolf"
      ".config/dconf"
      ".config/gsconnect"
      ".config/keepassxc"
      ".config/syncthing"
      ".librewolf"
      ".local/share/direnv"
      ".local/state/wireplumber"
    ];
    files = [
      ".local/share/fish/fish_history"
    ];
  };
}
