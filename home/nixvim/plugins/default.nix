{ ... }:
{
	imports = [
		./treesitter.nix
		./lsp.nix
	];

	plugins = {
		oil.enable = true;
		gitsigns.enable = true;
		mini-icons = { enable = true; mockDevIcons = true; };
		mini-pairs.enable = true;
		indent-blankline.enable = true;
		telescope.enable = true;
	};
}
