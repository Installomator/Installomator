klakk)
    name="Klakk"
    type="dmg"
    expectedTeamID="6FGN2P96JJ"
    versionKey="CFBundleVersion"

    # Resolve the publisher's current DMG and build from the same redirect.
    downloadURL=""
    appNewVersion=""
    if klakkHeaders=$(/usr/bin/curl --disable --fail --silent --show-error --head --max-time 20 --proto '=https' \
        "https://tryklakk.com/download/klakk.dmg"); then
        downloadURL=$(printf '%s\n' "$klakkHeaders" | /usr/bin/awk '
            { sub(/\r$/, "") }
            /^HTTP\// { status = $2; locations = 0; location = "" }
            tolower($0) ~ /^location:/ {
                locations++
                sub(/^[^:]*:[[:space:]]*/, "")
                location = $0
            }
            END { if (status == "302" && locations == 1) print location }
        ')
        if [[ "$downloadURL" =~ '^https://downloads\.tryklakk\.com/Klakk-[0-9]+\.[0-9]+\.[0-9]+-([1-9][0-9]*)\.dmg$' ]]; then
            appNewVersion="${match[1]}"
        else
            downloadURL=""
        fi
    fi
    ;;
