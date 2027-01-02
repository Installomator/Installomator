examplify)
    name="Examplify"
    type="pkgInDmg"
    if [[ $(arch) == "arm64" ]]; then
        downloadURL=$(curl -fsIL -o /dev/null -w '%{url_effective}' "https://releases.examsoft.com/Examplify/Examplify_LATEST-arm64.dmg")
    else
        downloadURL=$(curl -fsIL -o /dev/null -w '%{url_effective}' "https://releases.examsoft.com/Examplify/Examplify_LATEST_mac.dmg")
    fi
    appNewVersion=$(echo "${downloadURL}" | sed -nE 's|.*/Examplify/([0-9.]+)/.*|\1|p')
    expectedTeamID="5P9D4ESR3W"
    ;;
