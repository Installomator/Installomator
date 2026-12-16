blueprintconversionutility)
    name="Blueprint Conversion Utility"
    type="pkg"
    if [[ $(arch) != "arm64" ]]; then
        cleanupAndExit 95 "Blueprint Conversion Utility is only available for Apple Silicon" ERROR
    fi
    downloadURL=$(downloadURLFromGit jawheelr Blueprint-Conversion-Utility)
    appNewVersion=$(versionFromGit jawheelr Blueprint-Conversion-Utility)
    expectedTeamID="PU669FP3N7"
    ;;
