{ pkgs, ... }:

{
	environment.systemPackages = with pkgs; [
		# c/c++
		gcc
		gnumake
		cmake
		pkg-config

		# javascript
		nodejs

		# python
		(python313.withPackages(
      py: with py; [ numpy pandas scipy matplotlib seaborn ]
    ))

		# typst
		typst
	];
}
