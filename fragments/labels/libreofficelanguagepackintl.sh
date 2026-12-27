libreofficelanguagepackintl)
    name="LibreOffice Language Pack"
    type="dmg"
    packageID="org.libreoffice.script.langpack"
    userLanguage=$(runAsUser defaults read .GlobalPreferences AppleLanguages | head -2 | tail -1 | tr -dc "[:alnum:]\-")
    if [[ "$userLanguage" == "en" || "$userLanguage" == "en-US" ]]; then
        cleanupAndExit 0 "No installation of a language pack is necessary for the US-English language."
    fi
    appNewVersion="$(curl -s https://download.documentfoundation.org/libreoffice/stable/ | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | tail -1)"
    case $userLanguage in
        bn-IN|ca-valencia|en-ZA|pt-BR) ;;
        en-*) userLanguage="en-GB" ;;
        fil|fil-*) userLanguage="tl" ;;
        kmr|kmr-*|ku|ku-*) userLanguage="kmr-Latn" ;;
        no|no-*) userLanguage="nb" ;;
        pa|pa-*) userLanguage="pa-IN" ;;
        sa|sa-*) userLanguage="sa-IN" ;;
        sat-Deva*) userLanguage="sat" ;;
        sat|sat-*) userLanguage="sat-Olck" ;;
        sr-Latn*) userLanguage="sr-Latn" ;;
        sw|sw-*) userLanguage="sw-TZ" ;;
        zh-Hant*|zh-TW|zh-HK|zh-MO) userLanguage="zh-TW" ;;
        zh|zh-*) userLanguage="zh-CN" ;;
        *) userLanguage="${userLanguage%%-*}" ;;
    esac
    printlog "Using language '$userLanguage' for download."
    if [[ $(arch) == "arm64" ]]; then
        downloadURL="https://download.documentfoundation.org/libreoffice/stable/"$appNewVersion"/mac/aarch64/LibreOffice_"$appNewVersion"_MacOS_aarch64_langpack_"$userLanguage".dmg"
    elif [[ $(arch) == "i386" ]]; then
        downloadURL="https://download.documentfoundation.org/libreoffice/stable/"$appNewVersion"/mac/x86_64/LibreOffice_"$appNewVersion"_MacOS_x86-64_langpack_"$userLanguage".dmg"
    fi
    installerTool="LibreOffice Language Pack.app"
    CLIInstaller="LibreOffice Language Pack.app/Contents/LibreOffice Language Pack"
    expectedTeamID="7P5S3ZLCN7"
    ;;
