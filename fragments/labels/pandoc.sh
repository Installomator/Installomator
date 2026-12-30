pandoc)
    name="Pandoc"
    type="pkg"
    packageID="net.johnmacfarlane.pandoc"
    if [[ $(arch) == "arm64" ]]; then
        archiveName="pandoc-[0-9.]*-arm64-macOS.pkg"
    else
        archiveName="pandoc-[0-9.]*-x86_64-macOS.pkg"
    fi
    downloadURL=$(downloadURLFromGit jgm pandoc)
    appNewVersion=$(versionFromGit jgm pandoc)
    expectedTeamID="5U2WKE6DES"
    ;;
