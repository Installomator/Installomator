camswitch)
    name="CamSwitch"
    type="dmg"
    camswitchJSON=$(curl -fsSL "https://camswitch.app/version.json")
    camswitchRelease=$(getJSONValue "$camswitchJSON" "version")
    appNewVersion=$(getJSONValue "$camswitchJSON" "build")
    if [[ "$camswitchRelease" =~ ^[0-9]+(\.[0-9]+)+$ && "$appNewVersion" =~ ^[0-9]+$ ]]; then
        downloadURL="https://download.camswitch.app/CamSwitch-${camswitchRelease}-${appNewVersion}.dmg"
    fi
    versionKey="CFBundleVersion"
    expectedTeamID="926HFM8MTF"
    ;;
