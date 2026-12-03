{ pkgs, ... }:

{
  home.packages = [
    (pkgs.symlinkJoin {
      name = "obsidian";
      paths = [ pkgs.obsidian ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/obsidian \
          --add-flags "--password-store=gnome-libsecret"
      '';
    })
  ];
}
