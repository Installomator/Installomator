eposconnect)
    name="EPOS Connect"
    type="pkg"
    downloadURL="https://www.eposaudio.com$(curl -fs "https://www.eposaudio.com/en-dk/software/epos-connect" | grep -o "/globalassets/[^\"]*\.pkg" | head -1)"
    versionKey="CFBundleVersion"
    appNewVersion=$(echo "$downloadURL" | sed -E 's/.*_([0-9.]*).pkg/\1/' | cut -d "." -f4)
    expectedTeamID="8956A7Y69J"
    ;;
