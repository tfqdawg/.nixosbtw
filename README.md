# <p align="center"> my nixos flake </p>

<p align="center"><i>always a work in progress...</i></p>

<p align="center">
    <img src="preview.png" alt="preview">
</p>

## installation.
1. install nixos (no desktop).
2. connect to internet via **nmtui**.
3. install git temporarily via **nix-shell**.
    ```bash
    nix-shell -p git
    ```
4. clone repo.
    ```bash
    git clone https://github.com/tfqdawg/.nixosbtw.git
    ```
5. replace **hardware-configuration.nix** with system generated one.
    ```bash
    cp /etc/nixos/hardware-configuration.nix "$HOME/.nixosbtw/system/hardware-configuration.nix"
    ```
6. rebuild system using,
    ```bash
    sudo nixos-rebuild switch --flake ".#$(hostname)"
    ```
<br>

## extras.
- colorscheme: [ember-theme](https://github.com/ember-theme/ember)
- flathub setup,
    ```bash
    # add remote
    flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    ```
