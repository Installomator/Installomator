nomachine)
    name="NoMachine"
    type="pkgInDmg"
    downloadURL=$(curl -fsL "https://download.nomachine.com/download/?id=117&platform=mac" | sed -nE 's/.*id="link_download" href="(https:\/\/[^"]+\/nomachine-personal-edition_[0-9.]+_[0-9]+\.dmg)".*/\1/p' | head -1)
    appNewVersion=$(echo "$downloadURL" | sed -nE 's/.*nomachine-personal-edition_([0-9]+\.[0-9]+\.[0-9]+)_[0-9]+\.dmg$/\1/p')
    expectedTeamID="493C5JZAGR"
    ;;
