signiantapp2)
   name="SigniantApp"
    type="pkg"
    versionKey="CFBundleVersion"
    jsonFeed=$(curl -fsL "https://updates.signiant.com/signiant-app-v2/signiant-app-v2-info.json")
    appNewVersion=$(getJSONValue "$jsonFeed" "version")
    location=$(getJSONValue "$jsonFeed" "location")
    file=$(getJSONValue "$jsonFeed" "installers.find(i => i.platform === 'osx').file")
    downloadURL="https://updates.signiant.com/${location}/${file}"
    expectedTeamID="U6ZZ4QLU4Q"
    ;;
