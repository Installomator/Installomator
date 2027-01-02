tableaureader)
    name="Tableau Reader"
    type="pkgInDmg"
    if [[ $(arch) == "arm64" ]]; then
        tableauReaderURL="https://www.tableau.com/downloads/reader/mac-arm64"
        tableauReaderArch=" (Apple silicon)"
    elif [[ $(arch) == "i386" ]]; then
        tableauReaderURL="https://www.tableau.com/downloads/reader/mac"
        tableauReaderArch=""
    fi
    downloadURL=$(curl -fsIL -o /dev/null -w '%{url_effective}' "$tableauReaderURL")
    appNewVersion=${$(echo "$downloadURL" | sed -nE 's/.*TableauReader-([0-9]+-[0-9]+-[0-9]+).*/\1/p')//-/.}
    appName="Tableau Reader${tableauReaderArch} ${appNewVersion%.*}.app"
    expectedTeamID="QJ4XPRK37C"
    ;;
