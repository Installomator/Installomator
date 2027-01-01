chromeremotedesktop)
    name="chromeremotedesktop"
    type="pkgInDmg"
    chromeRemoteDesktopFeed=$(curl -fsL "https://clients2.google.com/service/update2/crx?x=id%3Dcom.google.chrome_remote_desktop%26v%3D1.0.0.0%26uc")
    downloadURL=$(echo "$chromeRemoteDesktopFeed" | xpath '(//@codebase)[1]' 2>/dev/null | cut -d '"' -f2 | sed 's|^http:|https:|')
    appNewVersion=$(echo "$downloadURL" | sed -nE 's|.*/ChromeRemoteDesktopHost-([0-9.]+)\.dmg$|\1|p')
    appCustomVersion(){ defaults read "/Library/PrivilegedHelperTools/ChromeRemoteDesktopHost.app/Contents/Info.plist" CFBundleVersion 2>/dev/null; }
    expectedTeamID="EQHXZ8M8AV"
    ;;
