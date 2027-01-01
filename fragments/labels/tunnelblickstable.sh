tunnelblickstable)
    name="Tunnelblick"
    type="dmg"
    tunnelblickJSON=$(curl -fsL "https://api.github.com/repos/Tunnelblick/Tunnelblick/releases/latest")
    appNewVersion=$(getJSONValue "$tunnelblickJSON" "name" | sed 's/^Tunnelblick //')
    downloadURL="$(downloadURLFromGit Tunnelblick Tunnelblick)"
    CLIInstaller="/Tunnelblick.app/Contents/Resources/installer"
    CLIArguments="259"
    expectedTeamID="Z2SG5H3HC8"
    ;;
