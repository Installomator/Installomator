eastwestinstallationcenter)
    name="EW Installation Center"
    type="pkgInZip"
    downloadXML="$(curl -fs 'https://s3.amazonaws.com/ic-resources/products/IC.xml')"
    downloadURL="$(echo "${downloadXML}" | xpath '(//product/files/file[@platform="mac"]/url/text())' 2>/dev/null)"
    appNewVersion="$(echo "${downloadXML}" | xpath '(//product/version/text())' 2>/dev/null | sed -E 's/^([0-9]+\.[0-9]+)\.0$/\1/')"
    expectedTeamID="TWK4WE76V9"
    ;;
