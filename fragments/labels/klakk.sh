klakk)
    name="Klakk"
    type="dmg"
    klakkJSON=$(/usr/bin/curl --disable -fsS --max-time 20 --proto '=https' "https://tryklakk.com/api/desktop-release.json") || klakkJSON=""
    downloadURL=$(getJSONValue "$klakkJSON" "mac.download_url" 2>/dev/null)
    appNewVersion=$(getJSONValue "$klakkJSON" "mac.build" 2>/dev/null)
    if [[ "$downloadURL" != "https://tryklakk.com/download/klakk.dmg" || ! "$appNewVersion" =~ '^[1-9][0-9]*$' ]]; then
        downloadURL=""
        appNewVersion=""
    fi
    expectedTeamID="6FGN2P96JJ"
    versionKey="CFBundleVersion"
    ;;
