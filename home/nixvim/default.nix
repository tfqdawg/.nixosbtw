{ pkgs, inputs, ... }:
{
	programs.nixvim = {
		enable = true;
		defaultEditor = true;
		clipboard.register = "unnamedplus";
		imports = [ ./keymaps.nix ./colorscheme.nix ./plugins ];

		globals = {
			mapleader = " ";
			maplocalleader = " ";
			loaded_netrw = 1;
			loaded_netrwPlugin = 1;
		};

    opts = {
			number = true;
			relativenumber = true;
			signcolumn = "yes";
      wrap = false;
      tabstop = 2;
      shiftwidth = 2;
			winborder = "rounded";
			exrc = true;
			swapfile = false;
			laststatus = 0;
			updatetime = 250;
      timeoutlen = 300;
      completeopt = [ "fuzzy" "menuone" "noinsert" "popup" ];
    };
		
		extraConfigLua = ''
			vim.opt.shortmess:remove('F')
		'';
	};
}
