{ pkgs, ... }:

{
  boot.kernelPackages = pkgs.linuxPackages_6_18;

  # enable REISUB
  boot.kernel.sysctl."kernel.sysrq" = 1;
}
