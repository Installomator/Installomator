topazgigapixel)
    name="Topaz Gigapixel"
    type="pkg"
    if [[ $(arch) == "arm64" ]]; then
        downloadURL=$(curl -fsIL -o /dev/null -w "%{url_effective}" "https://topazlabs.com/d/gigapixelstudio/latest/mac/full")
    else
        downloadURL=$(curl -fsIL -o /dev/null -w "%{url_effective}" "https://topazlabs.com/d/gigapixelstudio/latest/mac/intel/full")
    fi
    appNewVersion=$(sed -nE 's#.*/TopazGigapixel-([0-9]+(\.[0-9]+)+)-(arm64|x86_64)\.pkg$#\1#p' <<< "$downloadURL")
    expectedTeamID="3G3JE37ZHF"
    ;;
