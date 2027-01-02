thunderbird_intl|\
thunderbirdintl)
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
        fy|fy-*) userLanguage="fy-NL" ;;
        ga|ga-*) userLanguage="ga-IE" ;;
        hy|hy-*) userLanguage="hy-AM" ;;
        ja|ja-*) userLanguage="ja-JP-mac" ;;
        nb|nb-*|no|no-*) userLanguage="nb-NO" ;;
        nn|nn-*) userLanguage="nn-NO" ;;
        pa|pa-*) userLanguage="pa-IN" ;;
        pt|pt-*) userLanguage="pt-PT" ;;
        sv|sv-*) userLanguage="sv-SE" ;;
        zh-Hant*|zh-TW|zh-HK|zh-MO) userLanguage="zh-TW" ;;
        zh|zh-*) userLanguage="zh-CN" ;;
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
