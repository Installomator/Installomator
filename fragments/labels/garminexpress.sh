garminexpress)
    name="Garmin Express"
    blockingProcesses=( "Garmin Express" "Garmin Express Service" )
    type="pkgInDmg"
    downloadURL="https://download.garmin.com/omt/express/GarminExpress.dmg"
    garminRequest="{\"ApplicationName\":\"express-mac\",\"CurrentVersion\":\"7.99.9.9\",\"ClientInfo\":{\"OperatingSystemVersion\":\"Version $(sw_vers -productVersion) (Build $(sw_vers -buildVersion))\"}}"
    appNewVersion="$(curl -fsL -H "Garmin-Client-Platform-Version: $(sw_vers -productVersion | cut -d "." -f1-2)" -H "Content-Type: application/json" --data-raw "$garminRequest" "https://omt.garmin.com/Rce/ProtobufApi/ApplicationService/GetApplicationUpdate" | LC_ALL=C grep -a -o -E '/mac/[0-9.]+/' | head -1 | cut -d "/" -f3)"
    expectedTeamID="72ES32VZUA"
    ;;
