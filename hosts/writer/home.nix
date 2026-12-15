{ lib, pkgs, ... }:

{
  home.stateVersion = "26.11";

  xdg.configFile."kscreenlockerrc".text = ''
    [Daemon]
    Autolock=false
    LockOnResume=false
  '';

  # LibreOffice registers Bokmål as "nb", not the system locale "nb-NO".
  home.activation.libreOfficeLocale = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    profile="$HOME/.config/libreoffice/4/user/registrymodifications.xcu"
    if [ -f "$profile" ]; then
      ${pkgs.gnused}/bin/sed -i \
        '/<item oor:path="\/org.openoffice.Setup\/L10N"/s#<value>[^<]*</value>#<value>nb</value>#' \
        "$profile"
    fi
  '';
}
