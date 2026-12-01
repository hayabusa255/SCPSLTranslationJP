# SCPSLTranslationJP — Downloads and code signing

## Windows 11 (x64): Microsoft Store installer

[Get the Japanese translation installer from Microsoft Store](https://apps.microsoft.com/detail/9NCQH8LDRLK5?gl=JP&hl=ja-JP). Exit SCP: Secret Laboratory, open the installer, and select the game's Steam folder if it is not detected. To install a specific version, choose it from the update history. For a beta, enable the Beta/Preview or All filter first.

## Manual ZIP installation (Windows / Linux / Steam Deck)

- [Stable translation ZIP and guide (14.2Fix)](https://github.com/hayabusa255/SCPSLTranslationJP/releases/tag/JP-Ver14.2Fix)
- [Private Beta 3 translation ZIP and guide](https://github.com/hayabusa255/SCPSLTranslationJP/releases/tag/JP-Ver15.0Beta3)
- [All translation releases](https://github.com/hayabusa255/SCPSLTranslationJP/releases), including the [original v15 Private Beta](https://github.com/hayabusa255/SCPSLTranslationJP/releases/tag/JP-Ver15.0Beta)

Download the ZIP for your game version. Exit the game, extract the archive into a folder named after the release tag, and place the folder in `SCP Secret Laboratory/Translations`. Select Japanese in the game settings and restart. To remove a translation, switch the game to another language and remove only the corresponding translation folder.

## Code signing

Microsoft signs the published Store MSIX. Older stand-alone Windows executables were unsigned and are no longer attached to the translation releases. SignPath Foundation signing is not active. See the [Code signing policy](CODE_SIGNING_POLICY.md), [Privacy policy](PRIVACY_POLICY.md) and [Store MSIX build instructions](../NativeStoreMSIX/README.md).
