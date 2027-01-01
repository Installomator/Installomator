utm)
    name="UTM"
    type="dmg"
    downloadURL=$(downloadURLFromGit utmapp UTM)
    appNewVersion=$(curl -fsSL "https://raw.githubusercontent.com/utmapp/UTM/${downloadURL:h:t}/Build.xcconfig" | awk '$1 == "CURRENT_PROJECT_VERSION" && $2 == "=" && $3 ~ /^[0-9]+$/ {print $3}')
    versionKey="CFBundleVersion"
    expectedTeamID="WDNLXAD4W8"
    ;;
