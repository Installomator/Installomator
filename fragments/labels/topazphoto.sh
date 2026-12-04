topazphoto)
    name="Topaz Photo"
    type="pkg"
    if [[ $(arch) == "arm64" ]]; then
        downloadURL=$(curl -fsIL -o /dev/null -w "%{url_effective}" "https://topazlabs.com/d/photostudio/latest/mac/full")
    else
        downloadURL=$(curl -fsIL -o /dev/null -w "%{url_effective}" "https://topazlabs.com/d/photostudio/latest/mac/intel/full")
    fi
    appNewVersion=$(sed -nE 's#.*/TopazPhoto-([0-9]+(\.[0-9]+)+)-(arm64|x86_64)\.pkg$#\1#p' <<< "$downloadURL")
    expectedTeamID="3G3JE37ZHF"
    ;;
