return {
  cmd = { "ty", "server" },
  filetypes = { "python" },
  root_markers = {
    "uv.lock", -- uv workspace root wins over member packages' pyproject.toml
    { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", "Pipfile", "ty.toml" },
    ".git",
  },
}
