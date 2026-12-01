{
  lib,
  buildLinux,
  fetchgit,
  linux_6_6,
  ...
}:
buildLinux {
  version = "6.6.0-phytium";
  modDirVersion = "6.6.0";

  src = fetchgit {
    url = "https://gitee.com/phytium_opensource/linux.git";
    tag = "Phytium-6.6.0";
    hash = "sha256-6u9VQdmKUrUOmE+K1z38pDwKmmb0LiUA7LeCl7oJmGw=";
  };

  kernelPatches = linux_6_6.kernelPatches ++ [
    {
      name = "libbpf-fix-discarded-qualifiers-under-c23";
      patch = ../patches/kernel/6.6/libbpf-fix-discarded-qualifiers-under-c23.patch;
    }
    {
      name = "tools-linux-types-add-128-bit-integer-types";
      patch = ../patches/kernel/6.6/tools-linux-types-add-128-bit-integer-types.patch;
    }
  ];

  structuredExtraConfig = with lib.kernel; {
    DRM_AST = yes;
  };

  extraMeta.platforms = [ "aarch64-linux" ];
}
