rustdesk)
    name="RustDesk"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        archiveName="rustdesk-[0-9.]*-aarch64.dmg"
    else
        archiveName="rustdesk-[0-9.]*-x86_64.dmg"
    fi
    downloadURL=$(downloadURLFromGit rustdesk rustdesk)
    appNewVersion=$(versionFromGit rustdesk rustdesk)
    expectedTeamID="HZF9JMC8YN"
    ;;
