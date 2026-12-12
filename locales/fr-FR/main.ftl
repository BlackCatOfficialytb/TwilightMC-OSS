# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Abandonner

common-save = Enregistrer

common-close = Fermer

common-open = Ouvert

common-reset = Reset

common-restore = Restaurer

common-delete = Supprimez

common-clear = Nettoyer

common-copy = Copie

common-rename = Renommer

common-back = Précédent

common-next = Suivant

common-add = Ajouter

common-retry = Réessayer

common-refresh = Rafraîchir

common-loading = Chargement de…

common-unknown = inconnue

common-none = aucun

common-on = Activé

common-off = désactivée

common-active = Actif

common-default = par défaut

common-custom = personnalisable

common-ok = Ok

backend-unavailable = Tauri backend indisponible dans cet aperçu.

app-document-title = TwilightMC

## Alerts and toasts

alert-title = Alerte

alert-cancel = Abandonner

alert-ok = Ok

toast-dismiss = Cliquez pour fermer

toast-region-label = Notifications

toast-logs-copied = Logs copiés dans le presse-papiers.

toast-copy-failed = Échec de la copie : { $error}

toast-launch-failed = Échec du lancement : { $error}

toast-renamed = Renommé en { $name}.

toast-rename-failed = Échec du renommage : { $error}

toast-exported-twpack = Exporté { $name } comme .twpack.

toast-export-failed = L'exportation a échoué : { $error}

toast-shortcut-created = Raccourci créé : { $path}

toast-shortcut-failed = Raccourci a échoué : { $error}

## Application shell

app-name = TwilightMC

app-channel = Bêta

app-version = TwilightMC { $version}

nav-instances = Instances

nav-servers = Serveurs & P2P

nav-downloads = Téléchargements

nav-settings = Réglages

nav-accounts = Comptes

nav-add-instance = Ajouter une instance

nav-manage-accounts = Gérer les comptes

nav-manage-signin = gérer & se connecter

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = Réduire la barre latérale

nav-back-instances-title = Retour à la bibliothèque d'instance

mode-launcher = Lanceur

mode-client = Client

status-ready = Prêt

status-launching = Exécution { $name }…

status-launching-server = Exécution { $name } → { $server }…

status-launching-world = Exécution { $name } → monde "{ $world }"…

status-launch-failed = Échec du lancement

status-modpack-installed = Modpack installé.

status-instance-trash = Instance déplacée vers la corbeille.

status-instance-deleted = Instance supprimée.

status-moved-group = Déplacé { $name } vers { $group}.

status-ungrouped = { $name } est ungroupé.

status-copied = Copié { $name}.

status-copy-failed = Échec de la copie : { $error}

status-renamed = Renommé { $name } en { $newName}.

status-exported = Exporté vers { $path}.

status-packing = Emballage avec 7z…

status-shortcut-created = Raccourci créé : { $path}

status-instance-created = Instance { $name } créée.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = Sélecteur de fichiers indisponible dans cette build.

status-java-saved = Paramètres Java enregistrés.

status-folders-updated = Dossiers mis à jour.

status-staging-cleaned = Préparation nettoyée.

page-instances-title = Instances

page-instances-subtitle = Votre bibliothèque — ouvrez l'assistant ou déposez un pack.

page-servers-title = Serveurs & P2P

page-servers-subtitle = Créez et exécutez des serveurs locaux avec le tunnel Minekube Connect.

page-downloads-title = Téléchargements

page-downloads-subtitle = Les téléchargements directs se font dans une étape ultérieure.

header-back-instances = Retour aux instances

action-add-instance = Ajouter une instance

action-instance-folder = Dossier de l'instance

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Réglages

filter-instances = Filtrer les instances…

console-title = Tiroir de console (Journaux en temps réel)

console-running = en cours d'exécution

console-clear = Nettoyer

console-copy = Copie

console-kill = Éliminer

console-hide = Cacher

console-collapse = Réduire la console

console-expand = Développer la console

console-collapse-short = Réduire

console-kill-title = Tuer le processus de jeu

console-empty = La sortie du jeu apparaît ici une fois que vous lancez.

console-kill-requested = kill demandé

console-exit-code = Le lanceur a découvert que le processus s'était terminé, avec le code de sortie { $code }, ou 0x{ $hex}.

## Instance grid and card

grid-aria = Instances

grid-no-match = Aucune instance ne correspond à "{ $query}".

grid-empty-title = Pas encore d'instances

grid-empty-body = Créez en une depuis une liste de versions, ou déposez un .mrpack / .twpack dans l'assistant.

grid-add = Ajouter une instance

instance-never-played = Jamais joué

instance-menu = Menu

instance-play = Jouer

instance-edit = Modifier l'instance

instance-open-folder = Ouvrir le dossier

instance-view-logs = Voir les logs

instance-delete = Supprimez

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }, joué pour la dernière fois le { $date }, total joué pour { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } installé

instance-name = Nom de l'instance

## Instance context panel

ctx-aria = Détails de l'instance sélectionnée

ctx-close-title = Fermer le panneau (Échap)

ctx-close-aria = Effacer la sélection et fermer le panneau de l'instance

ctx-change-icon-title = Changer l'icône de l'instance

ctx-change-icon-aria = Changer l'icône pour cette instance

ctx-rename-title = Renommer l'instance

ctx-rename-aria = Renommer l'instance

ctx-group = Groupes

ctx-launch-title = Lancer { $name}

ctx-launch-running = Une partie est déjà en cours d'exécution

ctx-kill-title = Arrêter la partie en cours

ctx-change-group-title = Déplacer cette instance vers un autre groupe

ctx-group-none = Aucun groupe

ctx-new-group = Nouveau groupe…

ctx-add-group = Ajouter

ctx-folder-title = Ouvre le dossier d'instance

ctx-folder-unknown = Stockage inconnu

ctx-export-zip-title = Exporter cette instance en .zip

ctx-export-twpack-title = Exporter cette instance en .twpack compressé (7z)

ctx-copy-title = Cloner cette instance

ctx-shortcut-title = Créer un raccourci de bureau qui lance cette instance

action-launch = Lancer

action-kill = Éliminer

action-edit = Editer

action-change-group = Changer de groupe

action-folder = Répertoire

action-export = Exportation

action-export-twpack = Export .twpack

action-copy = Copie

action-delete = Supprimez

action-shortcut = Créer un raccourci

action-rename = Renommer

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [une] { $hours } heure
       *[autre] { $hours } heures
    }

duration-minutes =
    { $minutes ->
        [une] { $minutes } minute
       *[autre] { $minutes } minutes
    }

duration-seconds =
    { $seconds ->
        [one] { $seconds } seconde
       *[other] { $seconds } secondes
    }

## Client mode

client-no-account = Aucun compte sélectionné

client-no-account-body = Choisissez ou créez un compte pour voir votre personnage ici.

client-open-accounts = Ouvrir le gestionnaire de compte

client-skin-title = Permuter le PNG du skin

client-cape-title = Échanger le cap PNG

client-reset-title = Retour au look par défaut

client-skin = Peau…

client-cape = Cap-…

client-reset = Reset

client-quick-launch = Lancement rapide

client-no-instances = Pas encore d'instances

client-console-title = Ouvrir le tiroir de console

client-console = Console

client-launch = LANCER LE JEU

client-game-running = PARTIE EN COURS…

client-no-instance = aucune instance sélectionnée

client-my-servers = Mes serveurs

client-servers-note = vous seul décidez de ce qui vit ici

client-join = Rejoindre

client-join-title = Rejoindre { $address } avec { $instance}

client-remove-pin = Retirer de mes serveurs

client-no-pins = Aucun serveur épinglé pour le moment — ajoutez-en un ci-dessous.

client-pin-name = Nom

client-pin-address = host.or.ip[:port]

client-pin = Épingler

client-pin-invalid = L'adresse doit être un nom d'hôte (optionnellement hôte:port).

accounts-overview = Aperçu

accounts-add = Ajouter un compte

accounts-saved = Comptes enregistrés

accounts-sections-aria = Sections des comptes

accounts-overview-title = Aperçu du compte

accounts-overview-desc = Le personnage se lance à l'utilisation, avec la couche extérieure de chapeau/veste incluse.

accounts-preview-title = Aperçu { $name}

accounts-active-badge = ACTIF

accounts-uuid = UUID du profil

accounts-skin-source = Source du skin

accounts-cape = Cap

accounts-renewable = Jeton renouvelable

accounts-skin-default = par défaut (Steve/Alex)

accounts-skin-custom = skin personnalisé

accounts-cape-custom = cape personnalisée

accounts-none = aucun

accounts-token-yes = oui — mise à jour silencieuse disponible

accounts-token-no = non

accounts-empty-title = Pas encore de compte

accounts-empty-body = Ajoutez un profil hors ligne, connectez-vous avec Ely.by ou Microsoft, ou pointez sur n'importe quel serveur Yggdrasil personnalisé — tout est présent dans la section Ajouter un compte.

accounts-add-one = Ajouter un compte

accounts-add-title = Ajouter un compte

accounts-add-desc = Profils hors ligne, Ely.by (navigateur ou code de périphérique), Microsoft et des serveurs Yggdrasil personnalisés.

accounts-saved-title = Comptes enregistrés

accounts-saved-desc = Définir le profil actif, renouveler les jetons en silence, éditer les skins — ou supprimer les comptes.

account-type-offline = Hors ligne

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Peau & cape

account-refresh-title = Renouveler silencieusement le jeton de ce compte

account-refreshing = Rafraîchissement de…

account-refresh = Actualiser le jeton

account-set-active = Activé

account-remove = Retirer

accounts-remove-confirm-title = Supprimer { $name}?

accounts-remove-confirm = Ce compte et ses données de skin enregistrées seront supprimés du lanceur. Vous pourrez l'ajouter plus tard.

accounts-removed = Compte supprimé

account-no-accounts = Pas encore de compte — ajoutez en un ci-dessus.

account-skin-label = Thème :

account-cape-label = Cap:

account-editor-save = Enregistrer

account-editor-clear = Nettoyer

choose-skin = Choisir un skin PNG

choose-cape = Choisir un cap PNG

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = Hors ligne

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Personnalisé

signin-offline-placeholder = Nom d'utilisateur hors ligne (3-16 lettres, chiffres, _)

signin-offline-uuid = Aperçu UUUID JVM v3 :

signin-offline-note = Pas de mot de passe, pas de validation — le jeu fonctionne comme ce nom d'utilisateur avec un UUID déterministe hors ligne.

signin-add = Ajouter

signin-ms = Connectez-vous avec Microsoft

signin-ms-note = Un code d’appareil ouvre la connexion à microsoft.com/link — aucun mot de passe n’entre jamais dans le lanceur.

signin-requesting = Demande d'un code d'appareil…

signin-enter-code = Entrez ce code à

signin-device-code = Code de l'appareil

signin-copied = Copié

signin-copy-code = Copier le code

signin-restart = Redémarrer

signin-waiting = En attente que vous finissiez de vous connecter à…

signin-signed-in = Connecté - compte enregistré.

signin-ely-done = Connecté - le compte Ely.by est sauvegardé et actif.

signin-another = Se connecter à un autre compte

signin-ely-title = Connectez-vous avec Ely.by

signin-ely-browser = Se connecter avec le navigateur (recommandé)

signin-ely-waiting = En attente du navigateur…

signin-ely-browser-note = Ouvre account.ely.by dans votre navigateur et retourne automatiquement — aucun mot de passe n'entre jamais dans le launcher.

signin-ely-device = Utiliser un code d'appareil à la place

signin-ely-open = Ouvrir la page

signin-ely-classic = Identification classique (par défaut) — nom d'utilisateur et mot de passe

signin-ely-classic-note = Votre skin, cape et UUID viennent d'Ely.by. Lance l'injection de l'agent authlib-injector vérifié SHA-256 destiné à authserver.ely.by — pas d'URL à configurer.

signin-username-email = Nom d'utilisateur ou e-mail Ely.by

signin-password = Mot de passe

signin-signing-in = Connexion à…

signin-sign-in = Se connecter

signin-custom-url = URL du serveur (authlib-injector)

signin-custom-username = Nom d'utilisateur (3-16 lettres, chiffres, _)

signin-skin-png = Skin PNG:

signin-cape-png = Cape PNG:

signin-add-custom = Ajouter un compte personnalisé

signin-custom-note = Le lanceur récupère automatiquement l'agent authlib-injector vérifié SHA-256 dans <shared>/libraries/ lors du prochain lancement de ce compte.

## Settings

settings-sections-aria = Sections des paramètres

settings-back-title = Retour à la bibliothèque d'instance

settings-appearance = Apparence

settings-java = Java & Mémoire

settings-horizon = Moteur d'horizon

settings-storage = Dossiers

settings-api = Services

settings-accessibility = Accessibilité

settings-about = À propos & Mises à jour

settings-accounts-title = Ouvrir la page Comptes dédiés

settings-appearance-title = Apparence

settings-appearance-desc = Le mode thème et l'accent qui rappellent le lanceur entier.

settings-theme = Thème

settings-theme-ground-title = { $name }: { $ground}

settings-dark-ground = Terres sombres

settings-light-ground = Sol clair

settings-accent = Couleur d'accentuation

settings-icon-pack = Pack d'icônes

settings-icon-pack-desc = Le jeu de glyphes utilisé à travers le lanceur. Fluent (Auto) suit le thème.

pack-hint-fluent-auto = Freesm Fluent · suit le thème

pack-hint-fluent = Freesm Fluent · encre légère

pack-hint-fluent_dark = Freesm Fluent · encre blanche

pack-hint-breeze_dark = Prisme · Brise de KDE sombre

pack-hint-breeze_light = Prisme · Lumière brise KDE

pack-hint-pe_colored = Prisme · quadri PE

pack-hint-twemoji = Glyphes Emoji · l'apparence classique

theme-preset-twilight-dark = Sombre crépuscule

theme-preset-twilight-light = Lumière crépusculaire

theme-preset-catppuccin-latte = Latte Catppuccin

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Gruvbox Sombre

theme-preset-gruvbox-light = Lumière Gruvbox

theme-preset-high-contrast = Contraste élevé

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = Lumière fluide

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Brise Sombre

icon-pack-breeze_light = Lumière de brise

icon-pack-pe_colored = Prisme de couleur PE

icon-pack-twemoji = Twemoji

settings-custom-theme = Créer un thème personnalisé

settings-custom-theme-desc = Construisez votre propre palette; il vit dans ce navigateur et rejoint la grille ci-dessus.

settings-theme-name = Nom du thème

settings-ground-type = Type de sol

settings-dark = Sombre

settings-light = Lumière

settings-token-bg1 = Toile

settings-token-bg2 = Surface

settings-token-bg3 = Subtil

settings-token-border1 = Border

settings-token-fg1 = Texte du texte

settings-token-fg2 = Texte en sourdine

settings-token-accent1 = Accent

settings-token-accent2 = Accentuation des étoiles

settings-token-color-label = { $label } couleur

settings-token-hex-label = { $label } hex

settings-clone-theme = Cloner le thème actif

settings-save-theme = Enregistrer le thème

settings-import-export = Importer / exporter

settings-theme-json = Coller un JSON de thème exporté ici

settings-export-draft = Exporter le brouillon

settings-import-json = Importer depuis JSON

settings-clone-title = Copier les couleurs du thème actif dans le constructeur

settings-export-title = Écrit le brouillon du constructeur dans le champ

settings-import-title = Enregistre le JSON dans le champ en tant que thème personnalisé et l'applique

settings-custom-loaded = Vous avez chargé les jetons du thème actif — modifiez et sauvegardez.

settings-theme-saved = « { $name }» enregistré.

settings-theme-deleted = Thème supprimé.

settings-theme-exported = Thème JSON écrit ci-dessous — copiez-le pour le partager.

settings-theme-expected = Objet de thème attendu.

settings-theme-imported = Importé « { $name}».

settings-theme-import-failed = Échec de l'importation : { $error}

settings-delete-theme = Supprimer { $name}

settings-language = Langue

settings-language-desc = Choisissez la langue du launcher. Les modifications s'appliquent immédiatement.

language-en-US = Anglais (US)

language-vi-VN = Tiéng Vie<unk> ·t (En cours)

settings-language-translations-title = Aidez à traduire TwilightMC

settings-language-fluent-desc = Toutes les chaînes de caractères sont des fichiers .ftl fluides du projet dans locales/<lang>/main.ftl. Les traductions sont conduites par la communauté sur Crowdin — les langues manquantes sont en anglais.

settings-crowdin = Traduire sur Crowdin

settings-java-title = Java & Mémoire

settings-java-desc = Quelle JVM exécute le jeu et combien de mémoire il reçoit.

settings-java-runtime = Exécution de Java

settings-java-auto = Découverte automatique (recommandé)

settings-java-option = Java { $major } — { $home}

settings-java-custom-option = Personnalisé — { $path}

settings-java-probing = Analyse des origines du système…

settings-java-none = Aucun runtime détecté.

settings-java-rescan = Rescan JREs

settings-java-browse = Parcourir / Ajouter une… Java personnalisée

settings-java-checking = Vérification de…

settings-java-apply = Appliquer

settings-java-active = Temps d'exécution actif:

settings-java-auto-lower = découverte automatique

settings-java-not-applied = (sélection non encore appliquée)

settings-java-added = Ajout de Java { $major } ({ $version})

settings-java-applied = Appliqué. Les lancements utiliseront cette exécution.

settings-java-reverted = Remise à la découverte automatique.

settings-java-active-badge = Actif

settings-memory-title = Allocation mémoire

settings-memory-hint = 0 = par défaut du lanceur. Recommandé : 2048-4096.

settings-save-java = Enregistrer les paramètres Java

settings-gc-preset = Préréglage Collecteur des déchets

settings-gc-default = Par défaut (JVM)

settings-gc-auto = Auto (smart)

settings-gc-zgc = Générer ZGC

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = G1GC d'Aikar

settings-gc-custom = Personnalisé

settings-gc-extra = Extra JVM arguments

settings-gc-preview = Aperçu des drapeaux JVM en direct

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Sélectionnez un exécutable Java

filter-java = Java

settings-horizon-title = Moteur d'horizon

settings-horizon-desc = Le moteur natif de la rouille. Les instances créées avec le chargeur Horizon exécutent des mondes vanilla sans JVM ; le lanceur télécharge et vérifie les ressources de Mojang dans la boutique partagée avant chaque lancement. Le binaire n'est jamais fourni — pointez le lanceur sur votre propre build.

settings-horizon-store = horizon-ressources/ + actifs/objets/…

settings-horizon-binary = Horizon binaire

settings-horizon-placeholder = C:\Horizon\horizon.exe (vide = non configuré)

settings-horizon-browse = Parcourir…

settings-horizon-save = Enregistrer

settings-horizon-configured = Configuré

settings-horizon-not-configured = Non configuré

settings-horizon-missing = (fichier non trouvé)

settings-horizon-saved = Sauvegardé. Les instances Horizon se lanceront avec ce binaire.

settings-horizon-cleared = Effacé. Les instances Horizon ne peuvent pas être lancées tant qu'un binaire n'est pas défini.

settings-horizon-contract = Contrat de lancement :

settings-horizon-contract-note = Les flux de sortie Horizon se trouvent dans le tiroir de la console ; l'arrêt du moteur utilise le même arrêt de l'arborescence de processus que les instances Java.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Détecter les fichiers installés

settings-horizon-detected = Compilations détectées

settings-horizon-none-detected = Aucune construction locale trouvée.

settings-horizon-use = Utiliser

settings-horizon-releases = Versions disponibles

settings-horizon-latest = Dernière version stable

settings-horizon-install = Installer la version

settings-horizon-installed = Installé { $tag }. Il est maintenant le binaire Horizon actif.

settings-horizon-no-platform = Aucune version publiée n'existe pour cette plateforme.

dev-mode-unlocked = Mode développeur déverrouillé.

settings-dev-title = Développeur

settings-dev-desc = Des outils avancés de diagnostic et de débogage pour les développeurs de lanceurs et de mods. Les changements ici affectent chaque lancement de JVM.

settings-dev-hint = Version de TwilightMC

settings-dev-mode = Mode développeur

settings-dev-mode-desc = Révéle les outils de développement et active le raccourci de l'inspecteur WebView (F12 / Ctrl+Maj+I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = Modification et débogage

settings-dev-jdwp = Débogueur JDWP (lance JVM)

settings-dev-jdwp-port = Port JDWP

settings-dev-mixin = Exportation de débogage de Mixin + journalisation détaillée

settings-dev-filesystem = Systèmes de fichiers & diagnostics CAS

settings-dev-symlinks = Liens symboliques non privilégiés

settings-dev-symlinks-na = Non applicable sur cette plateforme

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = Stratégie de liaison

settings-dev-refresh = Rafraîchir les diagnostics

settings-dev-storage = Stockage et mise en scène

settings-dev-inspect-config = Inspecter twilight_config.json

settings-dev-config-title = Configuration du lanceur brut

settings-dev-close = Fermer

dev-actions-title = Actions de développement

dev-copy-command = Copier la commande de lancement brut

dev-copy-id = Copier l'ID de l'instance / Slug

dev-copy-path = Copier le chemin de stockage

dev-copied-command = Commande de lancement brute copiée.

dev-copied-id = Identifiant de l'instance copié.

dev-copied-path = Chemin d'accès de stockage copié.

settings-choose-horizon = Sélectionnez le moteur Horizon binaire

filter-executable = Exécutable

settings-folders-title = Dossiers

settings-folders-desc = Lorsque les instances, les bibliothèques, les mods et les téléchargements sont en direct. Les entrées vides conservent la valeur par défaut dans le dossier de données de l'application.

cas-title = Liens globaux CAS & Zéro-Copier

cas-desc = Un magasin partagé avec contenu adressé (u-style) déduplique les jarres de mod à travers les instances tandis que le lancement continue de fonctionner — le lien des mods à partir du CAS au lieu de dupliquer.

cas-enable = Utiliser les liens matériels CAS / liens symboliques/jonctions

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = Taille CAS : { $size}

cas-refresh = Rafraîchir

cas-optimize = Optimiser & Deduplicate Instances

cas-done-deduplicate = Fichier { $files } optimisé — récupéré { $size}.

cas-gc = Nettoyer le cache non utilisé (GC)

cas-done-gc = Supprimé { $count } blob(s) CAS inutilisés ({ $size } récupérés).

settings-app-data = Dossier des données de l'application

settings-open-app-data = Ouvrir le dossier de données de l'application dans l'explorateur de fichiers

settings-folder-default = (par défaut)

settings-folder-custom = (personnalisé)

settings-folder-reset-title = Retour au sous-répertoire de données d'application par défaut

settings-folder-pick = Choisir un répertoire

settings-folder-open = Ouvrir ce dossier dans l'explorateur de fichiers

settings-staging = Staging: { $path}

settings-purge = Purger la pré-production

settings-purge-title = Purge la zone de stockage

settings-purge-running = Indisponible pendant qu'une partie est en cours d'exécution

settings-folder-instances = Instances

settings-folder-instances-hint = Bibliothèque d'instance ; adopte une boutique Prism ou FreesmLauncher existante lorsqu'elle est présente

settings-folder-shared = Bibliothèques et actifs partagés

settings-folder-shared-hint = La bibliothèque d'artefact lance le tirage à partir de

settings-folder-versions = Versions

settings-folder-versions-hint = Métadonnées et jars de version

settings-folder-mods = Mods

settings-folder-mods-hint = Dossier des mods centraux / cache

settings-folder-icons = Icônes

settings-folder-icons-hint = Icônes d'instance personnalisées

settings-folder-java = Exécution de Java

settings-folder-java-hint = Téléchargement automatique de Java

settings-folder-skins = Skins

settings-folder-skins-hint = Magasin de skins locaux & capes gratuits

settings-folder-downloads = Téléchargements

settings-folder-downloads-hint = Téléchargements et mise en scène temporaire

settings-folder-servers = Serveurs

settings-folder-servers-hint = Gestionnaire de serveur racine (un dossier par serveur)

settings-api-title = Services

settings-api-desc = Clés optionnelles pour les API tierces. Le lanceur fonctionne entièrement sans eux — chaque flux par défaut est sans clé.

settings-cf-key = Clé API CurseForge

settings-cf-configured = (configuré)

settings-cf-not-set = (pas défini)

settings-cf-desc = Facultatif : obtenez votre propre clé à partir de CurseForge pour Studios, ou obtenez en une via Freesm Launcher si vous préférez. Utilisé par le navigateur de mods CurseForge intégré et pour télécharger automatiquement les mods depuis les packs de CurseForge importés, sauvegardés localement et jamais intégrés.

settings-cf-enabled = Activer l'intégration de CurseForge

settings-cf-enabled-hint = Désactive chaque appel à l'API CurseForge. Les importations sans clef et les téléchargements de Modrinth continuent de fonctionner.

settings-cf-get-key = Obtenez votre clé API CurseForge sur console.curseforge.com

settings-cf-placeholder-saved = ••••••••••••• (enregistré - collez une nouvelle clé pour remplacer)

settings-cf-placeholder = Collez votre clé API CurseForge

settings-cf-save-title = Enregistrer la clé API de CurseForge (vierge la supprime)

settings-cf-saved = Sauvegardé. Les packs CurseForge importés résoudront leurs téléchargements de mod.

settings-cf-cleared = Effacé. Le flux de clés zéro (mods Mods de base Modrinth + importation manuelle) reste actif.

settings-a11y-title = Accessibilité

settings-a11y-desc = Profils d'assistance qui adaptent les suggestions, installent et installent la configuration de pré-lancement pour les utilisateurs de lecteurs d'écran et de sous-titres.

settings-blind-title = Mode aveugle

settings-blind-desc = Lecteur d'écran et navigation audio. Suggère l'accès à Minecraft et les mods audio spatiaux sur tissu; Fabric est fortement recommandé sur Vanilla ou Horizon.

settings-blind-aria = Mode aveugle (lecture d'écran et navigation audio) : suggère l'accès Minecraft sur Fabric et recommande Fabric sur Vanilla ou Horizon

settings-blind-toggle = Activer/désactiver le mode aveugle

settings-deaf-title = Mode Sourd

settings-deaf-desc = Légendes fermées et indices sonores visuels. Force showSubtitles:true dans options.txt avant chaque lancement et suggère des mods en tissu visuel.

settings-deaf-aria = Mode Sourd (sous-titres fermés et sons visuels): force showSubtitles true dans options.txt avant le lancement et suggère des mods Fabric visuel-sound

settings-deaf-toggle = Activer/désactiver le mode Sourd

settings-a11y-status = Le mode aveugle est { $blind }. Le mode sourd est { $deaf}.

settings-about-title = À propos & Mises à jour

settings-about-desc = Informations sur la construction et les liens du projet.

settings-about-version = TwilightMC { $version}

settings-about-channel = Bêta

settings-github = GitHub repository

settings-releases = Versions (versions stables)

settings-report = Signaler un problème

settings-kofi = Soutien sur Ko-fi

settings-about-footer = Un lanceur Minecraft open-source. Vanilla, Fabric et Quilt aujourd'hui; plus de chargeurs atterrissent dans les étapes suivantes.

## Edit instance

edit-sections-aria = Sections de l'instance

edit-back = Retour à la page d'accueil

edit-components = Composants de version

edit-mods = Mods

edit-screenshots = Captures d'écran

edit-logs = Journaux

edit-settings = Réglages

edit-components-title = Composants de version

edit-components-desc = La pile de versions avec laquelle cette instance est lancée.

edit-components-mc = Minecraft { $version}

edit-components-loader = Chargeur : { $loader}

edit-components-last = Joué pour la dernière fois : { $date}

edit-components-never = Jamais

edit-components-future = Le changement de composant de version (haut/downgrade avec progression) se produit dans une étape ultérieure.

edit-mods-desc = Chaque .jar dans le dossier des mods de cette instance; bascule le renommage en place.

edit-mods-installed = Installé ({ $count})

edit-filter-mods = Filtrer les mods…

edit-get-more-mods-title = Parcourir et installer les mods directement depuis Modrinth

edit-get-more-mods = Obtenir plus de mods

edit-enable = Activer

edit-disable = Désactiver

edit-delete-mod = Supprimer { $name}

edit-mods-loading = Chargement des mods…

edit-mods-empty = Aucun mod installé — utilisez Ajouter un mod pour choisir des fichiers .jar ou Obtenez plus de mods.

edit-add-mod = Add Mod

edit-open-mods = Ouvrir le dossier Mods

edit-open-mods-title = Ouvre le dossier des mods d'instance

edit-worlds = Mondes

edit-worlds-title = Mondes

edit-worlds-desc = Mondes en mode solo dans minecraft/saves. Les sauvegardes sont des archives zip dans le dossier de sauvegarde de l'instance.

worlds-installed = Mondes ({ $count})

worlds-launch = Jouer

worlds-launch-title = Lance le jeu directement dans { $name}

worlds-backup = Sauvegarde

worlds-backup-title = Zips { $name } dans le dossier des sauvegardes

worlds-backup-done = Sauvegardé { $name } → { $path}

worlds-loading = Chargement des mondes…

worlds-empty = Pas encore de mondes — créez un dans le jeu et il apparaît ici.

worlds-backups = Sauvegardes ({ $count})

worlds-backups-empty = Pas encore de sauvegardes — utilisez la sauvegarde pour zipper un monde.

worlds-open-backups = Ouvrir le dossier des sauvegardes

worlds-open-backups-title = Ouvre le dossier des sauvegardes d'instance

worlds-restore-title = Restaure le monde à l'intérieur de { $name } dans le dossier des sauvegardes

worlds-restore-confirm-title = Restaurer cette sauvegarde ?

worlds-restore-confirm = La restauration du monde à l'intérieur de { $name } remplace le dossier actuel du monde du même nom. Le jeu ne devrait pas être en cours d'exécution.

worlds-restore-done = Récupération du monde de { $name}.

edit-resourcepacks = Packs de ressources

edit-resourcepacks-title = Packs de ressources

edit-resourcepacks-desc = Archiver les archives dans minecraft/resourcepacks, le plus récent en premier.

edit-shaderpacks = Packs de Shader

edit-shaderpacks-title = Packs de Shader

edit-shaderpacks-desc = Archives de Shader dans minecraft/shaderpacks, les plus récentes en premier.

packs-installed = Installé ({ $count})

packs-loading = Chargement des packs…

packs-empty = Pas encore de packs — téléchargez en un depuis Modrinth ou importez un .zip.

packs-browse-packs = Parcourir les packs de ressources sur Modrinth

packs-browse-shaders = Parcourir les packs de Shader sur Modrinth

packs-browse-title = Recherche dans Modrinth des packs compatibles avec cette version

packs-add = Importer un fichier .zip…

packs-add-title = Choisir les archives du pack à importer

packs-open-packs = Ouvrir le dossier des packs de ressources

packs-open-packs-title = Ouvre le dossier resourcepacks

packs-open-shaders = Ouvrir le dossier des packs de Shader

packs-open-shaders-title = Ouvre le dossier des shaderpacks

packs-download = Télécharger

packs-download-title = Télécharge le pack sélectionné dans le dossier des packs

packs-downloaded = Téléchargé { $name}.

packs-delete-confirm-title = Supprimer ce pack ?

packs-delete-confirm = Supprime { $name } du dossier des packs pour de bon.

packs-fonts-confirm-title = Le pack de ressources contient des polices

packs-fonts-confirm =
    { $name } contient { $count } { $count ->
        [one] fichier de police
       *[other] fichiers de police
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 et plus récent peut exécuter du code à partir d'une police .ttf malveillante dans un pack de ressources (Minecraft2Shell). Seuls les packs en confiance sont importés.

packs-fonts-confirm-action = Importer quand même

packs-fonts-cancelled = L'import a été annulé : { $name } contient des polices et n'a pas été copié.

screenshots-copy-image = Copier l'image

screenshots-copy-path = Copier le chemin

screenshots-copied-image = Image copiée dans le presse-papiers.

screenshots-copied-path = Chemin copié dans le presse-papiers.

screenshots-open-folder = Ouvrir le dossier

screenshots-copy-image-error = La capture d'écran n'est pas encore chargée.

screenshots-preview-unavailable = Aperçu indisponible

logs-copy-log = Copier le journal

logs-copied-log = Journal copié dans le presse-papiers.

logs-empty-content = (fichier journal vide)

logs-select-hint = Sélectionnez un log ou un rapport de plantage pour afficher son contenu.

screenshots-delete-confirm-title = Supprimer cette capture d'écran ?

screenshots-delete-confirm = Supprime { $name } du dossier des captures d'écran pour de bon.

screenshots-deleted = Capture d'écran supprimée.

edit-screenshots-title = Captures d'écran

edit-screenshots-desc = Tous les PNG dans minecraft/screenshots, les plus récents d'abord.

edit-screenshots-loading = Chargement des captures d’écran…

edit-screenshots-empty = Aucune capture d'écran pour le moment — appuyez sur F2 dans le jeu pour en capturer une.

edit-open-screenshots = Ouvrir le dossier des captures d'écran

edit-open-screenshots-title = Ouvre le dossier des captures d'écran

edit-logs-title = Journaux

edit-logs-desc = Log files in minecraft/logs, newest first. Live game output renders in the console drawer.

edit-logs-loading = Chargement des logs…

edit-logs-empty = Aucun fichier journal pour le moment — les logs apparaissent après le premier lancement.

edit-open-log-title = Ouvre ce fichier journal

edit-open-console = Ouvrir la console

edit-open-logs = Ouvrir le dossier des journaux

edit-open-logs-title = Ouvre le dossier logs

edit-open-crash-reports = Rapports de plantage

edit-open-crash-reports-title = Ouvre le dossier crash-reports

edit-settings-title = Paramètres de l'instance

edit-settings-desc = Disposition sur disque de cette instance.

edit-name = Nom de l'instance

edit-name-desc = Le nom d'affichage à travers la grille et le panneau contextuel ; l'identifiant du dossier reste affiché.

edit-game-folder = Dossier de jeu: { $path}

edit-mods-folder = Dossier des mods : { $path}

edit-icon-title = Icône d'instance

edit-icon-desc = Choisissez une icône de lanceur groupé, un Twemoji ou une image personnalisée.

edit-change-icon = Changer l'icône…

edit-export-title = Exportation

edit-export-desc = Un .zip conserve le mot de passe de chaque fichier. A . wpack est un pack 7z de mods, de configurations, de ressources et de packs de shader — les logs, les rapports de plantage et les natifs sont ignorés.

edit-export-zip = Exporter .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = Avertissement (Utilisateurs Avancés)

edit-cleanroom-body = CleanroomMC fonctionne en 1.12.2 sur Java moderne (21+). Ne l'utilisez PAS à moins que vous ne compreniez comment cela fonctionne — il est sujet à des plantages et seul un sous-ensemble limité de mods Forge le supporte.

edit-future = Le changement de nommage, le changement de chargeur et le remplacement de java par instance remplacent la terre dans un jalon ultérieur ; utilisez le panneau de contexte pour les groupes et les copies.

edit-assist-missing =
    { $mods } { $count ->
        [one] is
       *[other] are
    } not installed yet — recommended for your accessibility profile. Required dependencies (e.g. Fabric API) install automatically.

edit-assist-install = Installer les mods d'accessibilité recommandés

edit-assist-installing = Installation de…

edit-assist-installed = Mods d'accessibilité installés.

## New instance wizard

wizard-type-releases = Versions

wizard-type-snapshots = Captures instantanées

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = Expériences

wizard-loader-none = Aucun

wizard-choose-icon = Choisissez une icône d'instance

wizard-change = Changement

wizard-icon = Icône

wizard-instance-name-version = Nom de l'instance ({ $version})

wizard-instance-name = Nom de l'instance

wizard-group = Groupes

wizard-no-group = Aucun groupe

wizard-loading-versions = Chargement de la liste de versions…

wizard-retry = Réessayer

wizard-type-release = Relâcher

wizard-type-snapshot = Snapshot

wizard-type-beta = Bêta

wizard-type-alpha = Alphabétisation

wizard-type-experiment = Expérience

wizard-version = Version

wizard-released = Publié

wizard-type = Type de texte

wizard-latest = Dernier

wizard-no-versions = Aucune version ne correspond à ce filtre.

wizard-search = Rechercher dans les versions…

wizard-shown = { $count } affichée

wizard-types = Types de fichiers

wizard-mod-loader = Mod loader

wizard-unsupported = Ce chargeur de mods n'est pas encore pris en charge.

wizard-no-loader = Aucun chargeur de mods n'est sélectionné.

wizard-horizon-note = Moteur de rouille autochtone: lance des mondes vanilla sans Java, en utilisant le magasin de ressources vérifié. Définissez le chemin binaire Horizon dans Paramètres > Moteur Horizon avant le premier lancement.

wizard-cleanroom-title = Avertissement (Utilisateurs Avancés)

wizard-cleanroom-body = CleanroomMC fonctionne en 1.12.2 sur Java moderne (21+). Ne l'utilisez PAS à moins que vous ne compreniez comment cela fonctionne — il est sujet à des plantages et seul un sous-ensemble limité de mods Forge le supporte.

wizard-cleanroom-version = Cleanroom exécute uniquement Minecraft 1.12.2 — sélectionnez cette version pour continuer.

wizard-legacy-warning = Legacy Fabric cible Minecraft { $version } et les versions plus anciennes; les nouvelles versions devraient utiliser du tissu ordinaire.

wizard-legacy-recommended = Minecraft { $version } précède le tissu moderne — Le tissu hérité est le chargeur recommandé.

wizard-blind-notice = Avis sur le mode aveugle : Narrator intégré dans Minecraft Vanilla manque de navigation 3D et d'inspection. Nous vous recommandons fortement de sélectionner le tissu ou le quilt avec l'accès Minecraft.

wizard-a11y-mods = Mods d'accessibilité

wizard-a11y-installed = Installé juste après la création de l'instance.

wizard-a11y-qfapi = Les dépendances se résolvent par QFAPI.

wizard-loader-version = Version du chargeur

wizard-loading-builds = Chargement des builds…

wizard-build-placeholder = version (vide = dernière stable)

wizard-build-unavailable = Liste de compilation indisponible — tapez une version.

wizard-latest-stable = Dernière version stable

wizard-unstable = (instable)

wizard-help = Aide

wizard-help-title = Ouvre le README du projet

wizard-selected = Minecraft sélectionné { $version}

wizard-pick = Choisissez une version pour continuer

wizard-create-title = Créer l'instance

wizard-creating = Création de…

wizard-warning-icon = Instance créée, mais l'icône n'a pas pu être appliquée : { $error}

wizard-warning-group = Instance créée, mais le groupe n'a pas pu être défini : { $error}

wizard-warning-group-append = Le groupe n'a pas pu être défini : { $error}

wizard-warning-mod = Instance créée, mais { $mod } n'a pas pu être installée : { $error}

wizard-warning-mod-append = { $mod } n'a pas pu être installé : { $error}

wizard-platforms-aria = Sources de l'instance

wizard-custom = Personnalisé

wizard-import = Importation

wizard-import-title = Importer une archive d'instance

wizard-import-filter = Archives de l'instance

wizard-import-note = Inspectez un .zip Prism/MultiMC ou CurseForge ou un .mrpack / .twpack, puis choisissez le nom de l'instance et le groupe.

wizard-import-url = Chemin d'archive ou URL

wizard-import-inspect = Inspecter

wizard-import-inspecting = Inspection de…

wizard-import-browse = Parcourir…

wizard-import-source-required = Choisissez une archive ou collez d'abord une URL.

wizard-import-preview-hint = Inspectez une archive pour prévisualiser son format, sa version Minecraft et son chargeur de mods.

wizard-import-format-prism = Prisme / MultiMC

wizard-import-format-curseforge = Forge de malédiction

wizard-import-format-modrinth = Boisson-mousse

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = Tissu

wizard-import-loader-quilt = Courtepointe

wizard-import-loader-forge = Forger

wizard-import-loader-neoforge = format@@0 NeoForge

wizard-import-loader-legacyfabric = Étoffe héritée

wizard-import-loader-cleanroom = Nettoyer la salle

wizard-import-loader-horizon = Horizon

wizard-import-entries = { $count } fichiers

wizard-import-overrides = { $count } remplace

wizard-import-missing-title = Mods nécessitant un téléchargement manuel

wizard-import-missing-hint = Aucune clé API CurseForge n'est configurée, ou l'auteur bloque les téléchargements de tiers. Ouvrez chaque projet dans votre navigateur et placez les jars dans le dossier mods de l'instance.

wizard-import-open-mod = Ouvrir le projet { $id}

wizard-import-required = Obligatoire

wizard-import-success = Importé « { $name}».

wizard-import-missing-status = { $count } mod(s) a encore besoin d'un téléchargement manuel.

wizard-import-finish = Terminer

wizard-import-install = Importer une instance

wizard-import-installing = Importation de…

wizard-coming-soon = Bientôt disponible

wizard-soon = Bientôt

wizard-refresh = Rafraîchir

wizard-refresh-versions-title = Recharger la liste des versions de Minecraft

wizard-refresh-loaders-title = Recharger les versions du chargeur de mods

wizard-loader-none-label = Aucun

wizard-loader-neoforge = format@@0 NeoForge

wizard-loader-horizon = Horizon (Rouille)

wizard-unsupported-short = non pris en charge

assist-minecraft-access-hint = Noyau : lecteur d'écran & navigation spatiale 3D

assist-sound-physics-hint = Facultatif : acoustique spatiale et échos directionnels

assist-echosight-hint = Radar sonore directionnel et sous-titres de priorité

assist-subtitles-hint = Marqueurs de sous-titres dans le monde

assist-visible-sound-hint = Surbrillances sonores blocs/entités dans le monde

assist-soundsight-hint = Anneau de menace visuelle et sous-titres améliorés

## Modrinth browser

modrinth-title = Parcourir et télécharger les mods

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}

modrinth-categories = Catégories

modrinth-sort = Trier

modrinth-sort-relevance = Pertinence

modrinth-sort-downloads = Les plus téléchargés

modrinth-sort-updated = Récemment mis à jour

modrinth-sort-newest = Plus récent

modrinth-search = Rechercher les mods Mods…

browser-search-modrinth-mod = Rechercher les mods Mods…

browser-search-modrinth-resourcepack = Rechercher dans les packs de ressources Modrinth…

browser-search-modrinth-shader = Rechercher dans les shaders de Modrinth…

browser-search-curseforge-mod = Rechercher les mods CurseForge…

browser-search-curseforge-resourcepack = Rechercher dans CurseForge les packs de ressources…

browser-search-curseforge-shader = Fouillez CurseForge shaders…

modrinth-searching = Recherche de Modrinth…

modrinth-type-to-search = Tapez pour rechercher.

modrinth-no-results = Aucun mod pour MC { $version }{ $loader } ne correspond à « { $query}».

modrinth-installed = installé

modrinth-queued = mis en file d'attente

modrinth-by = par { $author } · { $downloads } téléchargements

modrinth-by-author = par { $author}

modrinth-download-count = Téléchargements { $downloads}

modrinth-unknown-author = inconnue

modrinth-select = Sélectionnez un mod pour l'inspecter.

modrinth-version = Version

modrinth-loading-versions = Chargement des versions…

modrinth-latest = Dernier ({ $version})

modrinth-latest-compatible = Dernières compatible

modrinth-no-mods = Aucun mod sélectionné

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } sélectionné

modrinth-clear = Nettoyer

modrinth-review = Revoir et confirmer…

modrinth-review-title = Étape chaque mod mis en file d'attente et ses dépendances requises pour la confirmation

modrinth-filters = Filtres

modrinth-selected-version = Version sélectionnée

modrinth-select-for-download = Sélectionner pour le téléchargement

modrinth-remove-from-queue = Retirer de la file d'attente

curseforge-key-required = La recherche de CurseForge a besoin de votre clé API personnelle.

curseforge-key-hint = Ajoutez-le dans Paramètres → Clés API, ou installez les mods manuellement : téléchargez le .jar dans votre navigateur, puis utilisez l’onglet Ajouter dans l’onglet Mods.

curseforge-install = Installer

curseforge-installed = Installé { $name}.

curseforge-imported = Importé { $name } dans le dossier des mods.

curseforge-blocked = Téléchargement bloqué

curseforge-fallback-title = Téléchargement manuel requis

curseforge-fallback-desc = { $name } est bloqué pour la distribution directe, donc le lanceur ne peut pas le télécharger. Ouvrez le dans votre navigateur pour le télécharger, puis importez le .jar téléchargé.

curseforge-open-browser = Ouvrir dans le navigateur

curseforge-import-jar = Importer .jar…

modrinth-category-optimization = Optimisation

modrinth-category-utility = Utilitaire

modrinth-category-library = Bibliothèque

modrinth-category-worldgen = Génération du monde

modrinth-category-accessibility = Accessibilité

modrinth-category-technology = Technologie

modrinth-category-adventure = Aventure

modrinth-category-decoration = Décoration

modrinth-category-mobs = Mobs

modrinth-category-equipment = Equipement

modrinth-category-food = Aliments

modrinth-category-storage = Stockage

modrinth-category-transportation = Transport

modrinth-category-game-mechanics = Mécanique de jeu

## Mod download review

review-title = Confirmer le téléchargement

review-desc = Vous êtes sur le point de télécharger les mods suivants — seules les lignes avec une vérification seront téléchargées.

review-resolving = Résolution des mods et de leurs dépendances…

review-mod = Mod

review-version = Version

review-file = Fichier

review-source = Source

review-size = Taille

review-required-by = requis par { $mods}

review-already-installed = déjà installé

review-selection = votre sélection

review-advisory = Ignoré: { $note}

review-empty = La file d'attente est vide.

review-downloading =
    Téléchargement { $count } { $count ->
        [one] fichier
       *[other] fichiers
    }…

review-will-download = { $selected } de { $total } lignes seront téléchargées

review-back = Précédent

review-confirm = Confirmer & Télécharger

review-confirm-button = Téléchargement de…

review-confirm-title = Télécharge chaque fichier vérifié (SHA-1) dans le dossier des mods de cette instance

review-downloaded =
    Téléchargé { $count } { $count ->
        [one] fichier mod
       *[other] fichiers mod
    }.

review-download-failed = Échec du téléchargement : { $error}

## Pack install modals

install-title = Install Modpack

install-reading = Lecture du pack…

install-instance-name = Nom de l'instance

install-busy = Installation de…

install-confirm = Install Modpack

install-title-attr = Empêche les téléchargements du pack et remplace une nouvelle instance

install-files = { $count } fichiers

install-downloaded-title = { $downloads } a été téléchargé, { $overrides } surcharge extraite

install-vanilla = Vanilla

install-latest-stable = (dernière version stable)

twpack-title = Import .twpack

twpack-reading = Lecture du pack…

twpack-desc = Le pack est livré avec les mods, les configs, les packs de ressources et les packs de shader — jamais les logs, les rapports de plantage ou les autochtones. Chaque chemin d'archive est validé avant l'extraction.

twpack-import-busy = Importation de…

twpack-import = Import .twpack

twpack-import-title = Valide chaque chemin d'archive, puis extrait dans une nouvelle instance

twpack-entries = { $count } entrées

## Icon picker

icons-title = Icône d'instance

icons-close = Fermer

icons-close-aria = Fermer le sélecteur d'icônes

icons-sources-aria = Sources d'icônes

icons-tab-prism = Prisme / Freesm

icons-tab-legacy = Classique (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Image personnalisée…

icons-choose-aria = Choisissez une icône d'instance

icons-custom-desc = Choisissez un PNG, JPG, SVG, WEBP ou ICO à partir du disque. Le fichier est copié dans le répertoire d'instances, donc l'instance reste autonome.

icons-copying = Copie de…

icons-choose-file = Choisir le fichier…

## Accent picker

accent-builtin = intégré

accent-preset-title = { $name } accent

accent-preset-aria = { $name } couleur d'accentuation

accent-custom = Couleur d'accentuation personnalisée

accent-hex = Valeur hexadécimale d'accentuation

accent-invalid = hexa invalide

accent-live = aperçu en direct

## 3D skin viewer

skin-3d-unavailable = Aperçu 3D indisponible

skin-outer-toggle = Activer/désactiver la couche extérieure du chapeau/veste

skin-outer = Couche extérieure : { $state}

## Servers

servers-title = Serveurs & P2P

servers-new = Nouveau serveur

servers-scanning = Analyse des serveurs…

servers-empty-title = Aucun serveur local pour l'instant

servers-empty-body = Créez-en un avec le magicien — Vanille, Papier, Purpur, Tissu ou CitrouilleMC, natif de la Rust.

server-state-running = En cours d'exécution

server-state-starting = Démarrage

server-state-stopping = Arrêt en cours

server-state-stopped = Arrêté

server-connect = Connexion Minekube

server-tunnel-active = Tunnel actif

server-waiting-endpoint = En attente du point de terminaison…

server-offline = Hors ligne

server-copy-share = Copier le lien de partage

server-start-tunnel = Commencer à activer le tunnel

server-reinstall-connect = (Ré)installer le plugin Connect

server-offline-notice = Avertissement de serveur hors-ligne : avec le mode online-=false, n'importe qui peut se connecter en utilisant n'importe quel nom d'utilisateur ou spoof administrateur UUIDs.

server-install-authme = Installer AuthMeReloaded (Recommandé pour les serveurs hors connexion)

server-graceful-stop = Arrêt gracieux

server-start = Début

server-restart = Redémarrer

server-open-folder = Ouvrir le dossier

server-edit-properties = Modifier les propriétés

server-delete = Supprimez

server-no-output = Pas encore de sortie — démarrez le serveur.

server-console-running = commande console…

server-console-stopped = démarrer d'abord le serveur

server-props-aria = Modifier les propriétés du serveur

server-props-title = server.properties — { $id}

server-props-saved = Propriétés enregistrées — redémarrez le serveur pour l'appliquer.

server-action-failed = L'action du serveur a échoué

server-save-failed = Échec de l'enregistrement

server-authme-installed = AuthMeReloaded installé dans des plugins/.

server-connect-installed = Complément Minekube Connect installé dans des plugins/.

server-share-copied = Partage l'adresse copiée — envoie le à tes copains!

server-share-copy-failed = Échec de la copie — sélectionnez l'adresse manuellement.

server-delete-title = Supprimer le serveur?

server-delete-message = Cela supprime le répertoire du serveur et tous les fichiers qu'il contient.

server-created = Serveur { $name } créé.

server-orphaned-badge = Orphée (Running)

server-kill-orphaned = Tuer le processus orphelin

server-connect-status-disabled = Désactivé

server-connect-instructions = Les amis se joignent sur Internet via l'adresse de partage pendant que le serveur fonctionne, pas de transfert de port. L'adresse ressemble à yourname.connect.minekube.net.

server-connect-enable = Activer la connexion

server-connect-disable = Désactiver la connexion

server-connect-install = Installer le plugin

server-connect-remove = Supprimer la connexion

server-connect-enabled-toast = Minekube Connect activé — le plugin s'installe au prochain démarrage du serveur.

server-connect-disabled-toast = Minekube Connect désactivé.

server-connect-removed = Le plugin Minekube Connect a été supprimé.
# server control panel

servers-manage = Gérer

server-tab-console = Console

server-tab-files = Fichiers

server-tab-properties = Propriétés

server-tab-startup = Startup

server-tab-backups = Sauvegardes

server-tab-network = Réseau

server-metric-cpu = UC

server-metric-memory = Mémoire

server-metric-disk = Disque

server-metric-uptime = Délai de disponibilité

server-metric-state = État

server-metric-disk-hint = Taille totale du dossier du serveur.

server-address-label = Adresse du serveur

server-address-copied = Adresse du serveur copiée.

server-copy-address = Copier l'adresse du serveur

server-props-native-hint = Les serveurs natifs gardent leur port dans Pumpkin.toml — seul le port du serveur est appliqué ici.

server-startup-preview = Commande de démarrage

server-startup-memory-min = Mémoire minimum (MiB)

server-startup-memory-max = Mémoire max (MiB)

server-startup-port = Port

server-startup-jvm-flags = Drapeaux JVM personnalisés

server-startup-jvm-hint = Séparés par des espaces; insérés avant les marqueurs de mémoire.

server-startup-java = Exécution de Java

server-startup-java-hint = Blank sélectionne le meilleur runtime auto-détecté pour la version du serveur.

server-startup-eula = Accepter automatiquement le CLUF

server-startup-eula-hint = Écrit eula=true au démarrage; off reste l'acceptation en attente jusqu'à ce que vous modifiiez eula.txt.

server-startup-running-block = Arrêter le serveur avant de modifier son démarrage.

server-startup-saved = Démarrage enregistré — appliqué au prochain démarrage.

server-files-name = Nom

server-files-size = Taille

server-files-modified = Modifié

server-files-new-folder = Nouveau dossier

server-files-folder-name = Nom du dossier

server-files-folder-created = Dossier créé.

server-files-upload = Télécharger des fichiers

server-files-uploaded = { $count } fichier(s) envoyés.

server-files-archive = Archiver la sélection

server-files-archived = Archivé à { $name}

server-files-delete-selected = Supprimer la sélection

server-files-delete-confirm = Supprimer { $count } entrées sélectionnées ?

server-files-deleted = { $count } élément(s) supprimé(s).

server-files-not-editable = Seules les configurations de texte peuvent être éditées ici — utilisez le dossier ouvert pour d'autres fichiers.

server-files-empty = Ce dossier est vide.

server-files-editor-title = Éditeur de texte

server-files-unsaved = Modifications non enregistrées

server-files-discard = Abandonner

server-files-saved = Fichier enregistré.

server-backups-desc = Les sauvegardes zippent le monde et les configurations d'identité dans le dossier des sauvegardes du serveur.

server-backups-create = Créer une sauvegarde

server-backups-created = Créé

server-backups-created-toast = Sauvegarde créée.

server-backups-empty = Pas encore de sauvegarde.

server-backups-restore = Restaurer la sauvegarde ?

server-backups-restore-confirm = Restaurer { $name } sur les fichiers du serveur actuel ?

server-backups-restored = Sauvegarde restaurée — redémarrez le serveur pour l'appliquer.

server-backups-delete-confirm = Supprimer { $name}?

server-network-connect-desc = Minekube Connect donne à ce serveur une adresse de partage public. Activez-le dans l'assistant de création.

## New server wizard

newserver-title = Nouveau serveur

newserver-aria = Nouveau serveur

newserver-step1 = Choisissez le logiciel du serveur.

newserver-checking = Vérification des versions disponibles…

newserver-cpu = Cible du CPU hôte : { $target } — les versions natives y sont associées ({ $label}).

newserver-step2 = Choisissez la version pour { $software}.

newserver-fetching = Récupération des versions…

newserver-step3 = Nom, port et mémoire.

newserver-name = Nom du serveur

newserver-name-placeholder = Mon serveur

newserver-port = Port

newserver-memory = Mémoire : { $min }-{ $max } MiB

newserver-max-below-min = La mémoire max est inférieure au min — le drapeau est ignoré.

newserver-step4 = Qui peut atteindre le serveur ?

newserver-local = Local uniquement

newserver-local-desc = LAN et localhost — pas de tunnel.

newserver-connect = Activer le tunnel Minekube Connect

newserver-connect-desc = Les amis se joignent sur Internet sans redirection de port (connect.minekube.com).

newserver-offline = Mode hors ligne (mode en-ligne=faux)

newserver-offline-desc = Autorise les clients craqués / tiers. TwilightMC recommande AuthMeReloaded pour ces serveurs.

newserver-offline-warning = Avertissement de serveur hors-ligne : Avec le mode online-=false, n'importe qui peut se connecter en utilisant n'importe quel identifiant utilisateur ou spoof administrateur UUID. Vous pouvez 1 clic installer AuthMeReloaded depuis la carte serveur par la suite.

newserver-create = Créer un serveur

newserver-creating = Création de…

newserver-next-networking = Prochain: Réseaux

newserver-next = Suivant

newserver-back = Précédent

software-paper-note = Serveur Bukkit haute performance

software-purpur-note = Fourche papier, paramétrabilité maximale

software-vanilla-note = Serveur officiel de Mojang

software-fabric-note = Chargeur de mod léger

software-pumpkin-note = Serveur natif multithread

software-velocity-note = Proxy moderne (sans monde)

software-forge-note = Chargeur de mods — installateur automatique

software-neoforge-note = Chargeur de mod, installateur automatique

software-steel-note = Serveur natif, téléchargement automatique

## BareBones gate

barebones-title = Modèle BareBones requis

barebones-aria = Modèle BareBones requis

barebones-message = CleanroomMC nécessite les mods du modèle BareBones (Cleanroom) (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) pour démarrer la version 1.12.2 en toute sécurité.

barebones-install = Installer les mods de base de Modrinth — aucune clé nécessaire

barebones-install-note = Fugue, MixinBooter, ConfigAnytime pour 1.12.2 (forge)

barebones-import = Importer le fichier .zip…

barebones-import-note = zip du pack CurseForge (manifest.json + remplacement/)

barebones-open = Ouvrir le modèle BareBones sur CurseForge

barebones-open-note = Téléchargez le zip là, puis importez-le ci-dessus

barebones-scalar = L'héritage scalaire est CurseForge seulement : l'installation en 1 clic couvre les trois autres et la porte passe sans elle.

barebones-close = Fermer

barebones-launch = Lancer 1.12.2

barebones-installed =
    Installé { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = L'héritage scalaire est réservé à CurseForge et a été sauté. La porte est satisfaite sans elle. Importez le zip complet BareBones si vous le voulez aussi.

barebones-imported =
    Importé { $name } { $version }: { $count } { $count ->
        [one] override file
       *[other] override files
    }.

barebones-skipped =
    { $count } { $count ->
        [one] le fichier de mod listé était
       *[other] les fichiers de mod listés étaient
    } non téléchargés — ajoutez une clé d'API CurseForge dans Paramètres > Clés API pour les récupérer automatiquement.

barebones-import-filter = Pack de mods CurseForge

barebones-import-title = Importer un fichier modpack CurseForge

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = Déposez un .mrpack ou .twpack ici

install-modpack-or-paste = ou collez son chemin / URL ci-dessous

install-modpack-placeholder = C:\downloads\pack.mrpack | https://modrinth.com/…

install-modpack-installing = Installation de…

install-modpack-install = Installer .mrpack

delete-title = Supprimer l'instance

delete-body = Supprimer { $name } et tous ses fichiers de jeu ?

delete-move-trash = Déplacer vers la corbeille

delete-move-trash-title = Déplace le dossier dans la corbeille .twilight à côté de la racine des instances

delete-permanently = Supprimer définitivement

delete-permanently-title = Supprime définitivement ce répertoire d'instance

prompt-rename-title = Renommer l'instance

prompt-rename-message = Choisissez un nouveau nom d'affichage pour { $name}.

prompt-rename-placeholder = Nom de l'instance

prompt-rename-confirm = Renommer

dialog-export-instance = Exporter l'instance

dialog-export-twpack = Exporter l'instance en .twpack

dialog-export-zip = Exporter l'instance en .zip

filter-zip-archive = Archive Zip

filter-twilight-pack = Coffret Crépuscule

filter-images = Images

filter-mods = Mods

edit-add-mods-title = Ajouter des mods

dev-warning-banner = Mode développeur / non pris en charge : les versions développeur non signées, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, et --developer-single-player ne sont pas pris en charge et peuvent corrompre les mondes ou casser les sauvegardes.

dev-copy-command-unredacted = Copier la commande de lancement non redactée (contient des jetons)

dev-copied-command-unredacted = Commande de lancement non redactée copiée — Gardez-la privée.

dev-unredacted-warning = Cette commande contient des jetons de session en direct. Copiez le uniquement pour le débogage local et ne le partagez jamais.

dev-provenance = Provenance

settings-dev-horizon = Drapeaux de développeur Horizon

settings-dev-horizon-desc = Ces options n'affectent que les lancements de Horizon (roust native) et ne sont injectés que lorsque le mode développeur est activé.

settings-dev-horizon-offline = Définir HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build from-source / unsigned)

settings-dev-horizon-single-player = Passe --developer-single-player

settings-dev-horizon-allow-unsigned = Autoriser les binaires Horizon non signés ou locaux de build-from-source

settings-dev-rss = Processus de lancement RSS

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = Dernières phases de lancement

settings-dev-phase-preflight = Pré-vol

settings-dev-phase-assets = Actifs

settings-dev-phase-natives = Natifs

settings-dev-phase-spawn = Œuf

settings-dev-phase-total = Total

settings-dev-ms = { $value } ms

settings-dev-no-launch = Pas encore de lancement mesuré.

settings-dev-history = Historique de lancement du développeur

settings-dev-history-desc = Journal de provenance bornée pour les lancements réalisés en mode développeur.

settings-dev-history-clear = Effacer l'historique

settings-dev-history-clear-confirm = Effacer tous les lancements de développeurs enregistrés ?

settings-dev-history-cleared = L'historique de lancement du développeur a été effacé.

settings-dev-history-empty = Aucun lancement de développeur enregistré.

settings-dev-history-flags = Drapeaux

settings-dev-config-redacted = Les clés et les jetons sensibles sont reproduits automatiquement.

dev-mode-tap-hint = Appuyez sur { $remaining } plus de fois pour déverrouiller le mode développeur.

dev-mode-disabled = Mode développeur désactivé.

dev-mode-active = Mode développeur

dev-mode-badge = Développeur

settings-dev-master = Activer le mode développeur d'applications

settings-dev-master-desc = Le commutateur maître pour les diagnostics, les drapeaux de débogage et la provenance du développeur Horizon. L'désactiver masque tous les outils de développement immédiatement.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Espace de travail v{ $version}

about-host = Hôte { $os } / { $arch}

about-updates-title = Mises à jour

about-updates-desc = Les mises à jour sont toujours votre choix : TwilightMC ne scrute jamais un serveur en arrière-plan ou n'installe rien sans votre clic.

about-updates-deferred = Le bouton "Vérifier les mises à jour" (Vérifier les mises à jour) se trouve sur la feuille de route pré-bêta. D'ici là, utilisez la page de publication pour examiner les tags et les sommes de contrôle.

about-update-channel = Canal de mise à jour

about-update-check = Vérifier les mises à jour

about-update-checking = Checking GitHub Releases…

about-update-current = Version actuelle : { $version}

about-update-latest = Dernier le { $channel }: { $tag}

about-update-newer = Une nouvelle version est disponible.

about-update-current-ok = Vous êtes à jour sur ce canal.

about-update-open = Ouvrir la page de publication

about-update-notes = Notes de version

about-update-error = Échec de la vérification de la mise à jour : { $error}

about-update-checksums = Vérifiez checksums.sha256 avant d'exécuter n'importe quelle version téléchargée.

about-channels-title = Aperçu de la chaîne

about-channel-stable = Écurie

about-channel-stable-desc = Versions entièrement supportées ; les bogues ne sont corrigés que sur la dernière version stable mineure.

about-channel-star = Étoile (Beta)

about-channel-star-desc = Un gel complet de la branche bêta ; seules les corrections de bugs et le polissage de la terre y sont apportées.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = Des aperçus rapides ; les formats et les drapeaux peuvent changer entre les versions.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = Rouler la construction à partir de la main, remplacé à chaque poussée; jamais patché.

about-ecosystem-title = Écosystème & support

about-link-issues = Signaler un bug

about-link-crowdin = Traductions de Crowdin

about-link-cas = crépuscule sur crates.io

about-link-discord = Communauté Discord

about-support-title = Soutien volontaire

about-support-desc = TwilightMC est gratuit, sans publicité et sans télémétrie : les cosmétiques ne sont jamais vendus, les contributions Ko-fi sont volontaires et vont vers les coûts futurs de signature de code.

about-security-title = Sécurité et licence

about-security-desc = Les binaires ne sont pas signés. Vérifiez les téléchargements avec checksums.sha256 et les reproduire depuis les workflows publics des actions GitHub avant de les exécuter.

about-license-desc = Licences multi-niveaux : les caisses utilitaires (y compris les caisses twilight) sont Apache-2.0; le lanceur et les caisses de l'application sont AGPL-3.0-ou ultérieurs.

about-credits-desc = Crédits : Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin et Twitter Twemoji (CC-BY 4.0); merci à cheryy_on_top et mimoji pour l'inspiration pour l'accessibilité des aveugles/Sourds.

about-credits-discord = Discordance Sabatank

## Java auto-download

settings-java-autodownload-title = Téléchargement automatique de Java

settings-java-autodownload-desc = Téléchargez un JDK/JRE vérifié depuis les fournisseurs officiels dans le dossier Java Runtimes configuré. Les sommes de contrôle publiées sont vérifiées avant l'extraction.

java-download-major = Version de Java

java-download-action = Télécharger et installer

java-download-working = Téléchargement de Java { $major}.

java-download-done = Java installé { $major }: { $path}

java-download-error = Échec du téléchargement : { $error}

## Launcher Home

settings-crash-title = Rapports d'incidents anonymes

settings-crash-desc = Désactivé par défaut. Rien n'est collecté ou envoyé en arrière-plan. Un plantage ouvre un aperçu du rapport reproduit et vous décidez s'il faut le copier, l'ouvrir ou l'envoyer.

settings-crash-enabled = Activer les aperçus des rapports de plantage

settings-crash-prompt = Demander avant d'envoyer un rapport de plantage

settings-crash-endpoint = Signaler un point de terminaison

settings-crash-endpoint-hint = Point de terminaison HTTPS optionnel utilisé par le bouton Envoi.

settings-crash-saved = Paramètres du rapport de plantage sauvegardés.

crash-title = Rapport de plantage (anonymisé)

crash-warning = Examinez chaque ligne ci-dessous. Rien n'est envoyé sauf si vous cliquez sur Envoyer.

crash-no-endpoint = Aucun point de terminaison configuré — copiez le rapport ou ouvrez un problème à la place.

crash-disable = Ne plus demander

crash-copy = Copier le rapport

crash-copied = Copié dans le presse-papiers.

crash-issues = Ouvrir le gestionnaire de tickets

crash-send = Envoyer le rapport

## Developer debug protocol

crash-sending = Envoi de…

crash-sent = Rapport envoyé.

crash-error = L'envoi a échoué : { $error}

crash-close = Fermer

header-back-home = Retour à la page d'accueil

nav-back-home-title = Retour à la page d'accueil

client-oneclient-attribution = Modpack communautaire par Polyfrost • récupéré via Modrinth

client-oneclient-attribution-polyfrost = Modpack communautaire par Polyfrost • récupéré à partir de CDN Polyfrost

client-oneclient-mc-version = Version de Minecraft

client-oneclient-fetching = Récupération des versions OneClient…

client-oneclient-fetching-detail = Lecture du catalogue signé de Modrinth

client-oneclient-refresh = Rafraîchir le catalogue OneClient

client-oneclient-empty = Aucune version OneClient disponible pour le moment.

client-oneclient-install = Installer et lancer

client-oneclient-installing = Installation de…

client-oneclient-update = Mise à jour et lancement

client-oneclient-installed = Installé { $name}

client-twilightmc-client-title = TwilightMC Client Modpack

client-twilightmc-client-desc = Optimisation officielle de vanilla+ & suite HUD

client-twilightmc-client-coming-soon = Bientôt disponible

## Accounts

settings-wallpaper = Fond d'écran

settings-wallpaper-desc = Montrez un arrière-plan derrière le lanceur : choisissez une scène groupée ou utilisez votre propre image.

settings-wallpaper-none = Aucun fond d'écran

settings-wallpaper-custom = Image personnalisée

settings-wallpaper-choose-image = Choisir une image

settings-wallpaper-remove = Supprimer le fond d'écran

settings-wallpaper-dim = Force de la superposition

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Crépuscule

settings-wallpaper-preset-ocean = Océan

settings-wallpaper-preset-forest = Forêt

settings-emoji-pack = Coffret Emoji

settings-emoji-pack-desc = L'œuvre utilisée pour les émojis à travers le lanceur. Les glyphes manquants tombent à Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Œuvre d'art Twitter · la valeur par défaut

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = Graphique Google · Couleur plate

emoji-pack-fluent-3d = 3D fluide

emoji-pack-hint-fluent-3d = Œuvre d'art Microsoft · 3D brillante

emoji-pack-fluent-color = Couleur fluide

emoji-pack-hint-fluent-color = Œuvre d'art Microsoft · couleur plate

emoji-pack-fluent-flat = Plat fluide

emoji-pack-hint-fluent-flat = Œuvre d'art Microsoft · minimum à plat

emoji-pack-fluent-high-contrast = Contraste élevé

emoji-pack-hint-fluent-high-contrast = Œuvre d'art Microsoft · contraste en gras

cas-stats-reflinks = Liens de réf: { $count}

cas-stats-hardlinks = Liens matériels : { $count}

cas-stats-junctions = Junctions : { $count}

cas-stats-symlinks = Liens symboliques : { $count}

cas-stats-copies = Copies: { $count}

server-tab-overview = Aperçu

server-tab-analytics = Analyses

server-tab-filesystem = Système de fichiers

server-tab-snapshots = Captures instantanées

server-tab-schedules = Calendriers

server-tab-resources = Ressource

server-tab-settings = Réglages

server-tab-activity = Activité

server-overview-loader = Chargeur

server-overview-software = Logiciels

server-overview-version = Version

server-overview-java = Exécution de Java

server-overview-java-auto = Détecté automatiquement

server-overview-port = Port

server-overview-disk-of = de { $total}

server-overview-recent = Dernière activité

server-overview-no-activity = Aucune activité enregistrée pour le moment.

server-analytics-desc = Échantillons en direct pendant que le serveur fonctionne; l'historique est conservé pour cette session.

server-analytics-cpu = UC

server-analytics-memory = Mémoire (MiB)

server-analytics-disk = Disque

server-analytics-uptime = Délai de disponibilité

server-analytics-samples = { $count } échantillons

server-analytics-avg = moy

server-analytics-peak = crête

server-analytics-session = session

server-analytics-empty-title = Pas encore d'échantillons

server-analytics-empty = Démarrez le serveur pour collecter des échantillons de CPU, de mémoire, de disque et de temps de disponibilité.

server-snapshots-desc = Instantanés légers `snapshots/` point-in-time snapshots (version, taille, timestamp, note, diff); distincts de `backups/`.

server-snapshots-create = Créer un instantané

server-snapshots-created-toast = Instantané créé.

server-snapshots-empty = Pas encore de snapshot.

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = Restaurer { $name } sur les fichiers du serveur actuel ?

server-snapshots-restored = Instantané restauré — redémarrez le serveur pour l'appliquer.

server-snapshots-delete-confirm = Supprimer { $name}?

server-schedules-desc = Tâches récurrentes que le lanceur s'exécute lorsque le serveur est en cours d'exécution.

server-schedules-add = Ajouter un calendrier

server-schedules-empty = Aucun planning pour le moment.

server-schedules-action = Action

server-schedules-command = Commande d'envoi de la console

server-schedules-snapshot = Créer un instantané

server-schedules-restart = Redémarrer le serveur

server-schedules-command-label = Commande de console

server-schedules-interval = Toutes les (secondes)

server-schedules-interval-hint = Minimum 10 secondes.

server-schedules-enabled = Activé

server-schedules-run-now = Exécuter maintenant

server-schedules-executed = Planification exécutée.

server-schedules-created = Calendrier ajouté.

server-schedules-deleted = Calendrier supprimé.

server-schedules-needs-command = Entrez la commande de la console à envoyer.

server-schedules-never = Jamais

server-schedules-on = Activé

server-schedules-off = Désactivé

server-schedules-toggle = Activer/désactiver ce calendrier

server-schedules-delete-confirm = Supprimer l'horaire { $action } ?

server-schedules-col-action = Action

server-schedules-col-interval = Intervalle

server-schedules-col-last = Dernière exécution

server-schedules-col-state = État

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Les horaires ne s'exécutent que lorsque le serveur est en cours d'exécution.

server-resources-desc = Configuration du serveur visuel et les plugins/mods installés.

server-resources-config = Configuration du serveur

server-resources-port = Port

server-resources-max-players = Nombre maximum de joueurs

server-resources-motd = MOTD

server-resources-difficulty = Difficulté

server-resources-gamemode = Mode de jeu

server-resources-online-mode = Mode en ligne

server-resources-online-hint = Le mode en ligne rejette les clients non authentifiés. Désactiver nécessite AuthMeReloaded.

server-resources-saved = Configuration enregistrée — redémarrez le serveur pour l'appliquer.

server-resources-content = Plugins et mods

server-resources-content-empty = Aucun fichier .jar installé pour le moment.

server-resources-content-hint = Activer/désactiver un jar pour l'activer ou le désactiver; importez des jars réels pour ajouter du contenu.

server-resources-import = Importer .jar

server-resources-imported = { $count } jarres importées.

server-resources-enabled = Activé

server-resources-disabled = Désactivé

server-resources-folder = Répertoire

server-settings-identity = Identité du serveur

server-settings-name = Nom du serveur

server-settings-name-hint = Le renommage déplace le dossier du serveur — arrête d'abord le serveur.

server-settings-rename = Renommer

server-settings-renamed = Serveur renommé.

server-settings-maintenance = Entretien

server-settings-auto-eula = Accepter automatiquement le CLUF

server-settings-auto-eula-hint = Écrit eula=true à chaque début.

server-settings-orphan-none = Aucun processus orphelin.

server-settings-orphan-clean = Nettoyer l'orphelin

server-settings-danger = Zone de danger

server-settings-delete-hint = Supprime le répertoire du serveur et tous les fichiers qu'il contient.

server-activity-desc = Journal d'audit persistant des actions du lanceur pour ce serveur (200 dernières entrées).

server-activity-empty = Aucune activité enregistrée pour le moment.

server-activity-col-time = Date et heure

server-activity-col-event = Evénement

server-activity-col-detail = Détail

server-activity-refresh = Rafraîchir

server-activity-started = Serveur démarré

server-activity-stopped = Serveur arrêté

server-activity-killed = Serveur tué

server-activity-orphan_cleaned = Orphane nettoyé

server-activity-command = Commande envoyée

server-activity-snapshot_created = Instantané créé

server-activity-snapshot_restored = Instantané restauré

server-activity-file_modified = Fichier modifié

server-activity-file_uploaded = Fichier téléchargé

server-activity-schedule_executed = Planification effectuée

server-activity-schedule_failed = La planification a échoué

server-activity-renamed = Serveur renommé

server-activity-eula = Paramètre du CLUF modifié

about-link-tangled = Miroir enchevêtré (lecture seule)

about-credits-emoji = Emoji : Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) et Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Téléchargement automatique de Java...

java-download-vendor = Fournisseur

java-download-image-type = Type de paquet

nav-home = Domicile

page-home-title = Domicile

page-home-subtitle = Votre bibliothèque en un coup d'œil

home-eyebrow = Lanceur TwilightMC

home-welcome = Bienvenue, { $name}

home-welcome-guest = Bienvenue sur TwilightMC

home-resume-hint = Votre dernière session : { $name}

home-resume-empty = Choisissez une instance pour commencer à jouer

home-resume-title = Lancer l'instance la plus récemment jouée

home-resume = Reprendre la dernière lecture

home-recent = Revenir en arrière dans

home-open-library = Ouvrir la bibliothèque

home-play = Jouer

home-open = Ouvert

home-open-title = Ouvrir le dossier de l'instance

home-never-played = Jamais joué

home-playtime-minutes = { $count } min jouées

home-playtime-hours = { $count } h joué

home-no-recent = Aucune instance récemment jouée. Ajoutez-en une depuis la bibliothèque pour commencer.

home-discover = Découvrez sur Modrinth

home-discover-desc = Des projets communautaires tendances, récupérés à la demande. Pas de publicité, pas de sponsors.

home-filter-mods = Mods

home-filter-modpacks = Modpacks

home-discover-loading = Chargement des projets…

home-discover-offline = Hors ligne — Modrinth n'a pas pu être atteint.

home-discover-empty = Rien de tendance en ce moment.

home-retry = Réessayer

home-install = Installer

home-installed = Installé { $name}

home-need-instance = Créez d'abord une instance, puis installez les mods à partir de la page d'accueil.

home-view-project = Voir

home-system = Instantané système

home-servers-card = Serveurs & P2P

home-servers-card-desc = Gérez vos serveurs et vos connexions de pairs

home-cas-card = Espace CAS économisé

home-cas-card-desc = { $size } dans le magasin de liens partagés

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = Mode développeur seulement. Ces points de terminaison exposent l'état local du lanceur — les lient à localhost et requièrent une clé API avant de les exposer n'importe où.

settings-dev-debug-http-plain-warning = HTTP simple : le trafic n'est pas chiffré.

settings-dev-debug-no-auth-warning = Aucune clé API définie : chaque appelant local est fiable.

settings-dev-debug-http-enabled = Activer le point de terminaison de débogage HTTP

settings-dev-debug-protocol-port = Port

settings-dev-debug-http-tls = Utiliser TLS

settings-dev-debug-http-bind = Lié à 127.0.0.1 par défaut.

settings-dev-debug-mcp-enabled = Activer le point de terminaison MCP

settings-dev-debug-mcp-port = Port MCP

settings-dev-debug-mcp-bind = Lié à 127.0.0.1 par défaut.

settings-dev-debug-require-key = Requiert une clé API

settings-dev-debug-no-key = Aucune clé générée

settings-dev-debug-generate-key = Générer une clé

settings-dev-debug-clear-key = Nettoyer

settings-dev-debug-copy-key = Copie

settings-dev-debug-cert = Certificat

settings-dev-debug-cert-pending = pas encore généré

settings-dev-debug-copy-cert = Copier le chemin

settings-dev-debug-scopes = Lecture des portées

settings-dev-debug-copy-mcp = Copier la configuration MCP

settings-dev-debug-protocol-refresh = Rafraîchir

settings-dev-debug-protocol-export = Exporter la trace

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = Aucun événement de débogage capturé pour le moment.

settings-dev-debug-key-generated = Clé API générée.

settings-dev-debug-copied = Copié dans le presse-papiers.

## Packs

packs-delete-title = Supprimer { $name}

wizard-modrinth-packs = Modpacks Modrinth

wizard-modrinth-search = Rechercher dans Modrinth modpacks…

wizard-technic-packs = Modpacks Technique

wizard-technic-search = Recherche de modpacks Technique…

wizard-atlauncher-packs = Modpacks ATLauncher

wizard-atlauncher-search = Rechercher dans les modpacks ATLauncher…

wizard-atlauncher-loading = Chargement des modpacks ATLauncher…

wizard-atlauncher-empty = Aucun modpack ATLauncher ne correspond à cette recherche.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = Nourrir la bête

wizard-ftb-import-only = Les packs FTB sont importés uniquement. Téléchargez le pack avec l'application FTB ou à partir de feed-the-beast. om, puis importez l'archive ici. TwilightMC n'utilise pas de clé d'API FTB.

wizard-ftb-import-action = Importer un pack FTB

wizard-pack-version = Version

wizard-pack-install = Installer

wizard-pack-installing = Installation de…

settings-services-pastebin = Service Pastebin

settings-services-pastebin-desc = Journal optionnel / crash upload & share. Type, URL de base et jeton sont maintenus; URL de base vide utilise le service par défaut.

settings-pastebin-type = Coller le type de service

settings-pastebin-base-url = URL de base

settings-pastebin-token = API token

settings-pastebin-token-placeholder = optionnel

settings-services-servers = Serveurs de service

settings-metadata-server = Serveur de métadonnées

settings-metadata-server-desc = URL de base Meta v1 personnalisée; vide = chaîne de base(s) Mojang/Prism/Freesm par défaut.

settings-assets-server = Serveur d'actifs

settings-fml-libraries-server = Serveur de bibliothèques FML hérité

settings-fml-libraries-server-desc = URL de base des librairies Custom Legacy Forge/FML (Minecraft 1.5.2 et précédent); vide = par défaut.

settings-user-agent = Agent Utilisateur

settings-use-default = Utiliser par défaut

settings-services-api-keys = Clés API

settings-msa-client-id = Authentification Microsoft (ID client MSA)

settings-msa-client-id-desc = Substitution personnalisée ; vide = valeur par défaut intégrée.

settings-modrinth-token = Modrinth (Modrinth Token)

settings-modrinth-token-placeholder = jeton personnel optionnel

settings-modrinth-token-desc = Jeton personnel optionnel attaché via Autorisation une fois configuré; vide = sans clé. Ne plus afficher après enregistrement.

settings-technic-key = Technique (API Technique / Clé de Plateforme)

settings-technic-api-base = URL de base de l'API technique

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = Services enregistrés.

wizard-curseforge-packs = Modpacks CurseForge

wizard-curseforge-search = Rechercher dans CurseForge modpacks…

wizard-curseforge-keyless = CurseForge a besoin d'une clé API et d'une intégration activée. Configurez-la dans Réglages -> Services -> Clés API -> CurseForge.

wizard-curseforge-manual-fallback = Ouvrir dans le navigateur pour télécharger manuellement

worlds-browse-curseforge = Parcourir les mondes de CurseForge

worlds-curseforge-title = Mondes de CurseForge

worlds-curseforge-notice = Les mondes de CurseForge ont besoin d'être activés par CurseForge + d'une clé d'API. Si un monde est bloqué pour être distribué, ouvrez-le dans votre navigateur et importez-le manuellement.

worlds-curseforge-install = Installer

worlds-curseforge-blocked = Bloqué pour distribution

worlds-curseforge-installed = Le monde de CurseForge est installé.

settings-pastebin-type-custom = Personnalisé

platform-custom = Personnalisé

platform-import = Importation

platform-atlauncher = ATLauncher

platform-curseforge = Forge de malédiction

platform-ftb = FTB

platform-modrinth = Boisson-mousse

platform-technic = Technique

loader-none = Aucun

loader-neoforge = format@@0 NeoForge

loader-forge = Forger

loader-fabric = Tissu

loader-quilt = Courtepointe

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Nettoyer la salle

loader-legacy-fabric = Étoffe héritée

loader-horizon = Horizon (Rouille)

browse-search-worlds-curseforge = Fouillez les mondes de CurseForge.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}

browse-worlds-filter = Téléchargeable uniquement

browse-worlds-no-downloadable = Aucun monde téléchargeable ne correspond à ce filtre.

browse-worlds-searching = Recherche de CurseForge.

browse-worlds-files-loading = Chargement des fichiers du monde.

browse-worlds-select = Sélectionnez un monde pour l'inspecter.

browse-worlds-files-empty = Aucun fichier répertorié pour ce monde.

browse-worlds-file-version = Fichier du monde

browse-worlds-download-install = Télécharger et installer le monde

browse-worlds-installing = Installation du monde.

browse-worlds-blocked-fallback = Ce monde est bloqué pour la distribution. Ouvrez sa page CurseForge dans votre navigateur pour le télécharger manuellement.

browse-worlds-open-page = Ouvrir la page CurseForge

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = Bloqué pour distribution

download-stage-downloading = Téléchargement en cours

download-stage-installing = Installation en cours

download-stage-resolving = Résolution en cours

download-stage-extracting = Extraction en cours

edit-components-loader-version = Version du chargeur: { $version}

edit-components-loader-latest = dernière version stable

edit-loader-title = Changer le chargeur de mods

edit-loader-desc = Met à jour les métadonnées de cette instance. Les artefacts du chargeur sont téléchargés au lancement ; aucun fichier n'est copié maintenant.

edit-loader-horizon-note = Horizon est un moteur Rust natif et ne peut pas être déplacé à partir d'ici.

edit-select-loader = Mod loader

edit-loader-version = Version du chargeur (vide = dernière version stable)

edit-loader-save = Appliquer le chargeur

edit-loader-saving = Application en cours.

edit-loader-saved = Chargeur de mods mis à jour.

edit-vanilla-title = Aucun chargeur de mods installé

edit-vanilla-desc = Les instances Vanilla et Horizon ne peuvent pas exécuter de mods. Installez Fabric, Quilt, Forge, NeoForge ou un autre chargeur supporté dans les composants de version, puis revenez pour ajouter des mods.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = Installez un chargeur de mods avant de télécharger des mods.

edit-show-incompatible = Afficher les incompatibles

edit-sort-enabled = Activé

edit-sort-name = Nom

edit-sort-version = Version

edit-sort-size = Taille

edit-sort-modified = Modifié

edit-mods-no-match = Aucun mod installé ne correspond à ce filtre.

edit-mod-actions = Actions

edit-mod-details = Mod details

edit-mod-enabled = Activé

edit-mod-disabled = Désactivé

edit-mod-description-empty = Les métadonnées de ce mod ne contiennent aucune description.

edit-mod-mc-version = Minecraft

edit-mod-filename = Fichier

edit-mod-incompatible-badge = Incompatible

edit-mod-incompatible-version = Ce mod n'a pas été construit pour Minecraft { $version}.

edit-select-mod-hint = Sélectionnez un mod pour inspecter ses métadonnées et activer, désactiver ou supprimer.

edit-view-configs = Voir les configurations

edit-view-configs-title = Ouvre le dossier de configuration de l'instance

mod-show-incompatible = Afficher les incompatibles

mod-incompatible = Incompatible

mod-incompatible-title = Version incompatible

mod-incompatible-confirm = Cette version ne correspond pas à la version ou au chargeur Minecraft de l'instance. Installez-la quand même ?

mod-install-anyway = Installer quand même
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Certains mods n'ont pas pu être téléchargés automatiquement

curse-blocked-explain = Ces mods CurseForge sont bloqués pour une distribution tierce ou ne peuvent pas être résolus. Téléchargez-les dans votre navigateur, puis TwilightMC installe automatiquement les jars correspondants dans minecraft/mods.

curse-blocked-mod-name = Mod

curse-blocked-open = Ouvert

curse-blocked-open-all = Tout ouvrir

curse-blocked-downloads-watcher = Suivre le dossier Téléchargements pour les fichiers .jar correspondants

curse-blocked-watching = En train de regarder les téléchargements

curse-blocked-installed = Installé

curse-blocked-still-missing = Toujours manquant

curse-blocked-exact-url = URL de téléchargement exacte
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Données de sécurité par Modgrade

modgrade-view-page = Voir sur Modgrade

modgrade-confirmed-malware = Malware confirmé

modgrade-warning = Avertissement de sécurité

modgrade-blocked-download = Téléchargement bloqué : Malware confirmé sur cette plateforme

modgrade-not-checked = Non coché

modgrade-offline = Hors ligne : utilisation des données de sécurité mises en cache

modgrade-feed-enabled = Flux de Malware modgrade (hors ligne, zéro télémétrie)

modgrade-live-lookup-enabled = Recherche de projet en direct Modgrade (opt-in)

modgrade-settings-section = Sécurité du modgrade

settings-instances-source = Source du répertoire d'instance

settings-instances-source-twilightmc = Répertoire TwilightMC

settings-instances-source-prism = Répertoire Prism / MultiMC

settings-instances-source-freesm = Dossier Freesm

settings-instances-source-auto = Automatique (préférer prisme/libre)

dialog-export-mrpack = Exporter le pack Modrinth

filter-mrpack = Coffret Modrinth (.mrpack)

edit-export-mrpack = Exporter .mrpack

settings-unlocked-secrets = Secrets débloqués

settings-unlocked-secrets-desc = Thèmes secrets que vous avez découverts.

settings-secret-theme = Thème secret

easter-egg-unlocked = Thème secret déverrouillé : { $name}

badapple-title = Mauvaise Pomme !!

badapple-play = Jouer

badapple-pause = Mettre en pause

badapple-reset = Reset

badapple-close = Fermer

badapple-canvas-label = Mauvaise animation de silhouette Apple

badapple-note = Une silhouette monochrome. Aucun son n'est groupé.

theme-preset-christmas-dark = Sombre de Noël

theme-preset-christmas-light = Lumière de Noël

settings-seasonal-theme = Thème Saison (Noël Automatique en Décembre)

settings-seasonal-theme-desc = Basculez automatiquement vers la sombre ou la lumière de Noël au mois de décembre.

settings-seasonal-enabled = Thème saisonnier activé.

settings-seasonal-disabled = Thème saisonnier désactivé.

settings-december-banner = C'est le mois de décembre — essayez Noir / Lumière de Noël ?

settings-december-apply = Appliquer le thème de Noël

settings-december-dismiss = Refuser
# Version Components (Prism-style component stack)

vc-loading = Chargement des composants.

vc-filter-placeholder = Filtrer les composants.

vc-col-name = Nom

vc-col-version = Version

vc-col-type = Type de texte

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Loader

vc-kind-intermediary = Mappages intermédiaires

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = Personnalisé

vc-badge-custom = Personnalisé

vc-badge-disabled = Désactivé

vc-toggle-enabled = Activer/désactiver

vc-saved = Composant enregistré.

vc-removed = Composant supprimé.

vc-customized = Composant personnalisé dans un patch local.

vc-reverted = Mise à jour locale annulée.

vc-version-changed = Version définie à { $version}.

vc-patch-saved = Patch enregistré.

vc-added = Composant ajouté.

vc-jarmod-added = Jar mod ajouté.

vc-install-loader = Installer Loader...

vc-change-version = Changer la version...

vc-move-up = Déplacer vers le haut

vc-move-down = Déplacer vers le bas

vc-remove = Retirer

vc-customize = Personnaliser

vc-revert = Revenir en arrière

vc-edit-json = Modifier JSON...

vc-add-empty = Ajouter vide...

vc-add-jarmod = Ajouter à Minecraft.jar...

vc-download-all = Télécharger tout

vc-reload = Reload

vc-apply = Appliquer

vc-add = Ajouter

vc-loader-installed = Chargeur installé.

vc-loader-note = Les mappings intermédiaires correspondants et LWJGL sont ajoutés automatiquement lorsque nécessaire.

vc-mapping-version = Version intermédiaire (vide = correspondant à Minecraft)

vc-mapping-version-hint = apparier à Minecraft

vc-change-version-title = Changer la version: { $name}

vc-version-search = Rechercher des versions.

vc-version-manual = Ou entrez une version manuellement.

vc-no-versions = Aucune version trouvée.

vc-type-release = Relâcher

vc-type-snapshot = Snapshot

vc-type-old-beta = Ancienne Bêta

vc-type-old-alpha = Ancienne Alpha

vc-recommended = Recommandé

vc-detail-kind = Type

vc-detail-local-patch = Patch local

vc-detail-requires = Nécessite

vc-edit-json-hint = Modification des patchs locaux / remplacement de<uid>.json. L'UID ne peut pas être changé.

vc-empty-name = Nom du composant

vc-download-all-done = Composants { $count } récupérés.

vc-detail-provenance = Provenance

vc-provenance-upstream = Méta amont

vc-detail-conflicts = Conflits

common-copied = Copié

server-copy-failed = Impossible de copier

server-state-crashed = Crash

server-section-minecraft = Minecraft

server-tab-software = Logiciels

server-tab-plugins = Plugins

server-address = Adresse du serveur

server-backups-open = Ouvert

server-snapshots-note = Note

server-snapshots-meta = Version / fichiers

server-snapshots-created = Instantané créé.

server-software-desc = Basculez, mettez à niveau, downgrade ou réinstallez le logiciel serveur et la version de Minecraft en place. Les `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, et `eula.txt` sont conservés.

server-software-current = Actuel

server-software-label = Logiciel serveur

server-software-version = Version de Minecraft

server-software-loader-version = Version du chargeur (optionnel)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` sont préservés; l'artefact obsolète est re-résolu.

server-software-blocked-running = Arrêtez le serveur avant de changer de logiciel.

server-software-applying = Application en cours.

server-software-apply = Appliquer un logiciel

server-software-updated = Logiciel du serveur mis à jour.

server-plugins-desc = Manage `.jar`s in `plugins/` (Paper/Purpur/Velocity) or `mods/` (Fabric/Forge/NeoForge); enable/disable (`.jar.disabled`), upload, delete, and 1-click install from Modrinth.

server-plugins-add-local = Télécharger .jar

server-plugins-empty = Aucun plugin/mods installés.

server-plugins-added = Plugin ajouté.

server-plugins-installed = Plugin installé.

server-plugins-delete-confirm = Supprimer { $name}?

server-plugins-enable = Activer

server-plugins-disable = Désactiver

server-plugins-search-placeholder = Recherche de plugins / mods Mods Mod Mode...

server-plugins-no-results = Aucun résultat.

server-plugins-install = Installer

server-stop = Arrêter

security-passed = Sécurisé / Passé

security-warning = Avertissement

security-confirmed-malware = Malware confirmé

security-unverified = Non vérifié / Purgé

security-not-checked = Non coché

security-scan-safety = Sécurité de balayage

security-scan-plugins-safety = Scannez la sécurité des plugins

security-scanning = Analyse en cours.

security-scanned = Analyse de sécurité terminée.

security-scan-failed = Échec de l'analyse.

security-attribution = Données de sécurité par Modgrade.

security-section = Analyse de la sécurité et des logiciels malveillants

security-offline-note = Le flux malware.json hors ligne utilise zéro télémétrie par mod ; la recherche en direct ne fait que des requêtes publiques Modrinth/CurseForge IDs ou des hachages de fichiers sélectionnés lorsque déclenché.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Vérification du hachage Modrinth (version_file SHA-1)

security-block-malware = Les logiciels malveillants confirmés ne peuvent pas être téléchargés.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java & Mémoire

inst-settings-tab-window = Fenêtre & Console

inst-settings-tab-env = Environnement & Commandes

inst-settings-tab-notes = Notes

inst-settings-override = Remplacer les paramètres globaux

inst-settings-reset = Réinitialiser aux valeurs par défaut globales

inst-settings-save = Enregistrer les paramètres

inst-settings-saved = Paramètres d'instance enregistrés.

inst-settings-reset-done = L'instance remplace les valeurs par défaut globales.

inst-settings-loading = Chargement des paramètres de l'instance...

inst-settings-save-failed = Impossible d'enregistrer les paramètres de l'instance.

inst-settings-using-global = Utilisation des paramètres du lanceur global.

inst-settings-java-title = Installation de Java

inst-settings-java-select = Java Runtime découvert

inst-settings-java-auto = Détection automatique / Détection globale

inst-settings-java-path = Exécutable Java personnalisé

inst-settings-java-path-placeholder = Chemin vers l'exécutable javaw / java

inst-settings-java-browse = Parcourir...

inst-settings-java-skip-compat = Ignorer la vérification de compatibilité Java

inst-settings-memory-title = Collecteur de mémoire et de déchets

inst-settings-memory-min = Mémoire minimale (MiB)

inst-settings-memory-max = Mémoire maximale (MiB)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = Par défaut

inst-settings-gc-auto = Automatique

inst-settings-gc-zgc = Générer ZGC

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = G1GC d'Aikar

inst-settings-gc-custom = Personnalisé

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = Application Argument

inst-settings-jvm-mode-replace = Remplacer les args JVM globaux

inst-settings-jvm-mode-append = Ajouter aux arguments JVM globaux

inst-settings-jvm-args-placeholder = par exemple -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Fenêtre de jeu

inst-settings-window-maximized = Démarrage maximisé / plein écran

inst-settings-window-width = Largeur de la fenêtre (px)

inst-settings-window-height = Hauteur de la fenêtre (px)

inst-settings-console-title = Console & Compte

inst-settings-console-inherit = Hériter global

inst-settings-console-yes = Oui

inst-settings-console-no = Non

inst-settings-show-console = Afficher la console en cours d'exécution

inst-settings-auto-close-console = Fermer automatiquement la console lorsque le jeu quitte proprement

inst-settings-account-label = Compte préféré

inst-settings-account-global = Utiliser le compte global actif

inst-settings-env-title = Variables d'environnement

inst-settings-env-desc = Les variables d'environnement personnalisées sont passées au processus fils de Minecraft.

inst-settings-env-key = Nom de la variable

inst-settings-env-value = Valeur

inst-settings-env-add = Ajouter une variable

inst-settings-env-empty = Aucune variable d'environnement par instance définie.

inst-settings-commands-title = Lancer des commandes et des crochets

inst-settings-commands-warning = Note de sécurité : Les commandes de rétrospective, de pré-lancement et de post-sortie s'exécutent directement avec vos privilèges utilisateur locaux. Ne saisissez que les commandes en confiance.

inst-settings-wrapper-cmd = Commande de Wrapper

inst-settings-wrapper-placeholder = par exemple gamemoderun ou mangohud --dlsym

inst-settings-prelaunch-cmd = Commande de pré-lancement

inst-settings-prelaunch-placeholder = Exécute avant que Minecraft ne démarre (lancement des annulations de sortie non nulles)

inst-settings-postexit-cmd = Commande de post-sortie

inst-settings-postexit-placeholder = Exécuter après la sortie de Minecraft

inst-settings-commands-vars-hint = Variables disponibles : $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Notes de l'instance

inst-settings-notes-desc = Notes personnelles, rappels modpack ou adresses de serveur pour cette instance.

inst-settings-notes-placeholder = Écrire des notes pour cette instance...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Optimiser et dédoubler automatiquement après l'installation

cas-auto-deduplicate-desc = Exécute la déduplication en arrière-plan non bloquée des mods/, des resourcepacks/, et des shaderpacks/ dans la boutique globale CAS chaque fois que le lien de copie zéro est activé.

security-partly-checked = Partiellement coché

security-modgrade-lookup = Recherche de Modgrade

security-modgrade-lookup-title = Lancer la vérification de l'API de recherche de projet Modgrade

security-modgrade-looking-up = En cours de recherche...

security-modgrade-lookup-done = Recherche de modgrade terminée ({ $count } élément(s) vérifiés).

security-modgrade-lookup-failed = La recherche de modgrade a échoué.

security-modgrade-view-page = Voir sur Modgrade
