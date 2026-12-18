utm)
    name="UTM"
    type="dmg"
    downloadURL=$(downloadURLFromGit utmapp UTM )
    # UTM can publish a new build with the same marketing version (v5.0.9-2).
    versionKey="CFBundleVersion"
    utmTag=$(echo "$downloadURL" | awk -F/ 'NF >= 2 {print $(NF-1)}')
    [[ "$utmTag" =~ '^v[0-9]+([.][0-9]+)+(-[0-9]+)?$' ]] || cleanupAndExit 99 "Cannot identify UTM release"
    appNewVersion=$(curl -fsL "https://raw.githubusercontent.com/utmapp/UTM/${utmTag}/Build.xcconfig" | awk '$1 == "CURRENT_PROJECT_VERSION" && $2 == "=" && $3 ~ /^[0-9]+$/ {print $3}')
    [[ "$appNewVersion" == <-> ]] || cleanupAndExit 99 "Cannot determine UTM build"
    expectedTeamID="WDNLXAD4W8"
    ;;
