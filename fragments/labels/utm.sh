utm)
    name="UTM"
    type="dmg"
    downloadURL=$(downloadURLFromGit utmapp UTM )
    utmTag=$(echo "$downloadURL" | awk -F/ 'NF >= 2 {print $(NF-1)}')
    appNewVersion=$(curl -fsL "https://raw.githubusercontent.com/utmapp/UTM/${utmTag}/Build.xcconfig" | awk '$1 == "CURRENT_PROJECT_VERSION" && $2 == "=" && $3 ~ /^[0-9]+$/ {print $3}')
    versionKey="CFBundleVersion"
    expectedTeamID="WDNLXAD4W8"
    ;;
