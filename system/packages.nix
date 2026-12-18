{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
		# core packages
		git
		wget
		curl
		wl-clipboard
		ripgrep
		fd
		zip
		unzip
		p7zip
		libarchive
		tree
		htop
		tmux
		brightnessctl
		bibata-cursors
		zathura
		mullvad-browser
	];
}
