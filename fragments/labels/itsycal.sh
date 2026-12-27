itsycal|\
mowgliiitsycal)
    name="Itsycal"
    type="zip"
    itsycalFeed=$(curl -fs "https://s3.amazonaws.com/itsycal/itsycal.xml")
    itsycalOS=$(sw_vers -productVersion | cut -d. -f1,2)
    downloadURL=$(echo "$itsycalFeed" | xpath "string((//rss/channel/item[sparkle:minimumSystemVersion <= ${itsycalOS}])[1]/enclosure/@url)" 2>/dev/null)
    appNewVersion=$(echo "$itsycalFeed" | xpath "string((//rss/channel/item[sparkle:minimumSystemVersion <= ${itsycalOS}])[1]/enclosure/@sparkle:shortVersionString)" 2>/dev/null)
    expectedTeamID="HFT3T55WND"
    ;;
