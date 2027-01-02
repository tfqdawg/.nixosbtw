{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
		git
		wget
		curl
		wl-clipboard
		ripgrep
		entr
		fd
		zip
		unzip
		p7zip
		libarchive
		htop
		tmux
		brightnessctl
		bibata-cursors
		zathura
		mullvad-browser
	];
}
