const r=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = Ακύρωση\r
\r
common-save = Αποθήκευση\r
\r
common-close = Κλείσιμο\r
\r
common-open = Άνοιγμα\r
\r
common-reset = Reset\r
\r
common-restore = Επαναφορά\r
\r
common-delete = Διαγραφή\r
\r
common-clear = Εκκαθάριση\r
\r
common-copy = Αντιγραφή\r
\r
common-rename = Μετονομασία\r
\r
common-back = Πίσω\r
\r
common-next = Επόμενο\r
\r
common-add = Προσθήκη\r
\r
common-retry = Επανάληψη\r
\r
common-refresh = Ανανέωση\r
\r
common-loading = Φόρτωση…\r
\r
common-unknown = άγνωστο\r
\r
common-none = κανένα\r
\r
common-on = ενεργό\r
\r
common-off = ανενεργό\r
\r
common-active = Ενεργό\r
\r
common-default = προεπιλογή\r
\r
common-custom = προσαρμοσμένο\r
\r
common-ok = Εντάξει\r
\r
backend-unavailable = Το σύστημα υποστήριξης Tauri δεν είναι διαθέσιμο σε αυτή την προεπισκόπηση.\r
\r
app-document-title = TwilightMC\r
\r
## Alerts and toasts\r
\r
alert-title = Ειδοποίηση\r
\r
alert-cancel = Ακύρωση\r
\r
alert-ok = Εντάξει\r
\r
toast-dismiss = Κλικ για απόρριψη\r
\r
toast-region-label = Ειδοποιήσεις\r
\r
toast-logs-copied = Τα αρχεία καταγραφής αντιγράφηκαν στο πρόχειρο.\r
\r
toast-copy-failed = Η αντιγραφή απέτυχε: { $error }\r
\r
toast-launch-failed = Η εκκίνηση απέτυχε: { $error }\r
\r
toast-renamed = Μετονομάστηκε σε { $name }.\r
\r
toast-rename-failed = Η μετονομασία απέτυχε: { $error }\r
\r
toast-exported-twpack = Εξήχθη το { $name } ως αρχείο .twpack.\r
\r
toast-export-failed = Η εξαγωγή απέτυχε: { $error }\r
\r
toast-shortcut-created = Δημιουργήθηκε συντόμευση: { $path }\r
\r
toast-shortcut-failed = Η συντόμευση απέτυχε: { $error }\r
\r
## Application shell\r
\r
app-name = TwilightMC\r
\r
app-channel = Βήτα\r
\r
app-version = TwilightMC { $version }\r
\r
nav-instances = Εμφανίσεις\r
\r
nav-servers = Εξυπηρετητές & P2P\r
\r
nav-downloads = Λήψεις\r
\r
nav-settings = Ρυθμίσεις\r
\r
nav-accounts = Λογαριασμοί\r
\r
nav-add-instance = Προσθήκη Παρουσίας\r
\r
nav-manage-accounts = Διαχείριση λογαριασμών\r
\r
nav-manage-signin = διαχείριση & σύνδεση\r
\r
nav-expand-sidebar = Expand sidebar\r
\r
nav-collapse-sidebar = Σύμπτυξη πλαϊνής μπάρας\r
\r
nav-back-instances-title = Πίσω στη βιβλιοθήκη στιγμιότυπων\r
\r
mode-launcher = Εκκινητής\r
\r
mode-client = Πελάτης\r
\r
status-ready = Έτοιμο\r
\r
status-launching = Εκτέλεση { $name }…\r
\r
status-launching-server = Εκτέλεση { $name } → { $server }…\r
\r
status-launching-world = Εκτέλεση { $name } → κόσμος "{ $world }"…\r
\r
status-launch-failed = Η εκκίνηση απέτυχε\r
\r
status-modpack-installed = Το Modpack εγκαταστάθηκε.\r
\r
status-instance-trash = Η εμφάνιση μετακινήθηκε στα απορρίμματα.\r
\r
status-instance-deleted = Η εμφάνιση διαγράφηκε.\r
\r
status-moved-group = Μετακινήθηκε το { $name } στο { $group }.\r
\r
status-ungrouped = Το { $name } δεν ανήκει σε ομάδα.\r
\r
status-copied = Αντιγραφή από { $name }.\r
\r
status-copy-failed = Η αντιγραφή απέτυχε: { $error }\r
\r
status-renamed = Μετονομάστηκε το { $name } σε { $newName }.\r
\r
status-exported = Εξήχθη στο { $path }.\r
\r
status-packing = Συσκευασία με 7z…\r
\r
status-shortcut-created = Δημιουργήθηκε συντόμευση: { $path }\r
\r
status-instance-created = Δημιουργήθηκε η παρουσία { $name }.\r
\r
status-twpack-imported = .twpack imported.\r
\r
status-file-picker-unavailable = Ο επιλογέας αρχείων δεν είναι διαθέσιμος σε αυτήν την έκδοση.\r
\r
status-java-saved = Οι ρυθμίσεις Java αποθηκεύτηκαν.\r
\r
status-folders-updated = Οι φάκελοι ενημερώθηκαν.\r
\r
status-staging-cleaned = Σταδιοποίηση καθαρίστηκε.\r
\r
page-instances-title = Εμφανίσεις\r
\r
page-instances-subtitle = Η βιβλιοθήκη σας - ανοίξτε τον οδηγό ή αφήστε ένα πακέτο.\r
\r
page-servers-title = Εξυπηρετητές & P2P\r
\r
page-servers-subtitle = Δημιουργία και εκτέλεση τοπικών διακομιστών με τη σήραγγα Minekube Connect.\r
\r
page-downloads-title = Λήψεις\r
\r
page-downloads-subtitle = Οι άμεσες λήψεις εκτείνονται σε μεταγενέστερο ορόσημο.\r
\r
header-back-instances = Πίσω στις περιπτώσεις\r
\r
action-add-instance = Προσθήκη Παρουσίας\r
\r
action-instance-folder = Φάκελος Παρουσίας\r
\r
action-install-mrpack = Install .mrpack\r
\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
\r
action-settings = Ρυθμίσεις\r
\r
filter-instances = Φιλτράρισμα παρουσιών…\r
\r
console-title = Συρτάρι κονσόλας (αρχεία καταγραφής σε πραγματικό χρόνο)\r
\r
console-running = εκτέλεση\r
\r
console-clear = Εκκαθάριση\r
\r
console-copy = Αντιγραφή\r
\r
console-kill = Τερματισμός\r
\r
console-hide = Απόκρυψη\r
\r
console-collapse = Σύμπτυξη κονσόλας\r
\r
console-expand = Ανάπτυξη κονσόλας\r
\r
console-collapse-short = Σύμπτυξη\r
\r
console-kill-title = Τερματισμός της διεργασίας του παιχνιδιού\r
\r
console-empty = Η έξοδος του παιχνιδιού εμφανίζεται εδώ μόλις ξεκινήσετε.\r
\r
console-kill-requested = τερματισμός ζητήθηκε\r
\r
console-exit-code = Ο Launcher ανακάλυψε ότι η διαδικασία είχε τερματιστεί, με κωδικό εξόδου { $code }, ή 0x{ $hex}.\r
\r
## Instance grid and card\r
\r
grid-aria = Εμφανίσεις\r
\r
grid-no-match = Δεν υπάρχουν αποτελέσματα που να ταιριάζουν με το "{ $query }".\r
\r
grid-empty-title = Καμία παρουσία ακόμα\r
\r
grid-empty-body = Δημιουργήστε μία από μια λίστα εκδόσεων, ή αφήστε ένα .mrpack / .twpack στον οδηγό.\r
\r
grid-add = Προσθήκη Παρουσίας\r
\r
instance-never-played = Ποτέ δεν παίχτηκε\r
\r
instance-menu = Μενού\r
\r
instance-play = Αναπαραγωγή\r
\r
instance-edit = Επεξεργασία Παρουσίας\r
\r
instance-open-folder = Άνοιγμα Φακέλου\r
\r
instance-view-logs = Προβολή Αρχείων Καταγραφής\r
\r
instance-delete = Διαγραφή\r
\r
instance-meta-never = Minecraft { $version }\r
\r
instance-meta-played = Minecraft { $version }, τελευταία φορά που παίχτηκε στις { $date }, συνολικός χρόνος παιχνιδιού { $duration }\r
\r
instance-mods-count =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } εγκατεστημένα\r
\r
instance-name = Όνομα εμφάνισης\r
\r
## Instance context panel\r
\r
ctx-aria = Λεπτομέρειες επιλεγμένης υπόστασης\r
\r
ctx-close-title = Κλείσιμο πίνακα (Esc)\r
\r
ctx-close-aria = Εκκαθάριση επιλογής και κλείσιμο του πίνακα παρουσίας\r
\r
ctx-change-icon-title = Αλλαγή εικονιδίου παρουσίας\r
\r
ctx-change-icon-aria = Αλλαγή του εικονιδίου για αυτή την παρουσία\r
\r
ctx-rename-title = Μετονομασία παρουσίας\r
\r
ctx-rename-aria = Μετονομασία παρουσίας\r
\r
ctx-group = Ομάδα\r
\r
ctx-launch-title = Έναρξη { $name }\r
\r
ctx-launch-running = Ένα παιχνίδι εκτελείται ήδη\r
\r
ctx-kill-title = Σταματήστε το τρέχον παιχνίδι\r
\r
ctx-change-group-title = Μετακίνηση αυτής της υπόστασης σε άλλη ομάδα\r
\r
ctx-group-none = Καμία ομάδα\r
\r
ctx-new-group = Νέα ομάδα «… »\r
\r
ctx-add-group = Προσθήκη\r
\r
ctx-folder-title = Ανοίγει το φάκελο παρουσίας\r
\r
ctx-folder-unknown = Άγνωστο χώρο αποθήκευσης\r
\r
ctx-export-zip-title = Εξαγωγή αυτής της υπόστασης ως .zip\r
\r
ctx-export-twpack-title = Εξαγωγή αυτής της παρουσίας ως συμπιεσμένο .twpack (7z)\r
\r
ctx-copy-title = Κλωνοποίηση αυτής της παρουσίας\r
\r
ctx-shortcut-title = Δημιουργία μιας συντόμευσης για την επιφάνεια εργασίας που ξεκινά αυτή την παρουσία\r
\r
action-launch = Εκκίνηση\r
\r
action-kill = Τερματισμός\r
\r
action-edit = Επεξεργασία\r
\r
action-change-group = Αλλαγή Ομάδας\r
\r
action-folder = Φάκελος\r
\r
action-export = Εξαγωγή\r
\r
action-export-twpack = Export .twpack\r
\r
action-copy = Αντιγραφή\r
\r
action-delete = Διαγραφή\r
\r
action-shortcut = Δημιουργία Συντόμευσης\r
\r
action-rename = Μετονομασία\r
\r
## Durations (Fluent plural selectors)\r
\r
duration-hours =\r
    { $hours ->\r
        [one] { $hours } hour\r
       *[other] { $hours } hours\r
    }\r
\r
duration-minutes =\r
    { $minutes ->\r
        [one] { $minutes } minute\r
       *[other] { $minutes } minutes\r
    }\r
\r
duration-seconds =\r
    { $seconds ->\r
        [one] { $seconds } second\r
       *[other] { $seconds } seconds\r
    }\r
\r
## Client mode\r
\r
client-no-account = Δεν επιλέχθηκε λογαριασμός\r
\r
client-no-account-body = Επιλέξτε ή δημιουργήστε ένα λογαριασμό για να δείτε τον χαρακτήρα σας εδώ.\r
\r
client-open-accounts = Άνοιγμα διαχειριστή λογαριασμού\r
\r
client-skin-title = Εναλλαγή του PNG του skin\r
\r
client-cape-title = Εναλλαγή του ακρωτηρίου PNG\r
\r
client-reset-title = Πίσω στην προεπιλεγμένη εμφάνιση\r
\r
client-skin = Skin…\r
\r
client-cape = Ακρωτήριο…\r
\r
client-reset = Reset\r
\r
client-quick-launch = Γρήγορη εκκίνηση\r
\r
client-no-instances = Καμία παρουσία ακόμα\r
\r
client-console-title = Άνοιγμα του συρταριού κονσόλας\r
\r
client-console = Κονσόλα\r
\r
client-launch = ΕΝΑΡΞΗ ΠΑΙΧΝΙΔΙΑ\r
\r
client-game-running = GAME RUNNING…\r
\r
client-no-instance = δεν επιλέχθηκε καμία παρουσία\r
\r
client-my-servers = Οι διακομιστές μου\r
\r
client-servers-note = μόνο εσείς αποφασίζετε τι ζει εδώ\r
\r
client-join = Συμμετοχή\r
\r
client-join-title = Συνδέστε το { $address } με το { $instance }\r
\r
client-remove-pin = Αφαίρεση από τους διακομιστές μου\r
\r
client-no-pins = Δεν υπάρχουν ακόμα καρφιτσωμένοι διακομιστές - προσθέστε έναν παρακάτω.\r
\r
client-pin-name = Όνομα\r
\r
client-pin-address = host.or.ip[:port]\r
\r
client-pin = Καρφίτσα\r
\r
client-pin-invalid = Η διεύθυνση πρέπει να είναι όνομα κεντρικού υπολογιστή (προαιρετικά host:port).\r
\r
accounts-overview = Επισκόπηση\r
\r
accounts-add = Προσθήκη Λογαριασμού\r
\r
accounts-saved = Αποθηκευμένοι Λογαριασμοί\r
\r
accounts-sections-aria = Ενότητες λογαριασμών\r
\r
accounts-overview-title = Επισκόπηση λογαριασμού\r
\r
accounts-overview-desc = Ο χαρακτήρας εγκαινιάζει τη χρήση, με το εξωτερικό στρώμα καπέλου / σακάκι συμπεριλαμβάνεται.\r
\r
accounts-preview-title = Προεπισκόπηση { $name }\r
\r
accounts-active-badge = ΕΝΕΡΓΟ\r
\r
accounts-uuid = Uid Προφίλ\r
\r
accounts-skin-source = Πηγή δέρματος\r
\r
accounts-cape = Ακρωτήριο\r
\r
accounts-renewable = Ανανεώσιμο διακριτικό\r
\r
accounts-skin-default = προεπιλογή (Steve/Alex)\r
\r
accounts-skin-custom = προσαρμοσμένο δέρμα\r
\r
accounts-cape-custom = προσαρμοσμένο ακρωτήρι\r
\r
accounts-none = κανένα\r
\r
accounts-token-yes = ναι – αθόρυβη ανανέωση διαθέσιμη\r
\r
accounts-token-no = όχι\r
\r
accounts-empty-title = Δεν υπάρχουν λογαριασμοί ακόμα\r
\r
accounts-empty-body = Προσθέστε ένα προφίλ εκτός σύνδεσης, συνδεθείτε με το Ely.by ή τη Microsoft, ή καθορίστε σε οποιοδήποτε προσαρμοσμένο διακομιστή Yggdrasil - όλα ζουν στην ενότητα Προσθήκη λογαριασμού.\r
\r
accounts-add-one = Προσθήκη λογαριασμού\r
\r
accounts-add-title = Προσθήκη λογαριασμού\r
\r
accounts-add-desc = Προφίλ εκτός σύνδεσης, Ely.by (κωδικός προγράμματος ή συσκευής), Microsoft και προσαρμοσμένους εξυπηρετητές Yggdrasil.\r
\r
accounts-saved-title = Αποθηκευμένοι λογαριασμοί\r
\r
accounts-saved-desc = Ορίστε το ενεργό προφίλ, ανανεώστε διακριτικά σιωπηλά, επεξεργαστείτε εμφανίσεις — ή αφαιρέστε λογαριασμούς.\r
\r
account-type-offline = Αποσυνδεδεμένος\r
\r
account-type-microsoft = Microsoft\r
\r
account-type-elyby = Ely.by\r
\r
account-type-yggdrasil = Yggdrasil\r
\r
account-skin-cape-title = Εμφάνιση & ακρωτηρίου\r
\r
account-refresh-title = Σιωπηλή ανανέωση διακριτικού αυτού του λογαριασμού\r
\r
account-refreshing = Ανανέωση…\r
\r
account-refresh = Ανανέωση διακριτικού\r
\r
account-set-active = Ορισμός ενεργού\r
\r
account-remove = Αφαίρεση\r
\r
accounts-remove-confirm-title = Να αφαιρεθεί το { $name }?\r
\r
accounts-remove-confirm = Αυτός ο λογαριασμός και τα αποθηκευμένα δεδομένα του θέματος θα αφαιρεθούν από τον εκκινητή. Μπορείτε να τον προσθέσετε ξανά αργότερα.\r
\r
accounts-removed = Ο λογαριασμός αφαιρέθηκε\r
\r
account-no-accounts = Δεν υπάρχουν λογαριασμοί ακόμη - προσθέστε έναν παραπάνω.\r
\r
account-skin-label = Εμφάνιση:\r
\r
account-cape-label = Κάψαρο:\r
\r
account-editor-save = Αποθήκευση\r
\r
account-editor-clear = Εκκαθάριση\r
\r
choose-skin = Επιλέξτε ένα θέμα PNG\r
\r
choose-cape = Επιλέξτε ένα ακρωτήριο PNG\r
\r
filter-png-textures = PNG textures\r
\r
## Sign in\r
\r
signin-tab-offline = Αποσυνδεδεμένος\r
\r
signin-tab-elyby = Ely.by\r
\r
signin-tab-microsoft = Microsoft\r
\r
signin-tab-custom = Προσαρμοσμένο\r
\r
signin-offline-placeholder = Όνομα χρήστη εκτός σύνδεσης (3-16 γράμματα, ψηφία, _)\r
\r
signin-offline-uuid = Προεπισκόπηση JVM UUID v3:\r
\r
signin-offline-note = Χωρίς κωδικό πρόσβασης, χωρίς επικύρωση - το παιχνίδι τρέχει ως αυτό το όνομα χρήστη με ένα ντετερμινιστικό UUID εκτός σύνδεσης.\r
\r
signin-add = Προσθήκη\r
\r
signin-ms = Συνδεθείτε με τη Microsoft\r
\r
signin-ms-note = Ένας κωδικός συσκευής ανοίγει την είσοδο στο microsoft.com/link — κανένας κωδικός πρόσβασης δεν εισέρχεται ποτέ στον εκκινητή.\r
\r
signin-requesting = Αίτηση κωδικού συσκευής…\r
\r
signin-enter-code = Εισάγετε αυτόν τον κωδικό στις\r
\r
signin-device-code = Κωδικός συσκευής\r
\r
signin-copied = Αντιγράφηκε\r
\r
signin-copy-code = Αντιγραφή κώδικα\r
\r
signin-restart = Επανεκκίνηση\r
\r
signin-waiting = Περιμένουμε να ολοκληρώσετε τη σύνδεσή σας στο…\r
\r
signin-signed-in = Σύνδεση - ο λογαριασμός αποθηκεύτηκε.\r
\r
signin-ely-done = Σύνδεση - ο λογαριασμός Ely.by αποθηκεύεται και είναι ενεργός.\r
\r
signin-another = Συνδεθείτε σε άλλο λογαριασμό\r
\r
signin-ely-title = Συνδεθείτε με το Ely.by\r
\r
signin-ely-browser = Σύνδεση με πρόγραμμα περιήγησης (συνιστάται)\r
\r
signin-ely-waiting = Αναμονή για το πρόγραμμα περιήγησης…\r
\r
signin-ely-browser-note = Ανοίγει το account.ely.by στο πρόγραμμα περιήγησής σας και επιστρέφει αυτόματα — κανένας κωδικός πρόσβασης δεν εισέρχεται ποτέ στον εκκινητή.\r
\r
signin-ely-device = Χρήση κωδικού συσκευής αντί\r
\r
signin-ely-open = Άνοιγμα σελίδας\r
\r
signin-ely-classic = Classic login (fallback) — όνομα χρήστη & κωδικός πρόσβασης\r
\r
signin-ely-classic-note = Το δέρμα, το καπάκι και το UUID σας προέρχονται κατευθείαν από το Ely.by. Εκκινεί την ένεση του επαληθευμένου παράγοντα authlib-injector SHA-256 με στόχο το authserver.ely.by — δεν υπάρχει URL για ρύθμιση.\r
\r
signin-username-email = Ely.by όνομα χρήστη ή email\r
\r
signin-password = Κωδικός\r
\r
signin-signing-in = Εγγραφή στο…\r
\r
signin-sign-in = Σύνδεση\r
\r
signin-custom-url = URL Διακομιστή (authlib-injector)\r
\r
signin-custom-username = Όνομα χρήστη (3-16 γράμματα, ψηφία, _)\r
\r
signin-skin-png = Skin PNG:\r
\r
signin-cape-png = Ακρωτήριο PNG:\r
\r
signin-add-custom = Προσθήκη προσαρμοσμένου λογαριασμού\r
\r
signin-custom-note = Η αυτόματη ανάκτηση του SHA-256 επαληθευμένου authlib-injector παράγοντα σε <shared>/libraries/ στην επόμενη εκκίνηση αυτού του λογαριασμού.\r
\r
## Settings\r
\r
settings-sections-aria = Τομείς ρυθμίσεων\r
\r
settings-back-title = Πίσω στη βιβλιοθήκη στιγμιότυπων\r
\r
settings-appearance = Εμφάνιση\r
\r
settings-java = Java & Μνήμη\r
\r
settings-horizon = Μηχανή Ορίζοντα\r
\r
settings-storage = Φάκελοι\r
\r
settings-api = Υπηρεσίες\r
\r
settings-accessibility = Προσβασιμότητα\r
\r
settings-about = Σχετικά Με & Ενημερώσεις\r
\r
settings-accounts-title = Άνοιγμα της σελίδας αφιερωμένων λογαριασμών\r
\r
settings-appearance-title = Εμφάνιση\r
\r
settings-appearance-desc = Λειτουργία θέματος και η προφορά που επαναφέρει ολόκληρο τον εκκινητή.\r
\r
settings-theme = Θέμα\r
\r
settings-theme-ground-title = { $name }: { $ground }\r
\r
settings-dark-ground = Σκούρο έδαφος\r
\r
settings-light-ground = Φωτεινό έδαφος\r
\r
settings-accent = Χρώμα έμφασης\r
\r
settings-icon-pack = Πακέτο εικονιδίων\r
\r
settings-icon-pack-desc = Το glyph set που χρησιμοποιείται σε όλη την εκτοξευτή. Fluent (Auto) ακολουθεί το θέμα.\r
\r
pack-hint-fluent-auto = Freesm Fluent · ακολουθεί το θέμα\r
\r
pack-hint-fluent = Freesm Fluent · ελαφρύ μελάνι\r
\r
pack-hint-fluent_dark = Freesm Fluent · λευκό μελάνι\r
\r
pack-hint-breeze_dark = Πρίσμα · KDE Breeze σκοτάδι\r
\r
pack-hint-breeze_light = Πρίσμα · Φως Breeze του KDE\r
\r
pack-hint-pe_colored = Prism · πλήρους χρώματος PE\r
\r
pack-hint-twemoji = Emoji glyphs · το κλασικό βλέμμα\r
\r
theme-preset-twilight-dark = Σκούρο Λυκόφως\r
\r
theme-preset-twilight-light = Λυκόφως\r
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
theme-preset-gruvbox-dark = Σκούρο Gruvbox\r
\r
theme-preset-gruvbox-light = Φως Gruvbox\r
\r
theme-preset-high-contrast = Υψηλή Αντίθεση\r
\r
icon-pack-fluent-auto = Fluent (Auto)\r
\r
icon-pack-fluent = Ρευστό Φως\r
\r
icon-pack-fluent_dark = Fluent Dark\r
\r
icon-pack-breeze_dark = Σκούρο Αεράκι\r
\r
icon-pack-breeze_light = Φως Αεριού\r
\r
icon-pack-pe_colored = Πρίσμα PE Χρωματιστά\r
\r
icon-pack-twemoji = Twemoji\r
\r
settings-custom-theme = Δημιουργία προσαρμοσμένου θέματος\r
\r
settings-custom-theme-desc = Φτιάξτε τη δική σας παλέτα· ζει σε αυτό το πρόγραμμα περιήγησης και ενώνει το πλέγμα παραπάνω.\r
\r
settings-theme-name = Όνομα θέματος\r
\r
settings-ground-type = Τύπος εδάφους\r
\r
settings-dark = Σκοτεινό\r
\r
settings-light = Φωτεινό\r
\r
settings-token-bg1 = Καμβάς\r
\r
settings-token-bg2 = Επιφάνεια\r
\r
settings-token-bg3 = Λεπτό\r
\r
settings-token-border1 = Border\r
\r
settings-token-fg1 = Κείμενο\r
\r
settings-token-fg2 = Κείμενο σε σίγαση\r
\r
settings-token-accent1 = Απόχρωση\r
\r
settings-token-accent2 = Προφορά αστέρι\r
\r
settings-token-color-label = { $label } χρώμα\r
\r
settings-token-hex-label = { $label } δεκαεξαδικό\r
\r
settings-clone-theme = Κλωνοποίηση ενεργού θέματος\r
\r
settings-save-theme = Αποθήκευση θέματος\r
\r
settings-import-export = Εισαγωγή / εξαγωγή\r
\r
settings-theme-json = Επικολλήστε ένα εξαγόμενο θέμα JSON εδώ\r
\r
settings-export-draft = Εξαγωγή προχείρου\r
\r
settings-import-json = Εισαγωγή από JSON\r
\r
settings-clone-title = Αντιγραφή των χρωμάτων του ενεργού θέματος στον δημιουργό\r
\r
settings-export-title = Γράφει το προσχέδιο του χτίστη στο πεδίο\r
\r
settings-import-title = Αποθηκεύει το JSON στο πεδίο ως προσαρμοσμένο θέμα και εφαρμόζει το\r
\r
settings-custom-loaded = Φορτωμένα διακριτικά του ενεργού θέματος - tweak και save.\r
\r
settings-theme-saved = Αποθηκεύτηκε το «{ $name }».\r
\r
settings-theme-deleted = Το θέμα διαγράφηκε.\r
\r
settings-theme-exported = Θέμα JSON γραμμένο παρακάτω - αντιγράψτε το για να μοιραστείτε.\r
\r
settings-theme-expected = Αναμενόταν ένα αντικείμενο θέματος.\r
\r
settings-theme-imported = Εισήχθη το «{ $name }».\r
\r
settings-theme-import-failed = Η εισαγωγή απέτυχε: { $error }\r
\r
settings-delete-theme = Διαγραφή { $name }\r
\r
settings-language = Γλώσσα\r
\r
settings-language-desc = Επιλέξτε τη γλώσσα εκκινητή. Οι αλλαγές εφαρμόζονται αμέσως.\r
\r
language-en-US = Αγγλικά (ΗΠΑ)\r
\r
language-vi-VN = Tieśng Vieśt (Σε εξέλιξη)\r
\r
settings-language-translations-title = Βοηθήστε στη μετάφραση του TwilightMC\r
\r
settings-language-fluent-desc = Όλες οι συμβολοσειρές είναι αρχεία Project Fluent .ftl σε locales/<lang>/main.ftl. Οι μεταφράσεις είναι βασισμένες στην κοινότητα στο Crowdin — οι γλώσσες που λείπουν επιστρέφουν στα αγγλικά.\r
\r
settings-crowdin = Μετάφραση στο Crowdin\r
\r
settings-java-title = Java & Μνήμη\r
\r
settings-java-desc = Ποια JVM τρέχει το παιχνίδι και πόσο μνήμη παίρνει.\r
\r
settings-java-runtime = Java runtime\r
\r
settings-java-auto = Αυτόματη ανακάλυψη (συνιστάται)\r
\r
settings-java-option = Java { $major } — { $home}\r
\r
settings-java-custom-option = Προσαρμοσμένο — { $path }\r
\r
settings-java-probing = Ρίζες συστήματος τροφοδοσίας…\r
\r
settings-java-none = Δεν εντοπίστηκαν εκτελέσεις.\r
\r
settings-java-rescan = Rescan JREs\r
\r
settings-java-browse = Περιήγηση / Προσθήκη Προσαρμοσμένης Java…\r
\r
settings-java-checking = Επισκεφθείτε τη διεύθυνση…\r
\r
settings-java-apply = Εφαρμογή\r
\r
settings-java-active = Ενεργός χρόνος εκτέλεσης:\r
\r
settings-java-auto-lower = αυτόματη ανακάλυψη\r
\r
settings-java-not-applied = (η επιλογή δεν εφαρμόστηκε ακόμα)\r
\r
settings-java-added = Προστέθηκε Java { $major } ({ $version })\r
\r
settings-java-applied = Εφαρμοσμένη. Εκκίνηση θα χρησιμοποιήσει αυτό το runtime.\r
\r
settings-java-reverted = Αντιστροφή σε αυτόματη ανακάλυψη.\r
\r
settings-java-active-badge = ενεργό\r
\r
settings-memory-title = Κατανομή μνήμης\r
\r
settings-memory-hint = 0 = προεπιλογή launcher. Προτείνεται: 2048-4096.\r
\r
settings-save-java = Αποθήκευση ρυθμίσεων Java\r
\r
settings-gc-preset = Προεπιλογή Συλλέκτη Απορριμμάτων\r
\r
settings-gc-default = Προεπιλογή (JVM προεπιλογή)\r
\r
settings-gc-auto = Αυτόματο (έξυπνο)\r
\r
settings-gc-zgc = Generational ZGC\r
\r
settings-gc-shenandoah = Shenandoah GC\r
\r
settings-gc-aikar = G1GC Της Aikar\r
\r
settings-gc-custom = Προσαρμοσμένο\r
\r
settings-gc-extra = Extra JVM arguments\r
\r
settings-gc-preview = Προεπισκόπηση ζωντανών σημαιών JVM\r
\r
settings-gc-badge-15plus = Ιάβα 15+\r
\r
settings-gc-badge-21to23 = Ιάβα 21- 23\r
\r
settings-gc-badge-8to25 = Ιάβα 8- 25\r
\r
settings-gc-badge-8u20 = Java 8u20+\r
\r
settings-choose-java = Επιλέξτε ένα εκτελέσιμο αρχείο Java\r
\r
filter-java = Ιάβα\r
\r
settings-horizon-title = Μηχανή Ορίζοντα\r
\r
settings-horizon-desc = Η μητρική μηχανή σκουριάς. Οι περιπτώσεις που δημιουργήθηκαν με τον φορτωτή του Ορίζοντα τρέχουν κόσμους βανίλιας χωρίς JVM; οι λήψεις του launcher και επαληθεύει τα περιουσιακά στοιχεία του Mojang στο κοινόχρηστο κατάστημα πριν από κάθε έναρξη. Το δυαδικό δεν είναι ποτέ δεσμοποιημένα — σημείο του εκκινητή στο δικό σας οικοδόμημα.\r
\r
settings-horizon-store = horizon-resources/ + assets/objects/…\r
\r
settings-horizon-binary = Δυαδικό Horizon\r
\r
settings-horizon-placeholder = C:\\Horizon\\horizon.exe (κενό = δεν έχει ρυθμιστεί)\r
\r
settings-horizon-browse = Περιηγηθείτε στο…\r
\r
settings-horizon-save = Αποθήκευση\r
\r
settings-horizon-configured = Διαμορφωμένο\r
\r
settings-horizon-not-configured = Δεν έχει ρυθμιστεί\r
\r
settings-horizon-missing = (δεν βρέθηκε το αρχείο)\r
\r
settings-horizon-saved = Αποθηκεύτηκε. Τα στιγμιότυπα του Horizon θα ξεκινήσουν με αυτό το δυαδικό αρχείο.\r
\r
settings-horizon-cleared = Οι εμφανίσεις του Horizon δεν μπορούν να εκκινήσουν μέχρι να οριστεί ένα δυαδικό\r
\r
settings-horizon-contract = Συμβόλαιο εκκίνησης:\r
\r
settings-horizon-contract-note = Ροές εξόδου του Horizon στο συρτάρι κονσόλας. Η διακοπή της μηχανής χρησιμοποιεί τον ίδιο τερματισμό δέντρων διεργασίας με τις περιπτώσεις Java.\r
\r
settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>\r
\r
settings-horizon-detect = Εντοπισμός εγκατεστημένων\r
\r
settings-horizon-detected = Εντοπίστηκαν οικοδομήσεις\r
\r
settings-horizon-none-detected = Δεν βρέθηκε τοπική έκδοση.\r
\r
settings-horizon-use = Χρήση\r
\r
settings-horizon-releases = Διαθέσιμες εκδόσεις\r
\r
settings-horizon-latest = Τελευταία σταθερή\r
\r
settings-horizon-install = Εγκατάσταση έκδοσης\r
\r
settings-horizon-installed = Εγκαταστάθηκε το { $tag }. Τώρα αποτελεί το ενεργό εκτελέσιμο αρχείο του Horizon.\r
\r
settings-horizon-no-platform = Δεν υπάρχει δημοσιευμένη έκδοση για αυτήν την πλατφόρμα.\r
\r
dev-mode-unlocked = Ξεκλείδωτη λειτουργία προγραμματιστή\r
\r
settings-dev-title = Προγραμματιστής\r
\r
settings-dev-desc = Προηγμένα διαγνωστικά εργαλεία και εργαλεία εντοπισμού σφαλμάτων για προγραμματιστές εκκινητή και mod. Αλλαγές εδώ επηρεάζουν κάθε εκκίνηση JVM.\r
\r
settings-dev-hint = Έκδοση TwilightMC\r
\r
settings-dev-mode = Λειτουργία Προγραμματιστή\r
\r
settings-dev-mode-desc = Αποκαλύπτει εργαλεία προγραμματιστή και επιτρέπει τη συντόμευση του Επιθεωρητή WebView (F12 / Ctrl+Shift+I).\r
\r
settings-dev-open-devtools = Open Webview DevTools\r
\r
settings-dev-debugging = Ρύθμιση & Αποσφαλμάτωσης\r
\r
settings-dev-jdwp = Αποσφαλμάτωση JDWP (JVM εκκινήσεις)\r
\r
settings-dev-jdwp-port = Θύρα JDWP\r
\r
settings-dev-mixin = Αναμιγνύεται η αποσφαλμάτωση εξαγωγής + αναλυτική καταγραφή\r
\r
settings-dev-filesystem = Διάγνωση συστήματος αρχείων & CAS\r
\r
settings-dev-symlinks = Μη προνομιούχα symlinks\r
\r
settings-dev-symlinks-na = Δεν εφαρμόζεται σε αυτήν την πλατφόρμα\r
\r
settings-dev-cas-root = CAS blob root\r
\r
settings-dev-link-strategy = Στρατηγική συνδέσεων\r
\r
settings-dev-refresh = Ανανέωση διαγνωστικών\r
\r
settings-dev-storage = Αποθήκευση & staging\r
\r
settings-dev-inspect-config = Επιθεώρηση twilight_config.json\r
\r
settings-dev-config-title = Ακατέργαστη διαμόρφωση εκκινητή\r
\r
settings-dev-close = Κλείσιμο\r
\r
dev-actions-title = Ενέργειες προγραμματιστή\r
\r
dev-copy-command = Αντιγραφή Ακατέργαστης Εντολής Έναρξης\r
\r
dev-copy-id = Αντιγραφή Ταυτότητας Παρουσίας / Slug\r
\r
dev-copy-path = Αντιγραφή Διαδρομής Αποθήκευσης\r
\r
dev-copied-command = Η εντολή εκκίνησης αντιγράφηκε.\r
\r
dev-copied-id = Το αναγνωριστικό εμφάνισης αντιγράφηκε.\r
\r
dev-copied-path = Η διαδρομή αποθήκευσης αντιγράφηκε.\r
\r
settings-choose-horizon = Επιλέξτε το δυαδικό της μηχανής Horizon\r
\r
filter-executable = Εκτελέσιμο\r
\r
settings-folders-title = Φάκελοι\r
\r
settings-folders-desc = Όπου ζωντανεύουν οι περιπτώσεις, οι βιβλιοθήκες, τα mods και οι λήψεις. Οι κενές είσοδοι διατηρούν την προεπιλογή κάτω από το φάκελο δεδομένων εφαρμογών.\r
\r
cas-title = Καθολικοί Σύνδεσμοι Cas & Zero-Copy\r
\r
cas-desc = Ένα κοινόχρηστο κατάστημα περιεχομένου που απευθύνεται (uv-style) deduplicates mod βάζα σε περιπτώσεις κατά την εκκίνηση συνεχίζει να λειτουργεί - mods link in από το CAS αντί της αντιγραφής.\r
\r
cas-enable = Χρήση CAS hardlinks/symlinks/junctions\r
\r
cas-stats-blobs = CAS blobs: { $count }\r
\r
cas-stats-size = Μέγεθος CAS: { $size }\r
\r
cas-refresh = Ανανέωση\r
\r
cas-optimize = Βελτιστοποίηση & Deduplicate Instances\r
\r
cas-done-deduplicate = Βελτιστοποιημένα αρχεία { $files } — ανακτήθηκαν { $size }.\r
\r
cas-gc = Καθαρισμός Αχρησιμοποίητης Προσωρινής Αποθήκευσης (Gc)\r
\r
cas-done-gc = Αφαιρέθηκαν { $count } αχρησιμοποίητα blob CAS ({ $size } ανακτήθηκαν).\r
\r
settings-app-data = Φάκελος δεδομένων εφαρμογής\r
\r
settings-open-app-data = Άνοιγμα του φακέλου δεδομένων εφαρμογών στον περιηγητή αρχείων\r
\r
settings-folder-default = (προεπιλογή)\r
\r
settings-folder-custom = (προσαρμοσμένο)\r
\r
settings-folder-reset-title = Επιστροφή στον προεπιλεγμένο υποκατάλογο δεδομένων εφαρμογής\r
\r
settings-folder-pick = Διαλέξτε έναν κατάλογο\r
\r
settings-folder-open = Άνοιγμα αυτού του φακέλου στον περιηγητή αρχείων\r
\r
settings-staging = Διαμόρφωση: { $path }\r
\r
settings-purge = Εκκαθάριση staging\r
\r
settings-purge-title = Εκκαθαρίζει την περιοχή σταδιοποίησης\r
\r
settings-purge-running = Μη διαθέσιμο όταν εκτελείται ένα παιχνίδι\r
\r
settings-folder-instances = Εμφανίσεις\r
\r
settings-folder-instances-hint = Παρουσίαση βιβλιοθήκης· υιοθετεί ένα υπάρχον Prism ή FreesmLauncher κατάστημα όταν υπάρχει\r
\r
settings-folder-shared = Κοινόχρηστες Βιβλιοθήκες & Ενεργητικά\r
\r
settings-folder-shared-hint = Η βιβλιοθήκη τεχνούργημα εκκινεί την κλήρωση\r
\r
settings-folder-versions = Εκδόσεις\r
\r
settings-folder-versions-hint = & Γωνίες μεταδεδομένων έκδοσης\r
\r
settings-folder-mods = Mods\r
\r
settings-folder-mods-hint = Κεντρικός φάκελος mods / cache\r
\r
settings-folder-icons = Εικονίδια\r
\r
settings-folder-icons-hint = Προσαρμοσμένα εικονίδια στιγμιότυπων\r
\r
settings-folder-java = Εκτέλεση Java\r
\r
settings-folder-java-hint = Αυτόματη Λήψη Java\r
\r
settings-folder-skins = Θέματα\r
\r
settings-folder-skins-hint = Τοπικά δέρματα & δωρεάν capes store\r
\r
settings-folder-downloads = Λήψεις\r
\r
settings-folder-downloads-hint = Λήψεις & προσωρινή σταδιοποίηση\r
\r
settings-folder-servers = Διακομιστές\r
\r
settings-folder-servers-hint = Server manager root (ένας φάκελος ανά διακομιστή)\r
\r
settings-api-title = Υπηρεσίες\r
\r
settings-api-desc = Προαιρετικά κλειδιά για API τρίτων. Ο εκκινητής λειτουργεί πλήρως χωρίς αυτά - κάθε προεπιλεγμένη ροή είναι keyless.\r
\r
settings-cf-key = CurseForge API κλειδί\r
\r
settings-cf-configured = (ρυθμισμένο)\r
\r
settings-cf-not-set = (δεν έχει οριστεί)\r
\r
settings-cf-desc = Προαιρετικά: πάρτε το δικό σας κλειδί από το CurseForge for Studios, ή αποκτήστε ένα μέσω του Freesm Launcher αν προτιμάτε. Χρησιμοποιείται από το πρόγραμμα περιήγησης των mod CurseForge εντός εφαρμογής και για αυτόματη λήψη mods από εισαγόμενα πακέτα CurseForge, αποθηκεύονται τοπικά και δεν ομαδοποιούνται ποτέ.\r
\r
settings-cf-enabled = Ενεργοποίηση ενσωμάτωσης CurseForge\r
\r
settings-cf-enabled-hint = Απενεργοποιεί κάθε κλήση API CurseForge. Οι εισαγωγές χωρίς κλειδί και οι λήψεις Modrinth συνεχίζουν να λειτουργούν.\r
\r
settings-cf-get-key = Αποκτήστε το κλειδί API του CurseForge στο console.curseforge.com\r
\r
settings-cf-placeholder-saved = •••••••••••• (αποθηκευμένο - επικολλήστε ένα νέο κλειδί για αντικατάσταση)\r
\r
settings-cf-placeholder = Επικολλήστε το CurseForge API κλειδί σας\r
\r
settings-cf-save-title = Αποθήκευση του κλειδιού API CurseForge (κενό καθαρίζει)\r
\r
settings-cf-saved = Τα εισαγόμενα πακέτα CurseForge θα επιλύσουν τις λήψεις των mod τους.\r
\r
settings-cf-cleared = Καθαρισμένη. Η ροή μηδενικού κλειδιού (Modrinth core mods + χειροκίνητη εισαγωγή) παραμένει ενεργή.\r
\r
settings-a11y-title = Προσβασιμότητα\r
\r
settings-a11y-desc = Βοηθητικά προφίλ που προσαρμόζουν προτάσεις, εγκαθιστά και προ-εκκίνηση ρύθμιση για τους χρήστες ανάγνωσης οθόνης και λεζάντα.\r
\r
settings-blind-title = Τυφλή Λειτουργία\r
\r
settings-blind-desc = Οθόνη ανάγνωσης & ήχου πλοήγησης. Προτείνει Minecraft Access και spatial-audio mods στο Fabric. Το ύφασμα συνιστάται έντονα πάνω από τη Vanilla ή το Horizon.\r
\r
settings-blind-aria = Τυφλή λειτουργία (οθόνη ανάγνωσης και ήχου πλοήγησης): προτείνει Minecraft πρόσβαση στο ύφασμα και συνιστά Ύφασμα πάνω από Βανίλια ή Horizon\r
\r
settings-blind-toggle = Εναλλαγή Λειτουργίας Τυφλών\r
\r
settings-deaf-title = Λειτουργία Κωφών\r
\r
settings-deaf-desc = Κλειστές λεζάντες & οπτικές ηχητικές κύσεις. Εξαναγκασμός εμφάνισηςΥπότιτλοι:true in options.txt πριν από κάθε εκκίνηση και προτείνει λειτουργίες οπτικού ήχου.\r
\r
settings-deaf-aria = Λειτουργία Κωφών (κλειστές λεζάντες και οπτικό ήχο cues): επιβάλλει showSubtitles true in options.txt πριν από την έναρξη και προτείνει οπτικός-ήχο Mods Ύφασμα\r
\r
settings-deaf-toggle = Εναλλαγή Λειτουργίας Κωφών\r
\r
settings-a11y-status = Η λειτουργία «Blind Mode» είναι { $blind }. Η λειτουργία «Deaf Mode» είναι { $deaf }.\r
\r
settings-about-title = Σχετικά Με & Ενημερώσεις\r
\r
settings-about-desc = Δημιουργία πληροφοριών και συνδέσμων έργου.\r
\r
settings-about-version = TwilightMC { $version }\r
\r
settings-about-channel = Βήτα\r
\r
settings-github = GitHub repository\r
\r
settings-releases = Εκδόσεις (σταθερές κατασκευές)\r
\r
settings-report = Αναφορά προβλήματος\r
\r
settings-kofi = Υποστήριξη στο Ko-fi\r
\r
settings-about-footer = Ένας ανοιχτού κώδικα εκτοξευτής του Minecraft. Η Vanilla, το Fabric και η παπλωμένη σήμερα, περισσότεροι φορτωτές προσγειώνονται σε μετέπειτα ορόσημα.\r
\r
## Edit instance\r
\r
edit-sections-aria = Ενότητες εμφάνισης\r
\r
edit-back = Πίσω στην Αρχική\r
\r
edit-components = Στοιχεία Έκδοσης\r
\r
edit-mods = Mods\r
\r
edit-screenshots = Οθόνες\r
\r
edit-logs = Καταγραφή\r
\r
edit-settings = Ρυθμίσεις\r
\r
edit-components-title = Στοιχεία Έκδοσης\r
\r
edit-components-desc = Η έκδοση στοιβάζει αυτό το παράδειγμα ξεκινά.\r
\r
edit-components-mc = Minecraft { $version }\r
\r
edit-components-loader = Φορτωτής: { $loader }\r
\r
edit-components-last = Τελευταία αναπαραγωγή: { $date}\r
\r
edit-components-never = ποτέ\r
\r
edit-components-future = Η εναλλαγή στοιχείων έκδοσης (up/downgrade με εξέλιξη) προσγειώνεται σε μεταγενέστερο ορόσημο.\r
\r
edit-mods-desc = Κάθε .jar στο φάκελο mods αυτής της περίπτωσης; toggling τον μετονομάζει στη θέση του.\r
\r
edit-mods-installed = Εγκατεστημένο ({ $count })\r
\r
edit-filter-mods = Φίλτρο εγκατεστημένων mods…\r
\r
edit-get-more-mods-title = Περιήγηση και εγκατάσταση mods κατευθείαν από Modrinth\r
\r
edit-get-more-mods = Λήψη Περισσότερων Mods\r
\r
edit-enable = Ενεργοποίηση\r
\r
edit-disable = Απενεργοποίηση\r
\r
edit-delete-mod = Διαγραφή { $name }\r
\r
edit-mods-loading = Φόρτωση mods…\r
\r
edit-mods-empty = Δεν έχουν εγκατασταθεί mods — χρήση Add Mod για να επιλέξετε .jar αρχεία, ή Get More Mods.\r
\r
edit-add-mod = Add Mod\r
\r
edit-open-mods = Άνοιγμα Φακέλου Mods\r
\r
edit-open-mods-title = Ανοίγει το φάκελο των στιγμιότυπων mods\r
\r
edit-worlds = Κόσμοι\r
\r
edit-worlds-title = Κόσμοι\r
\r
edit-worlds-desc = Οι κόσμοι ενός παίκτη στο minecraft/saves. Τα αντίγραφα ασφαλείας είναι αρχεία zip στο φάκελο αντιγράφων ασφαλείας.\r
\r
worlds-installed = Κόσμοι ({ $count })\r
\r
worlds-launch = Αναπαραγωγή\r
\r
worlds-launch-title = Ξεκινά το παιχνίδι απευθείας στο { $name }\r
\r
worlds-backup = Αντίγραφα Ασφαλείας\r
\r
worlds-backup-title = Μεταφέρει { $name } στον φάκελο «backups»\r
\r
worlds-backup-done = Δημιουργία αντιγράφου ασφαλείας { $name } → { $path }\r
\r
worlds-loading = Φόρτωση κόσμων…\r
\r
worlds-empty = Κανένας κόσμος ακόμα - δημιούργησε έναν στο παιχνίδι και εμφανίζεται εδώ.\r
\r
worlds-backups = Αντίγραφα ασφαλείας ({ $count })\r
\r
worlds-backups-empty = Δεν υπάρχουν αντίγραφα ασφαλείας ακόμα - χρησιμοποιήστε Αντίγραφο Ασφαλείας για να zip έναν κόσμο.\r
\r
worlds-open-backups = Άνοιγμα Φακέλου Αντιγράφων Ασφαλείας\r
\r
worlds-open-backups-title = Ανοίγει το φάκελο αντιγράφων ασφαλείας της υπόθεσης\r
\r
worlds-restore-title = Επαναφέρει τον κόσμο μέσα στο { $name } πίσω στο φάκελο αποθηκεύει\r
\r
worlds-restore-confirm-title = Επαναφορά αυτού του αντιγράφου?\r
\r
worlds-restore-confirm = Η επαναφορά του κόσμου μέσα στο { $name } αντικαθιστά τον τρέχοντα φάκελο κόσμου με το ίδιο όνομα. Το παιχνίδι δεν πρέπει να εκτελείται.\r
\r
worlds-restore-done = Αποκαταστάθηκε ο κόσμος από το { $name }.\r
\r
edit-resourcepacks = Πακέτα Πόρων\r
\r
edit-resourcepacks-title = Πακέτα Πόρων\r
\r
edit-resourcepacks-desc = Πακέτο αρχειοθηκών σε minecraft/resourcepacks, το νεότερο πρώτο.\r
\r
edit-shaderpacks = Πακέτα Σκίασης\r
\r
edit-shaderpacks-title = Πακέτα Σκίασης\r
\r
edit-shaderpacks-desc = Αρχεία σκίασης σε minecraft/shaderpacks, νεότερα πρώτα.\r
\r
packs-installed = Εγκατεστημένο ({ $count })\r
\r
packs-loading = Φόρτωση πακέτων…\r
\r
packs-empty = Κανένα πακέτο ακόμα - κατεβάστε ένα από Modrinth ή εισαγάγετε ένα .zip.\r
\r
packs-browse-packs = Περιήγηση στα πακέτα πόρων σε Modrinth\r
\r
packs-browse-shaders = Αναζήτηση πακέτων Shader στο Modrinth\r
\r
packs-browse-title = Αναζητήσεις Modrinth για πακέτα συμβατά με αυτό το build\r
\r
packs-add = Εισαγωγή .zip…\r
\r
packs-add-title = Επιλογή αρχείων πακέτου για εισαγωγή\r
\r
packs-open-packs = Άνοιγμα Φακέλου Πακέτων Πόρων\r
\r
packs-open-packs-title = Ανοίγει το φάκελο resourcepacks\r
\r
packs-open-shaders = Άνοιγμα Φακέλου Πακέτων Shader\r
\r
packs-open-shaders-title = Ανοίγει το φάκελο shaderpacks\r
\r
packs-download = Λήψη\r
\r
packs-download-title = Κατεβάζει το επιλεγμένο πακέτο στο φάκελο πακέτων\r
\r
packs-downloaded = Λήψη από { $name }.\r
\r
packs-delete-confirm-title = Διαγραφή αυτού του πακέτου?\r
\r
packs-delete-confirm = Διαγράφει οριστικά το αρχείο { $name } από το φάκελο «packs».\r
\r
packs-fonts-confirm-title = Το πακέτο πόρων περιέχει γραμματοσειρές\r
\r
packs-fonts-confirm =\r
    { $name } contains { $count } { $count ->\r
        [one] font file\r
       *[other] font files\r
    }: { $fonts }.\r
    \r
    \r
    \r
    Minecraft 1.20.5 and newer can execute code from a malicious .ttf font in a resource pack (Minecraft2Shell). Only import packs you trust.\r
\r
packs-fonts-confirm-action = Εισαγωγή ούτως ή άλλως\r
\r
packs-fonts-cancelled = Η εισαγωγή ακυρώθηκε: Το { $name } περιέχει γραμματοσειρές και δεν αντιγράφηκε.\r
\r
screenshots-copy-image = Αντιγραφή Εικόνας\r
\r
screenshots-copy-path = Αντιγραφή Διαδρομής\r
\r
screenshots-copied-image = Η εικόνα αντιγράφηκε στο πρόχειρο.\r
\r
screenshots-copied-path = Η διαδρομή αντιγράφηκε στο πρόχειρο.\r
\r
screenshots-open-folder = Άνοιγμα Φακέλου\r
\r
screenshots-copy-image-error = Το στιγμιότυπο οθόνης δεν έχει φορτωθεί ακόμα.\r
\r
screenshots-preview-unavailable = Μη διαθέσιμη προεπισκόπηση\r
\r
logs-copy-log = Αντιγραφή Καταγραφής\r
\r
logs-copied-log = Η καταγραφή αντιγράφηκε στο πρόχειρο.\r
\r
logs-empty-content = (κενό αρχείο καταγραφής)\r
\r
logs-select-hint = Επιλέξτε ένα αρχείο καταγραφής ή μια αναφορά κατάρρευσης για να δείτε τα περιεχόμενά του.\r
\r
screenshots-delete-confirm-title = Διαγραφή αυτού του στιγμιότυπου?\r
\r
screenshots-delete-confirm = Διαγράφει οριστικά το { $name } από το φάκελο «screenshots».\r
\r
screenshots-deleted = Το στιγμιότυπο διαγράφηκε.\r
\r
edit-screenshots-title = Οθόνες\r
\r
edit-screenshots-desc = Κάθε PNG στο minecraft/screenshots, το νεότερο πρώτο.\r
\r
edit-screenshots-loading = Φόρτωση στιγμιότυπων…\r
\r
edit-screenshots-empty = Δεν υπάρχουν ακόμα στιγμιότυπα οθόνης - πατήστε F2 στο παιχνίδι για να συλλάβετε.\r
\r
edit-open-screenshots = Άνοιγμα Φακέλου Στιγμιότυπων\r
\r
edit-open-screenshots-title = Ανοίγει το φάκελο στιγμιοτύπων οθόνης\r
\r
edit-logs-title = Καταγραφή\r
\r
edit-logs-desc = Σύνδεση αρχείων στο minecraft/logs, νεότερο πρώτα. Η έξοδος του παιχνιδιού εμφανίζεται στο συρτάρι της κονσόλας.\r
\r
edit-logs-loading = Φόρτωση αρχείων καταγραφής…\r
\r
edit-logs-empty = Κανένα αρχείο καταγραφής ακόμα - τα αρχεία καταγραφής εμφανίζονται μετά την πρώτη εκκίνηση.\r
\r
edit-open-log-title = Ανοίγει αυτό το αρχείο καταγραφής\r
\r
edit-open-console = Άνοιγμα κονσόλας\r
\r
edit-open-logs = Άνοιγμα Φακέλου Καταγραφής\r
\r
edit-open-logs-title = Ανοίγει το φάκελο καταγραφής\r
\r
edit-open-crash-reports = Αναφορές Κατάρρευσης\r
\r
edit-open-crash-reports-title = Άνοιγμα του φακέλου αναφορών κατάρρευσης\r
\r
edit-settings-title = Ρυθμίσεις Παρουσίας\r
\r
edit-settings-desc = Διάταξη στο δίσκο αυτής της διόρθωσης.\r
\r
edit-name = Όνομα εμφάνισης\r
\r
edit-name-desc = Το εμφανιζόμενο όνομα σε όλο το πλέγμα και τον πίνακα περιεχομένου; το αναγνωριστικό φακέλου παραμένει τοποθετημένο.\r
\r
edit-game-folder = Φάκελος παιχνιδιού: { $path}\r
\r
edit-mods-folder = Φάκελος Mods: { $path }\r
\r
edit-icon-title = Εικονίδιο εμφάνισης\r
\r
edit-icon-desc = Επιλέξτε ένα ομαδοποιημένο εικονίδιο εκκίνησης, ένα Twemoji, ή μια προσαρμοσμένη εικόνα.\r
\r
edit-change-icon = Αλλαγή εικονιδίου…\r
\r
edit-export-title = Εξαγωγή\r
\r
edit-export-desc = Ένα .zip κρατά κάθε αρχείο verbatim. A . wpack είναι ένα πακέτο 7z mods, ρυθμίσεις, πόρο και shader πακέτα - τα αρχεία καταγραφής, αναφορές κατάρρευσης και τα εγγενή παραλείπονται.\r
\r
edit-export-zip = Εξαγωγή .zip\r
\r
edit-export-twpack = Export .twpack\r
\r
edit-cleanroom-title = Προειδοποίηση (Για Προχωρημένους Χρήστες)\r
\r
edit-cleanroom-body = CleanroomMC τρέχει 1.12.2 σε σύγχρονη Java (21+). ΜΗΝ το χρησιμοποιείτε, εκτός αν καταλάβετε πώς λειτουργεί - είναι επιρρεπές σε συντριβές και μόνο ένα περιορισμένο υποσύνολο των Forge mods το υποστηρίζουν.\r
\r
edit-future = Μετονομασία, εναλλαγή φορτωτή και ανά περίπτωση java υπερισχύει προσγειώνεται σε μεταγενέστερο ορόσημο· χρησιμοποιήστε τον πίνακα περιβάλλοντος για ομάδες και αντίγραφα.\r
\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] is\r
       *[other] are\r
    } not installed yet — recommended for your accessibility profile. Required dependencies (e.g. Fabric API) install automatically.\r
\r
edit-assist-install = Εγκατάσταση Προτεινόμενων Λειτουργιών Προσβασιμότητας\r
\r
edit-assist-installing = Εγκατάσταση…\r
\r
edit-assist-installed = Εγκατεστημένα mods προσβασιμότητας.\r
\r
## New instance wizard\r
\r
wizard-type-releases = Εκδόσεις\r
\r
wizard-type-snapshots = Στιγμιότυπα\r
\r
wizard-type-betas = Betas\r
\r
wizard-type-alphas = Alphas\r
\r
wizard-type-experiments = Πειράματα\r
\r
wizard-loader-none = Κανένα\r
\r
wizard-choose-icon = Επιλέξτε ένα εικονίδιο στιγμιοτύπου\r
\r
wizard-change = Αλλαγή\r
\r
wizard-icon = Εικονίδιο\r
\r
wizard-instance-name-version = Όνομα παρουσίας ({ $version })\r
\r
wizard-instance-name = Όνομα εμφάνισης\r
\r
wizard-group = Ομάδα\r
\r
wizard-no-group = Καμία ομάδα\r
\r
wizard-loading-versions = Φόρτωση λίστας εκδόσεων…\r
\r
wizard-retry = Επανάληψη\r
\r
wizard-type-release = Κυκλοφορία\r
\r
wizard-type-snapshot = Snapshot\r
\r
wizard-type-beta = Βήτα\r
\r
wizard-type-alpha = Άλφα\r
\r
wizard-type-experiment = Πείραμα\r
\r
wizard-version = Έκδοση\r
\r
wizard-released = Κυκλοφόρησε\r
\r
wizard-type = Τύπος\r
\r
wizard-latest = τελευταία\r
\r
wizard-no-versions = Καμία έκδοση δεν ταιριάζει με αυτό το φίλτρο.\r
\r
wizard-search = Αναζήτηση εκδόσεων…\r
\r
wizard-shown = { $count } εμφανίζεται\r
\r
wizard-types = Τύποι\r
\r
wizard-mod-loader = Mod loader\r
\r
wizard-unsupported = Αυτός ο φορτωτής mod δεν υποστηρίζεται ακόμα.\r
\r
wizard-no-loader = Δεν έχει επιλεγεί φορτωτής mod\r
\r
wizard-horizon-note = Μητρική μηχανή Rust: εγκαινιάζει κόσμους βανίλιας χωρίς Java, χρησιμοποιώντας το επαληθευμένο κατάστημα περιουσιακών στοιχείων. Ορίστε τη δυαδική διαδρομή του Horizon στις Ρυθμίσεις> Μηχανή Horizon πριν από την πρώτη εκκίνηση.\r
\r
wizard-cleanroom-title = Προειδοποίηση (Για Προχωρημένους Χρήστες)\r
\r
wizard-cleanroom-body = CleanroomMC τρέχει 1.12.2 σε σύγχρονη Java (21+). ΜΗΝ το χρησιμοποιείτε, εκτός αν καταλάβετε πώς λειτουργεί - είναι επιρρεπές σε συντριβές και μόνο ένα περιορισμένο υποσύνολο των Forge mods το υποστηρίζουν.\r
\r
wizard-cleanroom-version = Ο καθαρισμός δωματίου τρέχει μόνο το Minecraft 1.12.2 - επιλέξτε αυτή την έκδοση για να συνεχίσετε.\r
\r
wizard-legacy-warning = Το Legacy Fabric προορίζεται για το Minecraft { $version } και παλαιότερες εκδόσεις· οι νεότερες εκδόσεις θα πρέπει να χρησιμοποιούν το κανονικό Fabric.\r
\r
wizard-legacy-recommended = Το Minecraft { $version } είναι προγενέστερο του σύγχρονου Fabric — ως φορτωτής συνιστάται το Legacy Fabric.\r
\r
wizard-blind-notice = Blind Mode Notice: Ο ενσωματωμένος Αφηγητής της Vanilla Minecraft δεν διαθέτει 3D πλοήγηση και επιθεώρηση μπλοκ. Σας συνιστούμε να επιλέξετε Ύφασμα ή Παπλώματα με την Πρόσβαση του Minecraft.\r
\r
wizard-a11y-mods = Mods προσβασιμότητας\r
\r
wizard-a11y-installed = Εγκαταστάθηκε αμέσως μετά τη δημιουργία της διεργασίας.\r
\r
wizard-a11y-qfapi = Οι εξαρτήσεις επιλύονται μέσω του QFAPI.\r
\r
wizard-loader-version = Έκδοση φόρτωσης\r
\r
wizard-loading-builds = Φόρτωση κατασκευών…\r
\r
wizard-build-placeholder = έκδοση (κενό = τελευταίο σταθερό)\r
\r
wizard-build-unavailable = Μη διαθέσιμη λίστα έκδοσης - πληκτρολογήστε μια έκδοση.\r
\r
wizard-latest-stable = Τελευταία σταθερή\r
\r
wizard-unstable = (ασταθής)\r
\r
wizard-help = Βοήθεια\r
\r
wizard-help-title = Ανοίγει το έργο README\r
\r
wizard-selected = Επιλεγμένα Minecraft { $version }\r
\r
wizard-pick = Διαλέξτε μια έκδοση για να συνεχίσετε\r
\r
wizard-create-title = Δημιουργήστε την παρουσία\r
\r
wizard-creating = Δημιουργία…\r
\r
wizard-warning-icon = Δημιουργήθηκε η παρουσία, αλλά δεν ήταν δυνατή η εφαρμογή του εικονιδίου: { $error }\r
\r
wizard-warning-group = Δημιουργήθηκε η παρουσία, αλλά δεν ήταν δυνατή η ρύθμιση της ομάδας: { $error }\r
\r
wizard-warning-group-append = Δεν ήταν δυνατή η ρύθμιση της ομάδας: { $error }\r
\r
wizard-warning-mod = Δημιουργήθηκε η παρουσία, αλλά δεν ήταν δυνατή η εγκατάσταση του { $mod }: { $error }\r
\r
wizard-warning-mod-append = { $mod } δεν ήταν δυνατή η εγκατάστασή του: { $error }\r
\r
wizard-platforms-aria = Πηγές εμφάνισης\r
\r
wizard-custom = Προσαρμοσμένο\r
\r
wizard-import = Εισαγωγή\r
\r
wizard-import-title = Εισαγωγή αρχειοθήκης στιγμιότυπου\r
\r
wizard-import-filter = Αρχειοθετημένα αρχεία\r
\r
wizard-import-note = Επιθεωρήστε ένα Prism/MultiMC ή CurseForge .zip, ή ένα .mrpack / .twpack, στη συνέχεια, επιλέξτε το όνομα και την ομάδα.\r
\r
wizard-import-url = Αρχειοθέτηση διαδρομής ή URL\r
\r
wizard-import-inspect = Επιθεώρηση\r
\r
wizard-import-inspecting = Εξέταση του ιστότοπου…\r
\r
wizard-import-browse = Περιηγηθείτε στο…\r
\r
wizard-import-source-required = Επιλέξτε πρώτα ένα αρχείο ή επικολλήστε ένα URL.\r
\r
wizard-import-preview-hint = Επιθεωρήστε ένα αρχείο για προεπισκόπηση της μορφής, της έκδοσης Minecraft και του φορτωτή mod.\r
\r
wizard-import-format-prism = Πρίσμα / MultiMC\r
\r
wizard-import-format-curseforge = CurseForge\r
\r
wizard-import-format-modrinth = Modrinth\r
\r
wizard-import-format-twpack = TwilightPack\r
\r
wizard-import-loader-none = Vanilla\r
\r
wizard-import-loader-fabric = Ύφασμα\r
\r
wizard-import-loader-quilt = Παπλώστρα\r
\r
wizard-import-loader-forge = Σφυρί\r
\r
wizard-import-loader-neoforge = NeoForge\r
\r
wizard-import-loader-legacyfabric = Κλασικό Ύφασμα\r
\r
wizard-import-loader-cleanroom = Καθαρισμός\r
\r
wizard-import-loader-horizon = Ορίζοντας\r
\r
wizard-import-entries = { $count } αρχεία\r
\r
wizard-import-overrides = { $count } αντικαθιστά\r
\r
wizard-import-missing-title = Mods που χρειάζονται μια μη αυτόματη λήψη\r
\r
wizard-import-missing-hint = Κανένα κλειδί API CurseForge δεν έχει ρυθμιστεί, ή ο συγγραφέας αποκλείει τις λήψεις τρίτων μερών. Ανοίξτε κάθε έργο στο πρόγραμμα περιήγησής σας και τοποθετήστε τα βάζα στο φάκελο mods της περίπτωσης.\r
\r
wizard-import-open-mod = Άνοιγμα έργου { $id }\r
\r
wizard-import-required = απαιτείται\r
\r
wizard-import-success = Εισήχθη το «{ $name }».\r
\r
wizard-import-missing-status = { $count } Τα mod(s) πρέπει ακόμα να κατεβαστούν χειροκίνητα.\r
\r
wizard-import-finish = Ολοκλήρωση\r
\r
wizard-import-install = Εισαγωγή παρουσίας\r
\r
wizard-import-installing = Εισαγωγή…\r
\r
wizard-coming-soon = Έρχεται σύντομα\r
\r
wizard-soon = Σύντομα\r
\r
wizard-refresh = Ανανέωση\r
\r
wizard-refresh-versions-title = Επαναφόρτωση της λίστας έκδοσης του Minecraft\r
\r
wizard-refresh-loaders-title = Επαναφόρτωση των κατασκευών του φορτωτή mod\r
\r
wizard-loader-none-label = Κανένα\r
\r
wizard-loader-neoforge = NeoForge\r
\r
wizard-loader-horizon = Ορίζοντας (Rust)\r
\r
wizard-unsupported-short = μη υποστηριζόμενο\r
\r
assist-minecraft-access-hint = Πυρήνας: οθόνη ανάγνωσης & 3D χωρική πλοήγηση\r
\r
assist-sound-physics-hint = Προαιρετικό: χωρική ακουστική & κατευθυντική ηχώ\r
\r
assist-echosight-hint = Κατευθυντικό ραντάρ ήχου & υπότιτλοι προτεραιότητας\r
\r
assist-subtitles-hint = Δείκτες κατεύθυνσης υποτίτλων στον κόσμο\r
\r
assist-visible-sound-hint = Στιγμιότυπα ήχου στο μπλοκ/οντότητας\r
\r
assist-soundsight-hint = Οπτικός δακτύλιος κινδύνου & ενισχυμένοι υπότιτλοι\r
\r
## Modrinth browser\r
\r
modrinth-title = Περιήγηση & Λήψη Mods\r
\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader }\r
\r
modrinth-categories = Κατηγορίες\r
\r
modrinth-sort = Ταξινόμηση\r
\r
modrinth-sort-relevance = Συνάφεια\r
\r
modrinth-sort-downloads = Τα περισσότερα κατεβασμένα\r
\r
modrinth-sort-updated = Πρόσφατα ενημερώθηκαν\r
\r
modrinth-sort-newest = Νεότερα\r
\r
modrinth-search = Αναζήτηση modrinth mods…\r
\r
browser-search-modrinth-mod = Αναζήτηση modrinth mods…\r
\r
browser-search-modrinth-resourcepack = Αναζήτηση πακέτων πόρων Modrinth…\r
\r
browser-search-modrinth-shader = Αναζήτηση σκιών Modrinth…\r
\r
browser-search-curseforge-mod = Αναζήτηση στα mods CurseForge…\r
\r
browser-search-curseforge-resourcepack = Αναζήτηση πακέτων πόρων CurseForge…\r
\r
browser-search-curseforge-shader = Αναζήτηση shaders στο CurseForge…\r
\r
modrinth-searching = Αναζήτηση Modrinth…\r
\r
modrinth-type-to-search = Πληκτρολογήστε για αναζήτηση.\r
\r
modrinth-no-results = Δεν υπάρχουν mods για το MC { $version }{ $loader } που να ταιριάζουν με το “{ $query }”.\r
\r
modrinth-installed = εγκαταστάθηκε\r
\r
modrinth-queued = στην ουρά\r
\r
modrinth-by = από { $author } · { $downloads } λήψεις\r
\r
modrinth-by-author = από { $author }\r
\r
modrinth-download-count = { $downloads } λήψεις\r
\r
modrinth-unknown-author = άγνωστο\r
\r
modrinth-select = Επιλέξτε ένα mod για να το επιθεωρήσετε.\r
\r
modrinth-version = Έκδοση\r
\r
modrinth-loading-versions = Φόρτωση εκδόσεων…\r
\r
modrinth-latest = Τελευταία ({ $version })\r
\r
modrinth-latest-compatible = Τελευταία συμβατή\r
\r
modrinth-no-mods = Δεν επιλέχθηκαν mods\r
\r
modrinth-selected =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } επιλέχθηκε\r
\r
modrinth-clear = Εκκαθάριση\r
\r
modrinth-review = Ελέγξτε και επιβεβαιώστε…\r
\r
modrinth-review-title = Σταδιώνει κάθε κατάσταση στην ουρά συν τις απαιτούμενες εξαρτήσεις του για επιβεβαίωση\r
\r
modrinth-filters = Φίλτρα\r
\r
modrinth-selected-version = Επιλεγμένη έκδοση\r
\r
modrinth-select-for-download = Επιλέξτε για λήψη\r
\r
modrinth-remove-from-queue = Αφαίρεση από την ουρά\r
\r
curseforge-key-required = Η αναζήτηση CurseForge χρειάζεται το προσωπικό σας κλειδί API.\r
\r
curseforge-key-hint = Προσθέστε το στις Ρυθμίσεις → API Keys, ή εγκαταστήστε mods με μη αυτόματο τρόπο: κατεβάστε το .jar στο πρόγραμμα περιήγησής σας, στη συνέχεια χρησιμοποιήστε Προσθήκη στην καρτέλα Mods.\r
\r
curseforge-install = Εγκατάσταση\r
\r
curseforge-installed = Εγκαταστάθηκε το { $name }.\r
\r
curseforge-imported = Εισήγαγα το { $name } στο φάκελο mods.\r
\r
curseforge-blocked = Αποκλεισμένη λήψη\r
\r
curseforge-fallback-title = Απαιτείται μη αυτόματη λήψη\r
\r
curseforge-fallback-desc = Το { $name } έχει αποκλειστεί για άμεση διανομή, οπότε το πρόγραμμα εκκίνησης δεν μπορεί να το κατεβάσει. Ανοίξτε το στον περιηγητή σας για να το κατεβάσετε και, στη συνέχεια, εισαγάγετε το αρχείο .jar που κατεβάσατε.\r
\r
curseforge-open-browser = Άνοιγμα σε περιηγητή\r
\r
curseforge-import-jar = Εισαγωγή Ληφθέντων .jar…\r
\r
modrinth-category-optimization = Βελτιστοποίηση\r
\r
modrinth-category-utility = Εργαλείο\r
\r
modrinth-category-library = Βιβλιοθήκη\r
\r
modrinth-category-worldgen = Γενιά κόσμου\r
\r
modrinth-category-accessibility = Προσβασιμότητα\r
\r
modrinth-category-technology = Τεχνολογία\r
\r
modrinth-category-adventure = Περιπέτεια\r
\r
modrinth-category-decoration = Διακόσμηση\r
\r
modrinth-category-mobs = Κινητά\r
\r
modrinth-category-equipment = Εξοπλισμός\r
\r
modrinth-category-food = Φαγητό\r
\r
modrinth-category-storage = Αποθήκευση\r
\r
modrinth-category-transportation = Μεταφορές\r
\r
modrinth-category-game-mechanics = Μηχανικοί παιχνιδιών\r
\r
## Mod download review\r
\r
review-title = Επιβεβαίωση λήψης\r
\r
review-desc = Πρόκειται να κατεβάσετε τα ακόλουθα mods - μόνο οι σειρές με έναν έλεγχο θα κατέβουν.\r
\r
review-resolving = Επίλυση των mods και των εξαρτήσεών τους…\r
\r
review-mod = Mod\r
\r
review-version = Έκδοση\r
\r
review-file = Αρχείο\r
\r
review-source = Πηγή\r
\r
review-size = Μέγεθος\r
\r
review-required-by = απαιτείται από { $mods }\r
\r
review-already-installed = ήδη εγκατεστημένο\r
\r
review-selection = η επιλογή σας\r
\r
review-advisory = Παραλείφθηκε: { $note }\r
\r
review-empty = Η ουρά είναι κενή.\r
\r
review-downloading =\r
    Κατέβασμα { $count } { $count ->\r
        [one] αρχείο\r
       *[other] αρχεία\r
    }…\r
\r
review-will-download = Θα γίνει λήψη { $selected } από τις { $total } σειρές\r
\r
review-back = Πίσω\r
\r
review-confirm = Επιβεβαίωση & Λήψη\r
\r
review-confirm-button = Λήψη…\r
\r
review-confirm-title = Κάνει λήψη κάθε ελεγχόμενο αρχείο (SHA-1 επαληθεύεται) στο φάκελο mods αυτής της περίπτωσης\r
\r
review-downloaded =\r
    Downloaded { $count } { $count ->\r
        [one] mod file\r
       *[other] mod files\r
    }.\r
\r
review-download-failed = Η λήψη απέτυχε: { $error }\r
\r
## Pack install modals\r
\r
install-title = Install Modpack\r
\r
install-reading = Πακέτο ανάγνωσης…\r
\r
install-instance-name = Όνομα εμφάνισης\r
\r
install-busy = Εγκατάσταση…\r
\r
install-confirm = Install Modpack\r
\r
install-title-attr = Σταδιακά τις λήψεις του πακέτου και υπερισχύει σε μια νέα παρουσία\r
\r
install-files = { $count } αρχεία\r
\r
install-downloaded-title = { $downloads } κατεβάστηκε, { $overrides } εξαγράφηκαν οι αντικαταστάσεις\r
\r
install-vanilla = Vanilla\r
\r
install-latest-stable = (τελευταίο σταθερό)\r
\r
twpack-title = Import .twpack\r
\r
twpack-reading = Πακέτο ανάγνωσης…\r
\r
twpack-desc = Το πακέτο στέλνει mods, ρυθμίσεις, πακέτα πόρων και πακέτα shader - ποτέ αρχεία καταγραφής, αναφορές κατάρρευσης ή natives. Κάθε διαδρομή αρχειοθέτησης επικυρώνεται πριν από την εξαγωγή.\r
\r
twpack-import-busy = Εισαγωγή…\r
\r
twpack-import = Import .twpack\r
\r
twpack-import-title = Επικυρώνει κάθε διαδρομή αρχειοθήκης και στη συνέχεια εξάγει σε μια νέα παρουσία\r
\r
twpack-entries = { $count } καταχωρήσεις\r
\r
## Icon picker\r
\r
icons-title = Εικονίδιο εμφάνισης\r
\r
icons-close = Κλείσιμο\r
\r
icons-close-aria = Κλείσιμο επιλογέα εικονιδίων\r
\r
icons-sources-aria = Πηγές εικονιδίων\r
\r
icons-tab-prism = Πρίσμα / Freesm\r
\r
icons-tab-legacy = Κλασικό (Freesm 32×32)\r
\r
icons-tab-twemoji = Twemoji\r
\r
icons-tab-custom = Προσαρμοσμένη εικόνα…\r
\r
icons-choose-aria = Επιλέξτε ένα εικονίδιο στιγμιοτύπου\r
\r
icons-custom-desc = Διαλέξτε ένα PNG, JPG, SVG, WEBP ή ICO από το δίσκο. Το αρχείο αντιγράφεται στον κατάλογο περιπτώσεων, έτσι ώστε το παράδειγμα να παραμένει αυτόνομο.\r
\r
icons-copying = Αντιγραφή…\r
\r
icons-choose-file = Επιλογή αρχείου…\r
\r
## Accent picker\r
\r
accent-builtin = ενσωματωμένο\r
\r
accent-preset-title = { $name } έμφαση\r
\r
accent-preset-aria = { $name } χρώμα έμφασης\r
\r
accent-custom = Προσαρμοσμένο χρώμα έμφασης\r
\r
accent-hex = Τιμή έμφασης hex\r
\r
accent-invalid = μη έγκυρο δεκαεξαδικό\r
\r
accent-live = ζωντανή προεπισκόπηση\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = 3D προεπισκόπηση μη διαθέσιμη\r
\r
skin-outer-toggle = Εναλλαγή του εξωτερικού στρώματος καπακιού\r
\r
skin-outer = Εξωτερικό στρώμα: { $state }\r
\r
## Servers\r
\r
servers-title = Εξυπηρετητές & P2P\r
\r
servers-new = Νέος Διακομιστής\r
\r
servers-scanning = Σάρωση διακομιστών…\r
\r
servers-empty-title = Δεν υπάρχουν τοπικοί διακομιστές ακόμα\r
\r
servers-empty-body = Δημιουργήστε ένα με τον οδηγό - Vanilla, Paper, Purpur, Fabric ή το Rust-native PumpkinMC.\r
\r
server-state-running = Εκτελείται\r
\r
server-state-starting = Έναρξη\r
\r
server-state-stopping = Διακοπή\r
\r
server-state-stopped = Διακόπηκε\r
\r
server-connect = Σύνδεση Minekube\r
\r
server-tunnel-active = Ενεργή σήραγγα\r
\r
server-waiting-endpoint = Αναμονή για το τελικό σημείο…\r
\r
server-offline = Αποσυνδεδεμένος\r
\r
server-copy-share = Αντιγραφή Συνδέσμου Κοινοποίησης\r
\r
server-start-tunnel = Έναρξη για ενεργοποίηση της διοχέτευσης\r
\r
server-reinstall-connect = (Επανεγκατάσταση πρόσθετου σύνδεσης\r
\r
server-offline-notice = Ειδοποίηση Διακομιστή εκτός σύνδεσης: Με online-mode=false, ο καθένας μπορεί να συνδεθεί χρησιμοποιώντας οποιοδήποτε όνομα χρήστη ή spoof διαχειριστή UIDs.\r
\r
server-install-authme = Εγκατάσταση AuthMeReloaded (Προτείνεται για Διακομιστές χωρίς σύνδεση)\r
\r
server-graceful-stop = Χαριτωμένη Διακοπή\r
\r
server-start = Έναρξη\r
\r
server-restart = Επανεκκίνηση\r
\r
server-open-folder = Άνοιγμα Φακέλου\r
\r
server-edit-properties = Επεξεργασία Ιδιοτήτων\r
\r
server-delete = Διαγραφή\r
\r
server-no-output = Δεν υπάρχει ακόμα έξοδος - εκκινήστε το διακομιστή.\r
\r
server-console-running = εντολή κονσόλας…\r
\r
server-console-stopped = πρώτα εκκίνηση του διακομιστή\r
\r
server-props-aria = Επεξεργασία ιδιοτήτων διακομιστή\r
\r
server-props-title = server.properties — { $id }\r
\r
server-props-saved = Οι ιδιότητες αποθηκεύτηκαν - επανεκκινήστε το διακομιστή για να εφαρμόσετε.\r
\r
server-action-failed = Η ενέργεια διακομιστή απέτυχε\r
\r
server-save-failed = Η αποθήκευση απέτυχε\r
\r
server-authme-installed = AuthMeReloaded εγκατασταθεί σε plugins/.\r
\r
server-connect-installed = Το πρόσθετο Minekube Connect είναι εγκατεστημένο σε plugins/.\r
\r
server-share-copied = Η διεύθυνση κοινής χρήσης αντιγράφηκε - στείλτε την στους φίλους σας!\r
\r
server-share-copy-failed = Η αντιγραφή απέτυχε - επιλέξτε τη διεύθυνση χειροκίνητα.\r
\r
server-delete-title = Διαγραφή διακομιστή?\r
\r
server-delete-message = Αυτό αφαιρεί τον κατάλογο του διακομιστή και κάθε αρχείο μέσα του.\r
\r
server-created = Δημιουργήθηκε ο διακομιστής { $name }.\r
\r
server-orphaned-badge = Ορφανά (Τρέξιμο)\r
\r
server-kill-orphaned = Σκότωσε Ορφανή Διεργασία\r
\r
server-connect-status-disabled = Απενεργοποιημένο\r
\r
server-connect-instructions = Φίλοι ενταχθούν μέσω του διαδικτύου μέσω της διεύθυνσης κοινής χρήσης, ενώ ο διακομιστής δεν τρέχει - καμία προώθηση θύρας. Η διεύθυνση μοιάζει με yourname.connect.minekube.net.\r
\r
server-connect-enable = Ενεργοποίηση Σύνδεσης\r
\r
server-connect-disable = Απενεργοποίηση Σύνδεσης\r
\r
server-connect-install = Εγκατάσταση Πρόσθετου\r
\r
server-connect-remove = Αφαίρεση Σύνδεσης\r
\r
server-connect-enabled-toast = Minekube Connect ενεργοποιημένο - το πρόσθετο εγκαθίσταται στην επόμενη εκκίνηση του διακομιστή.\r
\r
server-connect-disabled-toast = Minekube Connect απενεργοποιημένη.\r
\r
server-connect-removed = Το πρόσθετο Minekube Connect αφαιρέθηκε.\r
# server control panel\r
\r
servers-manage = Διαχείριση\r
\r
server-tab-console = Κονσόλα\r
\r
server-tab-files = Αρχεία\r
\r
server-tab-properties = Ιδιότητες\r
\r
server-tab-startup = Startup\r
\r
server-tab-backups = Αντίγραφα Ασφαλείας\r
\r
server-tab-network = Δίκτυο\r
\r
server-metric-cpu = Επεξεργαστής\r
\r
server-metric-memory = Μνήμη\r
\r
server-metric-disk = Δίσκος\r
\r
server-metric-uptime = Χρόνος\r
\r
server-metric-state = Κατάσταση\r
\r
server-metric-disk-hint = Συνολικό μέγεθος του φακέλου διακομιστή.\r
\r
server-address-label = Διεύθυνση Διακομιστή\r
\r
server-address-copied = Η διεύθυνση διακομιστή αντιγράφηκε.\r
\r
server-copy-address = Αντιγραφή διεύθυνσης διακομιστή\r
\r
server-props-native-hint = Οι ιθαγενείς διακομιστές κρατούν τη θύρα τους στο Pumpkin.toml — μόνο θύρα εξυπηρετητή εφαρμόζεται εδώ.\r
\r
server-startup-preview = Εντολή εκκίνησης\r
\r
server-startup-memory-min = Ελάχιστη μνήμη (MiB)\r
\r
server-startup-memory-max = Μέγιστη μνήμη (MiB)\r
\r
server-startup-port = Θύρα\r
\r
server-startup-jvm-flags = Προσαρμοσμένες σημαίες JVM\r
\r
server-startup-jvm-hint = Διαχωρισμός χώρου· παρεμβάλλεται πριν από τις σημαίες μνήμης.\r
\r
server-startup-java = Java runtime\r
\r
server-startup-java-hint = Κενό επιλέγει το καλύτερο runtime αυτόματης ανίχνευσης για την έκδοση του διακομιστή.\r
\r
server-startup-eula = Αυτόματη αποδοχή του EULA\r
\r
server-startup-eula-hint = Εγγραφές eula=true κατά την εκκίνηση; off keeps acceptance pending until you edit eula.txt.\r
\r
server-startup-running-block = Σταματήστε το διακομιστή πριν την εκκίνηση του.\r
\r
server-startup-saved = Η εκκίνηση αποθηκεύτηκε - εφαρμόστηκε στην επόμενη εκκίνηση.\r
\r
server-files-name = Όνομα\r
\r
server-files-size = Μέγεθος\r
\r
server-files-modified = Τροποποιήθηκε\r
\r
server-files-new-folder = Νέος Φάκελος\r
\r
server-files-folder-name = Όνομα φακέλου\r
\r
server-files-folder-created = Δημιουργήθηκε φάκελος.\r
\r
server-files-upload = Μεταφόρτωση Αρχείων\r
\r
server-files-uploaded = { $count } αρχεία έχουν μεταφορτωθεί.\r
\r
server-files-archive = Αρχείο Επιλεγμένων\r
\r
server-files-archived = Αρχειοθετήθηκε στο { $name }\r
\r
server-files-delete-selected = Διαγραφή Επιλεγμένων\r
\r
server-files-delete-confirm = Να διαγραφούν { $count } οι επιλεγμένες καταχωρήσεις;\r
\r
server-files-deleted = { $count } διαγράφηκαν στοιχεία.\r
\r
server-files-not-editable = Μόνο οι παράμετροι κειμένου μπορούν να επεξεργαστούν εδώ — χρησιμοποιήστε Ανοιχτό Φάκελο για άλλα αρχεία.\r
\r
server-files-empty = Αυτός ο φάκελος είναι κενός.\r
\r
server-files-editor-title = Επεξεργαστής κειμένου\r
\r
server-files-unsaved = Μη αποθηκευμένες αλλαγές\r
\r
server-files-discard = Απορρίψτε\r
\r
server-files-saved = Αρχείο αποθηκεύτηκε.\r
\r
server-backups-desc = Τα αντίγραφα ασφαλείας zip του κόσμου και η ταυτότητα ρυθμίζονται στο φάκελο αντιγράφων ασφαλείας του διακομιστή.\r
\r
server-backups-create = Δημιουργία Αντιγράφου Ασφαλείας\r
\r
server-backups-created = Δημιουργήθηκε\r
\r
server-backups-created-toast = Δημιουργία αντιγράφου ασφαλείας.\r
\r
server-backups-empty = Κανένα αντίγραφο ασφαλείας ακόμα.\r
\r
server-backups-restore = Επαναφορά αντιγράφου ασφαλείας?\r
\r
server-backups-restore-confirm = Να γίνει επαναφορά του { $name } πάνω στα τρέχοντα αρχεία του διακομιστή;\r
\r
server-backups-restored = Έγινε επαναφορά αντιγράφου ασφαλείας — επανεκκίνηση του διακομιστή για να εφαρμοστεί.\r
\r
server-backups-delete-confirm = Διαγραφή { $name }?\r
\r
server-network-connect-desc = Η Minekube Connect δίνει σε αυτόν τον διακομιστή μια δημόσια διεύθυνση κοινής χρήσης. Ενεργοποιήστε την στον οδηγό δημιουργίας.\r
\r
## New server wizard\r
\r
newserver-title = Νέος Διακομιστής\r
\r
newserver-aria = Νέος διακομιστής\r
\r
newserver-step1 = Επιλέξτε το λογισμικό διακομιστή.\r
\r
newserver-checking = Έλεγχος των διαθέσιμων εκδόσεων…\r
\r
newserver-cpu = Προορισμός CPU κεντρικού υπολογιστή: { $target } — οι εγγενείς εκδόσεις αντιστοιχίζονται σε αυτόν ({ $label }).\r
\r
newserver-step2 = Διαλέξτε την έκδοση για { $software}.\r
\r
newserver-fetching = Λήψη εκδόσεων…\r
\r
newserver-step3 = Όνομα, θύρα και μνήμη.\r
\r
newserver-name = Όνομα διακομιστή\r
\r
newserver-name-placeholder = Ο Διακομιστής Μου\r
\r
newserver-port = Θύρα\r
\r
newserver-memory = Μνήμη: { $min }-{ $max } MiB\r
\r
newserver-max-below-min = Η μέγιστη μνήμη είναι κάτω από το ελάχιστο - η σημαία παραλείπεται.\r
\r
newserver-step4 = Ποιος μπορεί να φτάσει στο διακομιστή?\r
\r
newserver-local = Τοπική Μόνο\r
\r
newserver-local-desc = LAN και localhost — χωρίς σήραγγα.\r
\r
newserver-connect = Ενεργοποίηση Minekube Connect Tunnel\r
\r
newserver-connect-desc = Φίλοι ενταχθούν μέσω του διαδικτύου χωρίς port forwarding (connect.minekube.com).\r
\r
newserver-offline = Λειτουργία Χωρίς Σύνδεση (online-mode=false)\r
\r
newserver-offline-desc = Επιτρέπει τους πελάτες cracked / τρίτων κατασκευαστών. Το TwilightMC συνιστά το AuthMeReloaded για αυτούς τους διακομιστές.\r
\r
newserver-offline-warning = Ειδοποίηση Διακομιστή εκτός σύνδεσης: Με online-mode=false, ο καθένας μπορεί να συνδεθεί χρησιμοποιώντας οποιοδήποτε όνομα χρήστη ή spoof διαχειριστής UIDs. Μπορείτε να κάνετε 1 κλικ στην εγκατάσταση AuthMeReloaded από την κάρτα διακομιστή στη συνέχεια.\r
\r
newserver-create = Δημιουργία Διακομιστή\r
\r
newserver-creating = Δημιουργία…\r
\r
newserver-next-networking = Επόμενος: Δικτύωση\r
\r
newserver-next = Επόμενο\r
\r
newserver-back = Πίσω\r
\r
software-paper-note = Εξυπηρετητής Bukkit υψηλής απόδοσης\r
\r
software-purpur-note = Χάρτινο πιρούνι, μέγιστη παραμετροποίηση\r
\r
software-vanilla-note = Επίσημος διακομιστής της Mojang\r
\r
software-fabric-note = Ελαφρύς φορτωτής mod\r
\r
software-pumpkin-note = Φυσικός εξυπηρετητής πολλαπλών νημάτων\r
\r
software-velocity-note = Μοντέρνο διακομιστή μεσολάβησης (χωρίς κόσμο)\r
\r
software-forge-note = Mod loader - auto-installer\r
\r
software-neoforge-note = Φόρτωση mod, αυτόματη εγκατάσταση\r
\r
software-steel-note = Εγγενής διακομιστής, αυτόματη λήψη\r
\r
## BareBones gate\r
\r
barebones-title = Πρότυπο BareBones απαιτείται\r
\r
barebones-aria = Πρότυπο BareBones απαιτείται\r
\r
barebones-message = CleanroomMC απαιτεί το πρότυπο BareBones (Cleanroom) mods (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) για την εκκίνηση 1.12.2 με ασφάλεια.\r
\r
barebones-install = Εγκαταστήστε βασικά mods από Modrinth — δεν απαιτείται κλειδί\r
\r
barebones-install-note = Fugue, MixinBooter, ConfigAnytime για 1.12.2 (σφυρηλάτηση)\r
\r
barebones-import = Εισαγωγή Ληφθέντος .zip…\r
\r
barebones-import-note = CurseForge pack zip (manifest.json + overrides/)\r
\r
barebones-open = Άνοιγμα του προτύπου BareBones στο CurseForge\r
\r
barebones-open-note = Κατεβάστε το φερμουάρ εκεί, στη συνέχεια, εισαγάγετε το παραπάνω\r
\r
barebones-scalar = Το Scalar Legacy είναι CurseForge-μόνο: το 1-click install καλύπτει τις άλλες τρεις και η πύλη περνάει χωρίς αυτό.\r
\r
barebones-close = Κλείσιμο\r
\r
barebones-launch = Εκκίνηση 1.12.2\r
\r
barebones-installed =\r
    Εγκατεστημένο { $count } { $count ->\r
        [one] core mod\r
       *[other] core mods\r
    }: Fugue, MixinBooter, ConfigAnytime.\r
\r
barebones-scalar-note = Scalar Legacy είναι CurseForge-μόνο και παραλείφθηκε - η πύλη είναι ικανοποιημένος χωρίς αυτό. Εισαγάγετε το πλήρες BareBones zip αν το θέλετε πάρα πολύ.\r
\r
barebones-imported =\r
    Εισαγόμενο { $name } { $version }: { $count } { $count ->\r
        [one] παρακάμπτει το αρχείο\r
       *[other] τα αρχεία\r
    }.\r
\r
barebones-skipped =\r
    { $count } { $count ->\r
        [one] listed mod file was\r
       *[other] listed mod files were\r
    } not downloaded — add a CurseForge API key in Settings > API Keys to fetch them automatically.\r
\r
barebones-import-filter = Πακέτο modpack CurseForge\r
\r
barebones-import-title = Εισαγωγή ενός zip modpack CurseForge\r
\r
## Install prompts\r
\r
install-modpack-title = Install Modpack\r
\r
install-modpack-drop = Ρίξτε ένα .mrpack ή .twpack εδώ\r
\r
install-modpack-or-paste = ή επικολλήστε τη διαδρομή / URL κάτω\r
\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack: https://modrinth.com/…\r
\r
install-modpack-installing = Εγκατάσταση…\r
\r
install-modpack-install = Εγκατάσταση .mrpack\r
\r
delete-title = Διαγραφή υπόστασης\r
\r
delete-body = Να διαγραφούν το { $name } και όλα τα αρχεία παιχνιδιών του;\r
\r
delete-move-trash = Μετακίνηση στον κάδο απορριμμάτων\r
\r
delete-move-trash-title = Μετακινεί το φάκελο στο .twilight-trash δίπλα στο root των instances\r
\r
delete-permanently = Οριστική Διαγραφή\r
\r
delete-permanently-title = Καταργεί οριστικά αυτόν τον κατάλογο υποθέσεων\r
\r
prompt-rename-title = Μετονομασία παρουσίας\r
\r
prompt-rename-message = Επιλέξτε ένα νέο όνομα εμφάνισης για το { $name}.\r
\r
prompt-rename-placeholder = Όνομα εμφάνισης\r
\r
prompt-rename-confirm = Μετονομασία\r
\r
dialog-export-instance = Εξαγωγή υπόστασης\r
\r
dialog-export-twpack = Εξαγωγή στιγμιότυπου ως .twpack\r
\r
dialog-export-zip = Εξαγωγή στιγμιότυπου ως .zip\r
\r
filter-zip-archive = Αρχείο zip\r
\r
filter-twilight-pack = Πακέτο λυκόφως\r
\r
filter-images = Εικόνες\r
\r
filter-mods = Mods\r
\r
edit-add-mods-title = Προσθήκη mods\r
\r
dev-warning-banner = Μη υποστηριζόμενη / Λειτουργία Προγραμματιστή: Οι ανυπόγραφες κατασκευές για προγραμματιστές, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, και --developer-single-player δεν υποστηρίζονται και μπορεί να καταστρέψουν κόσμους ή να σπάσουν τις αποθήκες.\r
\r
dev-copy-command-unredacted = Αντιγραφή εντολής έναρξης χωρίς επεξεργασία (περιέχει tokens)\r
\r
dev-copied-command-unredacted = Αντιγράφηκε η εντολή εκκίνησης χωρίς redacted - κρατήστε την ιδιωτική.\r
\r
dev-unredacted-warning = Αυτή η εντολή περιέχει live session tokens. Αντιγράψτε την μόνο για τοπική αποσφαλμάτωση και μην την μοιράζεστε ποτέ.\r
\r
dev-provenance = Προέλευση\r
\r
settings-dev-horizon = Σημαίες προγραμματιστών του Ορίζοντα\r
\r
settings-dev-horizon-desc = Αυτές οι σημαίες επηρεάζουν το Horizon (native Rust) ξεκινά μόνο, και εγχέονται μόνο ενώ η Λειτουργία Προγραμματιστή είναι ενεργοποιημένη.\r
\r
settings-dev-horizon-offline = Ορισμός HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-from-source / unsigned)\r
\r
settings-dev-horizon-single-player = Περάστε --developer-single-player\r
\r
settings-dev-horizon-allow-unsigned = Να επιτρέπονται μη υπογεγραμμένα ή τοπικά δυαδικά αρχεία του Horizon\r
\r
settings-dev-rss = Διαδικασία εκκίνησης RSS\r
\r
settings-dev-cas-blobs = CAS blobs\r
\r
settings-dev-cas-size = CAS size\r
\r
settings-dev-last-launch = Φάσεις τελευταίας εκκίνησης\r
\r
settings-dev-phase-preflight = Preflight\r
\r
settings-dev-phase-assets = Ενεργητικό\r
\r
settings-dev-phase-natives = Συγγενής\r
\r
settings-dev-phase-spawn = Γένεση\r
\r
settings-dev-phase-total = Σύνολο\r
\r
settings-dev-ms = { $value } ms\r
\r
settings-dev-no-launch = Δεν μετρήθηκε καμία εκκίνηση ακόμα.\r
\r
settings-dev-history = Ιστορικό εκκινήσεων προγραμματιστών\r
\r
settings-dev-history-desc = Οριοθετημένο αρχείο καταγραφής προέλευσης για τις εκτοξεύσεις που γίνονται στη λειτουργία για προγραμματιστές.\r
\r
settings-dev-history-clear = Εκκαθάριση ιστορικού\r
\r
settings-dev-history-clear-confirm = Εκκαθάριση όλων των ηχογραφημένων εκκινήσεων προγραμματιστή?\r
\r
settings-dev-history-cleared = Έγινε εκκαθάριση του ιστορικού εκκίνησης για προγραμματιστές.\r
\r
settings-dev-history-empty = Κανένας προγραμματιστής δεν ξεκινά καταγραφεί.\r
\r
settings-dev-history-flags = Σημαίες\r
\r
settings-dev-config-redacted = Τα ευαίσθητα πλήκτρα και οι μάρκες αναθεωρούνται αυτόματα.\r
\r
dev-mode-tap-hint = Πατήστε { $remaining } περισσότερες φορές για να ενεργοποιήσετε τη Λειτουργία Προγραμματιστή.\r
\r
dev-mode-disabled = Λειτουργία προγραμματιστή απενεργοποιημένη.\r
\r
dev-mode-active = Λειτουργία Προγραμματιστή\r
\r
dev-mode-badge = Προγραμματιστής\r
\r
settings-dev-master = Ενεργοποίηση Λειτουργίας Προγραμματιστή Εφαρμογής\r
\r
settings-dev-master-desc = Κύριος διακόπτης για τα διαγνωστικά, τις σημαίες εντοπισμού σφαλμάτων και την προέλευση προγραμματιστών Horizon.\r
\r
about-brand-title = TwilightMC { $channel } v{ $version }\r
\r
about-workspace = Χώρος εργασίας v{ $version }\r
\r
about-host = Οικοδεσπότης { $os } / { $arch}\r
\r
about-updates-title = Ενημερώσεις\r
\r
about-updates-desc = Οι ενημερώσεις είναι πάντα η επιλογή σας: Το TwilightMC ποτέ δεν δημοσκοπεί σε ένα διακομιστή στο παρασκήνιο ή εγκαθιστά κάτι χωρίς το κλικ.\r
\r
about-updates-deferred = Ένα κουμπί "Έλεγχος για Ενημερώσεις" είναι στο προ-Beta οδικό χάρτη. Μέχρι τότε, χρησιμοποιήστε τη σελίδα κυκλοφοριών για να αναθεωρήσετε τις ετικέτες και τα checksums.\r
\r
about-update-channel = Ενημέρωση καναλιού\r
\r
about-update-check = Έλεγχος για ενημερώσεις\r
\r
about-update-checking = Checking GitHub Releases…\r
\r
about-update-current = Τρέχουσα έκδοση: { $version}\r
\r
about-update-latest = Τελευταίες νεότερες πληροφορίες { $channel }: { $tag}\r
\r
about-update-newer = Μια νεότερη έκδοση είναι διαθέσιμη.\r
\r
about-update-current-ok = Είστε ενημερωμένοι σε αυτό το κανάλι.\r
\r
about-update-open = Άνοιγμα Σελίδας Κυκλοφορίας\r
\r
about-update-notes = Σημειώσεις έκδοσης\r
\r
about-update-error = Αποτυχία ελέγχου ενημέρωσης: { $error }\r
\r
about-update-checksums = Επαλήθευση checksums.sha256 πριν από την εκτέλεση οποιασδήποτε κατεβασμένης κατασκευής.\r
\r
about-channels-title = Επισκόπηση καναλιού\r
\r
about-channel-stable = Σταθερό\r
\r
about-channel-stable-desc = Πλήρως υποστηριζόμενες εκδόσεις; διορθώσεις σφαλμάτων γης μόνο για την τελευταία Stable minor.\r
\r
about-channel-star = Αστέρι (Beta)\r
\r
about-channel-star-desc = Πλήρες χαρακτηριστικό πάγωμα από τον κλάδο βήτα· μόνο διορθώσεις σφαλμάτων και στιλβωτική γη εκεί.\r
\r
about-channel-bolide = Bolide (Alpha)\r
\r
about-channel-bolide-desc = Γρήγορα κινούμενα κτίρια προεπισκόπησης. μορφές και σημαίες μπορεί να αλλάξουν μεταξύ των εκδόσεων.\r
\r
about-channel-snapshot = Snapshot\r
\r
about-channel-snapshot-desc = Rolling build από το κύριο, που αντικαταστάθηκε σε κάθε push; ποτέ patched.\r
\r
about-ecosystem-title = & Υποστήριξη οικοσυστήματος\r
\r
about-link-issues = Αναφορά σφάλματος\r
\r
about-link-crowdin = Crowdin μεταφράσεις\r
\r
about-link-cas = twilight-cas στα crates.io\r
\r
about-link-discord = Κοινότητα του Discord\r
\r
about-support-title = Εθελοντική υποστήριξη\r
\r
about-support-desc = Το TwilightMC είναι δωρεάν, χωρίς διαφημίσεις και χωρίς τηλεμετρία: τα καλλυντικά δεν πωλούνται ποτέ.\r
\r
about-security-title = Ασφάλεια και αδειοδότηση\r
\r
about-security-desc = Τα δυαδικά αρχεία δεν έχουν υπογραφεί. Επαληθεύστε τις λήψεις κατά checksums.sha256 και αναπαράγετε τις από τις δημόσιες ροές εργασίας του GitHub πριν από την εκτέλεση.\r
\r
about-license-desc = Αδειοδότηση πολλαπλών κατηγοριών: τα κιβώτια κοινής ωφέλειας (συμπεριλαμβανομένων των twilight-cas) είναι Apache-2.0· τα κιβώτια εκκινητή και app είναι AGPL-3.0-ή-αργότερα.\r
\r
about-credits-desc = Συντελεστές: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin και Twitter Twemoji (CC-BY 4.0), χάρη στο cheryy_on_top και το mimoji για την έμπνευση προσβασιμότητας Blind/Κωφών.\r
\r
about-credits-discord = Διχόνοια Sabatank\r
\r
## Java auto-download\r
\r
settings-java-autodownload-title = Αυτόματη Λήψη Java\r
\r
settings-java-autodownload-desc = Κατεβάστε ένα επαληθευμένο JDK/JRE από επίσημους προμηθευτές στο φάκελο Java Runtime. Τα ποσά ελέγχου που δημοσιεύονται επαληθεύονται πριν από την εξαγωγή.\r
\r
java-download-major = Έκδοση Java\r
\r
java-download-action = Λήψη & Εγκατάσταση\r
\r
java-download-working = Γίνεται λήψη Java { $major}.\r
\r
java-download-done = Εγκατεστημένη Java { $major }: { $path }\r
\r
java-download-error = Η λήψη απέτυχε: { $error }\r
\r
## Launcher Home\r
\r
settings-crash-title = Ανώνυμες αναφορές κατάρρευσης\r
\r
settings-crash-desc = Απενεργοποιημένη από προεπιλογή. Τίποτα δεν συλλέγεται ή αποστέλλεται στο παρασκήνιο. Μια συντριβή ανοίγει μια προεπισκόπηση της αναθεωρημένης έκθεσης και αποφασίζετε αν θα την αντιγράψετε, θα ανοίξετε ένα θέμα ή θα την στείλετε.\r
\r
settings-crash-enabled = Ενεργοποίηση προεπισκοπήσεων αναφοράς κατάρρευσης\r
\r
settings-crash-prompt = Ερώτηση πριν από την αποστολή αναφοράς κατάρρευσης\r
\r
settings-crash-endpoint = Τελικό σημείο αναφοράς\r
\r
settings-crash-endpoint-hint = Προαιρετικό τελικό σημείο HTTPS που χρησιμοποιείται από το κουμπί Αποστολή.\r
\r
settings-crash-saved = Οι ρυθμίσεις αναφοράς κατάρρευσης αποθηκεύτηκαν.\r
\r
crash-title = Αναφορά κατάρρευσης (ανώνυμη)\r
\r
crash-warning = Ελέγξτε κάθε γραμμή παρακάτω. Τίποτα δεν αποστέλλεται εκτός αν κάνετε κλικ στην Αποστολή.\r
\r
crash-no-endpoint = Δεν έχει ρυθμιστεί τελικό σημείο - αντιγράψτε την αναφορά ή ανοίξτε ένα πρόβλημα.\r
\r
crash-disable = Να μην ερωτηθώ ξανά\r
\r
crash-copy = Αντιγραφή αναφοράς\r
\r
crash-copied = Αντιγράφηκε στο πρόχειρο.\r
\r
crash-issues = Άνοιγμα ιχνηλάτη θεμάτων\r
\r
crash-send = Αποστολή αναφοράς\r
\r
## Developer debug protocol\r
\r
crash-sending = Αποστολή…\r
\r
crash-sent = Η αναφορά στάλθηκε.\r
\r
crash-error = Αποτυχία αποστολής: { $error }\r
\r
crash-close = Κλείσιμο\r
\r
header-back-home = Πίσω στην Αρχική\r
\r
nav-back-home-title = Επιστροφή στην αρχική σελίδα\r
\r
client-oneclient-attribution = Κοινοτικό πακέτο modpack από Polyfrost • Fetched via Modrinth\r
\r
client-oneclient-attribution-polyfrost = Κοινοτικό πακέτο modpack από τον Polyfrost • Fetched from Polyfrost CDN\r
\r
client-oneclient-mc-version = Έκδοση του Minecraft\r
\r
client-oneclient-fetching = Λήψη εκδόσεων OneClient…\r
\r
client-oneclient-fetching-detail = Ανάγνωση του υπογεγραμμένου καταλόγου από το Modrinth\r
\r
client-oneclient-refresh = Ανανέωση καταλόγου OneClient\r
\r
client-oneclient-empty = Δεν υπάρχουν διαθέσιμες εκδόσεις OneClient αυτή τη στιγμή.\r
\r
client-oneclient-install = Εγκατάσταση & Εκκίνηση\r
\r
client-oneclient-installing = Εγκατάσταση…\r
\r
client-oneclient-update = Ενημέρωση & Εκτέλεση\r
\r
client-oneclient-installed = Εγκαταστάθηκε { $name }\r
\r
client-twilightmc-client-title = TwilightMC Modpack Πελάτη\r
\r
client-twilightmc-client-desc = Επίσημη σουίτα βελτιστοποίησης βανίλιας + & HUD\r
\r
client-twilightmc-client-coming-soon = Έρχεται Σύντομα\r
\r
## Accounts\r
\r
settings-wallpaper = Φόντο\r
\r
settings-wallpaper-desc = Εμφάνιση ενός φόντου πίσω από τον εκκινητή: επιλέξτε μια ομαδοποιημένη σκηνή ή χρησιμοποιήστε τη δική σας εικόνα.\r
\r
settings-wallpaper-none = Χωρίς ταπετσαρία\r
\r
settings-wallpaper-custom = Προσαρμοσμένη εικόνα\r
\r
settings-wallpaper-choose-image = Επιλογή εικόνας\r
\r
settings-wallpaper-remove = Αφαίρεση ταπετσαρίας\r
\r
settings-wallpaper-dim = Ένταση επικάλυψης\r
\r
settings-wallpaper-blur = Blur\r
\r
settings-wallpaper-preset-aurora = Aurora\r
\r
settings-wallpaper-preset-dusk = Σούρουπο\r
\r
settings-wallpaper-preset-ocean = Ωκεανός\r
\r
settings-wallpaper-preset-forest = Δάσος\r
\r
settings-emoji-pack = Πακέτο Emoji\r
\r
settings-emoji-pack-desc = Το έργο τέχνης που χρησιμοποιείται για emoji σε όλη την εκτοξευτή.\r
\r
emoji-pack-twemoji = Twemoji\r
\r
emoji-pack-hint-twemoji = Twitter artwork · the default\r
\r
emoji-pack-noto = Noto Color Emoji\r
\r
emoji-pack-hint-noto = Google artwork · επίπεδο χρώμα\r
\r
emoji-pack-fluent-3d = Ρευστό 3D\r
\r
emoji-pack-hint-fluent-3d = Microsoft artwork · γυαλιστερό 3D\r
\r
emoji-pack-fluent-color = Χρώμα Ρεύματος\r
\r
emoji-pack-hint-fluent-color = Microsoft εξώφυλλο · επίπεδο χρώμα\r
\r
emoji-pack-fluent-flat = Άκρη Επίπεδη\r
\r
emoji-pack-hint-fluent-flat = Microsoft artwork · minimal flat\r
\r
emoji-pack-fluent-high-contrast = Ρευστή Υψηλή Αντίθεση\r
\r
emoji-pack-hint-fluent-high-contrast = Microsoft artwork · έντονη αντίθεση\r
\r
cas-stats-reflinks = Σύνδεσμοι αναφοράς: { $count }\r
\r
cas-stats-hardlinks = Σταθεροί σύνδεσμοι: { $count }\r
\r
cas-stats-junctions = Διασταυρώσεις: { $count }\r
\r
cas-stats-symlinks = Συμβολικοί σύνδεσμοι: { $count }\r
\r
cas-stats-copies = Αντίγραφα: { $count }\r
\r
server-tab-overview = Επισκόπηση\r
\r
server-tab-analytics = Αναλύσεις\r
\r
server-tab-filesystem = Σύστημα Αρχείων\r
\r
server-tab-snapshots = Στιγμιότυπα\r
\r
server-tab-schedules = Χρονοδιάγραμμα\r
\r
server-tab-resources = Πόροι\r
\r
server-tab-settings = Ρυθμίσεις\r
\r
server-tab-activity = Δραστηριότητα\r
\r
server-overview-loader = Φορτωτής\r
\r
server-overview-software = Λογισμικό\r
\r
server-overview-version = Έκδοση\r
\r
server-overview-java = Java runtime\r
\r
server-overview-java-auto = Αυτόματος εντοπισμός\r
\r
server-overview-port = Θύρα\r
\r
server-overview-disk-of = του { $total}\r
\r
server-overview-recent = Τελευταία δραστηριότητα\r
\r
server-overview-no-activity = Καμία δραστηριότητα δεν έχει καταγραφεί ακόμα.\r
\r
server-analytics-desc = Ζωντανά δείγματα, ενώ ο διακομιστής τρέχει; το ιστορικό διατηρείται για αυτή τη συνεδρία.\r
\r
server-analytics-cpu = Επεξεργαστής\r
\r
server-analytics-memory = Μνήμη (MiB)\r
\r
server-analytics-disk = Δίσκος\r
\r
server-analytics-uptime = Χρόνος\r
\r
server-analytics-samples = { $count } δείγματα\r
\r
server-analytics-avg = μέση\r
\r
server-analytics-peak = κορυφή\r
\r
server-analytics-session = συνεδρία\r
\r
server-analytics-empty-title = Κανένα δείγμα ακόμα\r
\r
server-analytics-empty = Ξεκινήστε το διακομιστή για να συλλέξετε ζωντανά δείγματα CPU, μνήμης, δίσκου και uptime.\r
\r
server-snapshots-desc = Ελαφριά στιγμιότυπα 'snapshots/\` point-in-time (έκδοση, μέγεθος, timestamp, σημείωση, diff); διακριτά από τα 'backups/\`.\r
\r
server-snapshots-create = Δημιουργήστε Στιγμιότυπο\r
\r
server-snapshots-created-toast = Δημιουργήθηκε στιγμιότυπο.\r
\r
server-snapshots-empty = Δεν υπάρχουν στιγμιότυπα ακόμα.\r
\r
server-snapshots-restore = Restore snapshot?\r
\r
server-snapshots-restore-confirm = Να γίνει επαναφορά του { $name } πάνω στα τρέχοντα αρχεία του διακομιστή;\r
\r
server-snapshots-restored = Snapshot restored - επανεκκινήστε το διακομιστή για να εφαρμόσετε.\r
\r
server-snapshots-delete-confirm = Διαγραφή { $name }?\r
\r
server-schedules-desc = Επαναλαμβανόμενες εργασίες που εκτελείται ο εκκινητής ενώ εκτελείται ο διακομιστής.\r
\r
server-schedules-add = Προσθήκη Προγραμματισμού\r
\r
server-schedules-empty = Δεν υπάρχουν ακόμα προγράμματα.\r
\r
server-schedules-action = Ενέργεια\r
\r
server-schedules-command = Αποστολή εντολής κονσόλας\r
\r
server-schedules-snapshot = Δημιουργία στιγμιότυπου\r
\r
server-schedules-restart = Επανεκκίνηση διακομιστή\r
\r
server-schedules-command-label = Εντολή κονσόλας\r
\r
server-schedules-interval = Κάθε (δευτερόλεπτα)\r
\r
server-schedules-interval-hint = Ελάχιστο 10 δευτερόλεπτα.\r
\r
server-schedules-enabled = Ενεργοποιημένο\r
\r
server-schedules-run-now = Εκτέλεση Τώρα\r
\r
server-schedules-executed = Το χρονοδιάγραμμα εκτελέστηκε.\r
\r
server-schedules-created = Προσθήκη χρονοδιαγράμματος.\r
\r
server-schedules-deleted = Χρονοδιάγραμμα αφαιρέθηκε.\r
\r
server-schedules-needs-command = Εισάγετε την εντολή κονσόλας για αποστολή.\r
\r
server-schedules-never = Ποτέ\r
\r
server-schedules-on = Ενεργό\r
\r
server-schedules-off = Ανενεργό\r
\r
server-schedules-toggle = Εναλλαγή του χρονοδιαγράμματος\r
\r
server-schedules-delete-confirm = Να διαγραφεί το πρόγραμμα { $action }?\r
\r
server-schedules-col-action = Ενέργεια\r
\r
server-schedules-col-interval = Διάστημα\r
\r
server-schedules-col-last = Τελευταία εκτέλεση\r
\r
server-schedules-col-state = Κατάσταση\r
\r
server-schedules-interval-value = { $secs }s\r
\r
server-schedules-running-only = Προγράμματα πυρκαγιάς μόνο όταν εκτελείται ο διακομιστής.\r
\r
server-resources-desc = Οπτική ρύθμιση διακομιστή και τα εγκατεστημένα plugins/mods.\r
\r
server-resources-config = Ρύθμιση παραμέτρων διακομιστή\r
\r
server-resources-port = Θύρα\r
\r
server-resources-max-players = Μέγιστος αριθμός παικτών\r
\r
server-resources-motd = MOTD\r
\r
server-resources-difficulty = Δυσκολία\r
\r
server-resources-gamemode = Gamemode\r
\r
server-resources-online-mode = Online λειτουργία\r
\r
server-resources-online-hint = Η διαδικτυακή λειτουργία απορρίπτει τους μη πιστοποιημένους πελάτες. Η απενεργοποίηση του χρειάζεται AuthMeReloaded.\r
\r
server-resources-saved = Η διαμόρφωση αποθηκεύτηκε - επανεκκινήστε το διακομιστή για να εφαρμόσετε.\r
\r
server-resources-content = Πρόσθετα & mods\r
\r
server-resources-content-empty = Δεν υπάρχουν εγκατεστημένα αρχεία .jar ακόμα.\r
\r
server-resources-content-hint = Εναλλαγή ενός βάζου για ενεργοποίηση ή απενεργοποίησή του: εισαγωγή πραγματικών βάζων για να προσθέσετε περιεχόμενο.\r
\r
server-resources-import = Εισαγωγή .jar\r
\r
server-resources-imported = { $count } jar(s) εισήχθησαν.\r
\r
server-resources-enabled = Ενεργοποιημένο\r
\r
server-resources-disabled = Απενεργοποιημένο\r
\r
server-resources-folder = Φάκελος\r
\r
server-settings-identity = Ταυτότητα διακομιστή\r
\r
server-settings-name = Όνομα διακομιστή\r
\r
server-settings-name-hint = Μετονομασία μετακινεί το φάκελο του διακομιστή - να σταματήσει πρώτα το διακομιστή.\r
\r
server-settings-rename = Μετονομασία\r
\r
server-settings-renamed = Ο διακομιστής μετονομάστηκε\r
\r
server-settings-maintenance = Συντήρηση\r
\r
server-settings-auto-eula = Αυτόματη αποδοχή του EULA\r
\r
server-settings-auto-eula-hint = Γράφει eula=true σε κάθε αρχή.\r
\r
server-settings-orphan-none = Καμία ορφανή διεργασία.\r
\r
server-settings-orphan-clean = Καθαρισμός ορφανού\r
\r
server-settings-danger = Ζώνη κινδύνου\r
\r
server-settings-delete-hint = Αφαιρεί τον κατάλογο του διακομιστή και κάθε αρχείο μέσα του.\r
\r
server-activity-desc = Επίμονο αρχείο ελέγχου των ενεργειών εκκινητή για αυτόν τον διακομιστή (τελευταίες 200 καταχωρήσεις).\r
\r
server-activity-empty = Καμία δραστηριότητα δεν έχει καταγραφεί ακόμα.\r
\r
server-activity-col-time = Ώρα\r
\r
server-activity-col-event = Γεγονός\r
\r
server-activity-col-detail = Λεπτομέρεια\r
\r
server-activity-refresh = Ανανέωση\r
\r
server-activity-started = Ο διακομιστής ξεκίνησε\r
\r
server-activity-stopped = Ο διακομιστής σταμάτησε\r
\r
server-activity-killed = Ο διακομιστής τερματίστηκε\r
\r
server-activity-orphan_cleaned = Καθαρίστηκε ορφανό\r
\r
server-activity-command = Η εντολή στάλθηκε\r
\r
server-activity-snapshot_created = Το στιγμιότυπο δημιουργήθηκε\r
\r
server-activity-snapshot_restored = Το στιγμιότυπο επαναφέρθηκε\r
\r
server-activity-file_modified = Το αρχείο τροποποιήθηκε\r
\r
server-activity-file_uploaded = Το αρχείο μεταφορτώθηκε\r
\r
server-activity-schedule_executed = Το χρονοδιάγραμμα εκτελέστηκε\r
\r
server-activity-schedule_failed = Χρονοδιάγραμμα απέτυχε\r
\r
server-activity-renamed = Ο διακομιστής μετονομάστηκε\r
\r
server-activity-eula = Η ρύθμιση EULA άλλαξε\r
\r
about-link-tangled = Καθρέφτης μαστιγωμένος (μόνο για ανάγνωση)\r
\r
about-credits-emoji = Emoji artwork: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) και Twitter Twemoji (CC-BY 4.0).\r
\r
settings-java-autodownload-open = Αυτόματη Λήψη Java...\r
\r
java-download-vendor = Προμηθευτής\r
\r
java-download-image-type = Τύπος πακέτου\r
\r
nav-home = Αρχική\r
\r
page-home-title = Αρχική\r
\r
page-home-subtitle = Η βιβλιοθήκη σας με μια ματιά\r
\r
home-eyebrow = Εκκινητής TwilightMC\r
\r
home-welcome = Καλώς ήρθες και πάλι, { $name }\r
\r
home-welcome-guest = Καλώς ήλθατε στο TwilightMC\r
\r
home-resume-hint = Η τελευταία σας συνεδρία: { $name }\r
\r
home-resume-empty = Διαλέξτε μια παρουσία για να ξεκινήσετε να παίζετε\r
\r
home-resume-title = Εκκινήστε την πιο πρόσφατη παρουσία\r
\r
home-resume = Συνέχιση Τελευταίας Αναπαραγωγής\r
\r
home-recent = Μετάβαση Πίσω Στο\r
\r
home-open-library = Άνοιγμα βιβλιοθήκης\r
\r
home-play = Αναπαραγωγή\r
\r
home-open = Άνοιγμα\r
\r
home-open-title = Άνοιγμα του φακέλου παρουσίας\r
\r
home-never-played = Ποτέ δεν παίχτηκε\r
\r
home-playtime-minutes = { $count } ελάχιστος χρόνος αναπαραγωγής\r
\r
home-playtime-hours = { $count } ο h έπαιξε\r
\r
home-no-recent = Καμία πρόσφατη εμφάνιση ακόμα. Προσθέστε μία από τη βιβλιοθήκη για να ξεκινήσετε.\r
\r
home-discover = Ανακαλύψτε στο Modrinth\r
\r
home-discover-desc = Ανερχόμενα κοινοτικά έργα, συγκεντρώθηκαν κατόπιν αιτήματος. Χωρίς διαφημίσεις, δεν υπάρχουν χορηγοί.\r
\r
home-filter-mods = Mods\r
\r
home-filter-modpacks = Modpacks\r
\r
home-discover-loading = Φόρτωση έργων…\r
\r
home-discover-offline = Δεν ήταν δυνατή η πρόσβαση στο Offline — Modrinth.\r
\r
home-discover-empty = Τίποτα δεν τείνει αυτή τη στιγμή.\r
\r
home-retry = Επανάληψη\r
\r
home-install = Εγκατάσταση\r
\r
home-installed = Εγκαταστάθηκε { $name }\r
\r
home-need-instance = Δημιουργήστε πρώτα μια παρουσία και έπειτα εγκαταστήστε mods από την Αρχική σελίδα.\r
\r
home-view-project = Προβολή\r
\r
home-system = Στιγμιότυπο συστήματος\r
\r
home-servers-card = Εξυπηρετητές & P2P\r
\r
home-servers-card-desc = Διαχειριστείτε τους διακομιστές σας και τις συνδέσεις ομότιμων\r
\r
home-cas-card = Χώρος CAS αποθηκεύτηκε\r
\r
home-cas-card-desc = { $size } στο κοινόχρηστο αρχείο συνδέσμων\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-dev-debug-protocol = Debug protocol\r
\r
settings-dev-debug-protocol-warning = Λειτουργία προγραμματιστή μόνο. Αυτά τα τελικά σημεία εκθέτουν την κατάσταση του τοπικού launcher - δεσμεύονται σε localhost και απαιτούν ένα κλειδί API πριν τα εκθέσουν οπουδήποτε.\r
\r
settings-dev-debug-http-plain-warning = Απλό HTTP: η κυκλοφορία δεν είναι κρυπτογραφημένη.\r
\r
settings-dev-debug-no-auth-warning = Δεν έχει οριστεί κλειδί API: κάθε τοπικός καλών είναι έμπιστο.\r
\r
settings-dev-debug-http-enabled = Ενεργοποίηση τελικού σημείου εντοπισμού σφαλμάτων HTTP\r
\r
settings-dev-debug-protocol-port = Θύρα\r
\r
settings-dev-debug-http-tls = Χρήση TLS\r
\r
settings-dev-debug-http-bind = Δεσμεύονται σε 127.0.0.1 από προεπιλογή.\r
\r
settings-dev-debug-mcp-enabled = Ενεργοποίηση τελικού σημείου MCP\r
\r
settings-dev-debug-mcp-port = Θύρα MCP\r
\r
settings-dev-debug-mcp-bind = Δεσμεύονται σε 127.0.0.1 από προεπιλογή.\r
\r
settings-dev-debug-require-key = Απαιτείται κλειδί API\r
\r
settings-dev-debug-no-key = Κανένα κλειδί δεν δημιουργήθηκε\r
\r
settings-dev-debug-generate-key = Δημιουργία κλειδιού\r
\r
settings-dev-debug-clear-key = Εκκαθάριση\r
\r
settings-dev-debug-copy-key = Αντιγραφή\r
\r
settings-dev-debug-cert = Πιστοποιητικό\r
\r
settings-dev-debug-cert-pending = δεν έχει δημιουργηθεί ακόμα\r
\r
settings-dev-debug-copy-cert = Αντιγραφή διαδρομής\r
\r
settings-dev-debug-scopes = Αντικείμενα ανάγνωσης\r
\r
settings-dev-debug-copy-mcp = Αντιγραφή ρυθμίσεων MCP\r
\r
settings-dev-debug-protocol-refresh = Ανανέωση\r
\r
settings-dev-debug-protocol-export = Εξαγωγή ίχνους\r
\r
settings-dev-debug-skill-path = Debug skill\r
\r
settings-dev-debug-protocol-empty = Δεν καταγράφηκαν γεγονότα αποσφαλμάτωσης ακόμα.\r
\r
settings-dev-debug-key-generated = Το κλειδί API δημιουργήθηκε.\r
\r
settings-dev-debug-copied = Αντιγράφηκε στο πρόχειρο.\r
\r
## Packs\r
\r
packs-delete-title = Διαγραφή { $name }\r
\r
wizard-modrinth-packs = Modrinth Modpacks\r
\r
wizard-modrinth-search = Αναζήτηση πακέτων Modrinth…\r
\r
wizard-technic-packs = Τεχνικά Modpacks\r
\r
wizard-technic-search = Αναζήτηση Technic modpacks…\r
\r
wizard-atlauncher-packs = ATLauncher Modpacks\r
\r
wizard-atlauncher-search = Αναζήτηση σε modpacks ATLauncher…\r
\r
wizard-atlauncher-loading = Φόρτωση modpacks ATLauncher…\r
\r
wizard-atlauncher-empty = Δεν υπάρχει ATLauncher modpacks για αυτή την αναζήτηση.\r
\r
wizard-atlauncher-mc = Minecraft { $version }\r
\r
wizard-ftb-title = Feed Το Θηρίο\r
\r
wizard-ftb-import-only = Τα πακέτα FTB είναι μόνο για εισαγωγή. Κατεβάστε το πακέτο με την εφαρμογή FTB ή από το feed-the-beast. om, στη συνέχεια, εισάγετε το αρχείο εδώ. Το TwilightMC δεν χρησιμοποιεί ένα FTB API κλειδί.\r
\r
wizard-ftb-import-action = Εισαγωγή πακέτου FTB\r
\r
wizard-pack-version = Έκδοση\r
\r
wizard-pack-install = Εγκατάσταση\r
\r
wizard-pack-installing = Εγκατάσταση…\r
\r
settings-services-pastebin = Υπηρεσία Pastebin\r
\r
settings-services-pastebin-desc = Προαιρετικό log / crash upload & share. Type, base URL and token are persisted; Κενό βασικό URL χρησιμοποιεί την προεπιλεγμένη υπηρεσία.\r
\r
settings-pastebin-type = Επικόλληση τύπου υπηρεσίας\r
\r
settings-pastebin-base-url = Βασικό URL\r
\r
settings-pastebin-token = API token\r
\r
settings-pastebin-token-placeholder = προαιρετικό\r
\r
settings-services-servers = Διακομιστές υπηρεσιών\r
\r
settings-metadata-server = Εξυπηρετητής Μεταδεδομένων\r
\r
settings-metadata-server-desc = Προσαρμοσμένη διεύθυνση URL βάσης Meta v1. κενό = προεπιλεγμένη αλυσίδα αποτυχίας Mojang/Prism/Freesm.\r
\r
settings-assets-server = Εξυπηρετητής Αντικειμένων\r
\r
settings-fml-libraries-server = Παλαιού Τύπου Εξυπηρετητής Βιβλιοθηκών Fml\r
\r
settings-fml-libraries-server-desc = Προσαρμοσμένη βασική διεύθυνση URL βιβλιοθηκών Legacy Forge/FML (Minecraft 1.5.2 και νωρίτερα). κενό = προεπιλογή.\r
\r
settings-user-agent = Πράκτορας Χρήστη\r
\r
settings-use-default = Χρήση Προεπιλογής\r
\r
settings-services-api-keys = Κλειδιά API\r
\r
settings-msa-client-id = Πιστοποίηση Microsoft (MSA ID Πελάτη)\r
\r
settings-msa-client-id-desc = Προσαρμοσμένη αντικατάσταση; κενό = ενσωματωμένη προεπιλογή.\r
\r
settings-modrinth-token = Modrinth (Modrinth Token)\r
\r
settings-modrinth-token-placeholder = προαιρετικό προσωπικό διακριτικό\r
\r
settings-modrinth-token-desc = Προαιρετικό προσωπικό διακριτικό που επισυνάπτεται μέσω εξουσιοδότησης όταν ρυθμιστεί; κενό = μπρελόκ. Ποτέ δεν εμφανίζεται ξανά μετά την αποθήκευση.\r
\r
settings-technic-key = Technic (Τεχνικό Api / Κλειδί Πλατφόρμες)\r
\r
settings-technic-api-base = Τεχνική API βασική διεύθυνση URL\r
\r
settings-polyplus = PolyPlus\r
\r
settings-polyplus-url = PolyPlus URL\r
\r
settings-services-saved = Οι υπηρεσίες αποθηκεύτηκαν.\r
\r
wizard-curseforge-packs = CurseForge Modpacks\r
\r
wizard-curseforge-search = Αναζήτηση CurseForge modpacks…\r
\r
wizard-curseforge-keyless = Το CurseForge χρειάζεται ένα κλειδί API και ενεργοποιημένη ενσωμάτωση. Ρυθμίστε το στις Ρυθμίσεις -> Υπηρεσίες -> Κλειδιά API -> CurseForge.\r
\r
wizard-curseforge-manual-fallback = Άνοιγμα στο πρόγραμμα περιήγησης για μη αυτόματη λήψη\r
\r
worlds-browse-curseforge = Αναζήτηση Κόσμων CurseForge\r
\r
worlds-curseforge-title = Κόσμοι CurseForge\r
\r
worlds-curseforge-notice = Οι κόσμοι CurseForge χρειάζονται το CurseForge ενεργοποιημένο + ένα κλειδί API. Αν ένας κόσμος έχει αποκλειστεί για διανομή, ανοίξτε τον στο πρόγραμμα περιήγησής σας και εισαγάγετε χειροκίνητα.\r
\r
worlds-curseforge-install = Εγκατάσταση\r
\r
worlds-curseforge-blocked = Αποκλεισμένο για διανομή\r
\r
worlds-curseforge-installed = Ο κόσμος CurseForge εγκαταστάθηκε.\r
\r
settings-pastebin-type-custom = Προσαρμοσμένο\r
\r
platform-custom = Προσαρμοσμένο\r
\r
platform-import = Εισαγωγή\r
\r
platform-atlauncher = ATLauncher\r
\r
platform-curseforge = CurseForge\r
\r
platform-ftb = FTB\r
\r
platform-modrinth = Modrinth\r
\r
platform-technic = Τεχνικός\r
\r
loader-none = Κανένα\r
\r
loader-neoforge = NeoForge\r
\r
loader-forge = Σφυρί\r
\r
loader-fabric = Ύφασμα\r
\r
loader-quilt = Παπλώστρα\r
\r
loader-ornithe = Ornithe\r
\r
loader-liteloader = LiteLoader\r
\r
loader-cleanroom = Καθαρισμός\r
\r
loader-legacy-fabric = Κλασικό Ύφασμα\r
\r
loader-horizon = Ορίζοντας (Rust)\r
\r
browse-search-worlds-curseforge = Αναζήτηση κόσμων CurseForge.\r
\r
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version }\r
\r
browse-worlds-filter = Μόνο λήψη\r
\r
browse-worlds-no-downloadable = Κανένας κόσμος που μπορεί να κατεβάσει δεν ταιριάζει με αυτό το φίλτρο.\r
\r
browse-worlds-searching = Αναζήτηση CurseForge.\r
\r
browse-worlds-files-loading = Φόρτωση αρχείων κόσμου.\r
\r
browse-worlds-select = Επιλέξτε έναν κόσμο για να τον επιθεωρήσετε.\r
\r
browse-worlds-files-empty = Δεν υπάρχουν αρχεία για αυτόν τον κόσμο.\r
\r
browse-worlds-file-version = Αρχείο κόσμου\r
\r
browse-worlds-download-install = Λήψη & Εγκατάσταση Κόσμου\r
\r
browse-worlds-installing = Εγκατάσταση κόσμου.\r
\r
browse-worlds-blocked-fallback = Αυτός ο κόσμος έχει αποκλειστεί για διανομή. Ανοίξτε τη σελίδα CurseForge στο πρόγραμμα περιήγησής σας για να τον κατεβάσετε χειροκίνητα.\r
\r
browse-worlds-open-page = Άνοιγμα σελίδας CurseForge\r
\r
browse-worlds-file-meta = MC { $versions } - { $date }\r
\r
browse-worlds-blocked-file = Αποκλεισμένο για διανομή\r
\r
download-stage-downloading = Λήψη\r
\r
download-stage-installing = Εγκατάσταση\r
\r
download-stage-resolving = Επίλυση\r
\r
download-stage-extracting = Εξαγωγή\r
\r
edit-components-loader-version = Έκδοση του Loader: { $version }\r
\r
edit-components-loader-latest = τελευταία σταθερή\r
\r
edit-loader-title = Αλλαγή φορτωτή mod\r
\r
edit-loader-desc = Ενημερώνει τα μεταδεδομένα αυτής της παρουσίας. Τα αντικείμενα του Loader μεταφορτώνονται κατά την εκκίνηση. Κανένα αρχείο δεν αντιγράφεται τώρα.\r
\r
edit-loader-horizon-note = Το Horizon είναι μια μητρική μηχανή Rust και δεν μπορεί να μετακινηθεί από εδώ.\r
\r
edit-select-loader = Mod loader\r
\r
edit-loader-version = Έκδοση φόρτωσης (κενό = τελευταίο σταθερό)\r
\r
edit-loader-save = Εφαρμογή φορτωτή\r
\r
edit-loader-saving = Εφαρμογή.\r
\r
edit-loader-saved = Το Mod loader ενημερώθηκε.\r
\r
edit-vanilla-title = Δεν υπάρχει εγκατεστημένος φορτωτής mod\r
\r
edit-vanilla-desc = Οι περιπτώσεις Vanilla και Horizon δεν μπορούν να εκτελέσουν mods. Εγκαταστήστε το Fabric, το Quilt, το Forge, το NeoForge ή άλλο υποστηριζόμενο φορτωτή στα στοιχεία έκδοσης, στη συνέχεια επιστρέψτε για να προσθέσετε mods.\r
\r
edit-vanilla-install = Install a mod loader\r
\r
edit-download-mods-vanilla = Εγκαταστήστε έναν φορτωτή mod πριν από τη λήψη mods.\r
\r
edit-show-incompatible = Εμφάνιση ασυμβίβαστου\r
\r
edit-sort-enabled = Ενεργοποιημένο\r
\r
edit-sort-name = Όνομα\r
\r
edit-sort-version = Έκδοση\r
\r
edit-sort-size = Μέγεθος\r
\r
edit-sort-modified = Τροποποιήθηκε\r
\r
edit-mods-no-match = Δεν υπάρχουν εγκατεστημένα mods που να ταιριάζουν με αυτό το φίλτρο.\r
\r
edit-mod-actions = Ενέργειες\r
\r
edit-mod-details = Mod details\r
\r
edit-mod-enabled = Ενεργοποιημένο\r
\r
edit-mod-disabled = Απενεργοποιημένο\r
\r
edit-mod-description-empty = Τα μεταδεδομένα αυτού του τρόπου δεν φέρουν περιγραφή.\r
\r
edit-mod-mc-version = Minecraft\r
\r
edit-mod-filename = Αρχείο\r
\r
edit-mod-incompatible-badge = Ασύμβατο\r
\r
edit-mod-incompatible-version = Αυτό το mod δεν δημιουργήθηκε για το Minecraft { $version }.\r
\r
edit-select-mod-hint = Επιλέξτε ένα mod για να επιθεωρήσετε τα μεταδεδομένα του και να το ενεργοποιήσετε, απενεργοποιήστε ή διαγράψετε.\r
\r
edit-view-configs = Προβολή ρυθμίσεων\r
\r
edit-view-configs-title = Ανοίγει το φάκελο ρυθμίσεων της διεργασίας\r
\r
mod-show-incompatible = Εμφάνιση ασυμβίβαστου\r
\r
mod-incompatible = Ασύμβατο\r
\r
mod-incompatible-title = Μη συμβατή έκδοση\r
\r
mod-incompatible-confirm = Αυτή η έκδοση δεν ταιριάζει με την έκδοση του Minecraft του στιγμιότυπου ή του φορτωτή. Εγκαταστήστε την ούτως ή άλλως?\r
\r
mod-install-anyway = Εγκατάσταση ούτως ή άλλως\r
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)\r
\r
curse-blocked-title = Δεν ήταν δυνατή η αυτόματη λήψη μερικών mods\r
\r
curse-blocked-explain = Αυτά τα mods CurseForge αποκλείονται για διανομή τρίτων ή δεν μπόρεσαν να επιλυθούν. Κατεβάστε τα στο πρόγραμμα περιήγησής σας, τότε το TwilightMC εγκαθιστά αυτόματα τα βάζα που ταιριάζουν σε minecraft/mods.\r
\r
curse-blocked-mod-name = Mod\r
\r
curse-blocked-open = Άνοιγμα\r
\r
curse-blocked-open-all = Άνοιγμα Όλων\r
\r
curse-blocked-downloads-watcher = Παρακολούθηση του φακέλου λήψεων για τα αρχεία .jar που ταιριάζουν\r
\r
curse-blocked-watching = Παρακολούθηση Λήψεων\r
\r
curse-blocked-installed = Εγκατεστημένο\r
\r
curse-blocked-still-missing = Λείπει ακόμα\r
\r
curse-blocked-exact-url = Ακριβής λήψη URL\r
# Modgrade security & malware checking (https://modgrade.com/api)\r
\r
modgrade-attribution = Στοιχεία ασφάλειας από Modgrade\r
\r
modgrade-view-page = Προβολή σε Modgrade\r
\r
modgrade-confirmed-malware = Επιβεβαιωμένο κακόβουλο λογισμικό\r
\r
modgrade-warning = Προειδοποίηση ασφαλείας\r
\r
modgrade-blocked-download = Η λήψη αποκλείστηκε: επιβεβαιώθηκε κακόβουλο λογισμικό σε αυτήν την πλατφόρμα\r
\r
modgrade-not-checked = Δεν ελέγχθηκε\r
\r
modgrade-offline = Χωρίς σύνδεση: χρησιμοποιώντας προσωρινά δεδομένα ασφαλείας\r
\r
modgrade-feed-enabled = Modgrade malware feed (offline, μηδέν-τηλεμετρία)\r
\r
modgrade-live-lookup-enabled = Modgrade live project lookup (opt-in)\r
\r
modgrade-settings-section = Ασφάλεια Modgrade\r
\r
settings-instances-source = Πηγή καταλόγου εμφάνισης\r
\r
settings-instances-source-twilightmc = Κατάλογος TwilightMC\r
\r
settings-instances-source-prism = Κατάλογος Prism / MultiMC\r
\r
settings-instances-source-freesm = Κατάλογος Freesm\r
\r
settings-instances-source-auto = Αυτόματο (Προτίμηση Prism/Freesm)\r
\r
dialog-export-mrpack = Εξαγωγή πακέτου Modrinth\r
\r
filter-mrpack = Συσκευασία Modrinth (.mrpack)\r
\r
edit-export-mrpack = Εξαγωγή .mrpack\r
\r
settings-unlocked-secrets = Ξεκλείδωτα Μυστικά\r
\r
settings-unlocked-secrets-desc = Μυστικά θέματα που έχετε ανακαλύψει.\r
\r
settings-secret-theme = Μυστικό θέμα\r
\r
easter-egg-unlocked = Ξεκλείδωτο μυστικό θέμα: { $name }\r
\r
badapple-title = Κακή Apple!!\r
\r
badapple-play = Αναπαραγωγή\r
\r
badapple-pause = Παύση\r
\r
badapple-reset = Reset\r
\r
badapple-close = Κλείσιμο\r
\r
badapple-canvas-label = Κακό Apple σιλουέτα κινούμενα σχέδια\r
\r
badapple-note = Ένα μονόχρωμο αφιέρωμα σιλουέτα. Δεν υπάρχει κανένας ήχος ομαδοποιημένος.\r
\r
theme-preset-christmas-dark = Σκοτεινό Χριστουγεννιάτικο\r
\r
theme-preset-christmas-light = Χριστουγεννιάτικο Φως\r
\r
settings-seasonal-theme = Εποχιακό θέμα (Αυτόματα Χριστούγεννα τον Δεκέμβριο)\r
\r
settings-seasonal-theme-desc = Αυτόματη μετάβαση σε Χριστουγεννιάτικο Σκοτεινό ή Φως τον Δεκέμβριο.\r
\r
settings-seasonal-enabled = Εποχιακό θέμα ενεργοποιημένο.\r
\r
settings-seasonal-disabled = Εποχιακό θέμα απενεργοποιημένο.\r
\r
settings-december-banner = Είναι Δεκέμβριος - δοκιμάστε τα Χριστούγεννα σκοτάδι / φως?\r
\r
settings-december-apply = Εφαρμογή χριστουγεννιάτικο θέμα\r
\r
settings-december-dismiss = Απόρριψη\r
# Version Components (Prism-style component stack)\r
\r
vc-loading = Φόρτωση εξαρτημάτων.\r
\r
vc-filter-placeholder = Στοιχεία φίλτρου.\r
\r
vc-col-name = Όνομα\r
\r
vc-col-version = Έκδοση\r
\r
vc-col-type = Τύπος\r
\r
vc-kind-minecraft = Minecraft\r
\r
vc-kind-loader = Mod Loader\r
\r
vc-kind-intermediary = Ενδιάμεσες Χαρτογραφήσεις\r
\r
vc-kind-lwjgl = LWJGL\r
\r
vc-kind-jarmod = Jar Mod\r
\r
vc-kind-custom = Προσαρμοσμένο\r
\r
vc-badge-custom = Προσαρμοσμένο\r
\r
vc-badge-disabled = Απενεργοποιημένο\r
\r
vc-toggle-enabled = Εναλλαγή ενεργοποιημένη\r
\r
vc-saved = Το στοιχείο αποθηκεύτηκε.\r
\r
vc-removed = Το στοιχείο αφαιρέθηκε.\r
\r
vc-customized = Το στοιχείο προσαρμόστηκε σε μια τοπική ενημέρωση.\r
\r
vc-reverted = Αντιστροφή τοπικής διόρθωσης.\r
\r
vc-version-changed = Η έκδοση έχει οριστεί σε { $version }.\r
\r
vc-patch-saved = Επιδιόρθωση αποθηκεύτηκε.\r
\r
vc-added = Το στοιχείο προστέθηκε.\r
\r
vc-jarmod-added = Το Jar mod προστέθηκε.\r
\r
vc-install-loader = Εγκατάσταση Loader...\r
\r
vc-change-version = Αλλαγή Έκδοσης...\r
\r
vc-move-up = Μετακίνηση Πάνω\r
\r
vc-move-down = Μετακίνηση Κάτω\r
\r
vc-remove = Αφαίρεση\r
\r
vc-customize = Προσαρμογή\r
\r
vc-revert = Επαναφορά\r
\r
vc-edit-json = Επεξεργασία JSON...\r
\r
vc-add-empty = Προσθήκη Κενός...\r
\r
vc-add-jarmod = Προσθήκη στο Minecraft.jar...\r
\r
vc-download-all = Λήψη Όλων\r
\r
vc-reload = Reload\r
\r
vc-apply = Εφαρμογή\r
\r
vc-add = Προσθήκη\r
\r
vc-loader-installed = Ο φορτωτής εγκαταστάθηκε.\r
\r
vc-loader-note = Οι αντίστοιχες ενδιάμεσες αντιστοιχίσεις και LWJGL προστίθενται αυτόματα όταν χρειάζεται.\r
\r
vc-mapping-version = Ενδιάμεση έκδοση (κενό = αντιστοιχία με το Minecraft)\r
\r
vc-mapping-version-hint = ταιριάζει με το Minecraft\r
\r
vc-change-version-title = Αλλαγή έκδοσης: { $name }\r
\r
vc-version-search = Αναζήτηση εκδόσεων.\r
\r
vc-version-manual = Ή εισάγετε μια έκδοση χειροκίνητα.\r
\r
vc-no-versions = Δεν βρέθηκαν εκδόσεις.\r
\r
vc-type-release = Κυκλοφορία\r
\r
vc-type-snapshot = Snapshot\r
\r
vc-type-old-beta = Παλιό Βήτα\r
\r
vc-type-old-alpha = Παλιά Άλφα\r
\r
vc-recommended = συνιστάται\r
\r
vc-detail-kind = Είδος\r
\r
vc-detail-local-patch = Τοπική ενημέρωση\r
\r
vc-detail-requires = Απαιτεί\r
\r
vc-edit-json-hint = Επεξεργασία τοπικών patches/<uid>.json παράκαμψη. Το UID δεν μπορεί να αλλάξει.\r
\r
vc-empty-name = Όνομα στοιχείου\r
\r
vc-download-all-done = Ανακτήθηκαν τα στοιχεία { $count }.\r
\r
vc-detail-provenance = Προέλευση\r
\r
vc-provenance-upstream = Ανάντη Meta\r
\r
vc-detail-conflicts = Συγκρούσεις\r
\r
common-copied = Αντιγράφηκε\r
\r
server-copy-failed = Αδυναμία αντιγραφής\r
\r
server-state-crashed = Συντριβή\r
\r
server-section-minecraft = Minecraft\r
\r
server-tab-software = Λογισμικό\r
\r
server-tab-plugins = Πρόσθετα\r
\r
server-address = Διεύθυνση Διακομιστή\r
\r
server-backups-open = Άνοιγμα\r
\r
server-snapshots-note = Σημείωση\r
\r
server-snapshots-meta = Έκδοση / αρχεία\r
\r
server-snapshots-created = Δημιουργήθηκε στιγμιότυπο.\r
\r
server-software-desc = Διατηρούνται η δυνατότητα εναλλαγής, αναβάθμισης, υποβάθμισης ή επανεγκατάστασης του λογισμικού του διακομιστή και της έκδοσης του Minecraft. \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, και \`eula.txt\`.\r
\r
server-software-current = Τρέχων\r
\r
server-software-label = Λογισμικό διακομιστή\r
\r
server-software-version = Έκδοση του Minecraft\r
\r
server-software-loader-version = Έκδοση φορτωτή (προαιρετικό)\r
\r
server-software-preserve = \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, \`eula.txt\` διατηρούνται, το stale artifact επανεπιλύθηκε.\r
\r
server-software-blocked-running = Σταματήστε το διακομιστή πριν αλλάξετε το λογισμικό.\r
\r
server-software-applying = Εφαρμογή.\r
\r
server-software-apply = Εφαρμογή λογισμικού\r
\r
server-software-updated = Το λογισμικό διακομιστή ενημερώθηκε.\r
\r
server-plugins-desc = Διαχειριστείτε το αρχείο \`.jar\`s σε \`plugins/\` (Paper/Purpur/Velocity) ή το αρχείο \`mods/\` (Fabric/Forge/NeoForge); ενεργοποιήστε/απενεργοποιήστε το (\`.jar.disabled\`), ανεβάστε και διαγράψτε και κάντε 1 κλικ στην εγκατάσταση από το Modrinth. Ελέγξτε την ασφάλεια του modrinth.\r
\r
server-plugins-add-local = Ανεβάστε .jar\r
\r
server-plugins-empty = Δεν έχουν εγκατασταθεί πρόσθετα/mods.\r
\r
server-plugins-added = Προστέθηκε πρόσθετο.\r
\r
server-plugins-installed = Το πρόσθετο εγκαταστάθηκε.\r
\r
server-plugins-delete-confirm = Διαγραφή { $name }?\r
\r
server-plugins-enable = Ενεργοποίηση\r
\r
server-plugins-disable = Απενεργοποίηση\r
\r
server-plugins-search-placeholder = Αναζήτηση προσθέτων Modrinth / mods...\r
\r
server-plugins-no-results = Δεν υπάρχουν αποτελέσματα.\r
\r
server-plugins-install = Εγκατάσταση\r
\r
server-stop = Διακοπή\r
\r
security-passed = Ασφαλής / Περασμένος\r
\r
security-warning = Προειδοποίηση\r
\r
security-confirmed-malware = Επιβεβαιωμένο Κακόβουλο Λογισμικό\r
\r
security-unverified = Μη Επαληθευμένο / Εκκαθαρισμένο\r
\r
security-not-checked = Δεν ελέγχθηκε\r
\r
security-scan-safety = Ασφάλεια Σάρωσης\r
\r
security-scan-plugins-safety = Σάρωση Ασφάλειας Προσθέτων\r
\r
security-scanning = Σάρωση.\r
\r
security-scanned = Η σάρωση ασφάλειας ολοκληρώθηκε.\r
\r
security-scan-failed = Η σάρωση απέτυχε.\r
\r
security-attribution = Δεδομένα ασφάλειας από Modgrade.\r
\r
security-section = Σάρωση Ασφαλείας & Κακόβουλου Λογισμικού\r
\r
security-offline-note = Η ροή Offline malware.json χρησιμοποιεί μηδέν τηλεγράφημα ανά mod. Η ζωντανή αναζήτηση ζητά μόνο δημόσια αναγνωριστικά Modrinth/CurseForge ή επιλεγμένα hashes αρχείων όταν ενεργοποιηθεί.\r
\r
security-modgrade-link = https://modgrade.com\r
\r
modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)\r
\r
modrinth-hash-check-enabled = Επαλήθευση κατακερματισμού Modrinth (version_file SHA-1)\r
\r
security-block-malware = Αδυναμία λήψης επιβεβαιωμένου κακόβουλου λογισμικού.\r
# Per-instance settings (Prism-style overrides)\r
\r
inst-settings-tab-java = Java & Μνήμη\r
\r
inst-settings-tab-window = & Κονσόλα Παραθύρου\r
\r
inst-settings-tab-env = Περιβάλλον & Εντολές\r
\r
inst-settings-tab-notes = Σημειώσεις\r
\r
inst-settings-override = Παράκαμψη Καθολικών Ρυθμίσεων\r
\r
inst-settings-reset = Επαναφορά στις καθολικές προεπιλογές\r
\r
inst-settings-save = Αποθήκευση Ρυθμίσεων\r
\r
inst-settings-saved = Οι ρυθμίσεις εμφάνισης αποθηκεύτηκαν.\r
\r
inst-settings-reset-done = Επαναφορά αντικατάστασης στις καθολικές προεπιλογές.\r
\r
inst-settings-loading = Φόρτωση ρυθμίσεων εμφάνισης...\r
\r
inst-settings-save-failed = Δεν ήταν δυνατή η αποθήκευση των ρυθμίσεων εμφάνισης.\r
\r
inst-settings-using-global = Χρήση των καθολικών ρυθμίσεων του launcher.\r
\r
inst-settings-java-title = Εγκατάσταση Java\r
\r
inst-settings-java-select = Ανακαλύφθηκε Java Runtime\r
\r
inst-settings-java-auto = Αυτόματος εντοπισμός / Καθολική προεπιλογή\r
\r
inst-settings-java-path = Προσαρμοσμένο Εκτελέσιμο Java\r
\r
inst-settings-java-path-placeholder = Διαδρομή προς το εκτελέσιμο javaw / java\r
\r
inst-settings-java-browse = Αναζήτηση...\r
\r
inst-settings-java-skip-compat = Παράλειψη ελέγχου συμβατότητας Java\r
\r
inst-settings-memory-title = Συλλέκτης Μνήμης & Απορριμμάτων\r
\r
inst-settings-memory-min = Ελάχιστη Μνήμη (MiB)\r
\r
inst-settings-memory-max = Μέγιστη Μνήμη (MiB)\r
\r
inst-settings-gc-preset = GC Preset\r
\r
inst-settings-gc-default = Προεπιλογή\r
\r
inst-settings-gc-auto = Αυτόματο\r
\r
inst-settings-gc-zgc = Generational ZGC\r
\r
inst-settings-gc-shenandoah = Shenandoah\r
\r
inst-settings-gc-aikar = G1GC Της Aikar\r
\r
inst-settings-gc-custom = Προσαρμοσμένο\r
\r
inst-settings-jvm-args-title = Extra JVM Arguments\r
\r
inst-settings-jvm-mode = Εφαρμογή Ορίσματος\r
\r
inst-settings-jvm-mode-replace = Αντικατάσταση παγκόσμιων βαρών JVM\r
\r
inst-settings-jvm-mode-append = Προσάρτηση στα καθολικά JVM args\r
\r
inst-settings-jvm-args-placeholder = π.χ. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true\r
\r
inst-settings-window-title = Παράθυρο Παιχνιδιού\r
\r
inst-settings-window-maximized = Έναρξη Μεγιστοποίησης / Πλήρης Οθόνη\r
\r
inst-settings-window-width = Πλάτος Παραθύρου (px)\r
\r
inst-settings-window-height = Ύψος Παραθύρου (px)\r
\r
inst-settings-console-title = Κονσόλα & Λογαριασμός\r
\r
inst-settings-console-inherit = Κληρονόμηση καθολικού\r
\r
inst-settings-console-yes = Ναι\r
\r
inst-settings-console-no = Όχι\r
\r
inst-settings-show-console = Εμφάνιση κονσόλας κατά την εκτέλεση\r
\r
inst-settings-auto-close-console = Αυτόματο κλείσιμο κονσόλας όταν το παιχνίδι βγαίνει καθαρά\r
\r
inst-settings-account-label = Προτιμώμενος Λογαριασμός\r
\r
inst-settings-account-global = Χρήση ενεργού καθολικού λογαριασμού\r
\r
inst-settings-env-title = Μεταβλητές Περιβάλλοντος\r
\r
inst-settings-env-desc = Προσαρμοσμένες μεταβλητές περιβάλλοντος περνούν στη διαδικασία του παιδιού Minecraft.\r
\r
inst-settings-env-key = Όνομα Μεταβλητής\r
\r
inst-settings-env-value = Τιμή\r
\r
inst-settings-env-add = Προσθήκη Μεταβλητής\r
\r
inst-settings-env-empty = Δεν ορίστηκαν μεταβλητές περιβάλλοντος ανά περίληψη.\r
\r
inst-settings-commands-title = Εκκίνηση Εντολών & Αγκίστρια\r
\r
inst-settings-commands-warning = Σημείωση ασφαλείας: Οι εντολές Wrapper, πριν την εκκίνηση και μετά την έξοδο εκτελούν απευθείας με τα δικαιώματα τοπικών χρηστών. Εισαγάγετε μόνο εντολές που εμπιστεύεστε.\r
\r
inst-settings-wrapper-cmd = Εντολή Περιτυλίγματος\r
\r
inst-settings-wrapper-placeholder = π.χ. gamemoderun ή mangohud --dlsym\r
\r
inst-settings-prelaunch-cmd = Εντολή Προ-Εκκίνησης\r
\r
inst-settings-prelaunch-placeholder = Εκτελείται πριν την εκκίνηση του Minecraft (εκκίνηση εκτός μηδενικής εξόδου)\r
\r
inst-settings-postexit-cmd = Εντολή Μετά Την Έξοδο\r
\r
inst-settings-postexit-placeholder = Εκτελείται μετά την έξοδο του Minecraft\r
\r
inst-settings-commands-vars-hint = Διαθέσιμες μεταβλητές: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA\r
\r
inst-settings-notes-title = Σημειώσεις Παρουσίας\r
\r
inst-settings-notes-desc = Προσωπικές σημειώσεις, υπενθυμίσεις modpack ή διευθύνσεις διακομιστή για αυτή την περίπτωση.\r
\r
inst-settings-notes-placeholder = Γράψτε σημειώσεις για αυτή την υπόθεση...\r
# Automatic CAS deduplication & on-demand Modgrade project lookup\r
\r
cas-auto-deduplicate-label = Αυτόματη βελτιστοποίηση & υποδιπλασιασμός μετά την εγκατάσταση\r
\r
cas-auto-deduplicate-desc = Εκτελεί μη-μπλοκάρισμα φόντου deduplication mods/, resourcepacks/, και shaderpacks/ στο παγκόσμιο κατάστημα CAS όποτε είναι ενεργοποιημένη η σύνδεση μηδέν-αντιγραφή.\r
\r
security-partly-checked = Ελεγμένο Εν μέρει\r
\r
security-modgrade-lookup = Αναζήτηση Modgrade\r
\r
security-modgrade-lookup-title = Εκτέλεση ελέγχου API αναζήτησης έργου Modgrade\r
\r
security-modgrade-looking-up = Αναζήτηση...\r
\r
security-modgrade-lookup-done = Η αναζήτηση Modgrade ολοκληρώθηκε ({ $count } αντικείμενο(α) που ελέγχθηκαν).\r
\r
security-modgrade-lookup-failed = Η αναζήτηση Modgrade απέτυχε.\r
\r
security-modgrade-view-page = Προβολή σε Modgrade\r
`;export{r as default};
