{ config, lib, ... }:
lib.mkIf (config.androidVersion == 17) {
  source.dirs = {
    "system/core".patches = [
      ./platform_system_core_permissions.patch
    ];

    "build/make".patches = [
      ./0001-Readonly-source-fix.patch
    ];

    "external/avb".patches = [
      ./avbtool-set-perms.patch
    ];

    "build/soong".patches = [
      ./0001-soong-rust-prebuilt-panic.patch
    ];
  };

  # Use the published dist artifacts for Soong's OTA tools and target files.
  packageWithDist = true;
  otatoolsOutPath = "out/dist/otatools.zip";
}
