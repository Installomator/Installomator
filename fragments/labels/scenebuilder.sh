scenebuilder)
    name="SceneBuilder"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        downloadURL=$(downloadURLFromGit gluonhq scenebuilder)
        appNewVersion=$(versionFromGit gluonhq scenebuilder)
    else
        printlog "SceneBuilder 27 and later requires an Apple silicon Mac." ERROR
        cleanupAndExit 95 "SceneBuilder requires Apple silicon" ERROR
    fi
    expectedTeamID="S7ZR395D8U"
    ;;
