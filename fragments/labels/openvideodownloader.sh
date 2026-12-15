openvideodownloader)
    name="Open Video Downloader"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        archiveName="Open.Video.Downloader_[0-9.]*_aarch64.dmg"
    elif [[ $(arch) == "i386" ]]; then
        archiveName="Open.Video.Downloader_[0-9.]*_x64.dmg"
    fi
    downloadURL="$(downloadURLFromGit jely2002 youtube-dl-gui)"
    appNewVersion="$(versionFromGit jely2002 youtube-dl-gui)"
    expectedTeamID="4YH4NYX6B6"
    ;;
