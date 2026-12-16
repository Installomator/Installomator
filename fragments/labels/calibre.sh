calibre)
    # credit: Drew Diver (@grumpydrew on MacAdmins Slack)
    name="calibre"
    type="dmg"
    downloadURL=$( curl -fs -o /dev/null -w '%{redirect_url}' "https://calibre-ebook.com/dist/osx" )
    appNewVersion=$( sed -nE 's|.*/calibre-([0-9.]+)\.dmg$|\1|p' <<< "${downloadURL}" )
    expectedTeamID="NTY7FVCEKP"
    ;;
