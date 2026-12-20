simdesktop)
    name="Sim"
    type="pkg"
    appNewVersion=$(curl -fsL "https://www.sim.ai/api/desktop/update/latest-mac.yml" | awk -F': ' '/^version:/{print $2; exit}')
    downloadURL="https://github.com/simstudioai/sim/releases/download/v${appNewVersion}/Sim-${appNewVersion}-universal.pkg"
    expectedTeamID="6WS3G9X5U5"
    ;;
