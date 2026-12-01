{ pkgs, ... }:

{
  # Use Lix as the Nix implementation
  nix.package = pkgs.lix;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # macOS system defaults applied to all machines
  system.defaults = {
    dock.autohide = false;
    finder.AppleShowAllExtensions = true;
    finder.FXPreferredViewStyle = "clmv"; # Column View
    NSGlobalDomain.AppleInterfaceStyle = "Dark";
    NSGlobalDomain.KeyRepeat = 2;
  };

  system.stateVersion = 5;

  environment.systemPath = [
    "/opt/homebrew/bin"
    "/opt/homebrew/sbin"
  ];

  # Shared CLI tools installed system-wide on all hosts.
  environment.systemPackages = with pkgs; [
    ripgrep
    fd
    lazygit
  ];

  # Common Homebrew packages for all machines
  homebrew = {
    taps = [
      {
        name = "xykong/tap";
        trusted = true;
      }
    ];
    casks = [
      "xykong/tap/flux-markdown"
      "inkscape"
    ];
  };
}
