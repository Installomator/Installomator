microsoftonedrive)
    name="OneDrive"
    type="pkg"
    onedriveFeedData=$(curl -fsL "https://g.live.com/0USSDMC_W5T/MacODSUProduction")
    downloadURL=$(xmllint --xpath 'string(//array/dict[1]/key[text()="UniversalPkgBinaryURL"]/following-sibling::string[1])' - <<< "$onedriveFeedData" 2>/dev/null)
    appNewVersion=$(xmllint --xpath 'string(//array/dict[1]/key[text()="CFBundleShortVersionString"]/following-sibling::string[1])' - <<< "$onedriveFeedData" 2>/dev/null)
    expectedTeamID="UBF8T346G9"
    ;;
