_: {
  programs.nixvim.keymaps = [
    {
      mode = "n";
      key = "<leader>w";
      action = "<cmd>w<CR>";
      options.desc = "Save";
    }
    {
      mode = "n";
      key = "<leader>q";
      action = "<cmd>q<CR>";
      options.desc = "Quit";
    }
    {
      mode = "n";
      key = "<leader>d";
      action = "<cmd>bdelete<CR>";
      options.desc = "Delete Buffer";
    }
    {
      mode = "n";
      key = "<leader>D";
      action = "<cmd>bdelete!<CR>";
      options.desc = "Force Delete Buffer";
    }
    {
      mode = "n";
      key = "<leader>Q";
      action = "<cmd>qa!<CR>";
      options.desc = "Force Quit All";
    }
    {
      mode = "n";
      key = "U";
      action = "<C-r>";
      options.desc = "Redo";
    }
    {
      mode = "n";
      key = "<C-d>";
      action = "<C-d>zz";
      options.desc = "Scroll Down";
    }
    {
      mode = "n";
      key = "<C-u>";
      action = "<C-u>zz";
      options.desc = "Scroll Up";
    }
    {
      mode = "n";
      key = "n";
      action.__raw = ''
        function()
          vim.cmd.normal({ "n", bang = true })
          vim.cmd.normal({ "zz", bang = true })
          vim.cmd.normal({ "zv", bang = true })
        end
      '';
      options.desc = "Next Search Result";
    }
    {
      mode = "n";
      key = "N";
      action.__raw = ''
        function()
          vim.cmd.normal({ "N", bang = true })
          vim.cmd.normal({ "zz", bang = true })
          vim.cmd.normal({ "zv", bang = true })
        end
      '';
      options.desc = "Prev Search Result";
    }
    {
      mode = "n";
      key = "J";
      action = "mzJ`z";
      options.desc = "Join Lines";
    }
    {
      mode = "x";
      key = "J";
      action = ":move '>+1<CR>gv=gv";
      options.desc = "Move Selection Down";
    }
    {
      mode = "x";
      key = "K";
      action = ":move '<-2<CR>gv=gv";
      options.desc = "Move Selection Up";
    }
    {
      mode = "n";
      key = "Q";
      action = "<nop>";
      options.desc = "Disable Ex Mode";
    }
    {
      mode = "i";
      key = "tn";
      action = "<Esc>";
      options.desc = "Exit Insert Mode";
    }
    {
      mode = "n";
      key = "<A-j>";
      action = "<cmd>move .+1<CR>==";
      options.desc = "Move Line Down";
    }
    {
      mode = "n";
      key = "<A-k>";
      action = "<cmd>move .-2<CR>==";
      options.desc = "Move Line Up";
    }
    {
      mode = "i";
      key = "<A-j>";
      action = "<Esc><cmd>move .+1<CR>==gi";
      options.desc = "Move Line Down";
    }
    {
      mode = "i";
      key = "<A-k>";
      action = "<Esc><cmd>move .-2<CR>==gi";
      options.desc = "Move Line Up";
    }
    {
      mode = "t";
      key = "tn";
      action = "<C-\\><C-n>";
      options.desc = "Exit Terminal Mode";
    }
    {
      mode = "n";
      key = "<leader>e";
      action.__raw = "function() vim.cmd('Neotree toggle') end";
      options.desc = "Explorer";
    }
    {
      mode = "n";
      key = "<leader>E";
      action.__raw = "function() vim.cmd('Neotree reveal') end";
      options.desc = "Explorer Reveal";
    }
    {
      mode = "n";
      key = "<leader>ff";
      action.__raw = "function() require('fzf-lua').files({ hidden = true, no_ignore = true }) end";
      options.desc = "Find Files";
    }
    {
      mode = "n";
      key = "<leader>,";
      action.__raw = "function() require('fzf-lua').buffers() end";
      options.desc = "Find Buffers";
    }
    {
      mode = "n";
      key = "<leader>fh";
      action.__raw = "function() require('fzf-lua').helptags() end";
      options.desc = "Help Tags";
    }
    {
      mode = "n";
      key = "<leader>k";
      action.__raw = "function() require('fzf-lua').builtin() end";
      options.desc = "Fzf Commands";
    }
    {
      mode = "n";
      key = "<leader><leader>";
      action.__raw = "function() require('fzf-lua').files() end";
      options.desc = "Find Files";
    }
    {
      mode = "n";
      key = "<leader>/";
      action.__raw = "function() require('fzf-lua').live_grep() end";
      options.desc = "Live Grep";
    }
    {
      mode = "n";
      key = "<leader>un";
      action.__raw = "function() MiniNotify.show_history() end";
      options.desc = "Notification History";
    }
    {
      mode = "n";
      key = "<leader>uw";
      action.__raw = "function() vim.opt.wrap = not vim.opt.wrap:get() end";
      options.desc = "Toggle Wrap";
    }
    {
      mode = "n";
      key = "<leader>uc";
      action = "<cmd>TSContext toggle<CR>";
      options.desc = "Toggle Treesitter Context";
    }
    {
      mode = "n";
      key = "<leader>ul";
      action.__raw = "function() vim.opt.relativenumber = not vim.opt.relativenumber:get() end";
      options.desc = "Toggle Relative Line Number";
    }
    {
      mode = "n";
      key = "<leader>t";
      action.__raw = ''
        function()
          vim.cmd("botright split | resize 15")
          vim.cmd("terminal")
          vim.cmd("startinsert")
        end
      '';
      options.desc = "Open Terminal";
    }
    {
      mode = "t";
      key = "<A-Esc>";
      action = "<C-\\><C-n>";
      options.desc = "Exit Terminal Mode";
    }
    {
      mode = "n";
      key = "<S-h>";
      action = "<cmd>bprevious<CR>";
      options.desc = "Prev Buffer";
    }
    {
      mode = "n";
      key = "<S-l>";
      action = "<cmd>bnext<CR>";
      options.desc = "Next Buffer";
    }
    {
      mode = [
        "n"
        "x"
        "o"
      ];
      key = "s";
      action.__raw = "function() require('flash').jump() end";
      options.desc = "Flash";
    }
    {
      mode = [
        "n"
        "x"
        "o"
      ];
      key = "S";
      action.__raw = "function() require('flash').treesitter() end";
      options.desc = "Flash Treesitter";
    }
    {
      mode = "o";
      key = "r";
      action.__raw = "function() require('flash').remote() end";
      options.desc = "Remote Flash";
    }
    {
      mode = [
        "o"
        "x"
      ];
      key = "R";
      action.__raw = "function() require('flash').treesitter_search() end";
      options.desc = "Treesitter Search";
    }
    {
      mode = "n";
      key = "<leader>sw";
      action.__raw = "function() require('fzf-lua').grep_cword() end";
      options.desc = "Search Current Word";
    }
    {
      mode = "x";
      key = "<leader>sw";
      action.__raw = "function() require('fzf-lua').grep_visual() end";
      options.desc = "Search Selection";
    }
    {
      mode = "n";
      key = "<leader>st";
      action.__raw = "function() require('fzf-lua').grep({ search = 'TODO|FIXME|HACK|NOTE|WARN' }) end";
      options.desc = "Todo Comments";
    }
    {
      mode = "n";
      key = "<leader>sd";
      action.__raw = "function() vim.diagnostic.setqflist({ open = true }) end";
      options.desc = "Diagnostics";
    }
    {
      mode = "n";
      key = "<leader>sD";
      action.__raw = "function() vim.diagnostic.setloclist({ open = true }) end";
      options.desc = "Buffer Diagnostics";
    }
    {
      mode = "n";
      key = "<leader>xx";
      action = "<cmd>Trouble diagnostics toggle<CR>";
      options.desc = "Diagnostics";
    }
    {
      mode = "n";
      key = "<leader>xX";
      action = "<cmd>Trouble diagnostics toggle filter.buf=0<CR>";
      options.desc = "Buffer Diagnostics";
    }
    {
      mode = "n";
      key = "<leader>g";
      action.__raw = ''function() core_open_terminal_tab("lazygit", "lazygit") end'';
      options.desc = "Lazygit";
    }
    {
      mode = "n";
      key = "<leader>H";
      action.__raw = ''function() core_open_terminal_tab("leaf-diff", "leaf diff") end'';
      options.desc = "Leaf Diff Review";
    }
    {
      mode = "n";
      key = "<leader>p";
      action.__raw = ''
        function()
          local buf = vim.api.nvim_get_current_buf()
          local path = vim.api.nvim_buf_get_name(buf)
          if path == "" then
            vim.notify("Preview requires a named buffer", vim.log.levels.WARN)
            return
          end

          local ft = vim.bo[buf].filetype
          path = vim.uv.fs_realpath(path) or vim.fn.fnamemodify(path, ":p")

          if ft == "markdown" then
            core_open_terminal_tab("leaf:" .. path, { "leaf", "open", path })
          elseif ft == "html" then
            local den = vim.fn.executable("den") == 1 and "den" or "/Applications/Den Browser.app/Contents/MacOS/den"
            if vim.fn.executable(den) ~= 1 then
              vim.notify("den CLI not found", vim.log.levels.ERROR)
              return
            end
            vim.system({ den, "board", "web", "new", vim.uri_from_fname(path), "--focus" }, { text = true }, function(res)
              if res.code ~= 0 then
                vim.schedule(function()
                  vim.notify("Den preview failed: " .. (res.stderr ~= "" and res.stderr or ("exit " .. res.code)), vim.log.levels.ERROR)
                end)
              end
            end)
          else
            vim.notify("Preview is available for Markdown or HTML buffers", vim.log.levels.WARN)
          end
        end
      '';
      options.desc = "Preview (Leaf / Den)";
    }
    {
      mode = "n";
      key = "]c";
      action.__raw = ''
        function()
          if vim.wo.diff then
            vim.cmd.normal({ "]c", bang = true })
          else
            require("gitsigns").nav_hunk("next", { target = "all" })
          end
        end
      '';
      options.desc = "Next Hunk";
    }
    {
      mode = "n";
      key = "[c";
      action.__raw = ''
        function()
          if vim.wo.diff then
            vim.cmd.normal({ "[c", bang = true })
          else
            require("gitsigns").nav_hunk("prev", { target = "all" })
          end
        end
      '';
      options.desc = "Prev Hunk";
    }
    {
      mode = "n";
      key = "<leader>hQ";
      action.__raw = "function() require(\"gitsigns\").setqflist(\"all\") end";
      options.desc = "All Hunks to Quickfix";
    }
    {
      mode = "n";
      key = "<leader>hs";
      action.__raw = "function() require(\"gitsigns\").stage_hunk() end";
      options.desc = "Stage Hunk";
    }
    {
      mode = "n";
      key = "<leader>hr";
      action.__raw = "function() require(\"gitsigns\").reset_hunk() end";
      options.desc = "Reset Hunk";
    }
    {
      mode = "n";
      key = "<leader>hp";
      action.__raw = "function() require(\"gitsigns\").preview_hunk() end";
      options.desc = "Preview Hunk";
    }
    {
      mode = "n";
      key = "<leader>hi";
      action.__raw = "function() require(\"gitsigns\").preview_hunk_inline() end";
      options.desc = "Preview Hunk Inline";
    }
    {
      mode = "n";
      key = "<leader>hb";
      action.__raw = "function() require(\"gitsigns\").blame_line() end";
      options.desc = "Blame Line";
    }
    {
      mode = "n";
      key = "<leader>y";
      action = "<cmd>Yazi<cr>";
      options.desc = "Yazi at File";
    }
    {
      mode = "n";
      key = "<leader>n";
      action = "<cmd>Yazi toggle<cr>";
      options.desc = "Resume Yazi";
    }
    {
      mode = "n";
      key = "<leader>oa";
      action = "<cmd>lua require('orgmode').action('agenda.prompt')<CR>";
      options.desc = "Org Agenda";
    }
    {
      mode = "n";
      key = "<leader>oc";
      action = "<cmd>lua require('orgmode').action('capture.prompt')<CR>";
      options.desc = "Org Capture";
    }
  ];
}
