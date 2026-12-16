appleprovideoformats)
    name="ProVideoFormats"
    type="pkgInDmg"
    proVideoFormatsPage=$(curl -fsL "https://support.apple.com/en-us/106396")
    downloadURL=$(echo "$proVideoFormatsPage" | grep -Eo 'https://updates\.cdn-apple\.com[^"]+ProVideoFormats\.dmg' | head -n 1)
    appNewVersion=$(echo "$proVideoFormatsPage" | grep -Eo 'Pro Video Formats [0-9]+(\.[0-9]+)+' | head -n 1 | grep -Eo '[0-9.]+$')
    packageID="com.apple.pkg.ProVideoFormats"
    # The support page gives the product version (3.2) but the receipt has the package version (3.2.1.1790272536), so compare only as many parts as the page gives.
    appCustomVersion() {
        local receiptParts=(${(s:.:)$(pkgutil --pkg-info-plist "com.apple.pkg.ProVideoFormats" 2>/dev/null | plutil -extract pkg-version raw -o - - 2>/dev/null)})
        local partCount=${#${(s:.:)appNewVersion}}
        # installFromPKG blanks appNewVersion after the download, because Apple's pkg-ref id isn't the package ID, so log the whole receipt version after an install.
        (( partCount )) || partCount=${#receiptParts}
        echo ${(j:.:)receiptParts[1,partCount]}
    }
    expectedTeamID="Software Update"
    ;;
