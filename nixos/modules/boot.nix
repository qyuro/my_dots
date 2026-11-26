{
  # boot.kernelParams = [ "amdgpu.dc=1" ];
  # boot.initrd.systemd.enable = true;
  # boot.initrd.prepend = [ "${./acpi_override.cpio}" ];
  # boot.loader.systemd-boot.enable = true;
  boot.loader.limine = {
    enable = true;
    extraEntries = ''
      /Windows 11
        protocol: efi
        path: boot():/EFI/Microsoft/Boot/bootmgfw.efi
    '';
  };
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelParams = [
    "ttm.pages_limit=6815744"
  ];
}
