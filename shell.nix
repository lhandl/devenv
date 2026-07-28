{ pkgs }:

let
  # Neue Config? Datei unter config/ anlegen und hier eine Zeile ergaenzen.
  # Achtung: jede neue Datei braucht ein "git add", sonst sieht der Flake sie nicht.
  dotfiles = pkgs.linkFarm "dev-shell-dotfiles" {
    ".zshrc" = ./config/zshrc;
    ".vimrc" = ./config/vimrc;
    "starship.toml" = ./config/starship.toml;
  };
in
pkgs.mkShell {
  packages = with pkgs; [
    git
    just
    zsh
    vim
    jq
    yq-go
    starship
    awscli2
    azure-cli
    google-cloud-sdk
    gh
    ansible
    gawk
    tree
  ];

  shellHook = ''
    # nur in interaktiven Shells wechseln, sonst brechen
    # "nix develop -c <cmd>" und direnv
    if [[ $- == *i* ]] && [ -z "$IN_DEV_ZSH" ]; then
      export IN_DEV_ZSH=1
      export ZDOTDIR=${dotfiles}
      export VIMINIT="source ${dotfiles}/.vimrc"
      exec ${pkgs.zsh}/bin/zsh
    fi
  '';
}

