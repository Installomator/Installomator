diktator)
    name="Diktator"
    type="zip"
    expectedTeamID="8ZPG86M6M4"
    versionKey="CFBundleVersion"
    if [[ $(arch) != "arm64" ]]; then
        cleanupAndExit 95 "Diktator requires Apple silicon." ERROR
    fi
    if ! is-at-least 26.0 "$installedOSversion"; then
        cleanupAndExit 15 "Diktator requires macOS 26 or later." ERROR
    fi
    diktatorFeed=$(curl -fsL "https://diktator.app/updates/appcast.xml") || cleanupAndExit 50 "Could not read the Diktator update feed." ERROR
    downloadURL=$(xpath 'string(/rss/channel/item[1]/enclosure/@url)' <<< "$diktatorFeed" 2>/dev/null)
    appNewVersion=$(xpath 'string(/rss/channel/item[1]/sparkle:version)' <<< "$diktatorFeed" 2>/dev/null)
    if [[ $downloadURL != https://diktator.app/downloads/Diktator-*.zip || $appNewVersion != <-> ]]; then
        cleanupAndExit 50 "Invalid ZIP URL or build in the Diktator update feed." ERROR
    fi
    diktatorInfo="${targetDir:-/Applications}/$name.app/Contents/Info.plist"
    if [[ -f "$diktatorInfo" && ! -d "${diktatorInfo:h}/_MASReceipt" ]]; then
        diktatorID=$(defaults read "$diktatorInfo" CFBundleIdentifier 2>/dev/null)
        if [[ $diktatorID == "com.mgair.Diktator.direct" ]]; then
            diktatorBuild=$(defaults read "$diktatorInfo" "$versionKey" 2>/dev/null)
            if [[ $diktatorBuild == <-> && $diktatorBuild -gt $appNewVersion ]]; then
                cleanupAndExit 0 "Keeping installed Diktator Direct build $diktatorBuild (feed: $appNewVersion)." INFO
            fi
        elif [[ $diktatorID == "com.mgair.Diktator" && $IGNORE_APP_STORE_APPS != "yes" ]]; then
            cleanupAndExit 23 "Leaving the Mac App Store edition without a receipt in place." WARN
        fi
    fi
    ;;
