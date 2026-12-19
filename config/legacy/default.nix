{
  pkgs,
  ...
}:

let
  gepPlugin = pkgs.vimUtils.buildVimPlugin {
    name = "gep";
    src = ./.;
    doCheck = false;
  };
  nvim-web-devicons = pkgs.vimPlugins.nvim-web-devicons.overrideAttrs (o: {
    patches = (o.patches or [ ]) ++ [
      (pkgs.fetchpatch {
        name = "fix-deprecation.patch";
        url = "https://github.com/nvim-tree/nvim-web-devicons/pull/641.patch";
        hash = "sha256-MdGQFt2oZyxDnKrlBfe4zRyJrVs0rAXbFhRtvRM6oEg=";
      })
    ];
  });
  bufferline-nvim = pkgs.vimPlugins.bufferline-nvim.overrideAttrs (o: {
    patches = (o.patches or [ ]) ++ [
      (pkgs.fetchpatch {
        name = "fix-deprecation.patch";
        url = "https://github.com/akinsho/bufferline.nvim/pull/1051.patch";
        hash = "sha256-p4gSfaY+ZU1NmKqnxJAxjv9oHc+zMy0Z2yX1q6oDO1s=";
      })
    ];
  });
  toggleterm-nvim = pkgs.vimPlugins.toggleterm-nvim.overrideAttrs (o: {
    patches = (o.patches or [ ]) ++ [
      (pkgs.fetchpatch {
        name = "fix-deprecation.patch";
        url = "https://github.com/akinsho/toggleterm.nvim/pull/673.patch";
        hash = "sha256-h1zNxRFhayr7634STYUV7e1PpPz85lwJNAdVIIt6Pvo=";
      })
    ];
  });
  telescope-ui-select-nvim = pkgs.vimPlugins.telescope-ui-select-nvim.overrideAttrs (o: {
    patches = (o.patches or [ ]) ++ [
      (pkgs.fetchpatch {
        name = "fix-deprecation.patch";
        url = "https://github.com/nvim-telescope/telescope-ui-select.nvim/compare/master...gepbird:telescope-ui-select.nvim:fix/deprecation/vim.F.if_nil.patch";
        hash = "sha256-zH1jCUw/vIf2Wq9I8GtxlzzAgqFpNrPQbvBIbSjmsfw=";
      })
    ];
  });
in
{
  extraPlugins = with pkgs.vimPlugins; [
    nvim-web-devicons

    lualine-nvim
    bufferline-nvim
    nvim-window-picker
    neo-tree-nvim
    toggleterm-nvim
    nvim-bqf
    undotree
    vim-bbye

    vim-sandwich
    comment-nvim

    # broken, check after https://github.com/nvim-treesitter/nvim-treesitter-textobjects/issues/772
    #nvim-treesitter-textobjects

    telescope-nvim
    telescope-ui-select-nvim
    telescope-fzf-native-nvim

    vim-fugitive
    vim-rhubarb

    blink-cmp
    friendly-snippets

    nvim-lspconfig
    guard-nvim
    guard-collection
    lspsaga-nvim
    trouble-nvim

    nvim-dap
    nvim-dap-ui
    nvim-dap-virtual-text
    telescope-dap-nvim

    rustaceanvim
    flutter-tools-nvim
    markdown-preview-nvim
    omnisharp-extended-lsp-nvim
    vimtex

    # lua config
    gepPlugin
  ];

  extraPackages = with pkgs; [
    prettierd
    netcoredbg
    clang-tools
  ];

  extraConfigLua = "require 'gep'";

  nixpkgs.overlays = [
    # plenary is pulled in as a dependency by telescope and others, patch it everywhere
    (final: prev: {
      vimPlugins = prev.vimPlugins.extend (
        vfinal: vprev: {
          plenary-nvim = vprev.plenary-nvim.overrideAttrs (o: {
            patches = (o.patches or [ ]) ++ [
              (final.fetchpatch {
                name = "fix-deprecation.patch";
                url = "https://github.com/nvim-lua/plenary.nvim/pull/685.patch";
                hash = "sha256-Mp5tcZKcL8ogbN/6YWlMwggoGMOQX06hgvXmkyokSS0=";
              })
            ];
          });
        }
      );
    })

    # TODO: unused
    # DISABLED: try to reproduce the slowdown without this patch
    # https://github.com/nvim-treesitter/nvim-treesitter-textobjects/issues/461
    # https://github.com/tree-sitter/tree-sitter/issues/973
    #(final: prev: {
    #  neovim = prev.neovim.override (prev: {
    #    tree-sitter = prev.tree-sitter.overrideAttrs {
    #      patches = [
    #        (pkgs.fetchpatch {
    #          url = "https://github.com/gepbird/tree-sitter/commit/4eb2ab69ce4c1ab399e282369ca04c94a1b34c6f.patch";
    #          hash = "sha256-mPW04JwPYq94uZUhx6CH7Ii+dE2+kavG6TsyrpWoNf0=";
    #        })
    #      ];
    #    };
    #  });
    #})
  ];
}
