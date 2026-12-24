munki)
    name="Munki"
    type="pkg"
    downloadURL=$(downloadURLFromGit "macadmins" "munki-builds")
    appNewVersion=$(versionFromGit "macadmins" "munki-builds" | cut -d. -f1-3)
    appCustomVersion() { pkgutil --pkg-info com.googlecode.munki.core 2>/dev/null | awk '/^version: / {split($2, v, "."); print v[1] "." v[2] "." v[3]}'; }
    expectedTeamID="T4SK8ZXCXG"
    blockingProcesses=( NONE )
    ;;
