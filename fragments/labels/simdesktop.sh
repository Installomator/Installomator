simdesktop)
    name="Sim"
    type="pkg"
    downloadURL="https://www.sim.ai/api/desktop/update/download?format=pkg"
    appNewVersion=$(curl -fsL "https://www.sim.ai/api/desktop/update/latest-mac.yml" | awk -F': ' '/^version:/{print $2; exit}')
    expectedTeamID="6WS3G9X5U5"
    ;;
