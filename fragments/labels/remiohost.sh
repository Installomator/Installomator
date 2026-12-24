remiohost)
    name="Remio Host"
    type="pkg"
    appNewVersion=$(curl -fs "https://raw.githubusercontent.com/remioapp/releases/main/appcast.xml" | xpath 'string(//rss/channel/item[1]/*[local-name()="shortVersionString"])' 2>/dev/null)
    downloadURL="https://github.com/remioapp/releases/releases/download/v${appNewVersion}/Remio-Host-${appNewVersion}-mac.pkg"
    expectedTeamID="7LK5U3KGAC"
    ;;
