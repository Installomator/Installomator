shutterencoder)
    name="Shutter Encoder"
    type="pkg"
    curlOptions=( -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/15.1 Safari/605.1.15" )
    if [[ $(arch) == "arm64" ]]; then
        webSource=$(curl -sL $curlOptions --request GET --url "https://www.shutterencoder.com/")
        appNewVersion=$(echo -e "${webSource}" | grep "Current version" | grep -oE "[0-9]+.[0-9]+")
        downloadURL=$(echo -e "${webSource}" | grep "Download for Apple Silicon (.pkg)" | grep -o "href.*class" | sed -E 's/href="|" class//g')
    elif [[ $(arch) == "i386" ]]; then
        webSource=$(curl -sL $curlOptions --request GET --url "https://www.shutterencoder.com/old%20versions/Mac/")
        appNewVersion=$(echo -e "${webSource}" | grep  "64bits.pkg" | head -1 | grep -oE "Encoder [0-9]+.[0-9]+ " | awk '{print$2}')
        downloadURL="https://www.shutterencoder.com/old%20versions/Mac/Shutter%20Encoder%20${appNewVersion}%20Mac%2064bits.pkg"
    fi
    expectedTeamID="LZ28YRG3Q4"
    ;;
