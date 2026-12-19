calibre)
    name="calibre"
    type="dmg"
    appNewVersion=$(curl -fsSL "https://calibre-ebook.com/latest-version")
    downloadURL="https://download.calibre-ebook.com/$appNewVersion/calibre-$appNewVersion.dmg"
    expectedTeamID="NTY7FVCEKP"
    ;;
