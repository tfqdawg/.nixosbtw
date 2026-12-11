{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
		# core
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

		# misc
		bibata-cursors
		zathura
		mullvad-browser
	];
}
