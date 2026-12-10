bundle)
    name="Bundle"
    type="dmg"
    downloadURL=$(curl -fsIL -o /dev/null -w "%{url_effective}" "https://bundle.direct/download/mac")
    appNewVersion=$(echo "$downloadURL" | sed -En 's#.*/Bundle_([0-9.]+)_universal\.dmg#\1#p')
    expectedTeamID="43WMWCXQQ9"
    blockingProcesses=( "bundle-desktop" )
    ;;
