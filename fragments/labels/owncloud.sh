owncloud)
    name="ownCloud"
    type="pkg"
    if [[ "$(arch)" == "arm64" ]]; then
        archiveName="ownCloud-[0-9.]*-arm64.pkg"
    else
        archiveName="ownCloud-[0-9.]*-x86_64.pkg"
    fi
    downloadURL=$(downloadURLFromGit owncloud client)
    archiveName="${downloadURL##*/}"
    appNewVersion=$(sed -nE 's#.*/ownCloud-([0-9]+(\.[0-9]+)+)-(arm64|x86_64)\.pkg$#\1#p' <<< "$downloadURL")
    expectedTeamID="4AP2STM4H5"
    ;;
