nitropdfpro)
    name="Nitro PDF Pro"
    type="dmg"
    appNewVersion=$(curl -fsL "https://downloads.gonitro.com/macos/pro.rss" | grep -Eo 'shortVersionString(="|>)[0-9.]+' | grep -Eo '[0-9.]+$' | sort -V | tail -1)
    downloadURL="https://downloads.gonitro.com/macos/Nitro%20PDF%20Pro_${appNewVersion}.dmg"
    expectedTeamID="37C4TX3D45"
    ;;
