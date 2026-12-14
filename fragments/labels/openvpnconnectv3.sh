openvpnconnectv3)
    name="OpenVPN Connect"
    type="pkg"
    if [[ $(arch) == "arm64" ]]; then
        openvpnArch="arm64"
    elif [[ $(arch) == "i386" ]]; then
        openvpnArch="x86_64"
    fi
    downloadURL=$(curl -fsIL -o /dev/null -w '%{url_effective}' "https://openvpn.net/downloads/openvpn-connect-v3-macos-${openvpnArch}.pkg")
    appNewVersion=$(printf '%s\n' "$downloadURL" | sed -nE "s|.*/OpenVPN_Connect_[0-9]+_[0-9]+_[0-9]+[(]([0-9]+)[)]_${openvpnArch}_Installer_signed[.]pkg$|\\1|p")
    versionKey="CFBundleVersion"
    appName="Applications/OpenVPN Connect/OpenVPN Connect.app"
    expectedTeamID="ACV7L3WCD8"
    ;;
