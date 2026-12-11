teamviewerhostcustom)
    name="TeamViewerHost"
    type="pkgInDmg"
    # teamviewerCustomDownloadURL="" # https://get.teamviewer.com/your_custom_name_here or https://custom.teamviewer.com/your_custom_name_here
    downloadURL=$(curl -fsSL "$teamviewerCustomDownloadURL" -H 'User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/113.0.0.0 Safari/537.36' | grep -oE 'https://download\.teamviewer\.com/[^"]+\.dmg' | head -1)
    teamViewerFeed=$(curl -fsL "https://download.teamviewer.com/download/update/macupdates.xml?lang=en&version=15.00.0&os=macos&osversion=27.0&type=1&channel=1")    
    appNewVersion=$(echo "$teamViewerFeed" | xpath 'string((//rss/channel/item/enclosure[@teamviewer:module="full"][@teamviewer:kind="pkg"])[1]/@sparkle:version)' 2>/dev/null)
    pkgName="Install TeamViewerHost.app/Contents/Resources/Install TeamViewerHost.pkg"
    appName="TeamViewer.app"
    expectedTeamID="H7UGFBUGV6"
    ;;
