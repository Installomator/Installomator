epicgameslauncher)
    name="Epic Games Launcher"
    type="dmg"
    downloadURL="https://launcher-public-service-prod06.ol.epicgames.com/launcher/api/installer/download/EpicGamesLauncher.dmg"
    appNewVersion=$(getJSONValue "$(curl -fs "https://trello.com/b/GXLc34hk.json")" 'cards.map(card => card.name).filter(name => /Epic Games Launcher [0-9]+\.[0-9]+/.test(name)).join("\n")' | grep -oE '[0-9]+\.[0-9]+(\.[0-9]+)?' | sort -V | tail -n 1)
    versionKey="CFBundleShortVersionString"
    expectedTeamID="96DBZ92D3Y"
    ;;
