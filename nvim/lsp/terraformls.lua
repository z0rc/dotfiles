return {
  on_init = function(client)
    -- disable this lsp server syntax highlighting, it's garbage compared to what treesitter provides
    client.server_capabilities.semanticTokensProvider = nil
  end,
}
