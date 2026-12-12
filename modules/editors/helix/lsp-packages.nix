{ pkgs }:

with pkgs; [
  # languages
  bash-language-server
  typescript-language-server
  python314Packages.python-lsp-server # NOTE: needs occasional updating
  rust-analyzer
  gopls
  protols # protobuf
  buf # protobuf

  # configs
  nil
  nixd
  yaml-language-server
  vscode-langservers-extracted

  # misc
  marksman
  # harper # spell check - https://writewithharper.com/ # NOTE: this is lowk buns
]
