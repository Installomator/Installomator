floraivy)
    name="Ivy"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        downloadURL="https://updates.flora.ai/v1/stable/latest.dmg"
        appNewVersion=$(curl -fsL "https://updates.flora.ai/v1/stable/latest.json" | grep -m1 '"version"' | cut -d '"' -f4)
    else
        printlog "Ivy is only compatible with Apple Silicon (arm64) Macs." ERROR
        cleanupAndExit 95 "Ivy requires Apple Silicon" ERROR
    fi
    blockingProcesses=( "ivy-desktop" )
    expectedTeamID="N93K3HF7VG"
    ;;
