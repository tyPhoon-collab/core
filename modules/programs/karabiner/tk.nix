let
  common = {
    type = "basic";
    parameters = {
      "basic.simultaneous_threshold_milliseconds" = 50;
    };
    conditions = [
      {
        type = "input_source_if";
        input_sources = [
          {
            input_source_id = "^com\\.google\\.inputmethod\\.Japanese\\.base$";
            input_mode_id = "^com\\.apple\\.inputmethod\\.Japanese$";
          }
        ];
      }
      {
        type = "variable_unless";
        name = "tab_layer";
        value = 1;
      }
      {
        type = "variable_unless";
        name = "eisuu_layer";
        value = 1;
      }
      {
        type = "variable_unless";
        name = "kana_arrow_mode";
        value = 1;
      }
    ];
  };

  mkTk =
    {
      from,
      to,
      ...
    }:
    common
    // {
      from = {
        simultaneous = map (key_code: { inherit key_code; }) from;
        simultaneous_options = {
          key_up_when = "all";
        };
      };
      to = map (key_code: { inherit key_code; }) (to ++ [ "vk_none" ]);
    };
in
map mkTk [
  {
    desc = "o+e+i+u→io";
    from = [
      "f"
      "a"
      "s"
      "e"
    ];
    to = [
      "i"
      "o"
    ];
  }
  {
    desc = "d+s+n→desita";
    from = [
      "m"
      "l"
      "k"
    ];
    to = [
      "d"
      "e"
      "s"
      "i"
      "t"
      "a"
    ];
  }
  {
    desc = "m+s+t→masita";
    from = [
      "comma"
      "l"
      "j"
    ];
    to = [
      "m"
      "a"
      "s"
      "i"
      "t"
      "a"
    ];
  }
  {
    desc = "s+t+h→siteha";
    from = [
      "l"
      "j"
      "semicolon"
    ];
    to = [
      "s"
      "i"
      "t"
      "e"
      "h"
      "a"
    ];
  }
  {
    desc = "s+t+n→sita";
    from = [
      "l"
      "j"
      "k"
    ];
    to = [
      "s"
      "i"
      "t"
      "a"
    ];
  }
  {
    desc = "m+d+e→made";
    from = [
      "comma"
      "m"
      "a"
    ];
    to = [
      "m"
      "a"
      "d"
      "e"
    ];
  }
  {
    desc = "o+a+i→you";
    from = [
      "f"
      "d"
      "s"
    ];
    to = [
      "y"
      "o"
      "u"
    ];
  }
  {
    desc = "o+u+i→yuu";
    from = [
      "f"
      "e"
      "s"
    ];
    to = [
      "y"
      "u"
      "u"
    ];
  }
  {
    desc = "i+a+-→yau";
    from = [
      "s"
      "d"
      "g"
    ];
    to = [
      "y"
      "a"
      "u"
    ];
  }
  {
    desc = "i+a+v→yann";
    from = [
      "s"
      "d"
      "v"
    ];
    to = [
      "y"
      "a"
      "n"
      "n"
    ];
  }
  {
    desc = "i+u+v→yunn";
    from = [
      "s"
      "e"
      "v"
    ];
    to = [
      "y"
      "u"
      "n"
      "n"
    ];
  }
  {
    desc = "i+e+v→yenn";
    from = [
      "s"
      "a"
      "v"
    ];
    to = [
      "y"
      "e"
      "n"
      "n"
    ];
  }
  {
    desc = "i+o+v→yonn";
    from = [
      "s"
      "f"
      "v"
    ];
    to = [
      "y"
      "o"
      "n"
      "n"
    ];
  }
  {
    desc = "i+a+x→yaku";
    from = [
      "s"
      "d"
      "x"
    ];
    to = [
      "y"
      "a"
      "k"
      "u"
    ];
  }
  {
    desc = "i+u+x→yuku";
    from = [
      "s"
      "e"
      "x"
    ];
    to = [
      "y"
      "u"
      "k"
      "u"
    ];
  }
  {
    desc = "e+i+x→yeku";
    from = [
      "a"
      "s"
      "x"
    ];
    to = [
      "y"
      "e"
      "k"
      "u"
    ];
  }
  {
    desc = "i+o+x→yoku";
    from = [
      "s"
      "f"
      "x"
    ];
    to = [
      "y"
      "o"
      "k"
      "u"
    ];
  }
  {
    desc = "i+a+,→yatu";
    from = [
      "s"
      "d"
      "r"
    ];
    to = [
      "y"
      "a"
      "t"
      "u"
    ];
  }
  {
    desc = "i+u+,→yutu";
    from = [
      "s"
      "e"
      "r"
    ];
    to = [
      "y"
      "u"
      "t"
      "u"
    ];
  }
  {
    desc = "i+e+,→yetu";
    from = [
      "s"
      "a"
      "r"
    ];
    to = [
      "y"
      "e"
      "t"
      "u"
    ];
  }
  {
    desc = "i+o+,→yotu";
    from = [
      "s"
      "f"
      "r"
    ];
    to = [
      "y"
      "o"
      "t"
      "u"
    ];
  }
  {
    desc = "a+w+r→aru";
    from = [
      "d"
      "u"
      "i"
    ];
    to = [
      "a"
      "r"
      "u"
    ];
  }
  {
    desc = "w+r+s→ita";
    from = [
      "u"
      "i"
      "l"
    ];
    to = [
      "i"
      "t"
      "a"
    ];
  }
  {
    desc = "o+e+i→oi";
    from = [
      "f"
      "a"
      "s"
    ];
    to = [
      "o"
      "i"
    ];
  }
  {
    desc = "i+u+e→iu";
    from = [
      "s"
      "e"
      "a"
    ];
    to = [
      "i"
      "u"
    ];
  }
  {
    desc = "o+e+u→ie";
    from = [
      "f"
      "a"
      "e"
    ];
    to = [
      "i"
      "e"
    ];
  }
  {
    desc = "d+e+h→deha";
    from = [
      "m"
      "a"
      "semicolon"
    ];
    to = [
      "d"
      "e"
      "h"
      "a"
    ];
  }
  {
    desc = "d+s→desu";
    from = [
      "m"
      "l"
    ];
    to = [
      "d"
      "e"
      "s"
      "u"
    ];
  }
  {
    desc = "k+m→kamo";
    from = [
      "h"
      "comma"
    ];
    to = [
      "k"
      "a"
      "m"
      "o"
    ];
  }
  {
    desc = "k+r→kara";
    from = [
      "h"
      "i"
    ];
    to = [
      "k"
      "a"
      "r"
      "a"
    ];
  }
  {
    desc = "k+n→kana";
    from = [
      "h"
      "k"
    ];
    to = [
      "k"
      "a"
      "n"
      "a"
    ];
  }
  {
    desc = "k+t→koto";
    from = [
      "h"
      "j"
    ];
    to = [
      "k"
      "o"
      "t"
      "o"
    ];
  }
  {
    desc = "m+s→masu";
    from = [
      "comma"
      "l"
    ];
    to = [
      "m"
      "a"
      "s"
      "u"
    ];
  }
  {
    desc = "d+m→mono";
    from = [
      "m"
      "comma"
    ];
    to = [
      "m"
      "o"
      "n"
      "o"
    ];
  }
  {
    desc = "n+d→nado";
    from = [
      "k"
      "m"
    ];
    to = [
      "n"
      "a"
      "d"
      "o"
    ];
  }
  {
    desc = "n+h→niha";
    from = [
      "k"
      "semicolon"
    ];
    to = [
      "n"
      "i"
      "h"
      "a"
    ];
  }
  {
    desc = "n+s→naru";
    from = [
      "k"
      "l"
    ];
    to = [
      "n"
      "a"
      "r"
      "u"
    ];
  }
  {
    desc = "s+k→sika";
    from = [
      "l"
      "h"
    ];
    to = [
      "s"
      "i"
      "k"
      "a"
    ];
  }
  {
    desc = "s+t→site";
    from = [
      "l"
      "j"
    ];
    to = [
      "s"
      "i"
      "t"
      "e"
    ];
  }
  {
    desc = "s+r→suru";
    from = [
      "l"
      "i"
    ];
    to = [
      "s"
      "u"
      "r"
      "u"
    ];
  }
  {
    desc = "t+m→tame";
    from = [
      "j"
      "comma"
    ];
    to = [
      "t"
      "a"
      "m"
      "e"
    ];
  }
  {
    desc = "t+o+h→toha";
    from = [
      "j"
      "f"
      "semicolon"
    ];
    to = [
      "t"
      "o"
      "h"
      "a"
    ];
  }
  {
    desc = "a+c→aki";
    from = [
      "d"
      "c"
    ];
    to = [
      "a"
      "k"
      "i"
    ];
  }
  {
    desc = "a+x→aku";
    from = [
      "d"
      "x"
    ];
    to = [
      "a"
      "k"
      "u"
    ];
  }
  {
    desc = "a+v→ann";
    from = [
      "d"
      "v"
    ];
    to = [
      "a"
      "n"
      "n"
    ];
  }
  {
    desc = "a+l→ati";
    from = [
      "d"
      "w"
    ];
    to = [
      "a"
      "t"
      "i"
    ];
  }
  {
    desc = "a+,→atu";
    from = [
      "d"
      "r"
    ];
    to = [
      "a"
      "t"
      "u"
    ];
  }
  {
    desc = "e+c→eki";
    from = [
      "a"
      "c"
    ];
    to = [
      "e"
      "k"
      "i"
    ];
  }
  {
    desc = "e+x→eku";
    from = [
      "a"
      "x"
    ];
    to = [
      "e"
      "k"
      "u"
    ];
  }
  {
    desc = "e+v→enn";
    from = [
      "a"
      "v"
    ];
    to = [
      "e"
      "n"
      "n"
    ];
  }
  {
    desc = "e+l→eti";
    from = [
      "a"
      "w"
    ];
    to = [
      "e"
      "t"
      "i"
    ];
  }
  {
    desc = "e+,→etu";
    from = [
      "a"
      "r"
    ];
    to = [
      "e"
      "t"
      "u"
    ];
  }
  {
    desc = "i+c→iki";
    from = [
      "s"
      "c"
    ];
    to = [
      "i"
      "k"
      "i"
    ];
  }
  {
    desc = "i+x→iku";
    from = [
      "s"
      "x"
    ];
    to = [
      "i"
      "k"
      "u"
    ];
  }
  {
    desc = "i+l→iti";
    from = [
      "s"
      "w"
    ];
    to = [
      "i"
      "t"
      "i"
    ];
  }
  {
    desc = "i+,→itu";
    from = [
      "s"
      "r"
    ];
    to = [
      "i"
      "t"
      "u"
    ];
  }
  {
    desc = "i+v→inn";
    from = [
      "s"
      "v"
    ];
    to = [
      "i"
      "n"
      "n"
    ];
  }
  {
    desc = "o+c→oki";
    from = [
      "f"
      "c"
    ];
    to = [
      "o"
      "k"
      "i"
    ];
  }
  {
    desc = "o+x→oku";
    from = [
      "f"
      "x"
    ];
    to = [
      "o"
      "k"
      "u"
    ];
  }
  {
    desc = "o+v→onn";
    from = [
      "f"
      "v"
    ];
    to = [
      "o"
      "n"
      "n"
    ];
  }
  {
    desc = "o+l→oti";
    from = [
      "f"
      "w"
    ];
    to = [
      "o"
      "t"
      "i"
    ];
  }
  {
    desc = "o+,→otu";
    from = [
      "f"
      "r"
    ];
    to = [
      "o"
      "t"
      "u"
    ];
  }
  {
    desc = "u+c→uki";
    from = [
      "e"
      "c"
    ];
    to = [
      "u"
      "k"
      "i"
    ];
  }
  {
    desc = "u+x→uku";
    from = [
      "e"
      "x"
    ];
    to = [
      "u"
      "k"
      "u"
    ];
  }
  {
    desc = "u+v→unn";
    from = [
      "e"
      "v"
    ];
    to = [
      "u"
      "n"
      "n"
    ];
  }
  {
    desc = "u+l→uti";
    from = [
      "e"
      "w"
    ];
    to = [
      "u"
      "t"
      "i"
    ];
  }
  {
    desc = "u+,→utu";
    from = [
      "e"
      "r"
    ];
    to = [
      "u"
      "t"
      "u"
    ];
  }
  {
    desc = "i+a→ya";
    from = [
      "s"
      "d"
    ];
    to = [
      "y"
      "a"
    ];
  }
  {
    desc = "i+u→yu";
    from = [
      "s"
      "e"
    ];
    to = [
      "y"
      "u"
    ];
  }
  {
    desc = "i+e→ye";
    from = [
      "s"
      "a"
    ];
    to = [
      "y"
      "e"
    ];
  }
  {
    desc = "i+o→yo";
    from = [
      "s"
      "f"
    ];
    to = [
      "y"
      "o"
    ];
  }
  {
    desc = "a+e→ai";
    from = [
      "d"
      "a"
    ];
    to = [
      "a"
      "i"
    ];
  }
  {
    desc = "u+e→ui";
    from = [
      "e"
      "a"
    ];
    to = [
      "u"
      "i"
    ];
  }
  {
    desc = "o+e→ei";
    from = [
      "f"
      "a"
    ];
    to = [
      "e"
      "i"
    ];
  }
  {
    desc = "o+a→ou";
    from = [
      "f"
      "d"
    ];
    to = [
      "o"
      "u"
    ];
  }
  {
    desc = "u+o→uu";
    from = [
      "e"
      "f"
    ];
    to = [
      "u"
      "u"
    ];
  }
  {
    desc = "o+-→oo";
    from = [
      "f"
      "g"
    ];
    to = [
      "o"
      "o"
    ];
  }
  {
    desc = "i+-→ii";
    from = [
      "s"
      "g"
    ];
    to = [
      "i"
      "i"
    ];
  }
  {
    desc = "a+-→au";
    from = [
      "d"
      "g"
    ];
    to = [
      "a"
      "u"
    ];
  }
  {
    desc = "-+j→-nn";
    from = [
      "g"
      "period"
    ];
    to = [
      "hyphen"
      "n"
      "n"
    ];
  }
  {
    desc = "w+r→iru";
    from = [
      "u"
      "i"
    ];
    to = [
      "i"
      "r"
      "u"
    ];
  }
  {
    desc = "m+j→miru";
    from = [
      "comma"
      "period"
    ];
    to = [
      "m"
      "i"
      "r"
      "u"
    ];
  }
]
