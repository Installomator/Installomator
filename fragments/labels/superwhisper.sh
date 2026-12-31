superwhisper)
    name="superwhisper"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        downloadURL="https://builds.superwhisper.com/latest/superwhisper.dmg"
    elif [[ $(arch) == "i386" ]]; then
        downloadURL="https://builds.superwhisper.com/latest/superwhisper-intel.dmg"
    fi
    sparkleFeed=$(curl -fsL "https://builds.superwhisper.com/appcast-v2.xml")
    appNewVersion=$(echo $sparkleFeed | xpath 'string(//rss/channel/item[1]/sparkle:version)' 2>/dev/null)
    expectedTeamID="XDP69BYUP9"
    ;;
