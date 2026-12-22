finalcutprocontent)
    name="FCPContent"
    type="pkgInDmg"
    downloadURL=$(curl -fsL "https://support.apple.com/en-us/106574" | grep -Eo 'https://updates\.cdn-apple\.com[^"]+FCPContent\.dmg' | head -n 1)
    fcpContentPkm=$(curl -fsL "https://swscan.apple.com/content/catalogs/others/index-27-26-15-14-13-12-10.16-10.15-10.14-10.13-10.12-10.11-10.10-10.9-mountainlion-lion-snowleopard-leopard.merged-1.sucatalog.gz" | gunzip 2>/dev/null | grep -Eo 'https://swdist\.apple\.com/[^<]+/FCPContent\.pkm' | head -n 1)
    appNewVersion=$(curl -fsL "$fcpContentPkm" 2>/dev/null | grep -Eo '<pkg-info[^>]*>' | head -n 1 | sed -E 's/.*[[:space:]]version="([^"]+)".*/\1/')
    packageID="com.apple.pkg.FCPContent"
    expectedTeamID="Software Update"
    ;;
