# Run all Karabiner checks
check: lint check-simultaneous

# Lint all Karabiner complex modifications
[no-cd]
lint:
    @tmp="$(mktemp)"; trap 'rm -f "$tmp"' EXIT; \
    XDG_CACHE_HOME=/private/tmp/codex-nix-cache nix-instantiate --eval --strict --json modules/programs/karabiner/config.nix > "$tmp"; \
    jq empty "$tmp"; \
    if command -v karabiner_cli >/dev/null 2>&1; then \
      jq '{title: "check", rules: [.profiles[].complex_modifications.rules[]?]}' "$tmp" | karabiner_cli --lint-complex-modifications /dev/stdin; \
    else \
      echo "karabiner_cli not found; skipped complex modifications lint"; \
    fi

# Check for duplicate simultaneous chords across all rules
[no-cd]
check-simultaneous:
    @XDG_CACHE_HOME=/private/tmp/codex-nix-cache nix-instantiate --eval --strict --json modules/programs/karabiner/config.nix | \
    jq -e '[.profiles[].complex_modifications.rules[]?.manipulators[]? | select(.from.simultaneous) | {keys: (.from.simultaneous | map(.key_code) | sort | join("+")), cond: (.conditions // [])}] | length == (unique | length)' >/dev/null
