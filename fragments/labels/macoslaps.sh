macoslaps)
    name="macOSLAPS"
    type="pkg"
    packageID="edu.psu.macOSLAPS"
    downloadURL="$(downloadURLFromGit joshua-d-miller macOSLAPS)"
    gitVersion="$(versionFromGit joshua-d-miller macOSLAPS)"
    appNewVersion="${gitVersion%.*}.${${gitVersion##*.}[1]}"
    expectedTeamID="9UYK4F9BSM"
    ;;
