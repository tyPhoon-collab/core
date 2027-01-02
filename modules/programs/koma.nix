{
  koma,
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [ koma.homeModules.koma ];

  config = lib.mkIf (pkgs.stdenv.hostPlatform.isDarwin && config.core.system.desktop) {
    programs.koma = {
      enable = true;
      settings = {
        layout = {
          center_focused = "on-overflow";
          gap = 4;
        };
        aliases = {
          zmx = ":terminal ~ zmx attach {}";
          zmx-new = ":terminal ~ zmx attach {profile_id}-{sheet_id}-{koma_id}";
          x = ":zmx {}";
          y = ":terminal yazi";
          ge = "https://gemini.google.com/app";
          m = "https://mail.google.com/mail/u/0/#inbox";
          ch = "https://chatgpt.com";
          gh = "https://github.com";
          cal = "https://calendar.google.com";
          ns = ":run koma sheet new --focus '{}'";
          copy-urls = ":run koma list --json | jq -r '.komas[].url // empty' | pbcopy";
          resize-all = ":run koma resize --all --width {}";
        };
        keybindings.global = {
          "alt+left" = "focus_prev_koma";
          "alt+right" = "focus_next_koma";
          "alt+up" = "prev_sheet";
          "alt+down" = "next_sheet";
          "alt+shift+left" = "move_prev_koma";
          "alt+shift+right" = "move_next_koma";
          "alt+shift+up" = "move_prev_sheet";
          "alt+shift+down" = "move_next_sheet";
          "cmd+d" = "duplicate_koma";
          "cmd+s" = "toggle_sheet_menu";
          "cmd+shift+t" = ":zmx-new";
        };
        terminal = {
          session_prefixes = [ "zmx attach " ];
          session_list_command = "zmx list --short";
        };
      };
    };
  };
}
