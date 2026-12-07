return {
  cmd = { "basedpyright-langserver", "--stdio" },
  filetypes = { "python" },
  root_markers = {
    "uv.lock", -- uv workspace root wins over member packages' pyproject.toml
    { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", "Pipfile", "pyrightconfig.json" },
    ".git",
  },
  settings = {
    basedpyright = {
      disableOrganizeImports = true, -- (using Ruff)
    },
    python = {
      analysis = {
        -- ignore = { "*" }, -- (using Ruff)
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
      },
    },
  },
}
