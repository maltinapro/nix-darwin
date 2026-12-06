{ pkgs, ... }:
{
  networking.hostName      = "mac-mini-maltina";
  networking.localHostName = "mac-mini-maltina";

  system.primaryUser = "maltinabasse";
  users.users.maltinabasse.home = "/Users/maltinabasse";

  environment.systemPackages = with pkgs; [
    gnumake
    nodejs
    kubernetes-helm
  ];

  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      upgrade    = true;
      cleanup    = "zap";
      extraFlags = [ "--force" ];
    };
    brews = [
      "jq"
    ];
    casks = [
      "signal"
      "docker-desktop" # includes docker CLI and docker compose
    ];
  };
}