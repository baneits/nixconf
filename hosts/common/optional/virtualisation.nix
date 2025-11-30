{
  # programs.virt-manager.enable = true;

  #  users.groups.libvirtd.members = ["basti1"];

  # virtualisation = {
  #   libvirtd = {
  #     enable = true;
  #   };
  #   spiceUSBRedirection.enable = true;
  # };

  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.guest.enable = true;
  users.extraGroups.vboxusers.members = ["basti1"];
}
