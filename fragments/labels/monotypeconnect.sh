monotypeconnect|\
extensisconnect|\
connectfonts)
    name="Monotype Connect"
    type="dmg"
    downloadURL="https://links.extensis.com/extensis_connect/ec_latest?language=en&platform=mac"
    appNewVersion=$(curl -fs -o /dev/null -w '%{redirect_url}' "$downloadURL" | sed -nE 's|.*/ExtensisConnect-M-([0-9]+)-([0-9]+)-([0-9]+)\.dmg.*|\1.\2.\3|p')
    expectedTeamID="J6MMHGD9D6"
    ;;
