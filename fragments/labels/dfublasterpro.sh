dfublasterpro)
    name="DFU Blaster Pro"
    type="pkg"
    downloadURL=$(curl -fsL "https://twocanoes.com/products/mac/dfu-blaster/history/" | grep -oE 'https://twocanoes-software-updates\.s3\.amazonaws\.com/DFU_Blaster_Pro_Build-[0-9]+_Version-[0-9.]+\.pkg' | head -1)
    appNewVersion=$(echo "$downloadURL" | sed -E 's/.*_Version-([0-9.]+)\.pkg$/\1/')
    expectedTeamID="UXP6YEHSPW"
    ;;
