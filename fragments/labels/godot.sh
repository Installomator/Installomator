godot)
    name="Godot"
    type="zip"
    appNewVersion=$(curl -fsSL https://godotengine.org/download/archive/ | tr '\302\240' ' ' | grep -Eo '[0-9]+\.[0-9]+(\.[0-9]+)?-stable' | head -n1 | sed 's/-stable$//')
    if [[ $(arch) == "arm64" ]]; then
        downloadURL="https://downloads.godotengine.org/?version=$appNewVersion&flavor=stable&slug=macos.arm64.zip&platform=macos.arm64"
    elif [[ $(arch) == "i386" ]]; then
        downloadURL="https://downloads.godotengine.org/?version=$appNewVersion&flavor=stable&slug=macos.x86_64.zip&platform=macos.x86_64"
    fi
    expectedTeamID="6K46PWY5DM"
    versionKey="CFBundleVersion"
    ;;
