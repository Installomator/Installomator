thunderbird_intl)
    name="Thunderbird"
    type="dmg"
    userLanguage=$(unzip -p "/Applications/${name}.app/Contents/Resources/omni.ja" default.locale 2>/dev/null | head -1)
    if [[ -z "$userLanguage" ]]; then
        userLanguage=$(runAsUser defaults read .GlobalPreferences AppleLocale | cut -d "@" -f 1 | tr '_' '-')
    fi
    printlog "Found language $userLanguage to be used for $name."
    case $userLanguage in
        en|en-US|en-CA|es-AR|es-ES|pt-BR) ;;
        en-*) userLanguage="en-GB" ;;
        es-*) userLanguage="es-MX" ;;
        fy*) userLanguage="fy-NL" ;;
        ga*) userLanguage="ga-IE" ;;
        hy*) userLanguage="hy-AM" ;;
        ja*) userLanguage="ja-JP-mac" ;;
        nb*|no*) userLanguage="nb-NO" ;;
        nn*) userLanguage="nn-NO" ;;
        pa*) userLanguage="pa-IN" ;;
        pt*) userLanguage="pt-PT" ;;
        sv*) userLanguage="sv-SE" ;;
        zh-Hant*|zh-TW|zh-HK|zh-MO) userLanguage="zh-TW" ;;
        zh*) userLanguage="zh-CN" ;;
        *) userLanguage="${userLanguage%%-*}" ;;
    esac
    printlog "Using language '$userLanguage' for download."
    downloadURL="https://download.mozilla.org/?product=thunderbird-latest&os=osx&lang=$userLanguage"
    if ! curl -sfL --output /dev/null -r 0-0 $downloadURL; then
        printlog "Download not found for '$userLanguage', using default ('en-US')."
        downloadURL="https://download.mozilla.org/?product=thunderbird-latest&os=osx"
    fi
    appNewVersion=$(curl -fsIL $downloadURL | awk -F releases/ '/^[Ll]ocation:/ {split($2,a,"/"); print a[1]}')
    expectedTeamID="43AQ936H96"
    blockingProcesses=( thunderbird )
    ;;
