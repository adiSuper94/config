---@type vim.lsp.Config
return {
  cmd = { "clangd", "--background-index" },
  filetypes = { "c", "cpp", "cuda" },
  root_markers = { "compile_commands.json", "compile_flags.txt", ".clangd" },
}
