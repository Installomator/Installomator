firefox_intl)
    name="Firefox"
    type="dmg"
    userLanguage=$(runAsUser defaults read .GlobalPreferences AppleLocale | cut -d "@" -f 1 | tr '_' '-')
    printlog "Found language $userLanguage to be used for $name."
    case $userLanguage in
        ca-valencia|en-CA|es-AR|es-CL|pt-BR) ;;
        en|en-US) userLanguage="en-US" ;;
        en-*) userLanguage="en-GB" ;;
        es|es-ES) userLanguage="es-ES" ;;
        es-*) userLanguage="es-MX" ;;
        fil|fil-*) userLanguage="tl" ;;
        fy|fy-*) userLanguage="fy-NL" ;;
        ga|ga-*) userLanguage="ga-IE" ;;
        gu|gu-*) userLanguage="gu-IN" ;;
        hi|hi-*) userLanguage="hi-IN" ;;
        hy|hy-*) userLanguage="hy-AM" ;;
        ja|ja-*) userLanguage="ja-JP-mac" ;;
        nb|nb-*|no|no-*) userLanguage="nb-NO" ;;
        ne|ne-*) userLanguage="ne-NP" ;;
        nn|nn-*) userLanguage="nn-NO" ;;
        pa|pa-*) userLanguage="pa-IN" ;;
        pt|pt-*) userLanguage="pt-PT" ;;
        sv|sv-*) userLanguage="sv-SE" ;;
        zh-Hant*|zh-TW|zh-HK|zh-MO) userLanguage="zh-TW" ;;
        zh|zh-*) userLanguage="zh-CN" ;;
        *) userLanguage="${userLanguage%%-*}" ;;
    esac
    printlog "Using language '$userLanguage' for download."
    downloadURL="https://download.mozilla.org/?product=firefox-latest-ssl&os=osx&lang=$userLanguage"
    if ! curl -sfL --output /dev/null -r 0-0 $downloadURL; then
        printlog "Download not found for '$userLanguage', using default ('en-US')."
        downloadURL="https://download.mozilla.org/?product=firefox-latest-ssl&os=osx"
    fi
    firefoxVersions=$(curl -fs "https://product-details.mozilla.org/1.0/firefox_versions.json")
    appNewVersion=$(getJSONValue "$firefoxVersions" "LATEST_FIREFOX_VERSION")
    expectedTeamID="43AQ936H96"
    blockingProcesses=( firefox )
    printlog "WARNING for ERROR: Label firefox and firefox_intl should not be used. Instead use firefoxpkg and firefoxpkg_intl as per recommendations from Firefox. It's not fully certain that the app actually gets updated here. firefoxpkg and firefoxpkg_intl will have built in updates and make sure the client is updated in the future." REQ
    ;;
