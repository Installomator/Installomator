desktoppr)
    name="desktoppr"
    type="pkg"
    packageID="com.scriptingosx.desktoppr"
    downloadURL=$(downloadURLFromGit "scriptingosx" "desktoppr")
    appNewVersion=$(sed -nE 's#.*/desktoppr-([0-9]+(\.[0-9]+)*(-[0-9]+)?)\.pkg$#\1#p' <<< "$downloadURL")
    expectedTeamID="JME5BW3F3R"
    blockingProcesses=( NONE )
    ;;
