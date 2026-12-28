let
  mkApp =
    {
      from,
      app,
    }:
    {
      type = "basic";
      from = {
        key_code = from;
      };
      to = [
        {
          software_function = {
            open_application = {
              bundle_identifier = app;
            };
          };
        }
      ];
      conditions = [
        {
          type = "variable_if";
          name = "tab_layer";
          value = 1;
        }
      ];
    };
in
[
  # Tab単押し: Tab / 長押し: レイヤー
  {
    type = "basic";
    from = {
      key_code = "tab";
    };
    to = [
      {
        set_variable = {
          name = "tab_layer";
          value = 1;
        };
      }
    ];
    to_after_key_up = [
      {
        set_variable = {
          name = "tab_layer";
          value = 0;
        };
      }
    ];
    to_if_alone = [
      {
        key_code = "tab";
      }
    ];
  }
  # T: Ghostty
  (mkApp {
    from = "j";
    app = "com.mitchellh.ghostty";
  })
  # B: Zen Browser
  (mkApp {
    from = "slash";
    app = "app.zen-browser.zen";
  })
  # S: Slack
  (mkApp {
    from = "l";
    app = "com.tinyspeck.slackmacgap";
  })
  # E: Finder
  (mkApp {
    from = "a";
    app = "com.apple.finder";
  })
  # D: Discord
  (mkApp {
    from = "m";
    app = "com.hnc.Discord";
  })
  # W: Den
  (mkApp {
    from = "u";
    app = "dev.nekonata.denbrowser";
  })
  # O: Obsidian
  (mkApp {
    from = "f";
    app = "md.obsidian";
  })
]
