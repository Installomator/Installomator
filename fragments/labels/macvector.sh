macvector)
    name="MacVector"
    type="dmg"
    downloadURL="$(curl -fsL "https://macvector.com/support/installers-and-updaters/" | grep -oE 'https://macvector\.net/MacVector[0-9]+(\.[0-9]+)+\([0-9]+\)\.dmg' | head -1)"
    appNewVersion="$(sed -nE 's#.*/MacVector([0-9]+(\.[0-9]+)+)\([0-9]+\)\.dmg$#\1#p' <<< "$downloadURL")"
    folderName="MacVector"
    appName="${folderName}/MacVector.app"
    versionKey="CFBundleShortVersionString"
    expectedTeamID="BK85R8X44N"
    ;;
