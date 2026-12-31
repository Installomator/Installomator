jupyterlab)
    name="JupyterLab"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        archiveName="JupyterLab-Setup-macOS-arm64.dmg"
    else
        archiveName="JupyterLab-Setup-macOS-x64.dmg"
    fi
    downloadURL="$(downloadURLFromGit jupyterlab jupyterlab-desktop)"
    appNewVersion="$(curl -fsL "https://github.com/jupyterlab/jupyterlab-desktop/releases/latest/download/latest.yml" | awk '/^version:/ { print $2 }')"
    expectedTeamID="2YJ64GUAVW"
    ;;
