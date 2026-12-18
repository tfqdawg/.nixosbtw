{ ... }:

{
  plugins.lsp = {
    enable = true;
    servers = {
      clangd.enable = true;
      basedpyright.enable = true;
			tinymist.enable = true;
			ts_ls.enable = true;
			rust_analyzer = {
				enable = true;
				package = null;
				installCargo = false;
				installRustc = false;
			};
    };

    onAttach = ''
      if client:supports_method("textDocument/completion") then
        vim.lsp.completion.enable(true, client.id, bufnr, { autotrigger = true })
      end
    '';
  };
}
