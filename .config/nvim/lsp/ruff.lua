return {
  cmd = { "ruff", "server" },
  filetypes = { "python" },
  root_markers = {
    "uv.lock", -- uv workspace root wins over member packages' pyproject.toml
    { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", "Pipfile", "pyrightconfig.json" },
    ".git",
  },
}
