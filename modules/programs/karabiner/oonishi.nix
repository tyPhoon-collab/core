let
  mapping = {
    a = "e";
    b = "semicolon";
    d = "a";
    e = "u";
    f = "o";
    g = "hyphen";
    h = "k";
    i = "r";
    j = "t";
    k = "n";
    l = "s";
    m = "d";
    n = "g";
    o = "y";
    r = "comma";
    s = "i";
    t = "period";
    u = "w";
    w = "l";
    y = "f";
    comma = "m";
    period = "j";
    semicolon = "h";
    slash = "b";
    hyphen = "slash";
  };

  mkRemap = from: to: {
    type = "basic";
    from = {
      key_code = from;
      modifiers = {
        optional = [ "any" ];
      };
    };
    to = [
      {
        key_code = to;
      }
    ];
  };
in
map (from: mkRemap from mapping.${from}) (builtins.attrNames mapping)
