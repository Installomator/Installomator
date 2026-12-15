slashtype)
    name="Slashtype"
    type="dmg"
    downloadURL="https://slashtype.co/download/Slashtype.dmg"
    appNewVersion="$(curl -fs https://slashtype.co/pad.xml | grep -i Program_Version | sed "s|.*>\(.*\)<.*|\\1|")"
    expectedTeamID="ZX9KHY6763"
    ;;
