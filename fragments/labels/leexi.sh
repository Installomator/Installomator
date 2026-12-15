leexi)
    name="Leexi"
    type="dmg"
    leexiReleaseInfo=$(curl -fsL "https://download.leexi.ai/desktop-releases/latest-mac.yml")
    appNewVersion=$(echo "$leexiReleaseInfo" | awk -F': ' '/^version:/ { print $2; exit }')
    downloadURL="https://download.leexi.ai/desktop-releases/$(echo "$leexiReleaseInfo" | awk -F': ' '/^[[:space:]]+- url: .*\.dmg$/ { print $2; exit }')"
    expectedTeamID="STC2S2H6T4"
    ;;
