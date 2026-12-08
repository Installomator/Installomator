milanote)
    name="Milanote"
    type="dmg"
    milanoteFeed=$(curl -fsL "https://milanote-app-releases.s3.amazonaws.com/latest-mac.yml")
    downloadURL=$(printf '%s\n' "$milanoteFeed" | sed -nE 's|^[[:space:]]*-[[:space:]]*url:[[:space:]]*([^[:space:]]+\.dmg)[[:space:]]*$|https://milanote-app-releases.s3.amazonaws.com/\1|p' | head -1)
    appNewVersion=$(printf '%s\n' "$milanoteFeed" | sed -nE 's|^version:[[:space:]]*([0-9.]+)[[:space:]]*$|\1|p' | head -1)
    expectedTeamID="9T9DP69Z4A"
    ;;
