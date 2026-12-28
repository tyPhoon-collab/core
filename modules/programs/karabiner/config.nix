let
  base = builtins.fromJSON (builtins.readFile ../../../files/karabiner/base.json);
  tkManipulators = import ./tk.nix;
  oonishiManipulators = import ./oonishi.nix;
  layerManipulators = import ./layers.nix;
  tabManipulators = import ./tab.nix;

  patchRule =
    rule:
    let
      desc = rule.description or null;
    in
    if desc == "TK音直入力法" then
      rule // { manipulators = tkManipulators; }
    else if desc == "大西配列" then
      rule // { manipulators = oonishiManipulators; }
    else if desc == "英数/かなレイヤー" then
      rule // { manipulators = layerManipulators; }
    else if desc == "Tabレイヤー" then
      rule // { manipulators = tabManipulators; }
    else
      rule;

  patchProfile =
    profile:
    if profile ? complex_modifications then
      profile
      // {
        complex_modifications = profile.complex_modifications // {
          rules = map patchRule profile.complex_modifications.rules;
        };
      }
    else
      profile;
in
base
// {
  profiles = map patchProfile base.profiles;
}
