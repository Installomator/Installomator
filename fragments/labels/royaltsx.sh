royaltsx)
    name="Royal TSX"
    type="dmg"
    sparkleData=$(curl -fsL "https://royaltsx.royalapps.com/app/updates")
    downloadURL=$(echo "$sparkleData" | grep -o 'enclosure url="[^"]*"' | head -1 | cut -d '"' -f 2)
    appNewVersion=$(echo "$sparkleData" | sed -nE 's/.*<sparkle:shortVersionString>([^<]+)<\/sparkle:shortVersionString>.*/\1/p' | head -1)
    expectedTeamID="VXP8K9EDP6"
    ;;
