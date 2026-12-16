appleprovideoformats)
    name="ProVideoFormats"
    type="pkgInDmg"
    proVideoFormatsPage=$(curl -fsL "https://support.apple.com/en-us/106396")
    downloadURL=$(echo "$proVideoFormatsPage" | grep -Eo 'https://updates\.cdn-apple\.com[^"]+ProVideoFormats\.dmg' | head -n 1)
    appNewVersion=$(echo "$proVideoFormatsPage" | grep -Eo 'Pro Video Formats [0-9]+(\.[0-9]+)+' | head -n 1 | grep -Eo '[0-9.]+$')
    packageID="com.apple.pkg.ProVideoFormats"
    appCustomVersion() {
        local receiptVersion=$(pkgutil --pkg-info "com.apple.pkg.ProVideoFormats" 2>/dev/null | awk '/^version: / {print $2}')
        local receiptParts=(${(s:.:)receiptVersion})
        local pageParts=(${(s:.:)appNewVersion})
        local partCount=${#pageParts}
        (( partCount )) || partCount=${#receiptParts}
        echo ${(j:.:)receiptParts[1,partCount]}
    }
    expectedTeamID="Software Update"
    ;;
