pymol)
    name="PyMOL"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        pageContent=$(curl -fsL "https://pymol.org/")
        appNewVersion=$(printf '%s' "$pageContent" | sed -nE 's|.*PyMOL-([0-9]+(\.[0-9]+)+)_[0-9]+-MacOS-arm64-[^" ]+\.dmg.*|\1|p' | head -n 1)
        downloadURL=$(printf '%s' "$pageContent" | sed -nE 's|.*href="(https://storage\.googleapis\.com/pymol-storage/installers/PyMOL-[0-9]+(\.[0-9]+)+_[0-9]+-MacOS-arm64-[^"]+\.dmg)".*|\1|p' | head -n 1)
    else
        printlog "PyMOL 3 is only available for Apple Silicon Macs." ERROR
        cleanupAndExit 95 "PyMOL requires Apple Silicon" ERROR
    fi
    expectedTeamID="26SDDJ756N"
    ;;
