topazvideo)
    name="Topaz Video"
    type="pkg"
    downloadURL=$(curl -fsIL -o /dev/null -w "%{url_effective}" "https://topazlabs.com/d/videostudio/latest/mac/full")
    appNewVersion=$(sed -nE 's#.*/TopazVideo-([0-9]+(\.[0-9]+)+)\.pkg$#\1#p' <<< "$downloadURL")
    expectedTeamID="3G3JE37ZHF"
    ;;
