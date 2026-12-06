{ pkgs }:

let
  codex = pkgs.pnpmCli.override {
    name = "codex";
    npmPkgName = "@openai/codex";
  };
  claude = pkgs.pnpmCli.override {
    name = "claude";
    npmPkgName = "@anthropic-ai/claude-code";
  };
  openspec = pkgs.pnpmCli.override {
    name = "openspec";
    npmPkgName = "@fission-ai/openspec";
  };
in
pkgs.mkShell {
  buildInputs = [
    pkgs.nodejs
    pkgs.pnpm
    codex
    claude
    openspec
  ];
}
