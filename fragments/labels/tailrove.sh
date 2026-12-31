tailrove)
    name="TailRove"
    type="dmg"
    if [[ $(sysctl -n hw.optional.arm64 2>/dev/null) != 1 ]]; then
        cleanupAndExit 95 "TailRove is only compatible with Apple Silicon (arm64) Macs." ERROR
    fi
    if ! is-at-least 14 "$installedOSversion"; then
        cleanupAndExit 15 "TailRove requires macOS 14 or later." ERROR
    fi
    appNewVersion=$(versionFromGit TailRove TailRove)
    if [[ ! $appNewVersion =~ '^[0-9]+\.[0-9]+\.[0-9]+$' ]]; then
        cleanupAndExit 14 "Could not determine the latest TailRove version." ERROR
    fi
    downloadURL="https://github.com/TailRove/TailRove/releases/download/v${appNewVersion}/TailRove-${appNewVersion}-arm64-notarized.dmg"
    expectedTeamID="TPSY7K2WF2"
    ;;
