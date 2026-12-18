{ pkgs, ... }:

{
	environment.systemPackages = with pkgs; [
		# python
		(python313.withPackages(
      py: with py; [ numpy pandas scipy matplotlib seaborn ]
    ))

		# c/c++
		gcc
		gnumake
		cmake
		pkg-config

		# js
		nodejs

		# rust
		rustup

		# typst
		typst
	];
}
