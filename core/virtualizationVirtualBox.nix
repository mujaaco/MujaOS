{
  config,
  pkgs,
  lib,
  ...
}: {
  users.extraGroups.vboxusers.members = ["mujaxso"];

  virtualisation.virtualbox.host = {
    enable = true;
    enableExtensionPack = false; # USB 2/3, RDP, etc. (unfree license, compiles from source)
    enableKvm = false; # use KVM instead of VirtualBox's own kernel modules
    addNetworkInterface = false; # required to be false when enableKvm = true
  };
}
