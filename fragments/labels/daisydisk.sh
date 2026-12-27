daisydisk)
    name="DaisyDisk"
    type="zip"
    downloadURL="https://daisydiskapp.com/downloads/DaisyDisk.zip"
    appNewVersion=$(curl -fs https://daisydiskapp.com/downloads/appcastFeed.php | grep -o 'sparkle:shortVersionString="[^"]*"' | head -1 | cut -d '"' -f 2)
    expectedTeamID="4CBU3JHV97"
    ;;
