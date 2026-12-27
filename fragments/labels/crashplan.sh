crashplan)
    name="CrashPlan"
    type="pkgInDmg"
    downloadURL=$(curl -fsIL -o /dev/null -w '%{url_effective}' "https://download.crashplan.com/installs/agent/latest-mac.dmg")
    appNewVersion=$(echo "$downloadURL" | cut -d "/" -f7)
    expectedTeamID="UGHXR79U6M"
    pkgName="Install CrashPlan.pkg"
    packageID="com.crashplan.app.pkg"
    ;;
