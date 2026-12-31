altserver)
    name="AltServer"
    type="zip"
    downloadURL="https://cdn.altstore.io/file/altstore/altserver.zip"
    appNewVersion=$(curl -fsL "https://altstore.io/altserver/sparkle-macos.xml" | grep -oE 'sparkle:shortVersionString="[^"]+"' | head -1 | cut -d '"' -f 2)
    expectedTeamID="6XVY5G3U44"
    ;;
