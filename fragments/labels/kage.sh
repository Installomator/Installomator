kage)
    name="Kage"
    type="zip"
    appNewVersion=$(curl -sfL "https://gitlab.com/api/v4/projects/YKupriyanov%2FKage/releases" | grep -oE '"tag_name":"v[0-9]+\.[0-9]+\.[0-9]+"' | head -n 1 | grep -oE '[0-9]+\.[0-9]+\.[0-9]+')
    downloadURL="https://gitlab.com/YKupriyanov/Kage/-/releases/v${appNewVersion}/downloads/Kage-macOS.zip"
    expectedTeamID="62XGY8QWW9"
    ;;
