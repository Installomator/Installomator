examplify)
    name="Examplify"
    type="pkgInDmg"
    appNewVersion=$(curl -fsI "https://releases.examsoft.com/Examplify/Examplify_LATEST_mac.dmg" | grep -i '^location:' | sed -E 's|.*/Examplify/([0-9.]+)/.*|\1|' | tr -d '[:space:]')
    if [[ $(arch) == "arm64" ]]; then
        downloadURL="https://releases.examsoft.com/Examplify/${appNewVersion}/Examplify_${appNewVersion}-arm64.dmg"
    else
        downloadURL="https://releases.examsoft.com/Examplify/${appNewVersion}/Examplify_${appNewVersion}.dmg"
    fi
    expectedTeamID="5P9D4ESR3W"
    blockingProcesses=("Examplify")
    ;;
