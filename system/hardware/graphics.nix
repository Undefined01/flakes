{ config, lib, ... }:

{
  config = {
    hardware.graphics.enable = lib.mkForce config.custom.system.stacks.hardware.graphics.enable;
  };
}
