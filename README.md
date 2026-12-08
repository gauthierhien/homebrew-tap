# Tap Homebrew de Gauthier Hien

Apps Mac gratuites de [apps.hien.design](https://apps.hien.design), signées et notarisées par Apple.

```bash
brew install gauthierhien/tap/touche
brew install gauthierhien/tap/lostin
```

| Cask | App |
| --- | --- |
| `touche` | [Touche](https://apps.hien.design/app/touche) : raccourcis clavier globaux pour des actions système. |
| `lostin` | [Lostin](https://apps.hien.design/app/lostin) : traduit le texte sélectionné avec DeepL, depuis la barre des menus. |

Les apps se mettent à jour d'elles-mêmes (Sparkle). Pour désinstaller avec les réglages : `brew uninstall --zap <cask>`. La clé DeepL de Lostin reste dans le Trousseau.

Chaque cask est mis à jour par le `scripts/release.sh` de son app à chaque version : [hotkeys-app](https://github.com/gauthierhien/hotkeys-app) pour Touche, [translate-app](https://github.com/gauthierhien/translate-app) pour Lostin.
