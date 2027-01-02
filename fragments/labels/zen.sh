zen|\
zenbrowser)
    name="Zen"
    type="dmg"
    blockingProcesses=( "zen" )
    appNewVersion=$(curl -fsIL -o /dev/null -w '%{url_effective}' "https://github.com/zen-browser/desktop/releases/latest" | sed -nE 's#.*/tag/([0-9.]+[a-z]*)$#\1#p')
    downloadURL="https://github.com/zen-browser/desktop/releases/latest/download/zen.macos-universal.dmg"
    archiveName="zen.macos-universal.dmg"
    expectedTeamID="9V5K9TP787"
    ;;
