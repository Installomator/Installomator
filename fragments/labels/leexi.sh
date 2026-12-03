leexi)
    name="Leexi"
    type="dmg"
    downloadURL="https://download.leexi.ai/desktop-releases/Leexi-Mac-latest.dmg"
    appNewVersion=$(curl -fsL "https://download.leexi.ai/desktop-releases/latest-mac.yml" | awk '/^version:/ { print $2; exit }')
    expectedTeamID="STC2S2H6T4"
    ;;
