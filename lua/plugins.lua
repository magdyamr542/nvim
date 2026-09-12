-- Plugin installation is managed by Home Manager (nixos-config repo, home/programs/neovim.nix).
-- This file intentionally installs nothing; it only exists so plugin *configuration*
-- modules below can keep assuming plugins are already on the runtimepath.

require("nvim-autopairs").setup()
