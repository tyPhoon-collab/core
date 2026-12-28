let
  varCond = name: [
    {
      type = "variable_if";
      inherit name;
      value = 1;
    }
  ];

  mkLayer =
    {
      var,
      from,
      to,
      shift ? false,
    }:
    {
      type = "basic";
      from = {
        key_code = from;
        modifiers = {
          optional = [ "any" ];
        };
      };
      to = [
        (
          {
            key_code = to;
          }
          // (
            if shift then
              {
                modifiers = [ "left_shift" ];
              }
            else
              { }
          )
        )
      ];
      conditions = varCond var;
    };

  mkHoldLayer =
    {
      from,
      var,
      alone,
    }:
    {
      type = "basic";
      from = {
        key_code = from;
        modifiers = {
          optional = [ "any" ];
        };
      };
      to = [
        {
          set_variable = {
            name = var;
            value = 1;
          };
        }
      ];
      to_after_key_up = [
        {
          set_variable = {
            name = var;
            value = 0;
          };
        }
      ];
      to_if_alone = [ alone ];
    };

  eisuu = entry: mkLayer ({ var = "eisuu_layer"; } // entry);
  kana = entry: mkLayer ({ var = "kana_arrow_mode"; } // entry);
in
[
  # レイヤー同士の切替
  (eisuu {
    from = "japanese_kana";
    to = "japanese_eisuu";
  })
  (kana {
    from = "japanese_eisuu";
    to = "japanese_kana";
  })

  # 英数単押し: Sticky LCmd / 長押し: レイヤー
  (mkHoldLayer {
    from = "japanese_eisuu";
    var = "eisuu_layer";
    alone = {
      sticky_modifier = {
        left_command = "toggle";
      };
    };
  })
  # 英数 + Z: Backspace
  (eisuu {
    from = "z";
    to = "delete_or_backspace";
  })

  # かな単押し: Enter / 長押し: レイヤー
  (mkHoldLayer {
    from = "japanese_kana";
    var = "kana_arrow_mode";
    alone = {
      key_code = "return_or_enter";
    };
  })

  # かな + D/R/T/F: @ / [ / ] / \
  (kana {
    from = "d";
    to = "open_bracket";
  })
  (kana {
    from = "r";
    to = "close_bracket";
  })
  (kana {
    from = "t";
    to = "backslash";
  })
  (kana {
    from = "f";
    to = "international3";
  })

  # 英数 + Q-P: 記号
  (eisuu {
    from = "q";
    to = "1";
    shift = true;
  })
  (eisuu {
    from = "w";
    to = "2";
    shift = true;
  })
  (eisuu {
    from = "e";
    to = "3";
    shift = true;
  })
  (eisuu {
    from = "r";
    to = "4";
    shift = true;
  })
  (eisuu {
    from = "t";
    to = "5";
    shift = true;
  })
  (eisuu {
    from = "y";
    to = "6";
    shift = true;
  })
  (eisuu {
    from = "u";
    to = "7";
    shift = true;
  })
  (eisuu {
    from = "i";
    to = "8";
    shift = true;
  })
  (eisuu {
    from = "o";
    to = "9";
    shift = true;
  })
  (eisuu {
    from = "p";
    to = "0";
    shift = true;
  })

  # 英数 + A-;: 1-0
  (eisuu {
    from = "a";
    to = "1";
  })
  (eisuu {
    from = "s";
    to = "2";
  })
  (eisuu {
    from = "d";
    to = "3";
  })
  (eisuu {
    from = "f";
    to = "4";
  })
  (eisuu {
    from = "g";
    to = "5";
  })
  (eisuu {
    from = "h";
    to = "6";
  })
  (eisuu {
    from = "j";
    to = "7";
  })
  (eisuu {
    from = "k";
    to = "8";
  })
  (eisuu {
    from = "l";
    to = "9";
  })
  (eisuu {
    from = "semicolon";
    to = "0";
  })

  # 英数 + X/C/V/B: Del / , / . / :
  (eisuu {
    from = "x";
    to = "delete_forward";
  })
  (eisuu {
    from = "c";
    to = "comma";
  })
  (eisuu {
    from = "v";
    to = "period";
  })
  (eisuu {
    from = "b";
    to = "quote";
  })

  # かな + I/U: Tab / Shift+Tab
  (kana {
    from = "i";
    to = "tab";
  })
  (kana {
    from = "u";
    to = "tab";
    shift = true;
  })

  # かな + HJKL: 矢印
  (kana {
    from = "h";
    to = "left_arrow";
  })
  (kana {
    from = "j";
    to = "down_arrow";
  })
  (kana {
    from = "k";
    to = "up_arrow";
  })
  (kana {
    from = "l";
    to = "right_arrow";
  })

  # かな + V/B/N/M/,/.: ^ / ~ / / / ? / Enter
  (kana {
    from = "v";
    to = "equal_sign";
  })
  (kana {
    from = "b";
    to = "equal_sign";
    shift = true;
  })
  (kana {
    from = "n";
    to = "slash";
  })
  (kana {
    from = "m";
    to = "slash";
    shift = true;
  })
  (kana {
    from = "comma";
    to = "return_or_enter";
  })
  (kana {
    from = "period";
    to = "return_or_enter";
  })
]
