{
  lib,
  isLinux,
  isDarwin,
  ...
}:

{
  imports = [
    ./base
    ./commandline
  ]
  ++ lib.optionals isLinux [
    ./hardware
    ./impermanence
  ]
  ++ lib.optionals isDarwin [
    ./homebrew
  ];
}
