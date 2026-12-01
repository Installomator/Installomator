appautopatch4)
    name="App Auto-Patch"
    type="pkg"
    aapDetails="$(curl -fsL "https://downloads.appautopatch.app/latest.json")"
    appNewVersion="$(getJSONValue "$aapDetails" "build")"
    versionKey="CFBundleVersion"
    downloadURL="$(getJSONValue "$aapDetails" "url")"
    expectedTeamID="VRP7YQ5V7J"
    blockingProcesses=( NONE )
    ;;
