openvpnconnectv3)
    name="OpenVPN Connect"
    type="pkg"
    if [[ $(arch) == "arm64" ]]; then
        downloadURL="https://openvpn.net/downloads/openvpn-connect-v3-macos-arm64.pkg"
    else
        downloadURL="https://openvpn.net/downloads/openvpn-connect-v3-macos-x86_64.pkg"
    fi
    curlOptions=( -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/15.1 Safari/605.1.15" )
    appNewVersion=$(curl -fsIL "${curlOptions[@]}" -o /dev/null -w '%{url_effective}' "${downloadURL}" | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+' | tail -1)
    expectedTeamID="ACV7L3WCD8"
    ;;
