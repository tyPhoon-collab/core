{
  config,
  lib,
  pkgs,
  ...
}:
let
  logFile = "/var/log/core-nh-clean.log";
  primaryUser = lib.optionalString (config.system.primaryUser != null) config.system.primaryUser;
in
lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
  launchd.daemons.core-nh-clean = {
    script = ''
      notify() {
        [ -n "${primaryUser}" ] || return 0
        uid=$(/usr/bin/id -u "${primaryUser}" 2>/dev/null) || return 0
        /bin/launchctl asuser "$uid" /usr/bin/sudo -u "${primaryUser}" \
          /usr/bin/osascript -e "display notification \"$2\" with title \"$1\"" \
          >/dev/null 2>&1 || true
      }

      start_ts=$(/bin/date +%s)

      set +e
      ${lib.getExe pkgs.nh} clean profile --keep-since 7d --keep 10 --elevation-strategy none /nix/var/nix/profiles/system
      status=$?
      set -e

      if [ "$status" -ne 0 ]; then
        notify "nh-clean 失敗" "終了コード: $status（${logFile} を確認）"
        exit "$status"
      fi

      elapsed=$(( $(/bin/date +%s) - start_ts ))
      mins=$(( elapsed / 60 ))
      secs=$(( elapsed % 60 ))
      notify "nh-clean 完了" "所要時間: ''${mins}分''${secs}秒"
    '';
    serviceConfig = {
      EnvironmentVariables.PATH = "/nix/var/nix/profiles/default/bin:/usr/bin:/bin";
      StartCalendarInterval = [
        {
          Weekday = 1;
          Hour = 0;
          Minute = 30;
        }
      ];
      StandardOutPath = logFile;
      StandardErrorPath = logFile;
      ProcessType = "Background";
      LowPriorityIO = true;
    };
  };
}
