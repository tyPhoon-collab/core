{
  lib,
  pkgs,
  config,
  ...
}:
{
  programs.nixvim = {
    extraPlugins =
      (with pkgs.vimPlugins; [
        cutlass-nvim
        mini-nvim
        neo-tree-nvim
        nui-nvim
        plenary-nvim
      ])
      ++ lib.optionals (config.core.system.devLevel >= 2) [
        pkgs.vimPlugins.lean-nvim
      ];

    extraConfigLuaPost = ''
      require("cutlass").setup({
        exclude = { "ns", "nS", "xs", "xS", "os", "oS", "nd", "nD", "xd", "xD" },
      })

      require("mini.ai").setup()
      require("mini.bracketed").setup({
        comment = { suffix = "" },
      })
      require("mini.cursorword").setup()
      require("neo-tree").setup({
        filesystem = {
          use_libuv_file_watcher = true,
        },
        window = {
          mappings = {
            ["<Right>"] = "open",
            ["<Left>"] = "close_node",
            ["Z"] = "expand_all_nodes",
            ["Y"] = function(state)
              local node = state.tree:get_node()
              if not node or not node.path then
                return
              end
              vim.fn.setreg("+", node.path)
              vim.notify("Copied: " .. node.path)
            end,
          },
        },
      })
      vim.api.nvim_create_autocmd("FocusGained", {
        group = vim.api.nvim_create_augroup("neotree-focus-refresh", { clear = true }),
        callback = function()
          local manager = package.loaded["neo-tree.sources.manager"]
          if manager then
            manager.refresh("filesystem")
          end
        end,
      })

      require("mini.indentscope").setup()
      require("mini.notify").setup()
      require("mini.pairs").setup()
      require("mini.statusline").setup()
      local mode_colors = {
        Normal = { fg = "#ebdbb2", bg = "#3c3836" },
        Insert = { fg = "#ebdbb2", bg = "#458588" },
        Visual = { fg = "#282828", bg = "#b8bb26" },
        Replace = { fg = "#ebdbb2", bg = "#cc241d" },
        Command = { fg = "#282828", bg = "#fabd2f" },
        Other = { fg = "#ebdbb2", bg = "#8f3f71" },
      }
      for mode, colors in pairs(mode_colors) do
        vim.api.nvim_set_hl(0, "MiniStatuslineMode" .. mode, {
          fg = colors.fg,
          bg = colors.bg,
          bold = true,
        })
      end
      require("mini.surround").setup()
      require("mini.tabline").setup()
    ''
    + lib.optionalString (config.core.system.devLevel >= 2) ''
      require("lean").setup({ mappings = true })
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "lean",
        callback = function(args)
          vim.keymap.set("i", "¥", "\\", { buffer = args.buf })
        end,
      })
    '';

    plugins = {
      blink-cmp = {
        enable = true;
        settings = {
          keymap = {
            preset = "default";
            "<CR>" = [ "fallback" ];
            "<C-m>" = [
              "accept"
              "fallback"
            ];
          };
          completion.list.selection = {
            preselect = true;
            auto_insert = false;
          };
        };
      };
      fzf-lua.enable = true;
      flash.enable = true;

      orgmode = {
        enable = true;
        settings = {
          org_agenda_files = [ "~/org/**/*" ];
          org_default_notes_file = "~/org/inbox.org";
          org_todo_keywords = [
            "TODO"
            "WAIT"
            "|"
            "DONE"
            "CANCEL"
          ];
          org_capture_templates = {
            t = {
              description = "Task";
              template = "* TODO %?\n  SCHEDULED: %t";
              target = "~/org/inbox.org";
            };
            n = {
              description = "Note";
              template = "* %?\n  %U";
              target = "~/org/notes.org";
            };
            j = {
              description = "Journal";
              template = "* %<%H:%M> %?";
              target = "~/org/journal.org";
              datetree = {
                tree_type = "day";
              };
            };
          };
        };
      };

      lsp = {
        enable = config.core.system.devLevel >= 1;
        servers =
          (lib.genAttrs [ "jsonls" "lua_ls" "nixd" "markdown_oxide" ] (_: {
            enable = config.core.system.devLevel >= 1;
          }))
          // (lib.genAttrs [ "bashls" "ts_ls" "pyright" "yamlls" "gopls" ] (_: {
            enable = config.core.system.devLevel >= 2;
          }))
          // {
            kotlin_lsp = {
              enable = config.core.system.devLevel >= 2;
              package = null;
              cmd = [
                "kotlin-lsp"
                "--stdio"
              ];
            };
            jdtls = {
              enable = config.core.system.devLevel >= 2;
              packageFallback = true;
            };
            dartls = {
              enable = config.core.system.devLevel >= 2;
              package = null;
            };
            sourcekit = {
              enable = config.core.system.devLevel >= 2;
              package = null;
            };
            roslyn_ls = {
              enable = config.core.system.devLevel >= 2;
              package = null;
            };
            rust_analyzer = {
              enable = config.core.system.devLevel >= 2;
              installCargo = false;
              installRustc = false;
            };
          };
        keymaps = {
          silent = true;
          lspBuf.K = "hover";
          diagnostic = {
            "<leader>cd" = "open_float";
            "[d" = "goto_prev";
            "]d" = "goto_next";
          };
          extra = [
            {
              mode = "n";
              key = "<leader>ca";
              action.__raw = "function() vim.lsp.buf.code_action() end";
              options.desc = "Code Action";
            }
            {
              mode = "n";
              key = "gd";
              action.__raw = "function() vim.lsp.buf.definition() end";
              options.desc = "Goto Definition";
            }
            {
              mode = "n";
              key = "grr";
              action.__raw = "function() vim.lsp.buf.references() end";
              options.desc = "References";
            }
            {
              mode = "n";
              key = "gri";
              action.__raw = "function() vim.lsp.buf.implementation() end";
              options.desc = "Goto Implementation";
            }
            {
              mode = "n";
              key = "grt";
              action.__raw = "function() vim.lsp.buf.type_definition() end";
              options.desc = "Goto Type Definition";
            }
          ];
        };
      };

      treesitter = {
        enable = true;
        settings = {
          highlight.enable = true;
          indent.enable = true;
        };
      };

      "treesitter-context".enable = true;

      "smear-cursor" = {
        enable = true;
        settings = {
          smear_insert_mode = true;
          stiffness = 0.8;
          trailing_stiffness = 0.6;
          stiffness_insert_mode = 0.7;
          trailing_stiffness_insert_mode = 0.7;
          damping = 0.95;
          damping_insert_mode = 0.95;
          distance_stop_animating = 0.5;
          hide_target_hack = false;
        };
      };

    }
    // (lib.genAttrs
      [
        "web-devicons"
        "gitsigns"
        "todo-comments"
        "trouble"
        "yazi"
      ]
      (_: {
        enable = true;
      })
    );
  };
}
