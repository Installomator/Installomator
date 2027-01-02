zen|\
zenbrowser)
    name="Zen"
    type="dmg"
    blockingProcesses=( "zen" )
    archiveName="zen.macos-universal.dmg"
    downloadURL=$(downloadURLFromGit zen-browser desktop)
    appNewVersion=$(echo "${downloadURL}" | sed -nE 's#.*/download/([0-9.]+[a-z]*)/.*#\1#p')
    expectedTeamID="9V5K9TP787"
    ;;
