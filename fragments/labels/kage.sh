kage)
    name="Kage"
    type="zip"
    kageRelease="$(curl -fsSL 'https://gitlab.com/api/v4/projects/YKupriyanov%2FKage/releases/permalink/latest')"
    appNewVersion="$(getJSONValue "$kageRelease" 'tag_name.replace(/^v/, "")')"
    downloadURL="$(getJSONValue "$kageRelease" 'assets.links.find(link => link.name === "Kage-macOS.zip").direct_asset_url')"
    expectedTeamID="62XGY8QWW9"
    ;;
