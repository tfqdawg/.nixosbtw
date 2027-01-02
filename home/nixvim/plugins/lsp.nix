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

		# don't know what the code below does, stole it from someone's github
    onAttach = ''
      if client:supports_method('textDocument/completion') then
        local provider = assert(client.server_capabilities.completionProvider)
        local chars = provider.triggerCharacters or {}

        for c in ('ABCDEFGHIJKLMNOPQRSTUVWXYZ_abcdefghijklmnopqrstuvwxyz'):gmatch('.') do
          if not vim.list_contains(chars, c) then
            table.insert(chars, c)
          end
        end

        provider.triggerCharacters = chars
        vim.lsp.completion.enable(true, client.id, bufnr, { autotrigger = true })
      end
    '';
  };

  diagnostic.settings = {
		jump.on_jump.__raw = ''
			function(_, bufnr)
				vim.diagnostic.open_float({ bufnr = bufnr, scope = 'cursor', focus = false })
			end
		'';
	};
}
