airtable)
    name="Airtable"
    type="zip"
    airtableJSON=$(curl -fsL "https://airtable.com/desktopAppLatestVersion?version=1.0.0&platform=darwin")
    downloadURL=$(getJSONValue "$airtableJSON" "url")
    appNewVersion=$(getJSONValue "$airtableJSON" "version")
    expectedTeamID="E22RZMX62E"
    ;;

