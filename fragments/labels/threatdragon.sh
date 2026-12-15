threatdragon)
    name="Threat-Dragon-ng"
    type="dmg"
    appNewVersion=$(versionFromGit "OWASP" "threat-dragon")
    if [[ $(arch) == "arm64" ]]; then
        archiveName="Threat-Dragon-ng-${appNewVersion}-arm64.dmg"
    elif [[ $(arch) == "i386" ]]; then
        archiveName="Threat-Dragon-ng-${appNewVersion}-x64.dmg"
    fi
    downloadURL=$(downloadURLFromGit "OWASP" "threat-dragon")
    expectedTeamID="J8C9TX9747"
    ;;
