signiantapp2)
    name="SigniantApp"
    type="pkg"
    packageID="com.signiant.SigniantApp"
    json=$(curl -fsL "https://updates.signiant.com/signiant-app-v2/signiant-app-v2-info.json")
    appNewVersion=$(echo "$json" | jq -r '.version')
    location=$(echo "$json" | jq -r '.location')
    file=$(echo "$json" | jq -r '.installers[] | select(.platform=="osx") | .file')
    downloadURL="https://updates.signiant.com/${location}/${file}"
    expectedTeamID="U6ZZ4QLU4Q"
    ;;
