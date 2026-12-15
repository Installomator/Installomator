jamfsync)
    name="Jamf Sync"
    type="zip"
    downloadURL=$(downloadURLFromGit jamf JamfSync)
    appNewVersion=$(versionFromGit jamf JamfSync)
    expectedTeamID="483DWKW443"
    ;;
