{ pkgs, ... }:
{
  services.jellyfin = {
    enable = true;
    openFirewall = true;
  };

  # jellyfin-web#8532: Home crashes when .skinHeader is null. Drop once merged upstream.
  nixpkgs.overlays = [
    (final: prev: {
      jellyfin-web = prev.jellyfin-web.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [
          (final.fetchpatch2 {
            url = "https://github.com/jellyfin/jellyfin-web/commit/34f4fa2961222ecf9409a96d6ef72e21bb5f2d90.patch";
            excludes = [ "src/apps/modern/home.test.tsx" ];
            hash = "sha256-bxBEu93ZwNB3DwpA8uef4NdBK5nTcUq3xJ3DG1w75gQ=";
          })
        ];
      });
    })
  ];

  systemd.services.jellyfin.environment.LIBVA_DRIVER_NAME = "iHD";
  fonts.packages = [ pkgs.noto-fonts-cjk-sans ];
}
