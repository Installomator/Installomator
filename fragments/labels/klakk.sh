klakk)
    name="Klakk"
    type="dmg"
    klakkJSON=$(/usr/bin/curl --disable -fsS --max-time 20 --proto '=https' "https://tryklakk.com/api/desktop-release.json") || klakkJSON=""
    appNewVersion=$(getJSONValue "$klakkJSON" "mac.build" 2>/dev/null)
    downloadURL=""
    [[ "$appNewVersion" =~ '^[1-9][0-9]*$' ]] && downloadURL="https://tryklakk.com/download/klakk.dmg"
    expectedTeamID="6FGN2P96JJ"
    versionKey="CFBundleVersion"
    ;;
