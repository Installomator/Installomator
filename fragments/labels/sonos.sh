sonos|\
sonoss1)
    # credit: Erik Stam (@erikstam)
    name="Sonos S1 Controller"
    type="dmg"
    downloadURL=$(curl -fsIL -o /dev/null -w '%{url_effective}' "https://www.sonos.com/redir/controller_software_mac")
    appNewVersion=$(printf '%s\n' "$downloadURL" | sed -nE 's|.*/Sonos_([0-9]+[.][0-9]+)-([0-9]+)[.]dmg$|\1.\2|p')
    versionKey="CFBundleVersion"
    expectedTeamID="2G4LW83Q3E"
    ;;
