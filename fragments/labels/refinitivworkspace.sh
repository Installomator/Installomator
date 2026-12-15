refinitivworkspace)
    name="Refinitiv Workspace"
    type="dmg"
    downloadURL=$(curl -fsL -X POST --data "EIKONLIGHTMAC64" "https://workspace.refinitiv.com/Apps/ProductDownloadPage/GetPublicLatestPackageUrl")
    appNewVersion=$(echo "$downloadURL" | sed -E 's/.*installer_([0-9.]+)\.dmg/\1/')
    expectedTeamID="YHNVBQZ486"
    blockingProcesses=( "RefinitivWorkspace" )
    ;;
