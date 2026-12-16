vernierspectralanalysis)
    name="Vernier Spectral Analysis"
    type="dmg"
    vernierFeed=$(curl -fsL "https://software-releases.graphicalanalysis.com/sa/mac/release/release-mac.yml")
    appNewVersion=$(echo "$vernierFeed" | awk '/^version:/ { print $2; exit }')
    downloadURL="https://software-releases.graphicalanalysis.com/sa/mac/release/$(echo "$vernierFeed" | awk '/url:.*\.dmg$/ { print $NF; exit }')"
    expectedTeamID="75WN2B2WR8"
    ;;

