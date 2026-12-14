garminexpress)
    name="Garmin Express"
    blockingProcesses=( "Garmin Express" "Garmin Express Service" )
    type="pkgInDmg"
    downloadURL="https://download.garmin.com/omt/express/GarminExpress.dmg"
    appNewVersion="$(curl -fsL https://support.garmin.com/en-US/\?faq\=9MuiEv9c2y2wgcXvzEVEe8 | grep -o "Current Version of Garmin Express for Mac: .* as of" | grep -oE "[0-9]+.[0-9]+.[0-9]+").0"
    expectedTeamID="72ES32VZUA"
    ;;
