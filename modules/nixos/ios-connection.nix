{pkgs, ...}: {
  home.packages = with pkgs; [
    icloudpd
    ifuse
    libimobiledevice
    rsync
  ];
}
