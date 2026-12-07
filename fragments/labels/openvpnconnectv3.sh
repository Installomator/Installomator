openvpnconnectv3)
    name="OpenVPN Connect"
    type="pkg"
    if [[ $(arch) == "arm64" ]]; then
        downloadURL=$(curl -fsIL -o /dev/null -w '%{url_effective}' "https://openvpn.net/downloads/openvpn-connect-v3-macos-arm64.pkg")
    elif [[ $(arch) == "i386" ]]; then
        downloadURL=$(curl -fsIL -o /dev/null -w '%{url_effective}' "https://openvpn.net/downloads/openvpn-connect-v3-macos-x86_64.pkg")
    fi
    appNewVersion=$(printf '%s\n' "$downloadURL" | sed -nE 's|.*/OpenVPN_Connect_([0-9]+_[0-9]+_[0-9]+).*|\1|p' | tr '_' '.')
    expectedTeamID="ACV7L3WCD8"
    ;;
