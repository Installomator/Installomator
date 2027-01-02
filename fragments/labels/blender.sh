blender)
    name="Blender"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        baseVersion=$(curl -fsSL "https://ftp.blender.org/release/" | grep -o 'Blender[0-9]\+\.[0-9]\+' | cut -d 'r' -f 2 | sort -V | tail -1)
        archiveName=$(curl -fsSL "https://ftp.blender.org/release/Blender$baseVersion/" | grep -o 'blender-[0-9]\+\.[0-9]\+\.[0-9]\+-macos-arm64\.dmg' | sort -V | tail -1)
    elif [[ $(arch) == "i386" ]]; then
        baseVersion="4.5"
        archiveName=$(curl -fsSL "https://ftp.blender.org/release/Blender$baseVersion/" | grep -o 'blender-[0-9]\+\.[0-9]\+\.[0-9]\+-macos-x64\.dmg' | sort -V | tail -1)
    fi
    appNewVersion=$(echo "$archiveName" | sed -E 's/[^0-9]*([0-9]+\.[0-9]+\.[0-9]+).*/\1/')
    if [[ -n "$appNewVersion" ]]; then
        downloadURL="https://ftp.blender.org/release/Blender$baseVersion/$archiveName"
    fi
    expectedTeamID="68UA947AUU"
    ;;
