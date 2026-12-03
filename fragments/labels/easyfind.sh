easyfind)
    name="EasyFind"
    type="zip"
    downloadURL="$(curl -fs "https://www.devontechnologies.com/apps/freeware/easyfind" | grep -o "'https:\/\/download\.devontechnologies\.com\/download\/freeware\/easyfind\/[0-9\.]*\/EasyFind\.app\.zip'" | tr -d "'")"
    appNewVersion="$(echo $downloadURL | sed -E 's/.*\/([0-9.]*)\/.*/\1/g')"
    expectedTeamID="679S2QUWR8"
    ;;
