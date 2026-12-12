const e=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = Abandonner\r
\r
common-save = Enregistrer\r
\r
common-close = Fermer\r
\r
common-open = Ouvert\r
\r
common-reset = Reset\r
\r
common-restore = Restaurer\r
\r
common-delete = Supprimez\r
\r
common-clear = Nettoyer\r
\r
common-copy = Copie\r
\r
common-rename = Renommer\r
\r
common-back = Précédent\r
\r
common-next = Suivant\r
\r
common-add = Ajouter\r
\r
common-retry = Réessayer\r
\r
common-refresh = Rafraîchir\r
\r
common-loading = Chargement de…\r
\r
common-unknown = inconnue\r
\r
common-none = aucun\r
\r
common-on = Activé\r
\r
common-off = désactivée\r
\r
common-active = Actif\r
\r
common-default = par défaut\r
\r
common-custom = personnalisable\r
\r
common-ok = Ok\r
\r
backend-unavailable = Tauri backend indisponible dans cet aperçu.\r
\r
app-document-title = TwilightMC\r
\r
## Alerts and toasts\r
\r
alert-title = Alerte\r
\r
alert-cancel = Abandonner\r
\r
alert-ok = Ok\r
\r
toast-dismiss = Cliquez pour fermer\r
\r
toast-region-label = Notifications\r
\r
toast-logs-copied = Logs copiés dans le presse-papiers.\r
\r
toast-copy-failed = Échec de la copie : { $error}\r
\r
toast-launch-failed = Échec du lancement : { $error}\r
\r
toast-renamed = Renommé en { $name}.\r
\r
toast-rename-failed = Échec du renommage : { $error}\r
\r
toast-exported-twpack = Exporté { $name } comme .twpack.\r
\r
toast-export-failed = L'exportation a échoué : { $error}\r
\r
toast-shortcut-created = Raccourci créé : { $path}\r
\r
toast-shortcut-failed = Raccourci a échoué : { $error}\r
\r
## Application shell\r
\r
app-name = TwilightMC\r
\r
app-channel = Bêta\r
\r
app-version = TwilightMC { $version}\r
\r
nav-instances = Instances\r
\r
nav-servers = Serveurs & P2P\r
\r
nav-downloads = Téléchargements\r
\r
nav-settings = Réglages\r
\r
nav-accounts = Comptes\r
\r
nav-add-instance = Ajouter une instance\r
\r
nav-manage-accounts = Gérer les comptes\r
\r
nav-manage-signin = gérer & se connecter\r
\r
nav-expand-sidebar = Expand sidebar\r
\r
nav-collapse-sidebar = Réduire la barre latérale\r
\r
nav-back-instances-title = Retour à la bibliothèque d'instance\r
\r
mode-launcher = Lanceur\r
\r
mode-client = Client\r
\r
status-ready = Prêt\r
\r
status-launching = Exécution { $name }…\r
\r
status-launching-server = Exécution { $name } → { $server }…\r
\r
status-launching-world = Exécution { $name } → monde "{ $world }"…\r
\r
status-launch-failed = Échec du lancement\r
\r
status-modpack-installed = Modpack installé.\r
\r
status-instance-trash = Instance déplacée vers la corbeille.\r
\r
status-instance-deleted = Instance supprimée.\r
\r
status-moved-group = Déplacé { $name } vers { $group}.\r
\r
status-ungrouped = { $name } est ungroupé.\r
\r
status-copied = Copié { $name}.\r
\r
status-copy-failed = Échec de la copie : { $error}\r
\r
status-renamed = Renommé { $name } en { $newName}.\r
\r
status-exported = Exporté vers { $path}.\r
\r
status-packing = Emballage avec 7z…\r
\r
status-shortcut-created = Raccourci créé : { $path}\r
\r
status-instance-created = Instance { $name } créée.\r
\r
status-twpack-imported = .twpack imported.\r
\r
status-file-picker-unavailable = Sélecteur de fichiers indisponible dans cette build.\r
\r
status-java-saved = Paramètres Java enregistrés.\r
\r
status-folders-updated = Dossiers mis à jour.\r
\r
status-staging-cleaned = Préparation nettoyée.\r
\r
page-instances-title = Instances\r
\r
page-instances-subtitle = Votre bibliothèque — ouvrez l'assistant ou déposez un pack.\r
\r
page-servers-title = Serveurs & P2P\r
\r
page-servers-subtitle = Créez et exécutez des serveurs locaux avec le tunnel Minekube Connect.\r
\r
page-downloads-title = Téléchargements\r
\r
page-downloads-subtitle = Les téléchargements directs se font dans une étape ultérieure.\r
\r
header-back-instances = Retour aux instances\r
\r
action-add-instance = Ajouter une instance\r
\r
action-instance-folder = Dossier de l'instance\r
\r
action-install-mrpack = Install .mrpack\r
\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
\r
action-settings = Réglages\r
\r
filter-instances = Filtrer les instances…\r
\r
console-title = Tiroir de console (Journaux en temps réel)\r
\r
console-running = en cours d'exécution\r
\r
console-clear = Nettoyer\r
\r
console-copy = Copie\r
\r
console-kill = Éliminer\r
\r
console-hide = Cacher\r
\r
console-collapse = Réduire la console\r
\r
console-expand = Développer la console\r
\r
console-collapse-short = Réduire\r
\r
console-kill-title = Tuer le processus de jeu\r
\r
console-empty = La sortie du jeu apparaît ici une fois que vous lancez.\r
\r
console-kill-requested = kill demandé\r
\r
console-exit-code = Le lanceur a découvert que le processus s'était terminé, avec le code de sortie { $code }, ou 0x{ $hex}.\r
\r
## Instance grid and card\r
\r
grid-aria = Instances\r
\r
grid-no-match = Aucune instance ne correspond à "{ $query}".\r
\r
grid-empty-title = Pas encore d'instances\r
\r
grid-empty-body = Créez en une depuis une liste de versions, ou déposez un .mrpack / .twpack dans l'assistant.\r
\r
grid-add = Ajouter une instance\r
\r
instance-never-played = Jamais joué\r
\r
instance-menu = Menu\r
\r
instance-play = Jouer\r
\r
instance-edit = Modifier l'instance\r
\r
instance-open-folder = Ouvrir le dossier\r
\r
instance-view-logs = Voir les logs\r
\r
instance-delete = Supprimez\r
\r
instance-meta-never = Minecraft { $version}\r
\r
instance-meta-played = Minecraft { $version }, joué pour la dernière fois le { $date }, total joué pour { $duration}\r
\r
instance-mods-count =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } installé\r
\r
instance-name = Nom de l'instance\r
\r
## Instance context panel\r
\r
ctx-aria = Détails de l'instance sélectionnée\r
\r
ctx-close-title = Fermer le panneau (Échap)\r
\r
ctx-close-aria = Effacer la sélection et fermer le panneau de l'instance\r
\r
ctx-change-icon-title = Changer l'icône de l'instance\r
\r
ctx-change-icon-aria = Changer l'icône pour cette instance\r
\r
ctx-rename-title = Renommer l'instance\r
\r
ctx-rename-aria = Renommer l'instance\r
\r
ctx-group = Groupes\r
\r
ctx-launch-title = Lancer { $name}\r
\r
ctx-launch-running = Une partie est déjà en cours d'exécution\r
\r
ctx-kill-title = Arrêter la partie en cours\r
\r
ctx-change-group-title = Déplacer cette instance vers un autre groupe\r
\r
ctx-group-none = Aucun groupe\r
\r
ctx-new-group = Nouveau groupe…\r
\r
ctx-add-group = Ajouter\r
\r
ctx-folder-title = Ouvre le dossier d'instance\r
\r
ctx-folder-unknown = Stockage inconnu\r
\r
ctx-export-zip-title = Exporter cette instance en .zip\r
\r
ctx-export-twpack-title = Exporter cette instance en .twpack compressé (7z)\r
\r
ctx-copy-title = Cloner cette instance\r
\r
ctx-shortcut-title = Créer un raccourci de bureau qui lance cette instance\r
\r
action-launch = Lancer\r
\r
action-kill = Éliminer\r
\r
action-edit = Editer\r
\r
action-change-group = Changer de groupe\r
\r
action-folder = Répertoire\r
\r
action-export = Exportation\r
\r
action-export-twpack = Export .twpack\r
\r
action-copy = Copie\r
\r
action-delete = Supprimez\r
\r
action-shortcut = Créer un raccourci\r
\r
action-rename = Renommer\r
\r
## Durations (Fluent plural selectors)\r
\r
duration-hours =\r
    { $hours ->\r
        [une] { $hours } heure\r
       *[autre] { $hours } heures\r
    }\r
\r
duration-minutes =\r
    { $minutes ->\r
        [une] { $minutes } minute\r
       *[autre] { $minutes } minutes\r
    }\r
\r
duration-seconds =\r
    { $seconds ->\r
        [one] { $seconds } seconde\r
       *[other] { $seconds } secondes\r
    }\r
\r
## Client mode\r
\r
client-no-account = Aucun compte sélectionné\r
\r
client-no-account-body = Choisissez ou créez un compte pour voir votre personnage ici.\r
\r
client-open-accounts = Ouvrir le gestionnaire de compte\r
\r
client-skin-title = Permuter le PNG du skin\r
\r
client-cape-title = Échanger le cap PNG\r
\r
client-reset-title = Retour au look par défaut\r
\r
client-skin = Peau…\r
\r
client-cape = Cap-…\r
\r
client-reset = Reset\r
\r
client-quick-launch = Lancement rapide\r
\r
client-no-instances = Pas encore d'instances\r
\r
client-console-title = Ouvrir le tiroir de console\r
\r
client-console = Console\r
\r
client-launch = LANCER LE JEU\r
\r
client-game-running = PARTIE EN COURS…\r
\r
client-no-instance = aucune instance sélectionnée\r
\r
client-my-servers = Mes serveurs\r
\r
client-servers-note = vous seul décidez de ce qui vit ici\r
\r
client-join = Rejoindre\r
\r
client-join-title = Rejoindre { $address } avec { $instance}\r
\r
client-remove-pin = Retirer de mes serveurs\r
\r
client-no-pins = Aucun serveur épinglé pour le moment — ajoutez-en un ci-dessous.\r
\r
client-pin-name = Nom\r
\r
client-pin-address = host.or.ip[:port]\r
\r
client-pin = Épingler\r
\r
client-pin-invalid = L'adresse doit être un nom d'hôte (optionnellement hôte:port).\r
\r
accounts-overview = Aperçu\r
\r
accounts-add = Ajouter un compte\r
\r
accounts-saved = Comptes enregistrés\r
\r
accounts-sections-aria = Sections des comptes\r
\r
accounts-overview-title = Aperçu du compte\r
\r
accounts-overview-desc = Le personnage se lance à l'utilisation, avec la couche extérieure de chapeau/veste incluse.\r
\r
accounts-preview-title = Aperçu { $name}\r
\r
accounts-active-badge = ACTIF\r
\r
accounts-uuid = UUID du profil\r
\r
accounts-skin-source = Source du skin\r
\r
accounts-cape = Cap\r
\r
accounts-renewable = Jeton renouvelable\r
\r
accounts-skin-default = par défaut (Steve/Alex)\r
\r
accounts-skin-custom = skin personnalisé\r
\r
accounts-cape-custom = cape personnalisée\r
\r
accounts-none = aucun\r
\r
accounts-token-yes = oui — mise à jour silencieuse disponible\r
\r
accounts-token-no = non\r
\r
accounts-empty-title = Pas encore de compte\r
\r
accounts-empty-body = Ajoutez un profil hors ligne, connectez-vous avec Ely.by ou Microsoft, ou pointez sur n'importe quel serveur Yggdrasil personnalisé — tout est présent dans la section Ajouter un compte.\r
\r
accounts-add-one = Ajouter un compte\r
\r
accounts-add-title = Ajouter un compte\r
\r
accounts-add-desc = Profils hors ligne, Ely.by (navigateur ou code de périphérique), Microsoft et des serveurs Yggdrasil personnalisés.\r
\r
accounts-saved-title = Comptes enregistrés\r
\r
accounts-saved-desc = Définir le profil actif, renouveler les jetons en silence, éditer les skins — ou supprimer les comptes.\r
\r
account-type-offline = Hors ligne\r
\r
account-type-microsoft = Microsoft\r
\r
account-type-elyby = Ely.by\r
\r
account-type-yggdrasil = Yggdrasil\r
\r
account-skin-cape-title = Peau & cape\r
\r
account-refresh-title = Renouveler silencieusement le jeton de ce compte\r
\r
account-refreshing = Rafraîchissement de…\r
\r
account-refresh = Actualiser le jeton\r
\r
account-set-active = Activé\r
\r
account-remove = Retirer\r
\r
accounts-remove-confirm-title = Supprimer { $name}?\r
\r
accounts-remove-confirm = Ce compte et ses données de skin enregistrées seront supprimés du lanceur. Vous pourrez l'ajouter plus tard.\r
\r
accounts-removed = Compte supprimé\r
\r
account-no-accounts = Pas encore de compte — ajoutez en un ci-dessus.\r
\r
account-skin-label = Thème :\r
\r
account-cape-label = Cap:\r
\r
account-editor-save = Enregistrer\r
\r
account-editor-clear = Nettoyer\r
\r
choose-skin = Choisir un skin PNG\r
\r
choose-cape = Choisir un cap PNG\r
\r
filter-png-textures = PNG textures\r
\r
## Sign in\r
\r
signin-tab-offline = Hors ligne\r
\r
signin-tab-elyby = Ely.by\r
\r
signin-tab-microsoft = Microsoft\r
\r
signin-tab-custom = Personnalisé\r
\r
signin-offline-placeholder = Nom d'utilisateur hors ligne (3-16 lettres, chiffres, _)\r
\r
signin-offline-uuid = Aperçu UUUID JVM v3 :\r
\r
signin-offline-note = Pas de mot de passe, pas de validation — le jeu fonctionne comme ce nom d'utilisateur avec un UUID déterministe hors ligne.\r
\r
signin-add = Ajouter\r
\r
signin-ms = Connectez-vous avec Microsoft\r
\r
signin-ms-note = Un code d’appareil ouvre la connexion à microsoft.com/link — aucun mot de passe n’entre jamais dans le lanceur.\r
\r
signin-requesting = Demande d'un code d'appareil…\r
\r
signin-enter-code = Entrez ce code à\r
\r
signin-device-code = Code de l'appareil\r
\r
signin-copied = Copié\r
\r
signin-copy-code = Copier le code\r
\r
signin-restart = Redémarrer\r
\r
signin-waiting = En attente que vous finissiez de vous connecter à…\r
\r
signin-signed-in = Connecté - compte enregistré.\r
\r
signin-ely-done = Connecté - le compte Ely.by est sauvegardé et actif.\r
\r
signin-another = Se connecter à un autre compte\r
\r
signin-ely-title = Connectez-vous avec Ely.by\r
\r
signin-ely-browser = Se connecter avec le navigateur (recommandé)\r
\r
signin-ely-waiting = En attente du navigateur…\r
\r
signin-ely-browser-note = Ouvre account.ely.by dans votre navigateur et retourne automatiquement — aucun mot de passe n'entre jamais dans le launcher.\r
\r
signin-ely-device = Utiliser un code d'appareil à la place\r
\r
signin-ely-open = Ouvrir la page\r
\r
signin-ely-classic = Identification classique (par défaut) — nom d'utilisateur et mot de passe\r
\r
signin-ely-classic-note = Votre skin, cape et UUID viennent d'Ely.by. Lance l'injection de l'agent authlib-injector vérifié SHA-256 destiné à authserver.ely.by — pas d'URL à configurer.\r
\r
signin-username-email = Nom d'utilisateur ou e-mail Ely.by\r
\r
signin-password = Mot de passe\r
\r
signin-signing-in = Connexion à…\r
\r
signin-sign-in = Se connecter\r
\r
signin-custom-url = URL du serveur (authlib-injector)\r
\r
signin-custom-username = Nom d'utilisateur (3-16 lettres, chiffres, _)\r
\r
signin-skin-png = Skin PNG:\r
\r
signin-cape-png = Cape PNG:\r
\r
signin-add-custom = Ajouter un compte personnalisé\r
\r
signin-custom-note = Le lanceur récupère automatiquement l'agent authlib-injector vérifié SHA-256 dans <shared>/libraries/ lors du prochain lancement de ce compte.\r
\r
## Settings\r
\r
settings-sections-aria = Sections des paramètres\r
\r
settings-back-title = Retour à la bibliothèque d'instance\r
\r
settings-appearance = Apparence\r
\r
settings-java = Java & Mémoire\r
\r
settings-horizon = Moteur d'horizon\r
\r
settings-storage = Dossiers\r
\r
settings-api = Services\r
\r
settings-accessibility = Accessibilité\r
\r
settings-about = À propos & Mises à jour\r
\r
settings-accounts-title = Ouvrir la page Comptes dédiés\r
\r
settings-appearance-title = Apparence\r
\r
settings-appearance-desc = Le mode thème et l'accent qui rappellent le lanceur entier.\r
\r
settings-theme = Thème\r
\r
settings-theme-ground-title = { $name }: { $ground}\r
\r
settings-dark-ground = Terres sombres\r
\r
settings-light-ground = Sol clair\r
\r
settings-accent = Couleur d'accentuation\r
\r
settings-icon-pack = Pack d'icônes\r
\r
settings-icon-pack-desc = Le jeu de glyphes utilisé à travers le lanceur. Fluent (Auto) suit le thème.\r
\r
pack-hint-fluent-auto = Freesm Fluent · suit le thème\r
\r
pack-hint-fluent = Freesm Fluent · encre légère\r
\r
pack-hint-fluent_dark = Freesm Fluent · encre blanche\r
\r
pack-hint-breeze_dark = Prisme · Brise de KDE sombre\r
\r
pack-hint-breeze_light = Prisme · Lumière brise KDE\r
\r
pack-hint-pe_colored = Prisme · quadri PE\r
\r
pack-hint-twemoji = Glyphes Emoji · l'apparence classique\r
\r
theme-preset-twilight-dark = Sombre crépuscule\r
\r
theme-preset-twilight-light = Lumière crépusculaire\r
\r
theme-preset-catppuccin-latte = Latte Catppuccin\r
\r
theme-preset-catppuccin-frappe = Catppuccin Frappé\r
\r
theme-preset-catppuccin-macchiato = Catppuccin Macchiato\r
\r
theme-preset-catppuccin-mocha = Catppuccin Mocha\r
\r
theme-preset-nord = Nord\r
\r
theme-preset-tokyo-night = Tokyo Night\r
\r
theme-preset-gruvbox-dark = Gruvbox Sombre\r
\r
theme-preset-gruvbox-light = Lumière Gruvbox\r
\r
theme-preset-high-contrast = Contraste élevé\r
\r
icon-pack-fluent-auto = Fluent (Auto)\r
\r
icon-pack-fluent = Lumière fluide\r
\r
icon-pack-fluent_dark = Fluent Dark\r
\r
icon-pack-breeze_dark = Brise Sombre\r
\r
icon-pack-breeze_light = Lumière de brise\r
\r
icon-pack-pe_colored = Prisme de couleur PE\r
\r
icon-pack-twemoji = Twemoji\r
\r
settings-custom-theme = Créer un thème personnalisé\r
\r
settings-custom-theme-desc = Construisez votre propre palette; il vit dans ce navigateur et rejoint la grille ci-dessus.\r
\r
settings-theme-name = Nom du thème\r
\r
settings-ground-type = Type de sol\r
\r
settings-dark = Sombre\r
\r
settings-light = Lumière\r
\r
settings-token-bg1 = Toile\r
\r
settings-token-bg2 = Surface\r
\r
settings-token-bg3 = Subtil\r
\r
settings-token-border1 = Border\r
\r
settings-token-fg1 = Texte du texte\r
\r
settings-token-fg2 = Texte en sourdine\r
\r
settings-token-accent1 = Accent\r
\r
settings-token-accent2 = Accentuation des étoiles\r
\r
settings-token-color-label = { $label } couleur\r
\r
settings-token-hex-label = { $label } hex\r
\r
settings-clone-theme = Cloner le thème actif\r
\r
settings-save-theme = Enregistrer le thème\r
\r
settings-import-export = Importer / exporter\r
\r
settings-theme-json = Coller un JSON de thème exporté ici\r
\r
settings-export-draft = Exporter le brouillon\r
\r
settings-import-json = Importer depuis JSON\r
\r
settings-clone-title = Copier les couleurs du thème actif dans le constructeur\r
\r
settings-export-title = Écrit le brouillon du constructeur dans le champ\r
\r
settings-import-title = Enregistre le JSON dans le champ en tant que thème personnalisé et l'applique\r
\r
settings-custom-loaded = Vous avez chargé les jetons du thème actif — modifiez et sauvegardez.\r
\r
settings-theme-saved = « { $name }» enregistré.\r
\r
settings-theme-deleted = Thème supprimé.\r
\r
settings-theme-exported = Thème JSON écrit ci-dessous — copiez-le pour le partager.\r
\r
settings-theme-expected = Objet de thème attendu.\r
\r
settings-theme-imported = Importé « { $name}».\r
\r
settings-theme-import-failed = Échec de l'importation : { $error}\r
\r
settings-delete-theme = Supprimer { $name}\r
\r
settings-language = Langue\r
\r
settings-language-desc = Choisissez la langue du launcher. Les modifications s'appliquent immédiatement.\r
\r
language-en-US = Anglais (US)\r
\r
language-vi-VN = Tiéng Vie<unk> ·t (En cours)\r
\r
settings-language-translations-title = Aidez à traduire TwilightMC\r
\r
settings-language-fluent-desc = Toutes les chaînes de caractères sont des fichiers .ftl fluides du projet dans locales/<lang>/main.ftl. Les traductions sont conduites par la communauté sur Crowdin — les langues manquantes sont en anglais.\r
\r
settings-crowdin = Traduire sur Crowdin\r
\r
settings-java-title = Java & Mémoire\r
\r
settings-java-desc = Quelle JVM exécute le jeu et combien de mémoire il reçoit.\r
\r
settings-java-runtime = Exécution de Java\r
\r
settings-java-auto = Découverte automatique (recommandé)\r
\r
settings-java-option = Java { $major } — { $home}\r
\r
settings-java-custom-option = Personnalisé — { $path}\r
\r
settings-java-probing = Analyse des origines du système…\r
\r
settings-java-none = Aucun runtime détecté.\r
\r
settings-java-rescan = Rescan JREs\r
\r
settings-java-browse = Parcourir / Ajouter une… Java personnalisée\r
\r
settings-java-checking = Vérification de…\r
\r
settings-java-apply = Appliquer\r
\r
settings-java-active = Temps d'exécution actif:\r
\r
settings-java-auto-lower = découverte automatique\r
\r
settings-java-not-applied = (sélection non encore appliquée)\r
\r
settings-java-added = Ajout de Java { $major } ({ $version})\r
\r
settings-java-applied = Appliqué. Les lancements utiliseront cette exécution.\r
\r
settings-java-reverted = Remise à la découverte automatique.\r
\r
settings-java-active-badge = Actif\r
\r
settings-memory-title = Allocation mémoire\r
\r
settings-memory-hint = 0 = par défaut du lanceur. Recommandé : 2048-4096.\r
\r
settings-save-java = Enregistrer les paramètres Java\r
\r
settings-gc-preset = Préréglage Collecteur des déchets\r
\r
settings-gc-default = Par défaut (JVM)\r
\r
settings-gc-auto = Auto (smart)\r
\r
settings-gc-zgc = Générer ZGC\r
\r
settings-gc-shenandoah = Shenandoah GC\r
\r
settings-gc-aikar = G1GC d'Aikar\r
\r
settings-gc-custom = Personnalisé\r
\r
settings-gc-extra = Extra JVM arguments\r
\r
settings-gc-preview = Aperçu des drapeaux JVM en direct\r
\r
settings-gc-badge-15plus = Java 15+\r
\r
settings-gc-badge-21to23 = Java 21-23\r
\r
settings-gc-badge-8to25 = Java 8-25\r
\r
settings-gc-badge-8u20 = Java 8u20+\r
\r
settings-choose-java = Sélectionnez un exécutable Java\r
\r
filter-java = Java\r
\r
settings-horizon-title = Moteur d'horizon\r
\r
settings-horizon-desc = Le moteur natif de la rouille. Les instances créées avec le chargeur Horizon exécutent des mondes vanilla sans JVM ; le lanceur télécharge et vérifie les ressources de Mojang dans la boutique partagée avant chaque lancement. Le binaire n'est jamais fourni — pointez le lanceur sur votre propre build.\r
\r
settings-horizon-store = horizon-ressources/ + actifs/objets/…\r
\r
settings-horizon-binary = Horizon binaire\r
\r
settings-horizon-placeholder = C:\\Horizon\\horizon.exe (vide = non configuré)\r
\r
settings-horizon-browse = Parcourir…\r
\r
settings-horizon-save = Enregistrer\r
\r
settings-horizon-configured = Configuré\r
\r
settings-horizon-not-configured = Non configuré\r
\r
settings-horizon-missing = (fichier non trouvé)\r
\r
settings-horizon-saved = Sauvegardé. Les instances Horizon se lanceront avec ce binaire.\r
\r
settings-horizon-cleared = Effacé. Les instances Horizon ne peuvent pas être lancées tant qu'un binaire n'est pas défini.\r
\r
settings-horizon-contract = Contrat de lancement :\r
\r
settings-horizon-contract-note = Les flux de sortie Horizon se trouvent dans le tiroir de la console ; l'arrêt du moteur utilise le même arrêt de l'arborescence de processus que les instances Java.\r
\r
settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>\r
\r
settings-horizon-detect = Détecter les fichiers installés\r
\r
settings-horizon-detected = Compilations détectées\r
\r
settings-horizon-none-detected = Aucune construction locale trouvée.\r
\r
settings-horizon-use = Utiliser\r
\r
settings-horizon-releases = Versions disponibles\r
\r
settings-horizon-latest = Dernière version stable\r
\r
settings-horizon-install = Installer la version\r
\r
settings-horizon-installed = Installé { $tag }. Il est maintenant le binaire Horizon actif.\r
\r
settings-horizon-no-platform = Aucune version publiée n'existe pour cette plateforme.\r
\r
dev-mode-unlocked = Mode développeur déverrouillé.\r
\r
settings-dev-title = Développeur\r
\r
settings-dev-desc = Des outils avancés de diagnostic et de débogage pour les développeurs de lanceurs et de mods. Les changements ici affectent chaque lancement de JVM.\r
\r
settings-dev-hint = Version de TwilightMC\r
\r
settings-dev-mode = Mode développeur\r
\r
settings-dev-mode-desc = Révéle les outils de développement et active le raccourci de l'inspecteur WebView (F12 / Ctrl+Maj+I).\r
\r
settings-dev-open-devtools = Open Webview DevTools\r
\r
settings-dev-debugging = Modification et débogage\r
\r
settings-dev-jdwp = Débogueur JDWP (lance JVM)\r
\r
settings-dev-jdwp-port = Port JDWP\r
\r
settings-dev-mixin = Exportation de débogage de Mixin + journalisation détaillée\r
\r
settings-dev-filesystem = Systèmes de fichiers & diagnostics CAS\r
\r
settings-dev-symlinks = Liens symboliques non privilégiés\r
\r
settings-dev-symlinks-na = Non applicable sur cette plateforme\r
\r
settings-dev-cas-root = CAS blob root\r
\r
settings-dev-link-strategy = Stratégie de liaison\r
\r
settings-dev-refresh = Rafraîchir les diagnostics\r
\r
settings-dev-storage = Stockage et mise en scène\r
\r
settings-dev-inspect-config = Inspecter twilight_config.json\r
\r
settings-dev-config-title = Configuration du lanceur brut\r
\r
settings-dev-close = Fermer\r
\r
dev-actions-title = Actions de développement\r
\r
dev-copy-command = Copier la commande de lancement brut\r
\r
dev-copy-id = Copier l'ID de l'instance / Slug\r
\r
dev-copy-path = Copier le chemin de stockage\r
\r
dev-copied-command = Commande de lancement brute copiée.\r
\r
dev-copied-id = Identifiant de l'instance copié.\r
\r
dev-copied-path = Chemin d'accès de stockage copié.\r
\r
settings-choose-horizon = Sélectionnez le moteur Horizon binaire\r
\r
filter-executable = Exécutable\r
\r
settings-folders-title = Dossiers\r
\r
settings-folders-desc = Lorsque les instances, les bibliothèques, les mods et les téléchargements sont en direct. Les entrées vides conservent la valeur par défaut dans le dossier de données de l'application.\r
\r
cas-title = Liens globaux CAS & Zéro-Copier\r
\r
cas-desc = Un magasin partagé avec contenu adressé (u-style) déduplique les jarres de mod à travers les instances tandis que le lancement continue de fonctionner — le lien des mods à partir du CAS au lieu de dupliquer.\r
\r
cas-enable = Utiliser les liens matériels CAS / liens symboliques/jonctions\r
\r
cas-stats-blobs = CAS blobs: { $count }\r
\r
cas-stats-size = Taille CAS : { $size}\r
\r
cas-refresh = Rafraîchir\r
\r
cas-optimize = Optimiser & Deduplicate Instances\r
\r
cas-done-deduplicate = Fichier { $files } optimisé — récupéré { $size}.\r
\r
cas-gc = Nettoyer le cache non utilisé (GC)\r
\r
cas-done-gc = Supprimé { $count } blob(s) CAS inutilisés ({ $size } récupérés).\r
\r
settings-app-data = Dossier des données de l'application\r
\r
settings-open-app-data = Ouvrir le dossier de données de l'application dans l'explorateur de fichiers\r
\r
settings-folder-default = (par défaut)\r
\r
settings-folder-custom = (personnalisé)\r
\r
settings-folder-reset-title = Retour au sous-répertoire de données d'application par défaut\r
\r
settings-folder-pick = Choisir un répertoire\r
\r
settings-folder-open = Ouvrir ce dossier dans l'explorateur de fichiers\r
\r
settings-staging = Staging: { $path}\r
\r
settings-purge = Purger la pré-production\r
\r
settings-purge-title = Purge la zone de stockage\r
\r
settings-purge-running = Indisponible pendant qu'une partie est en cours d'exécution\r
\r
settings-folder-instances = Instances\r
\r
settings-folder-instances-hint = Bibliothèque d'instance ; adopte une boutique Prism ou FreesmLauncher existante lorsqu'elle est présente\r
\r
settings-folder-shared = Bibliothèques et actifs partagés\r
\r
settings-folder-shared-hint = La bibliothèque d'artefact lance le tirage à partir de\r
\r
settings-folder-versions = Versions\r
\r
settings-folder-versions-hint = Métadonnées et jars de version\r
\r
settings-folder-mods = Mods\r
\r
settings-folder-mods-hint = Dossier des mods centraux / cache\r
\r
settings-folder-icons = Icônes\r
\r
settings-folder-icons-hint = Icônes d'instance personnalisées\r
\r
settings-folder-java = Exécution de Java\r
\r
settings-folder-java-hint = Téléchargement automatique de Java\r
\r
settings-folder-skins = Skins\r
\r
settings-folder-skins-hint = Magasin de skins locaux & capes gratuits\r
\r
settings-folder-downloads = Téléchargements\r
\r
settings-folder-downloads-hint = Téléchargements et mise en scène temporaire\r
\r
settings-folder-servers = Serveurs\r
\r
settings-folder-servers-hint = Gestionnaire de serveur racine (un dossier par serveur)\r
\r
settings-api-title = Services\r
\r
settings-api-desc = Clés optionnelles pour les API tierces. Le lanceur fonctionne entièrement sans eux — chaque flux par défaut est sans clé.\r
\r
settings-cf-key = Clé API CurseForge\r
\r
settings-cf-configured = (configuré)\r
\r
settings-cf-not-set = (pas défini)\r
\r
settings-cf-desc = Facultatif : obtenez votre propre clé à partir de CurseForge pour Studios, ou obtenez en une via Freesm Launcher si vous préférez. Utilisé par le navigateur de mods CurseForge intégré et pour télécharger automatiquement les mods depuis les packs de CurseForge importés, sauvegardés localement et jamais intégrés.\r
\r
settings-cf-enabled = Activer l'intégration de CurseForge\r
\r
settings-cf-enabled-hint = Désactive chaque appel à l'API CurseForge. Les importations sans clef et les téléchargements de Modrinth continuent de fonctionner.\r
\r
settings-cf-get-key = Obtenez votre clé API CurseForge sur console.curseforge.com\r
\r
settings-cf-placeholder-saved = ••••••••••••• (enregistré - collez une nouvelle clé pour remplacer)\r
\r
settings-cf-placeholder = Collez votre clé API CurseForge\r
\r
settings-cf-save-title = Enregistrer la clé API de CurseForge (vierge la supprime)\r
\r
settings-cf-saved = Sauvegardé. Les packs CurseForge importés résoudront leurs téléchargements de mod.\r
\r
settings-cf-cleared = Effacé. Le flux de clés zéro (mods Mods de base Modrinth + importation manuelle) reste actif.\r
\r
settings-a11y-title = Accessibilité\r
\r
settings-a11y-desc = Profils d'assistance qui adaptent les suggestions, installent et installent la configuration de pré-lancement pour les utilisateurs de lecteurs d'écran et de sous-titres.\r
\r
settings-blind-title = Mode aveugle\r
\r
settings-blind-desc = Lecteur d'écran et navigation audio. Suggère l'accès à Minecraft et les mods audio spatiaux sur tissu; Fabric est fortement recommandé sur Vanilla ou Horizon.\r
\r
settings-blind-aria = Mode aveugle (lecture d'écran et navigation audio) : suggère l'accès Minecraft sur Fabric et recommande Fabric sur Vanilla ou Horizon\r
\r
settings-blind-toggle = Activer/désactiver le mode aveugle\r
\r
settings-deaf-title = Mode Sourd\r
\r
settings-deaf-desc = Légendes fermées et indices sonores visuels. Force showSubtitles:true dans options.txt avant chaque lancement et suggère des mods en tissu visuel.\r
\r
settings-deaf-aria = Mode Sourd (sous-titres fermés et sons visuels): force showSubtitles true dans options.txt avant le lancement et suggère des mods Fabric visuel-sound\r
\r
settings-deaf-toggle = Activer/désactiver le mode Sourd\r
\r
settings-a11y-status = Le mode aveugle est { $blind }. Le mode sourd est { $deaf}.\r
\r
settings-about-title = À propos & Mises à jour\r
\r
settings-about-desc = Informations sur la construction et les liens du projet.\r
\r
settings-about-version = TwilightMC { $version}\r
\r
settings-about-channel = Bêta\r
\r
settings-github = GitHub repository\r
\r
settings-releases = Versions (versions stables)\r
\r
settings-report = Signaler un problème\r
\r
settings-kofi = Soutien sur Ko-fi\r
\r
settings-about-footer = Un lanceur Minecraft open-source. Vanilla, Fabric et Quilt aujourd'hui; plus de chargeurs atterrissent dans les étapes suivantes.\r
\r
## Edit instance\r
\r
edit-sections-aria = Sections de l'instance\r
\r
edit-back = Retour à la page d'accueil\r
\r
edit-components = Composants de version\r
\r
edit-mods = Mods\r
\r
edit-screenshots = Captures d'écran\r
\r
edit-logs = Journaux\r
\r
edit-settings = Réglages\r
\r
edit-components-title = Composants de version\r
\r
edit-components-desc = La pile de versions avec laquelle cette instance est lancée.\r
\r
edit-components-mc = Minecraft { $version}\r
\r
edit-components-loader = Chargeur : { $loader}\r
\r
edit-components-last = Joué pour la dernière fois : { $date}\r
\r
edit-components-never = Jamais\r
\r
edit-components-future = Le changement de composant de version (haut/downgrade avec progression) se produit dans une étape ultérieure.\r
\r
edit-mods-desc = Chaque .jar dans le dossier des mods de cette instance; bascule le renommage en place.\r
\r
edit-mods-installed = Installé ({ $count})\r
\r
edit-filter-mods = Filtrer les mods…\r
\r
edit-get-more-mods-title = Parcourir et installer les mods directement depuis Modrinth\r
\r
edit-get-more-mods = Obtenir plus de mods\r
\r
edit-enable = Activer\r
\r
edit-disable = Désactiver\r
\r
edit-delete-mod = Supprimer { $name}\r
\r
edit-mods-loading = Chargement des mods…\r
\r
edit-mods-empty = Aucun mod installé — utilisez Ajouter un mod pour choisir des fichiers .jar ou Obtenez plus de mods.\r
\r
edit-add-mod = Add Mod\r
\r
edit-open-mods = Ouvrir le dossier Mods\r
\r
edit-open-mods-title = Ouvre le dossier des mods d'instance\r
\r
edit-worlds = Mondes\r
\r
edit-worlds-title = Mondes\r
\r
edit-worlds-desc = Mondes en mode solo dans minecraft/saves. Les sauvegardes sont des archives zip dans le dossier de sauvegarde de l'instance.\r
\r
worlds-installed = Mondes ({ $count})\r
\r
worlds-launch = Jouer\r
\r
worlds-launch-title = Lance le jeu directement dans { $name}\r
\r
worlds-backup = Sauvegarde\r
\r
worlds-backup-title = Zips { $name } dans le dossier des sauvegardes\r
\r
worlds-backup-done = Sauvegardé { $name } → { $path}\r
\r
worlds-loading = Chargement des mondes…\r
\r
worlds-empty = Pas encore de mondes — créez un dans le jeu et il apparaît ici.\r
\r
worlds-backups = Sauvegardes ({ $count})\r
\r
worlds-backups-empty = Pas encore de sauvegardes — utilisez la sauvegarde pour zipper un monde.\r
\r
worlds-open-backups = Ouvrir le dossier des sauvegardes\r
\r
worlds-open-backups-title = Ouvre le dossier des sauvegardes d'instance\r
\r
worlds-restore-title = Restaure le monde à l'intérieur de { $name } dans le dossier des sauvegardes\r
\r
worlds-restore-confirm-title = Restaurer cette sauvegarde ?\r
\r
worlds-restore-confirm = La restauration du monde à l'intérieur de { $name } remplace le dossier actuel du monde du même nom. Le jeu ne devrait pas être en cours d'exécution.\r
\r
worlds-restore-done = Récupération du monde de { $name}.\r
\r
edit-resourcepacks = Packs de ressources\r
\r
edit-resourcepacks-title = Packs de ressources\r
\r
edit-resourcepacks-desc = Archiver les archives dans minecraft/resourcepacks, le plus récent en premier.\r
\r
edit-shaderpacks = Packs de Shader\r
\r
edit-shaderpacks-title = Packs de Shader\r
\r
edit-shaderpacks-desc = Archives de Shader dans minecraft/shaderpacks, les plus récentes en premier.\r
\r
packs-installed = Installé ({ $count})\r
\r
packs-loading = Chargement des packs…\r
\r
packs-empty = Pas encore de packs — téléchargez en un depuis Modrinth ou importez un .zip.\r
\r
packs-browse-packs = Parcourir les packs de ressources sur Modrinth\r
\r
packs-browse-shaders = Parcourir les packs de Shader sur Modrinth\r
\r
packs-browse-title = Recherche dans Modrinth des packs compatibles avec cette version\r
\r
packs-add = Importer un fichier .zip…\r
\r
packs-add-title = Choisir les archives du pack à importer\r
\r
packs-open-packs = Ouvrir le dossier des packs de ressources\r
\r
packs-open-packs-title = Ouvre le dossier resourcepacks\r
\r
packs-open-shaders = Ouvrir le dossier des packs de Shader\r
\r
packs-open-shaders-title = Ouvre le dossier des shaderpacks\r
\r
packs-download = Télécharger\r
\r
packs-download-title = Télécharge le pack sélectionné dans le dossier des packs\r
\r
packs-downloaded = Téléchargé { $name}.\r
\r
packs-delete-confirm-title = Supprimer ce pack ?\r
\r
packs-delete-confirm = Supprime { $name } du dossier des packs pour de bon.\r
\r
packs-fonts-confirm-title = Le pack de ressources contient des polices\r
\r
packs-fonts-confirm =\r
    { $name } contient { $count } { $count ->\r
        [one] fichier de police\r
       *[other] fichiers de police\r
    }: { $fonts }.\r
    \r
    \r
    \r
    Minecraft 1.20.5 et plus récent peut exécuter du code à partir d'une police .ttf malveillante dans un pack de ressources (Minecraft2Shell). Seuls les packs en confiance sont importés.\r
\r
packs-fonts-confirm-action = Importer quand même\r
\r
packs-fonts-cancelled = L'import a été annulé : { $name } contient des polices et n'a pas été copié.\r
\r
screenshots-copy-image = Copier l'image\r
\r
screenshots-copy-path = Copier le chemin\r
\r
screenshots-copied-image = Image copiée dans le presse-papiers.\r
\r
screenshots-copied-path = Chemin copié dans le presse-papiers.\r
\r
screenshots-open-folder = Ouvrir le dossier\r
\r
screenshots-copy-image-error = La capture d'écran n'est pas encore chargée.\r
\r
screenshots-preview-unavailable = Aperçu indisponible\r
\r
logs-copy-log = Copier le journal\r
\r
logs-copied-log = Journal copié dans le presse-papiers.\r
\r
logs-empty-content = (fichier journal vide)\r
\r
logs-select-hint = Sélectionnez un log ou un rapport de plantage pour afficher son contenu.\r
\r
screenshots-delete-confirm-title = Supprimer cette capture d'écran ?\r
\r
screenshots-delete-confirm = Supprime { $name } du dossier des captures d'écran pour de bon.\r
\r
screenshots-deleted = Capture d'écran supprimée.\r
\r
edit-screenshots-title = Captures d'écran\r
\r
edit-screenshots-desc = Tous les PNG dans minecraft/screenshots, les plus récents d'abord.\r
\r
edit-screenshots-loading = Chargement des captures d’écran…\r
\r
edit-screenshots-empty = Aucune capture d'écran pour le moment — appuyez sur F2 dans le jeu pour en capturer une.\r
\r
edit-open-screenshots = Ouvrir le dossier des captures d'écran\r
\r
edit-open-screenshots-title = Ouvre le dossier des captures d'écran\r
\r
edit-logs-title = Journaux\r
\r
edit-logs-desc = Log files in minecraft/logs, newest first. Live game output renders in the console drawer.\r
\r
edit-logs-loading = Chargement des logs…\r
\r
edit-logs-empty = Aucun fichier journal pour le moment — les logs apparaissent après le premier lancement.\r
\r
edit-open-log-title = Ouvre ce fichier journal\r
\r
edit-open-console = Ouvrir la console\r
\r
edit-open-logs = Ouvrir le dossier des journaux\r
\r
edit-open-logs-title = Ouvre le dossier logs\r
\r
edit-open-crash-reports = Rapports de plantage\r
\r
edit-open-crash-reports-title = Ouvre le dossier crash-reports\r
\r
edit-settings-title = Paramètres de l'instance\r
\r
edit-settings-desc = Disposition sur disque de cette instance.\r
\r
edit-name = Nom de l'instance\r
\r
edit-name-desc = Le nom d'affichage à travers la grille et le panneau contextuel ; l'identifiant du dossier reste affiché.\r
\r
edit-game-folder = Dossier de jeu: { $path}\r
\r
edit-mods-folder = Dossier des mods : { $path}\r
\r
edit-icon-title = Icône d'instance\r
\r
edit-icon-desc = Choisissez une icône de lanceur groupé, un Twemoji ou une image personnalisée.\r
\r
edit-change-icon = Changer l'icône…\r
\r
edit-export-title = Exportation\r
\r
edit-export-desc = Un .zip conserve le mot de passe de chaque fichier. A . wpack est un pack 7z de mods, de configurations, de ressources et de packs de shader — les logs, les rapports de plantage et les natifs sont ignorés.\r
\r
edit-export-zip = Exporter .zip\r
\r
edit-export-twpack = Export .twpack\r
\r
edit-cleanroom-title = Avertissement (Utilisateurs Avancés)\r
\r
edit-cleanroom-body = CleanroomMC fonctionne en 1.12.2 sur Java moderne (21+). Ne l'utilisez PAS à moins que vous ne compreniez comment cela fonctionne — il est sujet à des plantages et seul un sous-ensemble limité de mods Forge le supporte.\r
\r
edit-future = Le changement de nommage, le changement de chargeur et le remplacement de java par instance remplacent la terre dans un jalon ultérieur ; utilisez le panneau de contexte pour les groupes et les copies.\r
\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] is\r
       *[other] are\r
    } not installed yet — recommended for your accessibility profile. Required dependencies (e.g. Fabric API) install automatically.\r
\r
edit-assist-install = Installer les mods d'accessibilité recommandés\r
\r
edit-assist-installing = Installation de…\r
\r
edit-assist-installed = Mods d'accessibilité installés.\r
\r
## New instance wizard\r
\r
wizard-type-releases = Versions\r
\r
wizard-type-snapshots = Captures instantanées\r
\r
wizard-type-betas = Betas\r
\r
wizard-type-alphas = Alphas\r
\r
wizard-type-experiments = Expériences\r
\r
wizard-loader-none = Aucun\r
\r
wizard-choose-icon = Choisissez une icône d'instance\r
\r
wizard-change = Changement\r
\r
wizard-icon = Icône\r
\r
wizard-instance-name-version = Nom de l'instance ({ $version})\r
\r
wizard-instance-name = Nom de l'instance\r
\r
wizard-group = Groupes\r
\r
wizard-no-group = Aucun groupe\r
\r
wizard-loading-versions = Chargement de la liste de versions…\r
\r
wizard-retry = Réessayer\r
\r
wizard-type-release = Relâcher\r
\r
wizard-type-snapshot = Snapshot\r
\r
wizard-type-beta = Bêta\r
\r
wizard-type-alpha = Alphabétisation\r
\r
wizard-type-experiment = Expérience\r
\r
wizard-version = Version\r
\r
wizard-released = Publié\r
\r
wizard-type = Type de texte\r
\r
wizard-latest = Dernier\r
\r
wizard-no-versions = Aucune version ne correspond à ce filtre.\r
\r
wizard-search = Rechercher dans les versions…\r
\r
wizard-shown = { $count } affichée\r
\r
wizard-types = Types de fichiers\r
\r
wizard-mod-loader = Mod loader\r
\r
wizard-unsupported = Ce chargeur de mods n'est pas encore pris en charge.\r
\r
wizard-no-loader = Aucun chargeur de mods n'est sélectionné.\r
\r
wizard-horizon-note = Moteur de rouille autochtone: lance des mondes vanilla sans Java, en utilisant le magasin de ressources vérifié. Définissez le chemin binaire Horizon dans Paramètres > Moteur Horizon avant le premier lancement.\r
\r
wizard-cleanroom-title = Avertissement (Utilisateurs Avancés)\r
\r
wizard-cleanroom-body = CleanroomMC fonctionne en 1.12.2 sur Java moderne (21+). Ne l'utilisez PAS à moins que vous ne compreniez comment cela fonctionne — il est sujet à des plantages et seul un sous-ensemble limité de mods Forge le supporte.\r
\r
wizard-cleanroom-version = Cleanroom exécute uniquement Minecraft 1.12.2 — sélectionnez cette version pour continuer.\r
\r
wizard-legacy-warning = Legacy Fabric cible Minecraft { $version } et les versions plus anciennes; les nouvelles versions devraient utiliser du tissu ordinaire.\r
\r
wizard-legacy-recommended = Minecraft { $version } précède le tissu moderne — Le tissu hérité est le chargeur recommandé.\r
\r
wizard-blind-notice = Avis sur le mode aveugle : Narrator intégré dans Minecraft Vanilla manque de navigation 3D et d'inspection. Nous vous recommandons fortement de sélectionner le tissu ou le quilt avec l'accès Minecraft.\r
\r
wizard-a11y-mods = Mods d'accessibilité\r
\r
wizard-a11y-installed = Installé juste après la création de l'instance.\r
\r
wizard-a11y-qfapi = Les dépendances se résolvent par QFAPI.\r
\r
wizard-loader-version = Version du chargeur\r
\r
wizard-loading-builds = Chargement des builds…\r
\r
wizard-build-placeholder = version (vide = dernière stable)\r
\r
wizard-build-unavailable = Liste de compilation indisponible — tapez une version.\r
\r
wizard-latest-stable = Dernière version stable\r
\r
wizard-unstable = (instable)\r
\r
wizard-help = Aide\r
\r
wizard-help-title = Ouvre le README du projet\r
\r
wizard-selected = Minecraft sélectionné { $version}\r
\r
wizard-pick = Choisissez une version pour continuer\r
\r
wizard-create-title = Créer l'instance\r
\r
wizard-creating = Création de…\r
\r
wizard-warning-icon = Instance créée, mais l'icône n'a pas pu être appliquée : { $error}\r
\r
wizard-warning-group = Instance créée, mais le groupe n'a pas pu être défini : { $error}\r
\r
wizard-warning-group-append = Le groupe n'a pas pu être défini : { $error}\r
\r
wizard-warning-mod = Instance créée, mais { $mod } n'a pas pu être installée : { $error}\r
\r
wizard-warning-mod-append = { $mod } n'a pas pu être installé : { $error}\r
\r
wizard-platforms-aria = Sources de l'instance\r
\r
wizard-custom = Personnalisé\r
\r
wizard-import = Importation\r
\r
wizard-import-title = Importer une archive d'instance\r
\r
wizard-import-filter = Archives de l'instance\r
\r
wizard-import-note = Inspectez un .zip Prism/MultiMC ou CurseForge ou un .mrpack / .twpack, puis choisissez le nom de l'instance et le groupe.\r
\r
wizard-import-url = Chemin d'archive ou URL\r
\r
wizard-import-inspect = Inspecter\r
\r
wizard-import-inspecting = Inspection de…\r
\r
wizard-import-browse = Parcourir…\r
\r
wizard-import-source-required = Choisissez une archive ou collez d'abord une URL.\r
\r
wizard-import-preview-hint = Inspectez une archive pour prévisualiser son format, sa version Minecraft et son chargeur de mods.\r
\r
wizard-import-format-prism = Prisme / MultiMC\r
\r
wizard-import-format-curseforge = Forge de malédiction\r
\r
wizard-import-format-modrinth = Boisson-mousse\r
\r
wizard-import-format-twpack = TwilightPack\r
\r
wizard-import-loader-none = Vanilla\r
\r
wizard-import-loader-fabric = Tissu\r
\r
wizard-import-loader-quilt = Courtepointe\r
\r
wizard-import-loader-forge = Forger\r
\r
wizard-import-loader-neoforge = format@@0 NeoForge\r
\r
wizard-import-loader-legacyfabric = Étoffe héritée\r
\r
wizard-import-loader-cleanroom = Nettoyer la salle\r
\r
wizard-import-loader-horizon = Horizon\r
\r
wizard-import-entries = { $count } fichiers\r
\r
wizard-import-overrides = { $count } remplace\r
\r
wizard-import-missing-title = Mods nécessitant un téléchargement manuel\r
\r
wizard-import-missing-hint = Aucune clé API CurseForge n'est configurée, ou l'auteur bloque les téléchargements de tiers. Ouvrez chaque projet dans votre navigateur et placez les jars dans le dossier mods de l'instance.\r
\r
wizard-import-open-mod = Ouvrir le projet { $id}\r
\r
wizard-import-required = Obligatoire\r
\r
wizard-import-success = Importé « { $name}».\r
\r
wizard-import-missing-status = { $count } mod(s) a encore besoin d'un téléchargement manuel.\r
\r
wizard-import-finish = Terminer\r
\r
wizard-import-install = Importer une instance\r
\r
wizard-import-installing = Importation de…\r
\r
wizard-coming-soon = Bientôt disponible\r
\r
wizard-soon = Bientôt\r
\r
wizard-refresh = Rafraîchir\r
\r
wizard-refresh-versions-title = Recharger la liste des versions de Minecraft\r
\r
wizard-refresh-loaders-title = Recharger les versions du chargeur de mods\r
\r
wizard-loader-none-label = Aucun\r
\r
wizard-loader-neoforge = format@@0 NeoForge\r
\r
wizard-loader-horizon = Horizon (Rouille)\r
\r
wizard-unsupported-short = non pris en charge\r
\r
assist-minecraft-access-hint = Noyau : lecteur d'écran & navigation spatiale 3D\r
\r
assist-sound-physics-hint = Facultatif : acoustique spatiale et échos directionnels\r
\r
assist-echosight-hint = Radar sonore directionnel et sous-titres de priorité\r
\r
assist-subtitles-hint = Marqueurs de sous-titres dans le monde\r
\r
assist-visible-sound-hint = Surbrillances sonores blocs/entités dans le monde\r
\r
assist-soundsight-hint = Anneau de menace visuelle et sous-titres améliorés\r
\r
## Modrinth browser\r
\r
modrinth-title = Parcourir et télécharger les mods\r
\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}\r
\r
modrinth-categories = Catégories\r
\r
modrinth-sort = Trier\r
\r
modrinth-sort-relevance = Pertinence\r
\r
modrinth-sort-downloads = Les plus téléchargés\r
\r
modrinth-sort-updated = Récemment mis à jour\r
\r
modrinth-sort-newest = Plus récent\r
\r
modrinth-search = Rechercher les mods Mods…\r
\r
browser-search-modrinth-mod = Rechercher les mods Mods…\r
\r
browser-search-modrinth-resourcepack = Rechercher dans les packs de ressources Modrinth…\r
\r
browser-search-modrinth-shader = Rechercher dans les shaders de Modrinth…\r
\r
browser-search-curseforge-mod = Rechercher les mods CurseForge…\r
\r
browser-search-curseforge-resourcepack = Rechercher dans CurseForge les packs de ressources…\r
\r
browser-search-curseforge-shader = Fouillez CurseForge shaders…\r
\r
modrinth-searching = Recherche de Modrinth…\r
\r
modrinth-type-to-search = Tapez pour rechercher.\r
\r
modrinth-no-results = Aucun mod pour MC { $version }{ $loader } ne correspond à « { $query}».\r
\r
modrinth-installed = installé\r
\r
modrinth-queued = mis en file d'attente\r
\r
modrinth-by = par { $author } · { $downloads } téléchargements\r
\r
modrinth-by-author = par { $author}\r
\r
modrinth-download-count = Téléchargements { $downloads}\r
\r
modrinth-unknown-author = inconnue\r
\r
modrinth-select = Sélectionnez un mod pour l'inspecter.\r
\r
modrinth-version = Version\r
\r
modrinth-loading-versions = Chargement des versions…\r
\r
modrinth-latest = Dernier ({ $version})\r
\r
modrinth-latest-compatible = Dernières compatible\r
\r
modrinth-no-mods = Aucun mod sélectionné\r
\r
modrinth-selected =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } sélectionné\r
\r
modrinth-clear = Nettoyer\r
\r
modrinth-review = Revoir et confirmer…\r
\r
modrinth-review-title = Étape chaque mod mis en file d'attente et ses dépendances requises pour la confirmation\r
\r
modrinth-filters = Filtres\r
\r
modrinth-selected-version = Version sélectionnée\r
\r
modrinth-select-for-download = Sélectionner pour le téléchargement\r
\r
modrinth-remove-from-queue = Retirer de la file d'attente\r
\r
curseforge-key-required = La recherche de CurseForge a besoin de votre clé API personnelle.\r
\r
curseforge-key-hint = Ajoutez-le dans Paramètres → Clés API, ou installez les mods manuellement : téléchargez le .jar dans votre navigateur, puis utilisez l’onglet Ajouter dans l’onglet Mods.\r
\r
curseforge-install = Installer\r
\r
curseforge-installed = Installé { $name}.\r
\r
curseforge-imported = Importé { $name } dans le dossier des mods.\r
\r
curseforge-blocked = Téléchargement bloqué\r
\r
curseforge-fallback-title = Téléchargement manuel requis\r
\r
curseforge-fallback-desc = { $name } est bloqué pour la distribution directe, donc le lanceur ne peut pas le télécharger. Ouvrez le dans votre navigateur pour le télécharger, puis importez le .jar téléchargé.\r
\r
curseforge-open-browser = Ouvrir dans le navigateur\r
\r
curseforge-import-jar = Importer .jar…\r
\r
modrinth-category-optimization = Optimisation\r
\r
modrinth-category-utility = Utilitaire\r
\r
modrinth-category-library = Bibliothèque\r
\r
modrinth-category-worldgen = Génération du monde\r
\r
modrinth-category-accessibility = Accessibilité\r
\r
modrinth-category-technology = Technologie\r
\r
modrinth-category-adventure = Aventure\r
\r
modrinth-category-decoration = Décoration\r
\r
modrinth-category-mobs = Mobs\r
\r
modrinth-category-equipment = Equipement\r
\r
modrinth-category-food = Aliments\r
\r
modrinth-category-storage = Stockage\r
\r
modrinth-category-transportation = Transport\r
\r
modrinth-category-game-mechanics = Mécanique de jeu\r
\r
## Mod download review\r
\r
review-title = Confirmer le téléchargement\r
\r
review-desc = Vous êtes sur le point de télécharger les mods suivants — seules les lignes avec une vérification seront téléchargées.\r
\r
review-resolving = Résolution des mods et de leurs dépendances…\r
\r
review-mod = Mod\r
\r
review-version = Version\r
\r
review-file = Fichier\r
\r
review-source = Source\r
\r
review-size = Taille\r
\r
review-required-by = requis par { $mods}\r
\r
review-already-installed = déjà installé\r
\r
review-selection = votre sélection\r
\r
review-advisory = Ignoré: { $note}\r
\r
review-empty = La file d'attente est vide.\r
\r
review-downloading =\r
    Téléchargement { $count } { $count ->\r
        [one] fichier\r
       *[other] fichiers\r
    }…\r
\r
review-will-download = { $selected } de { $total } lignes seront téléchargées\r
\r
review-back = Précédent\r
\r
review-confirm = Confirmer & Télécharger\r
\r
review-confirm-button = Téléchargement de…\r
\r
review-confirm-title = Télécharge chaque fichier vérifié (SHA-1) dans le dossier des mods de cette instance\r
\r
review-downloaded =\r
    Téléchargé { $count } { $count ->\r
        [one] fichier mod\r
       *[other] fichiers mod\r
    }.\r
\r
review-download-failed = Échec du téléchargement : { $error}\r
\r
## Pack install modals\r
\r
install-title = Install Modpack\r
\r
install-reading = Lecture du pack…\r
\r
install-instance-name = Nom de l'instance\r
\r
install-busy = Installation de…\r
\r
install-confirm = Install Modpack\r
\r
install-title-attr = Empêche les téléchargements du pack et remplace une nouvelle instance\r
\r
install-files = { $count } fichiers\r
\r
install-downloaded-title = { $downloads } a été téléchargé, { $overrides } surcharge extraite\r
\r
install-vanilla = Vanilla\r
\r
install-latest-stable = (dernière version stable)\r
\r
twpack-title = Import .twpack\r
\r
twpack-reading = Lecture du pack…\r
\r
twpack-desc = Le pack est livré avec les mods, les configs, les packs de ressources et les packs de shader — jamais les logs, les rapports de plantage ou les autochtones. Chaque chemin d'archive est validé avant l'extraction.\r
\r
twpack-import-busy = Importation de…\r
\r
twpack-import = Import .twpack\r
\r
twpack-import-title = Valide chaque chemin d'archive, puis extrait dans une nouvelle instance\r
\r
twpack-entries = { $count } entrées\r
\r
## Icon picker\r
\r
icons-title = Icône d'instance\r
\r
icons-close = Fermer\r
\r
icons-close-aria = Fermer le sélecteur d'icônes\r
\r
icons-sources-aria = Sources d'icônes\r
\r
icons-tab-prism = Prisme / Freesm\r
\r
icons-tab-legacy = Classique (Freesm 32×32)\r
\r
icons-tab-twemoji = Twemoji\r
\r
icons-tab-custom = Image personnalisée…\r
\r
icons-choose-aria = Choisissez une icône d'instance\r
\r
icons-custom-desc = Choisissez un PNG, JPG, SVG, WEBP ou ICO à partir du disque. Le fichier est copié dans le répertoire d'instances, donc l'instance reste autonome.\r
\r
icons-copying = Copie de…\r
\r
icons-choose-file = Choisir le fichier…\r
\r
## Accent picker\r
\r
accent-builtin = intégré\r
\r
accent-preset-title = { $name } accent\r
\r
accent-preset-aria = { $name } couleur d'accentuation\r
\r
accent-custom = Couleur d'accentuation personnalisée\r
\r
accent-hex = Valeur hexadécimale d'accentuation\r
\r
accent-invalid = hexa invalide\r
\r
accent-live = aperçu en direct\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = Aperçu 3D indisponible\r
\r
skin-outer-toggle = Activer/désactiver la couche extérieure du chapeau/veste\r
\r
skin-outer = Couche extérieure : { $state}\r
\r
## Servers\r
\r
servers-title = Serveurs & P2P\r
\r
servers-new = Nouveau serveur\r
\r
servers-scanning = Analyse des serveurs…\r
\r
servers-empty-title = Aucun serveur local pour l'instant\r
\r
servers-empty-body = Créez-en un avec le magicien — Vanille, Papier, Purpur, Tissu ou CitrouilleMC, natif de la Rust.\r
\r
server-state-running = En cours d'exécution\r
\r
server-state-starting = Démarrage\r
\r
server-state-stopping = Arrêt en cours\r
\r
server-state-stopped = Arrêté\r
\r
server-connect = Connexion Minekube\r
\r
server-tunnel-active = Tunnel actif\r
\r
server-waiting-endpoint = En attente du point de terminaison…\r
\r
server-offline = Hors ligne\r
\r
server-copy-share = Copier le lien de partage\r
\r
server-start-tunnel = Commencer à activer le tunnel\r
\r
server-reinstall-connect = (Ré)installer le plugin Connect\r
\r
server-offline-notice = Avertissement de serveur hors-ligne : avec le mode online-=false, n'importe qui peut se connecter en utilisant n'importe quel nom d'utilisateur ou spoof administrateur UUIDs.\r
\r
server-install-authme = Installer AuthMeReloaded (Recommandé pour les serveurs hors connexion)\r
\r
server-graceful-stop = Arrêt gracieux\r
\r
server-start = Début\r
\r
server-restart = Redémarrer\r
\r
server-open-folder = Ouvrir le dossier\r
\r
server-edit-properties = Modifier les propriétés\r
\r
server-delete = Supprimez\r
\r
server-no-output = Pas encore de sortie — démarrez le serveur.\r
\r
server-console-running = commande console…\r
\r
server-console-stopped = démarrer d'abord le serveur\r
\r
server-props-aria = Modifier les propriétés du serveur\r
\r
server-props-title = server.properties — { $id}\r
\r
server-props-saved = Propriétés enregistrées — redémarrez le serveur pour l'appliquer.\r
\r
server-action-failed = L'action du serveur a échoué\r
\r
server-save-failed = Échec de l'enregistrement\r
\r
server-authme-installed = AuthMeReloaded installé dans des plugins/.\r
\r
server-connect-installed = Complément Minekube Connect installé dans des plugins/.\r
\r
server-share-copied = Partage l'adresse copiée — envoie le à tes copains!\r
\r
server-share-copy-failed = Échec de la copie — sélectionnez l'adresse manuellement.\r
\r
server-delete-title = Supprimer le serveur?\r
\r
server-delete-message = Cela supprime le répertoire du serveur et tous les fichiers qu'il contient.\r
\r
server-created = Serveur { $name } créé.\r
\r
server-orphaned-badge = Orphée (Running)\r
\r
server-kill-orphaned = Tuer le processus orphelin\r
\r
server-connect-status-disabled = Désactivé\r
\r
server-connect-instructions = Les amis se joignent sur Internet via l'adresse de partage pendant que le serveur fonctionne, pas de transfert de port. L'adresse ressemble à yourname.connect.minekube.net.\r
\r
server-connect-enable = Activer la connexion\r
\r
server-connect-disable = Désactiver la connexion\r
\r
server-connect-install = Installer le plugin\r
\r
server-connect-remove = Supprimer la connexion\r
\r
server-connect-enabled-toast = Minekube Connect activé — le plugin s'installe au prochain démarrage du serveur.\r
\r
server-connect-disabled-toast = Minekube Connect désactivé.\r
\r
server-connect-removed = Le plugin Minekube Connect a été supprimé.\r
# server control panel\r
\r
servers-manage = Gérer\r
\r
server-tab-console = Console\r
\r
server-tab-files = Fichiers\r
\r
server-tab-properties = Propriétés\r
\r
server-tab-startup = Startup\r
\r
server-tab-backups = Sauvegardes\r
\r
server-tab-network = Réseau\r
\r
server-metric-cpu = UC\r
\r
server-metric-memory = Mémoire\r
\r
server-metric-disk = Disque\r
\r
server-metric-uptime = Délai de disponibilité\r
\r
server-metric-state = État\r
\r
server-metric-disk-hint = Taille totale du dossier du serveur.\r
\r
server-address-label = Adresse du serveur\r
\r
server-address-copied = Adresse du serveur copiée.\r
\r
server-copy-address = Copier l'adresse du serveur\r
\r
server-props-native-hint = Les serveurs natifs gardent leur port dans Pumpkin.toml — seul le port du serveur est appliqué ici.\r
\r
server-startup-preview = Commande de démarrage\r
\r
server-startup-memory-min = Mémoire minimum (MiB)\r
\r
server-startup-memory-max = Mémoire max (MiB)\r
\r
server-startup-port = Port\r
\r
server-startup-jvm-flags = Drapeaux JVM personnalisés\r
\r
server-startup-jvm-hint = Séparés par des espaces; insérés avant les marqueurs de mémoire.\r
\r
server-startup-java = Exécution de Java\r
\r
server-startup-java-hint = Blank sélectionne le meilleur runtime auto-détecté pour la version du serveur.\r
\r
server-startup-eula = Accepter automatiquement le CLUF\r
\r
server-startup-eula-hint = Écrit eula=true au démarrage; off reste l'acceptation en attente jusqu'à ce que vous modifiiez eula.txt.\r
\r
server-startup-running-block = Arrêter le serveur avant de modifier son démarrage.\r
\r
server-startup-saved = Démarrage enregistré — appliqué au prochain démarrage.\r
\r
server-files-name = Nom\r
\r
server-files-size = Taille\r
\r
server-files-modified = Modifié\r
\r
server-files-new-folder = Nouveau dossier\r
\r
server-files-folder-name = Nom du dossier\r
\r
server-files-folder-created = Dossier créé.\r
\r
server-files-upload = Télécharger des fichiers\r
\r
server-files-uploaded = { $count } fichier(s) envoyés.\r
\r
server-files-archive = Archiver la sélection\r
\r
server-files-archived = Archivé à { $name}\r
\r
server-files-delete-selected = Supprimer la sélection\r
\r
server-files-delete-confirm = Supprimer { $count } entrées sélectionnées ?\r
\r
server-files-deleted = { $count } élément(s) supprimé(s).\r
\r
server-files-not-editable = Seules les configurations de texte peuvent être éditées ici — utilisez le dossier ouvert pour d'autres fichiers.\r
\r
server-files-empty = Ce dossier est vide.\r
\r
server-files-editor-title = Éditeur de texte\r
\r
server-files-unsaved = Modifications non enregistrées\r
\r
server-files-discard = Abandonner\r
\r
server-files-saved = Fichier enregistré.\r
\r
server-backups-desc = Les sauvegardes zippent le monde et les configurations d'identité dans le dossier des sauvegardes du serveur.\r
\r
server-backups-create = Créer une sauvegarde\r
\r
server-backups-created = Créé\r
\r
server-backups-created-toast = Sauvegarde créée.\r
\r
server-backups-empty = Pas encore de sauvegarde.\r
\r
server-backups-restore = Restaurer la sauvegarde ?\r
\r
server-backups-restore-confirm = Restaurer { $name } sur les fichiers du serveur actuel ?\r
\r
server-backups-restored = Sauvegarde restaurée — redémarrez le serveur pour l'appliquer.\r
\r
server-backups-delete-confirm = Supprimer { $name}?\r
\r
server-network-connect-desc = Minekube Connect donne à ce serveur une adresse de partage public. Activez-le dans l'assistant de création.\r
\r
## New server wizard\r
\r
newserver-title = Nouveau serveur\r
\r
newserver-aria = Nouveau serveur\r
\r
newserver-step1 = Choisissez le logiciel du serveur.\r
\r
newserver-checking = Vérification des versions disponibles…\r
\r
newserver-cpu = Cible du CPU hôte : { $target } — les versions natives y sont associées ({ $label}).\r
\r
newserver-step2 = Choisissez la version pour { $software}.\r
\r
newserver-fetching = Récupération des versions…\r
\r
newserver-step3 = Nom, port et mémoire.\r
\r
newserver-name = Nom du serveur\r
\r
newserver-name-placeholder = Mon serveur\r
\r
newserver-port = Port\r
\r
newserver-memory = Mémoire : { $min }-{ $max } MiB\r
\r
newserver-max-below-min = La mémoire max est inférieure au min — le drapeau est ignoré.\r
\r
newserver-step4 = Qui peut atteindre le serveur ?\r
\r
newserver-local = Local uniquement\r
\r
newserver-local-desc = LAN et localhost — pas de tunnel.\r
\r
newserver-connect = Activer le tunnel Minekube Connect\r
\r
newserver-connect-desc = Les amis se joignent sur Internet sans redirection de port (connect.minekube.com).\r
\r
newserver-offline = Mode hors ligne (mode en-ligne=faux)\r
\r
newserver-offline-desc = Autorise les clients craqués / tiers. TwilightMC recommande AuthMeReloaded pour ces serveurs.\r
\r
newserver-offline-warning = Avertissement de serveur hors-ligne : Avec le mode online-=false, n'importe qui peut se connecter en utilisant n'importe quel identifiant utilisateur ou spoof administrateur UUID. Vous pouvez 1 clic installer AuthMeReloaded depuis la carte serveur par la suite.\r
\r
newserver-create = Créer un serveur\r
\r
newserver-creating = Création de…\r
\r
newserver-next-networking = Prochain: Réseaux\r
\r
newserver-next = Suivant\r
\r
newserver-back = Précédent\r
\r
software-paper-note = Serveur Bukkit haute performance\r
\r
software-purpur-note = Fourche papier, paramétrabilité maximale\r
\r
software-vanilla-note = Serveur officiel de Mojang\r
\r
software-fabric-note = Chargeur de mod léger\r
\r
software-pumpkin-note = Serveur natif multithread\r
\r
software-velocity-note = Proxy moderne (sans monde)\r
\r
software-forge-note = Chargeur de mods — installateur automatique\r
\r
software-neoforge-note = Chargeur de mod, installateur automatique\r
\r
software-steel-note = Serveur natif, téléchargement automatique\r
\r
## BareBones gate\r
\r
barebones-title = Modèle BareBones requis\r
\r
barebones-aria = Modèle BareBones requis\r
\r
barebones-message = CleanroomMC nécessite les mods du modèle BareBones (Cleanroom) (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) pour démarrer la version 1.12.2 en toute sécurité.\r
\r
barebones-install = Installer les mods de base de Modrinth — aucune clé nécessaire\r
\r
barebones-install-note = Fugue, MixinBooter, ConfigAnytime pour 1.12.2 (forge)\r
\r
barebones-import = Importer le fichier .zip…\r
\r
barebones-import-note = zip du pack CurseForge (manifest.json + remplacement/)\r
\r
barebones-open = Ouvrir le modèle BareBones sur CurseForge\r
\r
barebones-open-note = Téléchargez le zip là, puis importez-le ci-dessus\r
\r
barebones-scalar = L'héritage scalaire est CurseForge seulement : l'installation en 1 clic couvre les trois autres et la porte passe sans elle.\r
\r
barebones-close = Fermer\r
\r
barebones-launch = Lancer 1.12.2\r
\r
barebones-installed =\r
    Installé { $count } { $count ->\r
        [one] core mod\r
       *[other] core mods\r
    }: Fugue, MixinBooter, ConfigAnytime.\r
\r
barebones-scalar-note = L'héritage scalaire est réservé à CurseForge et a été sauté. La porte est satisfaite sans elle. Importez le zip complet BareBones si vous le voulez aussi.\r
\r
barebones-imported =\r
    Importé { $name } { $version }: { $count } { $count ->\r
        [one] override file\r
       *[other] override files\r
    }.\r
\r
barebones-skipped =\r
    { $count } { $count ->\r
        [one] le fichier de mod listé était\r
       *[other] les fichiers de mod listés étaient\r
    } non téléchargés — ajoutez une clé d'API CurseForge dans Paramètres > Clés API pour les récupérer automatiquement.\r
\r
barebones-import-filter = Pack de mods CurseForge\r
\r
barebones-import-title = Importer un fichier modpack CurseForge\r
\r
## Install prompts\r
\r
install-modpack-title = Install Modpack\r
\r
install-modpack-drop = Déposez un .mrpack ou .twpack ici\r
\r
install-modpack-or-paste = ou collez son chemin / URL ci-dessous\r
\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack | https://modrinth.com/…\r
\r
install-modpack-installing = Installation de…\r
\r
install-modpack-install = Installer .mrpack\r
\r
delete-title = Supprimer l'instance\r
\r
delete-body = Supprimer { $name } et tous ses fichiers de jeu ?\r
\r
delete-move-trash = Déplacer vers la corbeille\r
\r
delete-move-trash-title = Déplace le dossier dans la corbeille .twilight à côté de la racine des instances\r
\r
delete-permanently = Supprimer définitivement\r
\r
delete-permanently-title = Supprime définitivement ce répertoire d'instance\r
\r
prompt-rename-title = Renommer l'instance\r
\r
prompt-rename-message = Choisissez un nouveau nom d'affichage pour { $name}.\r
\r
prompt-rename-placeholder = Nom de l'instance\r
\r
prompt-rename-confirm = Renommer\r
\r
dialog-export-instance = Exporter l'instance\r
\r
dialog-export-twpack = Exporter l'instance en .twpack\r
\r
dialog-export-zip = Exporter l'instance en .zip\r
\r
filter-zip-archive = Archive Zip\r
\r
filter-twilight-pack = Coffret Crépuscule\r
\r
filter-images = Images\r
\r
filter-mods = Mods\r
\r
edit-add-mods-title = Ajouter des mods\r
\r
dev-warning-banner = Mode développeur / non pris en charge : les versions développeur non signées, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, et --developer-single-player ne sont pas pris en charge et peuvent corrompre les mondes ou casser les sauvegardes.\r
\r
dev-copy-command-unredacted = Copier la commande de lancement non redactée (contient des jetons)\r
\r
dev-copied-command-unredacted = Commande de lancement non redactée copiée — Gardez-la privée.\r
\r
dev-unredacted-warning = Cette commande contient des jetons de session en direct. Copiez le uniquement pour le débogage local et ne le partagez jamais.\r
\r
dev-provenance = Provenance\r
\r
settings-dev-horizon = Drapeaux de développeur Horizon\r
\r
settings-dev-horizon-desc = Ces options n'affectent que les lancements de Horizon (roust native) et ne sont injectés que lorsque le mode développeur est activé.\r
\r
settings-dev-horizon-offline = Définir HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build from-source / unsigned)\r
\r
settings-dev-horizon-single-player = Passe --developer-single-player\r
\r
settings-dev-horizon-allow-unsigned = Autoriser les binaires Horizon non signés ou locaux de build-from-source\r
\r
settings-dev-rss = Processus de lancement RSS\r
\r
settings-dev-cas-blobs = CAS blobs\r
\r
settings-dev-cas-size = CAS size\r
\r
settings-dev-last-launch = Dernières phases de lancement\r
\r
settings-dev-phase-preflight = Pré-vol\r
\r
settings-dev-phase-assets = Actifs\r
\r
settings-dev-phase-natives = Natifs\r
\r
settings-dev-phase-spawn = Œuf\r
\r
settings-dev-phase-total = Total\r
\r
settings-dev-ms = { $value } ms\r
\r
settings-dev-no-launch = Pas encore de lancement mesuré.\r
\r
settings-dev-history = Historique de lancement du développeur\r
\r
settings-dev-history-desc = Journal de provenance bornée pour les lancements réalisés en mode développeur.\r
\r
settings-dev-history-clear = Effacer l'historique\r
\r
settings-dev-history-clear-confirm = Effacer tous les lancements de développeurs enregistrés ?\r
\r
settings-dev-history-cleared = L'historique de lancement du développeur a été effacé.\r
\r
settings-dev-history-empty = Aucun lancement de développeur enregistré.\r
\r
settings-dev-history-flags = Drapeaux\r
\r
settings-dev-config-redacted = Les clés et les jetons sensibles sont reproduits automatiquement.\r
\r
dev-mode-tap-hint = Appuyez sur { $remaining } plus de fois pour déverrouiller le mode développeur.\r
\r
dev-mode-disabled = Mode développeur désactivé.\r
\r
dev-mode-active = Mode développeur\r
\r
dev-mode-badge = Développeur\r
\r
settings-dev-master = Activer le mode développeur d'applications\r
\r
settings-dev-master-desc = Le commutateur maître pour les diagnostics, les drapeaux de débogage et la provenance du développeur Horizon. L'désactiver masque tous les outils de développement immédiatement.\r
\r
about-brand-title = TwilightMC { $channel } v{ $version}\r
\r
about-workspace = Espace de travail v{ $version}\r
\r
about-host = Hôte { $os } / { $arch}\r
\r
about-updates-title = Mises à jour\r
\r
about-updates-desc = Les mises à jour sont toujours votre choix : TwilightMC ne scrute jamais un serveur en arrière-plan ou n'installe rien sans votre clic.\r
\r
about-updates-deferred = Le bouton "Vérifier les mises à jour" (Vérifier les mises à jour) se trouve sur la feuille de route pré-bêta. D'ici là, utilisez la page de publication pour examiner les tags et les sommes de contrôle.\r
\r
about-update-channel = Canal de mise à jour\r
\r
about-update-check = Vérifier les mises à jour\r
\r
about-update-checking = Checking GitHub Releases…\r
\r
about-update-current = Version actuelle : { $version}\r
\r
about-update-latest = Dernier le { $channel }: { $tag}\r
\r
about-update-newer = Une nouvelle version est disponible.\r
\r
about-update-current-ok = Vous êtes à jour sur ce canal.\r
\r
about-update-open = Ouvrir la page de publication\r
\r
about-update-notes = Notes de version\r
\r
about-update-error = Échec de la vérification de la mise à jour : { $error}\r
\r
about-update-checksums = Vérifiez checksums.sha256 avant d'exécuter n'importe quelle version téléchargée.\r
\r
about-channels-title = Aperçu de la chaîne\r
\r
about-channel-stable = Écurie\r
\r
about-channel-stable-desc = Versions entièrement supportées ; les bogues ne sont corrigés que sur la dernière version stable mineure.\r
\r
about-channel-star = Étoile (Beta)\r
\r
about-channel-star-desc = Un gel complet de la branche bêta ; seules les corrections de bugs et le polissage de la terre y sont apportées.\r
\r
about-channel-bolide = Bolide (Alpha)\r
\r
about-channel-bolide-desc = Des aperçus rapides ; les formats et les drapeaux peuvent changer entre les versions.\r
\r
about-channel-snapshot = Snapshot\r
\r
about-channel-snapshot-desc = Rouler la construction à partir de la main, remplacé à chaque poussée; jamais patché.\r
\r
about-ecosystem-title = Écosystème & support\r
\r
about-link-issues = Signaler un bug\r
\r
about-link-crowdin = Traductions de Crowdin\r
\r
about-link-cas = crépuscule sur crates.io\r
\r
about-link-discord = Communauté Discord\r
\r
about-support-title = Soutien volontaire\r
\r
about-support-desc = TwilightMC est gratuit, sans publicité et sans télémétrie : les cosmétiques ne sont jamais vendus, les contributions Ko-fi sont volontaires et vont vers les coûts futurs de signature de code.\r
\r
about-security-title = Sécurité et licence\r
\r
about-security-desc = Les binaires ne sont pas signés. Vérifiez les téléchargements avec checksums.sha256 et les reproduire depuis les workflows publics des actions GitHub avant de les exécuter.\r
\r
about-license-desc = Licences multi-niveaux : les caisses utilitaires (y compris les caisses twilight) sont Apache-2.0; le lanceur et les caisses de l'application sont AGPL-3.0-ou ultérieurs.\r
\r
about-credits-desc = Crédits : Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin et Twitter Twemoji (CC-BY 4.0); merci à cheryy_on_top et mimoji pour l'inspiration pour l'accessibilité des aveugles/Sourds.\r
\r
about-credits-discord = Discordance Sabatank\r
\r
## Java auto-download\r
\r
settings-java-autodownload-title = Téléchargement automatique de Java\r
\r
settings-java-autodownload-desc = Téléchargez un JDK/JRE vérifié depuis les fournisseurs officiels dans le dossier Java Runtimes configuré. Les sommes de contrôle publiées sont vérifiées avant l'extraction.\r
\r
java-download-major = Version de Java\r
\r
java-download-action = Télécharger et installer\r
\r
java-download-working = Téléchargement de Java { $major}.\r
\r
java-download-done = Java installé { $major }: { $path}\r
\r
java-download-error = Échec du téléchargement : { $error}\r
\r
## Launcher Home\r
\r
settings-crash-title = Rapports d'incidents anonymes\r
\r
settings-crash-desc = Désactivé par défaut. Rien n'est collecté ou envoyé en arrière-plan. Un plantage ouvre un aperçu du rapport reproduit et vous décidez s'il faut le copier, l'ouvrir ou l'envoyer.\r
\r
settings-crash-enabled = Activer les aperçus des rapports de plantage\r
\r
settings-crash-prompt = Demander avant d'envoyer un rapport de plantage\r
\r
settings-crash-endpoint = Signaler un point de terminaison\r
\r
settings-crash-endpoint-hint = Point de terminaison HTTPS optionnel utilisé par le bouton Envoi.\r
\r
settings-crash-saved = Paramètres du rapport de plantage sauvegardés.\r
\r
crash-title = Rapport de plantage (anonymisé)\r
\r
crash-warning = Examinez chaque ligne ci-dessous. Rien n'est envoyé sauf si vous cliquez sur Envoyer.\r
\r
crash-no-endpoint = Aucun point de terminaison configuré — copiez le rapport ou ouvrez un problème à la place.\r
\r
crash-disable = Ne plus demander\r
\r
crash-copy = Copier le rapport\r
\r
crash-copied = Copié dans le presse-papiers.\r
\r
crash-issues = Ouvrir le gestionnaire de tickets\r
\r
crash-send = Envoyer le rapport\r
\r
## Developer debug protocol\r
\r
crash-sending = Envoi de…\r
\r
crash-sent = Rapport envoyé.\r
\r
crash-error = L'envoi a échoué : { $error}\r
\r
crash-close = Fermer\r
\r
header-back-home = Retour à la page d'accueil\r
\r
nav-back-home-title = Retour à la page d'accueil\r
\r
client-oneclient-attribution = Modpack communautaire par Polyfrost • récupéré via Modrinth\r
\r
client-oneclient-attribution-polyfrost = Modpack communautaire par Polyfrost • récupéré à partir de CDN Polyfrost\r
\r
client-oneclient-mc-version = Version de Minecraft\r
\r
client-oneclient-fetching = Récupération des versions OneClient…\r
\r
client-oneclient-fetching-detail = Lecture du catalogue signé de Modrinth\r
\r
client-oneclient-refresh = Rafraîchir le catalogue OneClient\r
\r
client-oneclient-empty = Aucune version OneClient disponible pour le moment.\r
\r
client-oneclient-install = Installer et lancer\r
\r
client-oneclient-installing = Installation de…\r
\r
client-oneclient-update = Mise à jour et lancement\r
\r
client-oneclient-installed = Installé { $name}\r
\r
client-twilightmc-client-title = TwilightMC Client Modpack\r
\r
client-twilightmc-client-desc = Optimisation officielle de vanilla+ & suite HUD\r
\r
client-twilightmc-client-coming-soon = Bientôt disponible\r
\r
## Accounts\r
\r
settings-wallpaper = Fond d'écran\r
\r
settings-wallpaper-desc = Montrez un arrière-plan derrière le lanceur : choisissez une scène groupée ou utilisez votre propre image.\r
\r
settings-wallpaper-none = Aucun fond d'écran\r
\r
settings-wallpaper-custom = Image personnalisée\r
\r
settings-wallpaper-choose-image = Choisir une image\r
\r
settings-wallpaper-remove = Supprimer le fond d'écran\r
\r
settings-wallpaper-dim = Force de la superposition\r
\r
settings-wallpaper-blur = Blur\r
\r
settings-wallpaper-preset-aurora = Aurora\r
\r
settings-wallpaper-preset-dusk = Crépuscule\r
\r
settings-wallpaper-preset-ocean = Océan\r
\r
settings-wallpaper-preset-forest = Forêt\r
\r
settings-emoji-pack = Coffret Emoji\r
\r
settings-emoji-pack-desc = L'œuvre utilisée pour les émojis à travers le lanceur. Les glyphes manquants tombent à Twemoji.\r
\r
emoji-pack-twemoji = Twemoji\r
\r
emoji-pack-hint-twemoji = Œuvre d'art Twitter · la valeur par défaut\r
\r
emoji-pack-noto = Noto Color Emoji\r
\r
emoji-pack-hint-noto = Graphique Google · Couleur plate\r
\r
emoji-pack-fluent-3d = 3D fluide\r
\r
emoji-pack-hint-fluent-3d = Œuvre d'art Microsoft · 3D brillante\r
\r
emoji-pack-fluent-color = Couleur fluide\r
\r
emoji-pack-hint-fluent-color = Œuvre d'art Microsoft · couleur plate\r
\r
emoji-pack-fluent-flat = Plat fluide\r
\r
emoji-pack-hint-fluent-flat = Œuvre d'art Microsoft · minimum à plat\r
\r
emoji-pack-fluent-high-contrast = Contraste élevé\r
\r
emoji-pack-hint-fluent-high-contrast = Œuvre d'art Microsoft · contraste en gras\r
\r
cas-stats-reflinks = Liens de réf: { $count}\r
\r
cas-stats-hardlinks = Liens matériels : { $count}\r
\r
cas-stats-junctions = Junctions : { $count}\r
\r
cas-stats-symlinks = Liens symboliques : { $count}\r
\r
cas-stats-copies = Copies: { $count}\r
\r
server-tab-overview = Aperçu\r
\r
server-tab-analytics = Analyses\r
\r
server-tab-filesystem = Système de fichiers\r
\r
server-tab-snapshots = Captures instantanées\r
\r
server-tab-schedules = Calendriers\r
\r
server-tab-resources = Ressource\r
\r
server-tab-settings = Réglages\r
\r
server-tab-activity = Activité\r
\r
server-overview-loader = Chargeur\r
\r
server-overview-software = Logiciels\r
\r
server-overview-version = Version\r
\r
server-overview-java = Exécution de Java\r
\r
server-overview-java-auto = Détecté automatiquement\r
\r
server-overview-port = Port\r
\r
server-overview-disk-of = de { $total}\r
\r
server-overview-recent = Dernière activité\r
\r
server-overview-no-activity = Aucune activité enregistrée pour le moment.\r
\r
server-analytics-desc = Échantillons en direct pendant que le serveur fonctionne; l'historique est conservé pour cette session.\r
\r
server-analytics-cpu = UC\r
\r
server-analytics-memory = Mémoire (MiB)\r
\r
server-analytics-disk = Disque\r
\r
server-analytics-uptime = Délai de disponibilité\r
\r
server-analytics-samples = { $count } échantillons\r
\r
server-analytics-avg = moy\r
\r
server-analytics-peak = crête\r
\r
server-analytics-session = session\r
\r
server-analytics-empty-title = Pas encore d'échantillons\r
\r
server-analytics-empty = Démarrez le serveur pour collecter des échantillons de CPU, de mémoire, de disque et de temps de disponibilité.\r
\r
server-snapshots-desc = Instantanés légers \`snapshots/\` point-in-time snapshots (version, taille, timestamp, note, diff); distincts de \`backups/\`.\r
\r
server-snapshots-create = Créer un instantané\r
\r
server-snapshots-created-toast = Instantané créé.\r
\r
server-snapshots-empty = Pas encore de snapshot.\r
\r
server-snapshots-restore = Restore snapshot?\r
\r
server-snapshots-restore-confirm = Restaurer { $name } sur les fichiers du serveur actuel ?\r
\r
server-snapshots-restored = Instantané restauré — redémarrez le serveur pour l'appliquer.\r
\r
server-snapshots-delete-confirm = Supprimer { $name}?\r
\r
server-schedules-desc = Tâches récurrentes que le lanceur s'exécute lorsque le serveur est en cours d'exécution.\r
\r
server-schedules-add = Ajouter un calendrier\r
\r
server-schedules-empty = Aucun planning pour le moment.\r
\r
server-schedules-action = Action\r
\r
server-schedules-command = Commande d'envoi de la console\r
\r
server-schedules-snapshot = Créer un instantané\r
\r
server-schedules-restart = Redémarrer le serveur\r
\r
server-schedules-command-label = Commande de console\r
\r
server-schedules-interval = Toutes les (secondes)\r
\r
server-schedules-interval-hint = Minimum 10 secondes.\r
\r
server-schedules-enabled = Activé\r
\r
server-schedules-run-now = Exécuter maintenant\r
\r
server-schedules-executed = Planification exécutée.\r
\r
server-schedules-created = Calendrier ajouté.\r
\r
server-schedules-deleted = Calendrier supprimé.\r
\r
server-schedules-needs-command = Entrez la commande de la console à envoyer.\r
\r
server-schedules-never = Jamais\r
\r
server-schedules-on = Activé\r
\r
server-schedules-off = Désactivé\r
\r
server-schedules-toggle = Activer/désactiver ce calendrier\r
\r
server-schedules-delete-confirm = Supprimer l'horaire { $action } ?\r
\r
server-schedules-col-action = Action\r
\r
server-schedules-col-interval = Intervalle\r
\r
server-schedules-col-last = Dernière exécution\r
\r
server-schedules-col-state = État\r
\r
server-schedules-interval-value = { $secs }s\r
\r
server-schedules-running-only = Les horaires ne s'exécutent que lorsque le serveur est en cours d'exécution.\r
\r
server-resources-desc = Configuration du serveur visuel et les plugins/mods installés.\r
\r
server-resources-config = Configuration du serveur\r
\r
server-resources-port = Port\r
\r
server-resources-max-players = Nombre maximum de joueurs\r
\r
server-resources-motd = MOTD\r
\r
server-resources-difficulty = Difficulté\r
\r
server-resources-gamemode = Mode de jeu\r
\r
server-resources-online-mode = Mode en ligne\r
\r
server-resources-online-hint = Le mode en ligne rejette les clients non authentifiés. Désactiver nécessite AuthMeReloaded.\r
\r
server-resources-saved = Configuration enregistrée — redémarrez le serveur pour l'appliquer.\r
\r
server-resources-content = Plugins et mods\r
\r
server-resources-content-empty = Aucun fichier .jar installé pour le moment.\r
\r
server-resources-content-hint = Activer/désactiver un jar pour l'activer ou le désactiver; importez des jars réels pour ajouter du contenu.\r
\r
server-resources-import = Importer .jar\r
\r
server-resources-imported = { $count } jarres importées.\r
\r
server-resources-enabled = Activé\r
\r
server-resources-disabled = Désactivé\r
\r
server-resources-folder = Répertoire\r
\r
server-settings-identity = Identité du serveur\r
\r
server-settings-name = Nom du serveur\r
\r
server-settings-name-hint = Le renommage déplace le dossier du serveur — arrête d'abord le serveur.\r
\r
server-settings-rename = Renommer\r
\r
server-settings-renamed = Serveur renommé.\r
\r
server-settings-maintenance = Entretien\r
\r
server-settings-auto-eula = Accepter automatiquement le CLUF\r
\r
server-settings-auto-eula-hint = Écrit eula=true à chaque début.\r
\r
server-settings-orphan-none = Aucun processus orphelin.\r
\r
server-settings-orphan-clean = Nettoyer l'orphelin\r
\r
server-settings-danger = Zone de danger\r
\r
server-settings-delete-hint = Supprime le répertoire du serveur et tous les fichiers qu'il contient.\r
\r
server-activity-desc = Journal d'audit persistant des actions du lanceur pour ce serveur (200 dernières entrées).\r
\r
server-activity-empty = Aucune activité enregistrée pour le moment.\r
\r
server-activity-col-time = Date et heure\r
\r
server-activity-col-event = Evénement\r
\r
server-activity-col-detail = Détail\r
\r
server-activity-refresh = Rafraîchir\r
\r
server-activity-started = Serveur démarré\r
\r
server-activity-stopped = Serveur arrêté\r
\r
server-activity-killed = Serveur tué\r
\r
server-activity-orphan_cleaned = Orphane nettoyé\r
\r
server-activity-command = Commande envoyée\r
\r
server-activity-snapshot_created = Instantané créé\r
\r
server-activity-snapshot_restored = Instantané restauré\r
\r
server-activity-file_modified = Fichier modifié\r
\r
server-activity-file_uploaded = Fichier téléchargé\r
\r
server-activity-schedule_executed = Planification effectuée\r
\r
server-activity-schedule_failed = La planification a échoué\r
\r
server-activity-renamed = Serveur renommé\r
\r
server-activity-eula = Paramètre du CLUF modifié\r
\r
about-link-tangled = Miroir enchevêtré (lecture seule)\r
\r
about-credits-emoji = Emoji : Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) et Twitter Twemoji (CC-BY 4.0).\r
\r
settings-java-autodownload-open = Téléchargement automatique de Java...\r
\r
java-download-vendor = Fournisseur\r
\r
java-download-image-type = Type de paquet\r
\r
nav-home = Domicile\r
\r
page-home-title = Domicile\r
\r
page-home-subtitle = Votre bibliothèque en un coup d'œil\r
\r
home-eyebrow = Lanceur TwilightMC\r
\r
home-welcome = Bienvenue, { $name}\r
\r
home-welcome-guest = Bienvenue sur TwilightMC\r
\r
home-resume-hint = Votre dernière session : { $name}\r
\r
home-resume-empty = Choisissez une instance pour commencer à jouer\r
\r
home-resume-title = Lancer l'instance la plus récemment jouée\r
\r
home-resume = Reprendre la dernière lecture\r
\r
home-recent = Revenir en arrière dans\r
\r
home-open-library = Ouvrir la bibliothèque\r
\r
home-play = Jouer\r
\r
home-open = Ouvert\r
\r
home-open-title = Ouvrir le dossier de l'instance\r
\r
home-never-played = Jamais joué\r
\r
home-playtime-minutes = { $count } min jouées\r
\r
home-playtime-hours = { $count } h joué\r
\r
home-no-recent = Aucune instance récemment jouée. Ajoutez-en une depuis la bibliothèque pour commencer.\r
\r
home-discover = Découvrez sur Modrinth\r
\r
home-discover-desc = Des projets communautaires tendances, récupérés à la demande. Pas de publicité, pas de sponsors.\r
\r
home-filter-mods = Mods\r
\r
home-filter-modpacks = Modpacks\r
\r
home-discover-loading = Chargement des projets…\r
\r
home-discover-offline = Hors ligne — Modrinth n'a pas pu être atteint.\r
\r
home-discover-empty = Rien de tendance en ce moment.\r
\r
home-retry = Réessayer\r
\r
home-install = Installer\r
\r
home-installed = Installé { $name}\r
\r
home-need-instance = Créez d'abord une instance, puis installez les mods à partir de la page d'accueil.\r
\r
home-view-project = Voir\r
\r
home-system = Instantané système\r
\r
home-servers-card = Serveurs & P2P\r
\r
home-servers-card-desc = Gérez vos serveurs et vos connexions de pairs\r
\r
home-cas-card = Espace CAS économisé\r
\r
home-cas-card-desc = { $size } dans le magasin de liens partagés\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-dev-debug-protocol = Debug protocol\r
\r
settings-dev-debug-protocol-warning = Mode développeur seulement. Ces points de terminaison exposent l'état local du lanceur — les lient à localhost et requièrent une clé API avant de les exposer n'importe où.\r
\r
settings-dev-debug-http-plain-warning = HTTP simple : le trafic n'est pas chiffré.\r
\r
settings-dev-debug-no-auth-warning = Aucune clé API définie : chaque appelant local est fiable.\r
\r
settings-dev-debug-http-enabled = Activer le point de terminaison de débogage HTTP\r
\r
settings-dev-debug-protocol-port = Port\r
\r
settings-dev-debug-http-tls = Utiliser TLS\r
\r
settings-dev-debug-http-bind = Lié à 127.0.0.1 par défaut.\r
\r
settings-dev-debug-mcp-enabled = Activer le point de terminaison MCP\r
\r
settings-dev-debug-mcp-port = Port MCP\r
\r
settings-dev-debug-mcp-bind = Lié à 127.0.0.1 par défaut.\r
\r
settings-dev-debug-require-key = Requiert une clé API\r
\r
settings-dev-debug-no-key = Aucune clé générée\r
\r
settings-dev-debug-generate-key = Générer une clé\r
\r
settings-dev-debug-clear-key = Nettoyer\r
\r
settings-dev-debug-copy-key = Copie\r
\r
settings-dev-debug-cert = Certificat\r
\r
settings-dev-debug-cert-pending = pas encore généré\r
\r
settings-dev-debug-copy-cert = Copier le chemin\r
\r
settings-dev-debug-scopes = Lecture des portées\r
\r
settings-dev-debug-copy-mcp = Copier la configuration MCP\r
\r
settings-dev-debug-protocol-refresh = Rafraîchir\r
\r
settings-dev-debug-protocol-export = Exporter la trace\r
\r
settings-dev-debug-skill-path = Debug skill\r
\r
settings-dev-debug-protocol-empty = Aucun événement de débogage capturé pour le moment.\r
\r
settings-dev-debug-key-generated = Clé API générée.\r
\r
settings-dev-debug-copied = Copié dans le presse-papiers.\r
\r
## Packs\r
\r
packs-delete-title = Supprimer { $name}\r
\r
wizard-modrinth-packs = Modpacks Modrinth\r
\r
wizard-modrinth-search = Rechercher dans Modrinth modpacks…\r
\r
wizard-technic-packs = Modpacks Technique\r
\r
wizard-technic-search = Recherche de modpacks Technique…\r
\r
wizard-atlauncher-packs = Modpacks ATLauncher\r
\r
wizard-atlauncher-search = Rechercher dans les modpacks ATLauncher…\r
\r
wizard-atlauncher-loading = Chargement des modpacks ATLauncher…\r
\r
wizard-atlauncher-empty = Aucun modpack ATLauncher ne correspond à cette recherche.\r
\r
wizard-atlauncher-mc = Minecraft { $version}\r
\r
wizard-ftb-title = Nourrir la bête\r
\r
wizard-ftb-import-only = Les packs FTB sont importés uniquement. Téléchargez le pack avec l'application FTB ou à partir de feed-the-beast. om, puis importez l'archive ici. TwilightMC n'utilise pas de clé d'API FTB.\r
\r
wizard-ftb-import-action = Importer un pack FTB\r
\r
wizard-pack-version = Version\r
\r
wizard-pack-install = Installer\r
\r
wizard-pack-installing = Installation de…\r
\r
settings-services-pastebin = Service Pastebin\r
\r
settings-services-pastebin-desc = Journal optionnel / crash upload & share. Type, URL de base et jeton sont maintenus; URL de base vide utilise le service par défaut.\r
\r
settings-pastebin-type = Coller le type de service\r
\r
settings-pastebin-base-url = URL de base\r
\r
settings-pastebin-token = API token\r
\r
settings-pastebin-token-placeholder = optionnel\r
\r
settings-services-servers = Serveurs de service\r
\r
settings-metadata-server = Serveur de métadonnées\r
\r
settings-metadata-server-desc = URL de base Meta v1 personnalisée; vide = chaîne de base(s) Mojang/Prism/Freesm par défaut.\r
\r
settings-assets-server = Serveur d'actifs\r
\r
settings-fml-libraries-server = Serveur de bibliothèques FML hérité\r
\r
settings-fml-libraries-server-desc = URL de base des librairies Custom Legacy Forge/FML (Minecraft 1.5.2 et précédent); vide = par défaut.\r
\r
settings-user-agent = Agent Utilisateur\r
\r
settings-use-default = Utiliser par défaut\r
\r
settings-services-api-keys = Clés API\r
\r
settings-msa-client-id = Authentification Microsoft (ID client MSA)\r
\r
settings-msa-client-id-desc = Substitution personnalisée ; vide = valeur par défaut intégrée.\r
\r
settings-modrinth-token = Modrinth (Modrinth Token)\r
\r
settings-modrinth-token-placeholder = jeton personnel optionnel\r
\r
settings-modrinth-token-desc = Jeton personnel optionnel attaché via Autorisation une fois configuré; vide = sans clé. Ne plus afficher après enregistrement.\r
\r
settings-technic-key = Technique (API Technique / Clé de Plateforme)\r
\r
settings-technic-api-base = URL de base de l'API technique\r
\r
settings-polyplus = PolyPlus\r
\r
settings-polyplus-url = PolyPlus URL\r
\r
settings-services-saved = Services enregistrés.\r
\r
wizard-curseforge-packs = Modpacks CurseForge\r
\r
wizard-curseforge-search = Rechercher dans CurseForge modpacks…\r
\r
wizard-curseforge-keyless = CurseForge a besoin d'une clé API et d'une intégration activée. Configurez-la dans Réglages -> Services -> Clés API -> CurseForge.\r
\r
wizard-curseforge-manual-fallback = Ouvrir dans le navigateur pour télécharger manuellement\r
\r
worlds-browse-curseforge = Parcourir les mondes de CurseForge\r
\r
worlds-curseforge-title = Mondes de CurseForge\r
\r
worlds-curseforge-notice = Les mondes de CurseForge ont besoin d'être activés par CurseForge + d'une clé d'API. Si un monde est bloqué pour être distribué, ouvrez-le dans votre navigateur et importez-le manuellement.\r
\r
worlds-curseforge-install = Installer\r
\r
worlds-curseforge-blocked = Bloqué pour distribution\r
\r
worlds-curseforge-installed = Le monde de CurseForge est installé.\r
\r
settings-pastebin-type-custom = Personnalisé\r
\r
platform-custom = Personnalisé\r
\r
platform-import = Importation\r
\r
platform-atlauncher = ATLauncher\r
\r
platform-curseforge = Forge de malédiction\r
\r
platform-ftb = FTB\r
\r
platform-modrinth = Boisson-mousse\r
\r
platform-technic = Technique\r
\r
loader-none = Aucun\r
\r
loader-neoforge = format@@0 NeoForge\r
\r
loader-forge = Forger\r
\r
loader-fabric = Tissu\r
\r
loader-quilt = Courtepointe\r
\r
loader-ornithe = Ornithe\r
\r
loader-liteloader = LiteLoader\r
\r
loader-cleanroom = Nettoyer la salle\r
\r
loader-legacy-fabric = Étoffe héritée\r
\r
loader-horizon = Horizon (Rouille)\r
\r
browse-search-worlds-curseforge = Fouillez les mondes de CurseForge.\r
\r
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}\r
\r
browse-worlds-filter = Téléchargeable uniquement\r
\r
browse-worlds-no-downloadable = Aucun monde téléchargeable ne correspond à ce filtre.\r
\r
browse-worlds-searching = Recherche de CurseForge.\r
\r
browse-worlds-files-loading = Chargement des fichiers du monde.\r
\r
browse-worlds-select = Sélectionnez un monde pour l'inspecter.\r
\r
browse-worlds-files-empty = Aucun fichier répertorié pour ce monde.\r
\r
browse-worlds-file-version = Fichier du monde\r
\r
browse-worlds-download-install = Télécharger et installer le monde\r
\r
browse-worlds-installing = Installation du monde.\r
\r
browse-worlds-blocked-fallback = Ce monde est bloqué pour la distribution. Ouvrez sa page CurseForge dans votre navigateur pour le télécharger manuellement.\r
\r
browse-worlds-open-page = Ouvrir la page CurseForge\r
\r
browse-worlds-file-meta = MC { $versions } - { $date}\r
\r
browse-worlds-blocked-file = Bloqué pour distribution\r
\r
download-stage-downloading = Téléchargement en cours\r
\r
download-stage-installing = Installation en cours\r
\r
download-stage-resolving = Résolution en cours\r
\r
download-stage-extracting = Extraction en cours\r
\r
edit-components-loader-version = Version du chargeur: { $version}\r
\r
edit-components-loader-latest = dernière version stable\r
\r
edit-loader-title = Changer le chargeur de mods\r
\r
edit-loader-desc = Met à jour les métadonnées de cette instance. Les artefacts du chargeur sont téléchargés au lancement ; aucun fichier n'est copié maintenant.\r
\r
edit-loader-horizon-note = Horizon est un moteur Rust natif et ne peut pas être déplacé à partir d'ici.\r
\r
edit-select-loader = Mod loader\r
\r
edit-loader-version = Version du chargeur (vide = dernière version stable)\r
\r
edit-loader-save = Appliquer le chargeur\r
\r
edit-loader-saving = Application en cours.\r
\r
edit-loader-saved = Chargeur de mods mis à jour.\r
\r
edit-vanilla-title = Aucun chargeur de mods installé\r
\r
edit-vanilla-desc = Les instances Vanilla et Horizon ne peuvent pas exécuter de mods. Installez Fabric, Quilt, Forge, NeoForge ou un autre chargeur supporté dans les composants de version, puis revenez pour ajouter des mods.\r
\r
edit-vanilla-install = Install a mod loader\r
\r
edit-download-mods-vanilla = Installez un chargeur de mods avant de télécharger des mods.\r
\r
edit-show-incompatible = Afficher les incompatibles\r
\r
edit-sort-enabled = Activé\r
\r
edit-sort-name = Nom\r
\r
edit-sort-version = Version\r
\r
edit-sort-size = Taille\r
\r
edit-sort-modified = Modifié\r
\r
edit-mods-no-match = Aucun mod installé ne correspond à ce filtre.\r
\r
edit-mod-actions = Actions\r
\r
edit-mod-details = Mod details\r
\r
edit-mod-enabled = Activé\r
\r
edit-mod-disabled = Désactivé\r
\r
edit-mod-description-empty = Les métadonnées de ce mod ne contiennent aucune description.\r
\r
edit-mod-mc-version = Minecraft\r
\r
edit-mod-filename = Fichier\r
\r
edit-mod-incompatible-badge = Incompatible\r
\r
edit-mod-incompatible-version = Ce mod n'a pas été construit pour Minecraft { $version}.\r
\r
edit-select-mod-hint = Sélectionnez un mod pour inspecter ses métadonnées et activer, désactiver ou supprimer.\r
\r
edit-view-configs = Voir les configurations\r
\r
edit-view-configs-title = Ouvre le dossier de configuration de l'instance\r
\r
mod-show-incompatible = Afficher les incompatibles\r
\r
mod-incompatible = Incompatible\r
\r
mod-incompatible-title = Version incompatible\r
\r
mod-incompatible-confirm = Cette version ne correspond pas à la version ou au chargeur Minecraft de l'instance. Installez-la quand même ?\r
\r
mod-install-anyway = Installer quand même\r
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)\r
\r
curse-blocked-title = Certains mods n'ont pas pu être téléchargés automatiquement\r
\r
curse-blocked-explain = Ces mods CurseForge sont bloqués pour une distribution tierce ou ne peuvent pas être résolus. Téléchargez-les dans votre navigateur, puis TwilightMC installe automatiquement les jars correspondants dans minecraft/mods.\r
\r
curse-blocked-mod-name = Mod\r
\r
curse-blocked-open = Ouvert\r
\r
curse-blocked-open-all = Tout ouvrir\r
\r
curse-blocked-downloads-watcher = Suivre le dossier Téléchargements pour les fichiers .jar correspondants\r
\r
curse-blocked-watching = En train de regarder les téléchargements\r
\r
curse-blocked-installed = Installé\r
\r
curse-blocked-still-missing = Toujours manquant\r
\r
curse-blocked-exact-url = URL de téléchargement exacte\r
# Modgrade security & malware checking (https://modgrade.com/api)\r
\r
modgrade-attribution = Données de sécurité par Modgrade\r
\r
modgrade-view-page = Voir sur Modgrade\r
\r
modgrade-confirmed-malware = Malware confirmé\r
\r
modgrade-warning = Avertissement de sécurité\r
\r
modgrade-blocked-download = Téléchargement bloqué : Malware confirmé sur cette plateforme\r
\r
modgrade-not-checked = Non coché\r
\r
modgrade-offline = Hors ligne : utilisation des données de sécurité mises en cache\r
\r
modgrade-feed-enabled = Flux de Malware modgrade (hors ligne, zéro télémétrie)\r
\r
modgrade-live-lookup-enabled = Recherche de projet en direct Modgrade (opt-in)\r
\r
modgrade-settings-section = Sécurité du modgrade\r
\r
settings-instances-source = Source du répertoire d'instance\r
\r
settings-instances-source-twilightmc = Répertoire TwilightMC\r
\r
settings-instances-source-prism = Répertoire Prism / MultiMC\r
\r
settings-instances-source-freesm = Dossier Freesm\r
\r
settings-instances-source-auto = Automatique (préférer prisme/libre)\r
\r
dialog-export-mrpack = Exporter le pack Modrinth\r
\r
filter-mrpack = Coffret Modrinth (.mrpack)\r
\r
edit-export-mrpack = Exporter .mrpack\r
\r
settings-unlocked-secrets = Secrets débloqués\r
\r
settings-unlocked-secrets-desc = Thèmes secrets que vous avez découverts.\r
\r
settings-secret-theme = Thème secret\r
\r
easter-egg-unlocked = Thème secret déverrouillé : { $name}\r
\r
badapple-title = Mauvaise Pomme !!\r
\r
badapple-play = Jouer\r
\r
badapple-pause = Mettre en pause\r
\r
badapple-reset = Reset\r
\r
badapple-close = Fermer\r
\r
badapple-canvas-label = Mauvaise animation de silhouette Apple\r
\r
badapple-note = Une silhouette monochrome. Aucun son n'est groupé.\r
\r
theme-preset-christmas-dark = Sombre de Noël\r
\r
theme-preset-christmas-light = Lumière de Noël\r
\r
settings-seasonal-theme = Thème Saison (Noël Automatique en Décembre)\r
\r
settings-seasonal-theme-desc = Basculez automatiquement vers la sombre ou la lumière de Noël au mois de décembre.\r
\r
settings-seasonal-enabled = Thème saisonnier activé.\r
\r
settings-seasonal-disabled = Thème saisonnier désactivé.\r
\r
settings-december-banner = C'est le mois de décembre — essayez Noir / Lumière de Noël ?\r
\r
settings-december-apply = Appliquer le thème de Noël\r
\r
settings-december-dismiss = Refuser\r
# Version Components (Prism-style component stack)\r
\r
vc-loading = Chargement des composants.\r
\r
vc-filter-placeholder = Filtrer les composants.\r
\r
vc-col-name = Nom\r
\r
vc-col-version = Version\r
\r
vc-col-type = Type de texte\r
\r
vc-kind-minecraft = Minecraft\r
\r
vc-kind-loader = Mod Loader\r
\r
vc-kind-intermediary = Mappages intermédiaires\r
\r
vc-kind-lwjgl = LWJGL\r
\r
vc-kind-jarmod = Jar Mod\r
\r
vc-kind-custom = Personnalisé\r
\r
vc-badge-custom = Personnalisé\r
\r
vc-badge-disabled = Désactivé\r
\r
vc-toggle-enabled = Activer/désactiver\r
\r
vc-saved = Composant enregistré.\r
\r
vc-removed = Composant supprimé.\r
\r
vc-customized = Composant personnalisé dans un patch local.\r
\r
vc-reverted = Mise à jour locale annulée.\r
\r
vc-version-changed = Version définie à { $version}.\r
\r
vc-patch-saved = Patch enregistré.\r
\r
vc-added = Composant ajouté.\r
\r
vc-jarmod-added = Jar mod ajouté.\r
\r
vc-install-loader = Installer Loader...\r
\r
vc-change-version = Changer la version...\r
\r
vc-move-up = Déplacer vers le haut\r
\r
vc-move-down = Déplacer vers le bas\r
\r
vc-remove = Retirer\r
\r
vc-customize = Personnaliser\r
\r
vc-revert = Revenir en arrière\r
\r
vc-edit-json = Modifier JSON...\r
\r
vc-add-empty = Ajouter vide...\r
\r
vc-add-jarmod = Ajouter à Minecraft.jar...\r
\r
vc-download-all = Télécharger tout\r
\r
vc-reload = Reload\r
\r
vc-apply = Appliquer\r
\r
vc-add = Ajouter\r
\r
vc-loader-installed = Chargeur installé.\r
\r
vc-loader-note = Les mappings intermédiaires correspondants et LWJGL sont ajoutés automatiquement lorsque nécessaire.\r
\r
vc-mapping-version = Version intermédiaire (vide = correspondant à Minecraft)\r
\r
vc-mapping-version-hint = apparier à Minecraft\r
\r
vc-change-version-title = Changer la version: { $name}\r
\r
vc-version-search = Rechercher des versions.\r
\r
vc-version-manual = Ou entrez une version manuellement.\r
\r
vc-no-versions = Aucune version trouvée.\r
\r
vc-type-release = Relâcher\r
\r
vc-type-snapshot = Snapshot\r
\r
vc-type-old-beta = Ancienne Bêta\r
\r
vc-type-old-alpha = Ancienne Alpha\r
\r
vc-recommended = Recommandé\r
\r
vc-detail-kind = Type\r
\r
vc-detail-local-patch = Patch local\r
\r
vc-detail-requires = Nécessite\r
\r
vc-edit-json-hint = Modification des patchs locaux / remplacement de<uid>.json. L'UID ne peut pas être changé.\r
\r
vc-empty-name = Nom du composant\r
\r
vc-download-all-done = Composants { $count } récupérés.\r
\r
vc-detail-provenance = Provenance\r
\r
vc-provenance-upstream = Méta amont\r
\r
vc-detail-conflicts = Conflits\r
\r
common-copied = Copié\r
\r
server-copy-failed = Impossible de copier\r
\r
server-state-crashed = Crash\r
\r
server-section-minecraft = Minecraft\r
\r
server-tab-software = Logiciels\r
\r
server-tab-plugins = Plugins\r
\r
server-address = Adresse du serveur\r
\r
server-backups-open = Ouvert\r
\r
server-snapshots-note = Note\r
\r
server-snapshots-meta = Version / fichiers\r
\r
server-snapshots-created = Instantané créé.\r
\r
server-software-desc = Basculez, mettez à niveau, downgrade ou réinstallez le logiciel serveur et la version de Minecraft en place. Les \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, et \`eula.txt\` sont conservés.\r
\r
server-software-current = Actuel\r
\r
server-software-label = Logiciel serveur\r
\r
server-software-version = Version de Minecraft\r
\r
server-software-loader-version = Version du chargeur (optionnel)\r
\r
server-software-preserve = \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, \`eula.txt\` sont préservés; l'artefact obsolète est re-résolu.\r
\r
server-software-blocked-running = Arrêtez le serveur avant de changer de logiciel.\r
\r
server-software-applying = Application en cours.\r
\r
server-software-apply = Appliquer un logiciel\r
\r
server-software-updated = Logiciel du serveur mis à jour.\r
\r
server-plugins-desc = Manage \`.jar\`s in \`plugins/\` (Paper/Purpur/Velocity) or \`mods/\` (Fabric/Forge/NeoForge); enable/disable (\`.jar.disabled\`), upload, delete, and 1-click install from Modrinth.\r
\r
server-plugins-add-local = Télécharger .jar\r
\r
server-plugins-empty = Aucun plugin/mods installés.\r
\r
server-plugins-added = Plugin ajouté.\r
\r
server-plugins-installed = Plugin installé.\r
\r
server-plugins-delete-confirm = Supprimer { $name}?\r
\r
server-plugins-enable = Activer\r
\r
server-plugins-disable = Désactiver\r
\r
server-plugins-search-placeholder = Recherche de plugins / mods Mods Mod Mode...\r
\r
server-plugins-no-results = Aucun résultat.\r
\r
server-plugins-install = Installer\r
\r
server-stop = Arrêter\r
\r
security-passed = Sécurisé / Passé\r
\r
security-warning = Avertissement\r
\r
security-confirmed-malware = Malware confirmé\r
\r
security-unverified = Non vérifié / Purgé\r
\r
security-not-checked = Non coché\r
\r
security-scan-safety = Sécurité de balayage\r
\r
security-scan-plugins-safety = Scannez la sécurité des plugins\r
\r
security-scanning = Analyse en cours.\r
\r
security-scanned = Analyse de sécurité terminée.\r
\r
security-scan-failed = Échec de l'analyse.\r
\r
security-attribution = Données de sécurité par Modgrade.\r
\r
security-section = Analyse de la sécurité et des logiciels malveillants\r
\r
security-offline-note = Le flux malware.json hors ligne utilise zéro télémétrie par mod ; la recherche en direct ne fait que des requêtes publiques Modrinth/CurseForge IDs ou des hachages de fichiers sélectionnés lorsque déclenché.\r
\r
security-modgrade-link = https://modgrade.com\r
\r
modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)\r
\r
modrinth-hash-check-enabled = Vérification du hachage Modrinth (version_file SHA-1)\r
\r
security-block-malware = Les logiciels malveillants confirmés ne peuvent pas être téléchargés.\r
# Per-instance settings (Prism-style overrides)\r
\r
inst-settings-tab-java = Java & Mémoire\r
\r
inst-settings-tab-window = Fenêtre & Console\r
\r
inst-settings-tab-env = Environnement & Commandes\r
\r
inst-settings-tab-notes = Notes\r
\r
inst-settings-override = Remplacer les paramètres globaux\r
\r
inst-settings-reset = Réinitialiser aux valeurs par défaut globales\r
\r
inst-settings-save = Enregistrer les paramètres\r
\r
inst-settings-saved = Paramètres d'instance enregistrés.\r
\r
inst-settings-reset-done = L'instance remplace les valeurs par défaut globales.\r
\r
inst-settings-loading = Chargement des paramètres de l'instance...\r
\r
inst-settings-save-failed = Impossible d'enregistrer les paramètres de l'instance.\r
\r
inst-settings-using-global = Utilisation des paramètres du lanceur global.\r
\r
inst-settings-java-title = Installation de Java\r
\r
inst-settings-java-select = Java Runtime découvert\r
\r
inst-settings-java-auto = Détection automatique / Détection globale\r
\r
inst-settings-java-path = Exécutable Java personnalisé\r
\r
inst-settings-java-path-placeholder = Chemin vers l'exécutable javaw / java\r
\r
inst-settings-java-browse = Parcourir...\r
\r
inst-settings-java-skip-compat = Ignorer la vérification de compatibilité Java\r
\r
inst-settings-memory-title = Collecteur de mémoire et de déchets\r
\r
inst-settings-memory-min = Mémoire minimale (MiB)\r
\r
inst-settings-memory-max = Mémoire maximale (MiB)\r
\r
inst-settings-gc-preset = GC Preset\r
\r
inst-settings-gc-default = Par défaut\r
\r
inst-settings-gc-auto = Automatique\r
\r
inst-settings-gc-zgc = Générer ZGC\r
\r
inst-settings-gc-shenandoah = Shenandoah\r
\r
inst-settings-gc-aikar = G1GC d'Aikar\r
\r
inst-settings-gc-custom = Personnalisé\r
\r
inst-settings-jvm-args-title = Extra JVM Arguments\r
\r
inst-settings-jvm-mode = Application Argument\r
\r
inst-settings-jvm-mode-replace = Remplacer les args JVM globaux\r
\r
inst-settings-jvm-mode-append = Ajouter aux arguments JVM globaux\r
\r
inst-settings-jvm-args-placeholder = par exemple -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true\r
\r
inst-settings-window-title = Fenêtre de jeu\r
\r
inst-settings-window-maximized = Démarrage maximisé / plein écran\r
\r
inst-settings-window-width = Largeur de la fenêtre (px)\r
\r
inst-settings-window-height = Hauteur de la fenêtre (px)\r
\r
inst-settings-console-title = Console & Compte\r
\r
inst-settings-console-inherit = Hériter global\r
\r
inst-settings-console-yes = Oui\r
\r
inst-settings-console-no = Non\r
\r
inst-settings-show-console = Afficher la console en cours d'exécution\r
\r
inst-settings-auto-close-console = Fermer automatiquement la console lorsque le jeu quitte proprement\r
\r
inst-settings-account-label = Compte préféré\r
\r
inst-settings-account-global = Utiliser le compte global actif\r
\r
inst-settings-env-title = Variables d'environnement\r
\r
inst-settings-env-desc = Les variables d'environnement personnalisées sont passées au processus fils de Minecraft.\r
\r
inst-settings-env-key = Nom de la variable\r
\r
inst-settings-env-value = Valeur\r
\r
inst-settings-env-add = Ajouter une variable\r
\r
inst-settings-env-empty = Aucune variable d'environnement par instance définie.\r
\r
inst-settings-commands-title = Lancer des commandes et des crochets\r
\r
inst-settings-commands-warning = Note de sécurité : Les commandes de rétrospective, de pré-lancement et de post-sortie s'exécutent directement avec vos privilèges utilisateur locaux. Ne saisissez que les commandes en confiance.\r
\r
inst-settings-wrapper-cmd = Commande de Wrapper\r
\r
inst-settings-wrapper-placeholder = par exemple gamemoderun ou mangohud --dlsym\r
\r
inst-settings-prelaunch-cmd = Commande de pré-lancement\r
\r
inst-settings-prelaunch-placeholder = Exécute avant que Minecraft ne démarre (lancement des annulations de sortie non nulles)\r
\r
inst-settings-postexit-cmd = Commande de post-sortie\r
\r
inst-settings-postexit-placeholder = Exécuter après la sortie de Minecraft\r
\r
inst-settings-commands-vars-hint = Variables disponibles : $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA\r
\r
inst-settings-notes-title = Notes de l'instance\r
\r
inst-settings-notes-desc = Notes personnelles, rappels modpack ou adresses de serveur pour cette instance.\r
\r
inst-settings-notes-placeholder = Écrire des notes pour cette instance...\r
# Automatic CAS deduplication & on-demand Modgrade project lookup\r
\r
cas-auto-deduplicate-label = Optimiser et dédoubler automatiquement après l'installation\r
\r
cas-auto-deduplicate-desc = Exécute la déduplication en arrière-plan non bloquée des mods/, des resourcepacks/, et des shaderpacks/ dans la boutique globale CAS chaque fois que le lien de copie zéro est activé.\r
\r
security-partly-checked = Partiellement coché\r
\r
security-modgrade-lookup = Recherche de Modgrade\r
\r
security-modgrade-lookup-title = Lancer la vérification de l'API de recherche de projet Modgrade\r
\r
security-modgrade-looking-up = En cours de recherche...\r
\r
security-modgrade-lookup-done = Recherche de modgrade terminée ({ $count } élément(s) vérifiés).\r
\r
security-modgrade-lookup-failed = La recherche de modgrade a échoué.\r
\r
security-modgrade-view-page = Voir sur Modgrade\r
`;export{e as default};
