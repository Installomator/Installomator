microsoftonedrive)
    # This version matches the Production ring of the OneDrive standalone updater (the version currently rolling out to Production). It’s default if no update channel setting for OneDrive updates has been specified. Enterprise (Deferred) is also supported with label “microsoftonedrive-deferred”.
    # https://learn.microsoft.com/en-us/sharepoint/sync-release-notes?tabs=macos
    name="OneDrive"
    type="pkg"
    onedriveFeedData=$(curl -fsL "https://g.live.com/0USSDMC_W5T/MacODSUProduction")
    downloadURL=$(xmllint --xpath 'string(//array/dict[1]/key[text()="UniversalPkgBinaryURL"]/following-sibling::string[1])' - <<< "$onedriveFeedData" 2>/dev/null)
    appNewVersion=$(xmllint --xpath 'string(//array/dict[1]/key[text()="CFBundleShortVersionString"]/following-sibling::string[1])' - <<< "$onedriveFeedData" 2>/dev/null)
    expectedTeamID="UBF8T346G9"
    ;;
