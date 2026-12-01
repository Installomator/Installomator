asperaconnect)
    name="Aspera Connect"
    appName="IBM Aspera Connect.app"
    type="pkg"
    appInfo=$(curl -fs "https://d3gcli72yxqn2z.cloudfront.net/downloads/connect/latest/versions.js" | sed 's/^window.connectVersions = //')
    appNewVersion=$(getJSONValue "$appInfo" 'entries.find(entry => entry.title == "Aspera Connect for macOS").version' | awk -F "." '{print $1"."$2"."$3}')
    downloadURL="https://d3gcli72yxqn2z.cloudfront.net/downloads/connect/latest/$(getJSONValue "$appInfo" 'entries.find(entry => entry.title == "Aspera Connect for macOS").links.find(link => link.rel == "enclosure-one-click").href')"
    expectedTeamID="PETKK2G752"
    blockingProcesses=( "IBM Aspera Connect" )
    ;;
