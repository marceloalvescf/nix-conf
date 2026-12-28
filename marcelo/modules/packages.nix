{
  inputs,
  pkgs,
  ...
}:

let
  llmAgents = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};

  # Upstream wraps the CLI with --set AGENT_BROWSER_EXECUTABLE_PATH pointing at
  # the Chromium from llm-agents' own nixpkgs pin, which lags stable (it warns
  # about missing CVE fixes) and duplicates ours; the --executable-path flag
  # does not override that. Build against our nixpkgs Chromium instead.
  agent-browser = llmAgents.agent-browser.override { inherit (pkgs) chromium; };

in
{
  xdg.configFile."herdr-core/config.toml".text = ''
    shell = ["${pkgs.fish}/bin/fish"]
  '';

  # agent-browser's discovery skill for Codex, taken from the package so
  # it always matches the installed CLI (it defers to `agent-browser skills get`).
  home.file.".codex/skills/agent-browser".source =
    "${agent-browser}/share/agent-browser/skills/agent-browser";

  home.packages =
    with pkgs;
    [
      age
      amdgpu_top
      ansible
      arch-install-scripts
      aria2
      bisq2
      bruno
      bun
      cdrtools
      docker-compose
      eza
      fastfetch
      gh
      htop
      jq
      libxslt
      mcfly
      nil
      nixd
      nixfmt
      nodejs
      nvd
      pciutils
      pyenv
      sops
      ssh-to-age
      telegram-desktop
      terraform
      vlc
      wget
      wl-clipboard
    ]
    ++ [
      # AI related packages from llm-agents overlay
      agent-browser
      llmAgents.codex
      llmAgents.herdr-app
    ];
}
