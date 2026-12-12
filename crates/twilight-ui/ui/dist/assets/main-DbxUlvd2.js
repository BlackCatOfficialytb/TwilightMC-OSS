const r=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = cancelar\r
\r
common-save = Guardar\r
\r
common-close = FECHAR\r
\r
common-open = Abertas\r
\r
common-reset = Reset\r
\r
common-restore = RESTAURAR\r
\r
common-delete = excluir\r
\r
common-clear = Limpar\r
\r
common-copy = copiar\r
\r
common-rename = Renomear\r
\r
common-back = Anterior\r
\r
common-next = Próximo\r
\r
common-add = Adicionar\r
\r
common-retry = Repetir\r
\r
common-refresh = atualizar\r
\r
common-loading = Carregando…\r
\r
common-unknown = desconhecido\r
\r
common-none = nenhuma\r
\r
common-on = ligado\r
\r
common-off = desligado\r
\r
common-active = ativo\r
\r
common-default = Padrão\r
\r
common-custom = personalizado\r
\r
common-ok = Certo\r
\r
backend-unavailable = O backend Tauri não está disponível nesta visualização.\r
\r
app-document-title = TwilightMC\r
\r
## Alerts and toasts\r
\r
alert-title = Avisos\r
\r
alert-cancel = cancelar\r
\r
alert-ok = Certo\r
\r
toast-dismiss = Clique para descartar\r
\r
toast-region-label = notificações\r
\r
toast-logs-copied = Registros copiados para área de transferência.\r
\r
toast-copy-failed = Falha na cópia: { $error}\r
\r
toast-launch-failed = A inicialização falhou: { $error}\r
\r
toast-renamed = Renomeado para { $name}.\r
\r
toast-rename-failed = Falha ao renomear: { $error}\r
\r
toast-exported-twpack = Exportado { $name } como .twpack.\r
\r
toast-export-failed = Exportação falhou: { $error}\r
\r
toast-shortcut-created = Atalho criado: { $path}\r
\r
toast-shortcut-failed = Atalho falhou: { $error}\r
\r
## Application shell\r
\r
app-name = TwilightMC\r
\r
app-channel = Beta\r
\r
app-version = TwilightMC { $version}\r
\r
nav-instances = Instâncias\r
\r
nav-servers = Servidores e P2P\r
\r
nav-downloads = Downloads\r
\r
nav-settings = Confirgurações\r
\r
nav-accounts = Organizações\r
\r
nav-add-instance = Adicionar instância\r
\r
nav-manage-accounts = Gerenciar contas\r
\r
nav-manage-signin = gerenciar e fazer login\r
\r
nav-expand-sidebar = Expand sidebar\r
\r
nav-collapse-sidebar = Fechar barra lateral\r
\r
nav-back-instances-title = Voltar para a biblioteca de instância\r
\r
mode-launcher = Lançador\r
\r
mode-client = Cliente\r
\r
status-ready = pronto\r
\r
status-launching = Executando { $name }…\r
\r
status-launching-server = Executando { $name } → { $server }…\r
\r
status-launching-world = Executando { $name } → mundo "{ $world }"…\r
\r
status-launch-failed = Falha na inicialização\r
\r
status-modpack-installed = Modpack instalado.\r
\r
status-instance-trash = Instância movida para o lixo.\r
\r
status-instance-deleted = Instância excluída.\r
\r
status-moved-group = Movido { $name } para { $group}.\r
\r
status-ungrouped = { $name } não está agrupado.\r
\r
status-copied = Copiado { $name}.\r
\r
status-copy-failed = Falha na cópia: { $error}\r
\r
status-renamed = Renomeado { $name } para { $newName}.\r
\r
status-exported = Exportado para { $path}.\r
\r
status-packing = Empacotando com 7z…\r
\r
status-shortcut-created = Atalho criado: { $path}\r
\r
status-instance-created = Instância { $name } criada.\r
\r
status-twpack-imported = .twpack imported.\r
\r
status-file-picker-unavailable = Selecionador de arquivo indisponível nesta compilação.\r
\r
status-java-saved = Configurações do Java salvas.\r
\r
status-folders-updated = Pastas atualizadas.\r
\r
status-staging-cleaned = Staging limpo.\r
\r
page-instances-title = Instâncias\r
\r
page-instances-subtitle = Sua biblioteca - abra o assistente ou solte um pacote.\r
\r
page-servers-title = Servidores e P2P\r
\r
page-servers-subtitle = Crie e execute servidores locais com o túnel Minekube Connect.\r
\r
page-downloads-title = Downloads\r
\r
page-downloads-subtitle = Diretamente downloads aterrissagem em um marco posterior.\r
\r
header-back-instances = Voltar para instâncias\r
\r
action-add-instance = Adicionar instância\r
\r
action-instance-folder = Pasta da instância\r
\r
action-install-mrpack = Install .mrpack\r
\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
\r
action-settings = Confirgurações\r
\r
filter-instances = Filtrar instâncias…\r
\r
console-title = Gaveta de Console (registros em tempo real)\r
\r
console-running = executando\r
\r
console-clear = Limpar\r
\r
console-copy = copiar\r
\r
console-kill = Matar\r
\r
console-hide = Esconder\r
\r
console-collapse = Recolher console\r
\r
console-expand = Expandir console\r
\r
console-collapse-short = Recolher\r
\r
console-kill-title = Terminar o processo do jogo\r
\r
console-empty = Saída do jogo aparece aqui quando você inicializa.\r
\r
console-kill-requested = abate solicitado\r
\r
console-exit-code = O lançador descobriu que o processo tinha terminado, com o código de saída { $code }, ou 0x{ $hex}.\r
\r
## Instance grid and card\r
\r
grid-aria = Instâncias\r
\r
grid-no-match = Nenhuma instância corresponde a "{ $query}".\r
\r
grid-empty-title = Ainda não há instâncias\r
\r
grid-empty-body = Crie uma de uma lista de versões, ou solte um .mrpack / .twpack no assistente.\r
\r
grid-add = Adicionar instância\r
\r
instance-never-played = Nunca tocado\r
\r
instance-menu = Menu\r
\r
instance-play = Reproduzir\r
\r
instance-edit = Editar instância\r
\r
instance-open-folder = Abrir pasta\r
\r
instance-view-logs = Visualizar registros\r
\r
instance-delete = excluir\r
\r
instance-meta-never = Minecraft { $version}\r
\r
instance-meta-played = Minecraft { $version }, jogado pela última vez em { $date }, total jogado por { $duration}\r
\r
instance-mods-count =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } instalado\r
\r
instance-name = Nome da instância\r
\r
## Instance context panel\r
\r
ctx-aria = Detalhes da instância selecionada\r
\r
ctx-close-title = Fechar painel (Esc)\r
\r
ctx-close-aria = Limpar seleção e fechar o painel de instância\r
\r
ctx-change-icon-title = Alterar ícone da instância\r
\r
ctx-change-icon-aria = Alterar o ícone para esta instância\r
\r
ctx-rename-title = Renomear instância\r
\r
ctx-rename-aria = Renomear instância\r
\r
ctx-group = grupo\r
\r
ctx-launch-title = Iniciar { $name}\r
\r
ctx-launch-running = Um jogo já está rodando\r
\r
ctx-kill-title = Parar o jogo em execução\r
\r
ctx-change-group-title = Mover esta instância para outro grupo\r
\r
ctx-group-none = Sem grupo\r
\r
ctx-new-group = Novo grupo…\r
\r
ctx-add-group = Adicionar\r
\r
ctx-folder-title = Abre a pasta da instância\r
\r
ctx-folder-unknown = Armazenamento desconhecido\r
\r
ctx-export-zip-title = Exportar esta instância como um .zip\r
\r
ctx-export-twpack-title = Exportar esta instância como um .twpack compactado (7z)\r
\r
ctx-copy-title = Clonar esta instância\r
\r
ctx-shortcut-title = Criar um atalho de área de trabalho que lança esta instância\r
\r
action-launch = Lançamento\r
\r
action-kill = Matar\r
\r
action-edit = Alterar\r
\r
action-change-group = Alterar grupo\r
\r
action-folder = pasta\r
\r
action-export = Exportação\r
\r
action-export-twpack = Export .twpack\r
\r
action-copy = copiar\r
\r
action-delete = excluir\r
\r
action-shortcut = Criar Atalho\r
\r
action-rename = Renomear\r
\r
## Durations (Fluent plural selectors)\r
\r
duration-hours =\r
    { $hours ->\r
        [one] { $hours } hora\r
       *[other] { $hours } horas\r
    }\r
\r
duration-minutes =\r
    { $minutes ->\r
        [one] { $minutes } minuto\r
       *[other] { $minutes } minutos\r
    }\r
\r
duration-seconds =\r
    { $seconds ->\r
        [one] { $seconds } segundo\r
       *[other] { $seconds } segundos\r
    }\r
\r
## Client mode\r
\r
client-no-account = Nenhuma conta selecionada\r
\r
client-no-account-body = Escolha ou crie uma conta para ver seu personagem aqui.\r
\r
client-open-accounts = Abrir gerente de conta\r
\r
client-skin-title = Trocar a pele PNG\r
\r
client-cape-title = Trocar a capa PNG\r
\r
client-reset-title = Voltar ao visual padrão\r
\r
client-skin = Aparência…\r
\r
client-cape = Capa…\r
\r
client-reset = Reset\r
\r
client-quick-launch = Início rápido\r
\r
client-no-instances = Ainda não há instâncias\r
\r
client-console-title = Abrir a gaveta de console\r
\r
client-console = Console\r
\r
client-launch = LANÇAR JOGO\r
\r
client-game-running = FIM DO JOGO…\r
\r
client-no-instance = nenhuma instância selecionada\r
\r
client-my-servers = Meus servidores\r
\r
client-servers-note = só você decide o que mora aqui\r
\r
client-join = Juntar-se\r
\r
client-join-title = Juntar-se a { $address } com { $instance}\r
\r
client-remove-pin = Remover dos meus servidores\r
\r
client-no-pins = Nenhum servidor fixado ainda — adicione um abaixo.\r
\r
client-pin-name = Nome:\r
\r
client-pin-address = host.or.ip[:porta]\r
\r
client-pin = PIN\r
\r
client-pin-invalid = O endereço deve ser um nome de host (opcionalmente host:port).\r
\r
accounts-overview = Geral\r
\r
accounts-add = Adicionar conta\r
\r
accounts-saved = Contas Salvas\r
\r
accounts-sections-aria = Seções de contas\r
\r
accounts-overview-title = Resumo da conta\r
\r
accounts-overview-desc = O personagem lança o uso, incluindo a camada de chapéu/jaqueta externa.\r
\r
accounts-preview-title = Pré-visualização de { $name}\r
\r
accounts-active-badge = ATIVO\r
\r
accounts-uuid = UUID do perfil\r
\r
accounts-skin-source = Fonte da skin\r
\r
accounts-cape = Capa\r
\r
accounts-renewable = Token de Renovável\r
\r
accounts-skin-default = padrão (Steve/Alex)\r
\r
accounts-skin-custom = Skin personalizada\r
\r
accounts-cape-custom = paisagem personalizada\r
\r
accounts-none = nenhuma\r
\r
accounts-token-yes = sim — atualização silenciosa disponível\r
\r
accounts-token-no = Não\r
\r
accounts-empty-title = Ainda não há contas\r
\r
accounts-empty-body = Adicione um perfil offline, entre com Ely.by ou Microsoft, ou aponte para qualquer servidor Yggdrasil personalizado — tudo vive na seção Adicionar Conta.\r
\r
accounts-add-one = Adicionar uma conta\r
\r
accounts-add-title = Adicionar conta\r
\r
accounts-add-desc = Perfis offline, Ely.by (navegador ou código do dispositivo), Microsoft e servidores Yggdrasil personalizados.\r
\r
accounts-saved-title = Contas Salvas\r
\r
accounts-saved-desc = Definir o perfil ativo, renovar tokens silenciosamente, editar skins — ou remover contas.\r
\r
account-type-offline = Desconectado\r
\r
account-type-microsoft = Microsoft\r
\r
account-type-elyby = Ely.by\r
\r
account-type-yggdrasil = Yggdrasil\r
\r
account-skin-cape-title = Skin & Paisagem\r
\r
account-refresh-title = Renovar silenciosamente o token desta conta\r
\r
account-refreshing = Atualizando…\r
\r
account-refresh = Atualizar token\r
\r
account-set-active = Definir ativo\r
\r
account-remove = Excluir\r
\r
accounts-remove-confirm-title = Remover { $name}?\r
\r
accounts-remove-confirm = Essa conta e seus dados de skin salvos serão removidos do launcher. Você pode adicioná-lo novamente mais tarde.\r
\r
accounts-removed = Conta removida\r
\r
account-no-accounts = Nenhuma conta ainda — adicione uma acima.\r
\r
account-skin-label = Estilo:\r
\r
account-cape-label = Cape:\r
\r
account-editor-save = Guardar\r
\r
account-editor-clear = Limpar\r
\r
choose-skin = Escolha uma skin PNG\r
\r
choose-cape = Escolha uma Paisagem PNG\r
\r
filter-png-textures = PNG textures\r
\r
## Sign in\r
\r
signin-tab-offline = Desconectado\r
\r
signin-tab-elyby = Ely.by\r
\r
signin-tab-microsoft = Microsoft\r
\r
signin-tab-custom = Personalizado\r
\r
signin-offline-placeholder = Nome de usuário offline (3-16 letras, dígitos, _)\r
\r
signin-offline-uuid = JVM UUID v3 pré-visualização:\r
\r
signin-offline-note = Sem senha, sem validação — o jogo é executado como este nome de usuário com um UUID off-line determinístico.\r
\r
signin-add = Adicionar\r
\r
signin-ms = Entrar com a Microsoft\r
\r
signin-ms-note = Um código de dispositivo abre o login no microsoft.com/link — nenhuma senha entra no launcher.\r
\r
signin-requesting = Solicitando um código do dispositivo…\r
\r
signin-enter-code = Digite este código em\r
\r
signin-device-code = Código do dispositivo\r
\r
signin-copied = Copiado\r
\r
signin-copy-code = Copiar código\r
\r
signin-restart = Reiniciar\r
\r
signin-waiting = Esperando que você termine de fazer o login em…\r
\r
signin-signed-in = Conectado - Conta salva.\r
\r
signin-ely-done = Conectado - a conta Ely.by é salva e ativa.\r
\r
signin-another = Fazer login em outra conta\r
\r
signin-ely-title = Entrar com Ely.by\r
\r
signin-ely-browser = Entrar com o navegador (recomendado)\r
\r
signin-ely-waiting = Aguardando o navegador…\r
\r
signin-ely-browser-note = Abre account.ely.by no seu navegador e retorna automaticamente — nenhuma senha entra no launcher.\r
\r
signin-ely-device = Usar código do dispositivo\r
\r
signin-ely-open = Abrir página\r
\r
signin-ely-classic = Login clássico (fallback) — usuário e senha\r
\r
signin-ely-classic-note = Sua skin, cape e UUID vêm diretamente de Ely.by. Lança uma injeta o agente authlib-injector verificado SHA-256 destinado a authserver.ely.by — nenhuma URL para configurar.\r
\r
signin-username-email = Ely.by nome de usuário ou e-mail\r
\r
signin-password = Palavra-passe\r
\r
signin-signing-in = Fazendo login em…\r
\r
signin-sign-in = Iniciar sessão\r
\r
signin-custom-url = URL do servidor (authlib-injector)\r
\r
signin-custom-username = Nome de usuário (3-16 letras, dígitos, _)\r
\r
signin-skin-png = Skin PNG:\r
\r
signin-cape-png = PNG do Cabo:\r
\r
signin-add-custom = Adicionar conta personalizada\r
\r
signin-custom-note = O lançador busca automaticamente o agente authlib-injector SHA-256 verificado em <shared>/libraries/ no próximo lançamento desta conta.\r
\r
## Settings\r
\r
settings-sections-aria = Seções de configurações\r
\r
settings-back-title = Voltar para a biblioteca de instância\r
\r
settings-appearance = Aparência\r
\r
settings-java = Java e memória\r
\r
settings-horizon = Motor Horizon\r
\r
settings-storage = Pastas\r
\r
settings-api = Serviços\r
\r
settings-accessibility = Acessibilidade\r
\r
settings-about = Sobre & Atualizações\r
\r
settings-accounts-title = Abra a página Contas dedicadas\r
\r
settings-appearance-title = Aparência\r
\r
settings-appearance-desc = Modo tema e destaque que recolori todo o lançador.\r
\r
settings-theme = Tema\r
\r
settings-theme-ground-title = { $name }: { $ground}\r
\r
settings-dark-ground = Terra escura\r
\r
settings-light-ground = Terra clara\r
\r
settings-accent = Cor de realce\r
\r
settings-icon-pack = Pacote de ícones\r
\r
settings-icon-pack-desc = O conjunto de glifos usado através do launcher. Fluente (automático) segue o tema.\r
\r
pack-hint-fluent-auto = Fluxo Livre · segue o tema\r
\r
pack-hint-fluent = Fluxo Livre · tinta luminosa\r
\r
pack-hint-fluent_dark = Fluxo Livre · tinta branca\r
\r
pack-hint-breeze_dark = Prisma · Brisa de KDE Brisa escuro\r
\r
pack-hint-breeze_light = Prisma · Luz de Brisa KDE\r
\r
pack-hint-pe_colored = Prisma · PI completo\r
\r
pack-hint-twemoji = Glifos de emoji · o visual clássico\r
\r
theme-preset-twilight-dark = Crepúsculo Escuro\r
\r
theme-preset-twilight-light = Luz do Crepúsculo\r
\r
theme-preset-catppuccin-latte = Latte de Catppuccin\r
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
theme-preset-gruvbox-dark = Gruvbox Escura\r
\r
theme-preset-gruvbox-light = Luz Gruvbox\r
\r
theme-preset-high-contrast = Alto Contraste\r
\r
icon-pack-fluent-auto = Fluent (Auto)\r
\r
icon-pack-fluent = Luz Fluente\r
\r
icon-pack-fluent_dark = Fluent Dark\r
\r
icon-pack-breeze_dark = Brisa Escura\r
\r
icon-pack-breeze_light = Luz de brisa\r
\r
icon-pack-pe_colored = Prisma PE Colorido\r
\r
icon-pack-twemoji = Twemoji\r
\r
settings-custom-theme = Criar um tema personalizado\r
\r
settings-custom-theme-desc = Construa sua própria paleta; ela vive nesse navegador e entra na grade acima.\r
\r
settings-theme-name = Nome do tema\r
\r
settings-ground-type = Tipo do solo\r
\r
settings-dark = Escuro\r
\r
settings-light = Fino\r
\r
settings-token-bg1 = Tela\r
\r
settings-token-bg2 = Superfície\r
\r
settings-token-bg3 = Sutil\r
\r
settings-token-border1 = Border\r
\r
settings-token-fg1 = texto\r
\r
settings-token-fg2 = Texto silenciado\r
\r
settings-token-accent1 = Sotaque\r
\r
settings-token-accent2 = Realce de estrelas\r
\r
settings-token-color-label = { $label } cor\r
\r
settings-token-hex-label = { $label } hexadecimal\r
\r
settings-clone-theme = Clonar tema ativo\r
\r
settings-save-theme = Salvar tema\r
\r
settings-import-export = Importar / exportar\r
\r
settings-theme-json = Cole um tema JSON exportado aqui\r
\r
settings-export-draft = Exportar rascunho\r
\r
settings-import-json = Importar de JSON\r
\r
settings-clone-title = Copiar as cores do tema ativo no construtor\r
\r
settings-export-title = Escreve o rascunho do construtor no campo\r
\r
settings-import-title = Salva o JSON no campo como um tema personalizado e o aplica\r
\r
settings-custom-loaded = Carregado os tokens do tema ativo — ajuste e salve.\r
\r
settings-theme-saved = Salvo "{ $name}".\r
\r
settings-theme-deleted = Tema excluído.\r
\r
settings-theme-exported = Tema JSON abaixo escrito — copie para compartilhar.\r
\r
settings-theme-expected = Esperado um objeto de tema.\r
\r
settings-theme-imported = Importado “{ $name}”.\r
\r
settings-theme-import-failed = Importação falhou: { $error}\r
\r
settings-delete-theme = Excluir { $name}\r
\r
settings-language = IDIOMA\r
\r
settings-language-desc = Escolha o idioma do lançador. As alterações se aplicam imediatamente.\r
\r
language-en-US = Português Brasileiro (pt-BR)\r
\r
language-vi-VN = Tie├_ng Viect, t (Em andamento)\r
\r
settings-language-translations-title = Ajude a traduzir TwilightMC\r
\r
settings-language-fluent-desc = Todas as frases são arquivos .ftl do projeto em locais/<lang>/main.ftl. As traduções são orientadas pela comunidade na Crowdin — idiomas ausentes voltam ao inglês.\r
\r
settings-crowdin = Traduzir no Crowdin\r
\r
settings-java-title = Java e memória\r
\r
settings-java-desc = Qual JVM executa o jogo e quanto de memória tem.\r
\r
settings-java-runtime = Executar Java\r
\r
settings-java-auto = Descoberta automática (recomendado)\r
\r
settings-java-option = Java { $major } — { $home}\r
\r
settings-java-custom-option = Personalizado — { $path}\r
\r
settings-java-probing = Propagando raízes do sistema…\r
\r
settings-java-none = Nenhum runtimes detectado.\r
\r
settings-java-rescan = Rescan JREs\r
\r
settings-java-browse = Navegar / Adicionar Java personalizado…\r
\r
settings-java-checking = Verificando…\r
\r
settings-java-apply = Aplicar\r
\r
settings-java-active = Tempo de execução ativo:\r
\r
settings-java-auto-lower = descoberta automática\r
\r
settings-java-not-applied = (seleção ainda não aplicada)\r
\r
settings-java-added = Adicionado o Java { $major } ({ $version})\r
\r
settings-java-applied = Aplicado. Lançamentos usarão este tempo de execução.\r
\r
settings-java-reverted = Revertido para a descoberta automática.\r
\r
settings-java-active-badge = Ativo\r
\r
settings-memory-title = Alocação de memória\r
\r
settings-memory-hint = 0 = padrão do lançador. Recomendado: 2048-4096.\r
\r
settings-save-java = Salvar configurações de Java\r
\r
settings-gc-preset = Predefinição de coletor de lixo\r
\r
settings-gc-default = Padrão (JVM padrão)\r
\r
settings-gc-auto = Auto (smart)\r
\r
settings-gc-zgc = ZGC geracional\r
\r
settings-gc-shenandoah = Shenandoah GC\r
\r
settings-gc-aikar = G1GC de Aikar\r
\r
settings-gc-custom = Personalizado\r
\r
settings-gc-extra = Extra JVM arguments\r
\r
settings-gc-preview = Pré-visualização de sinalizadores de JVM ao vivo\r
\r
settings-gc-badge-15plus = Java 15+\r
\r
settings-gc-badge-21to23 = Java 21-23\r
\r
settings-gc-badge-8to25 = Java 8-25\r
\r
settings-gc-badge-8u20 = Java 8u20+\r
\r
settings-choose-java = Selecione um executável Java\r
\r
filter-java = Java\r
\r
settings-horizon-title = Motor Horizon\r
\r
settings-horizon-desc = O motor nativo da rave. Instâncias criadas com o Horizon loader executam mundos vanilla sem um JVM; o launcher baixa e verifica os arquivos da Mojang na loja compartilhada antes de cada lançamento. O binário nunca é empacotado - aponte o launcher para sua própria compilação.\r
\r
settings-horizon-store = horizon-resources/ + ativos/objetos/…\r
\r
settings-horizon-binary = Binário Horizon\r
\r
settings-horizon-placeholder = C:\\Horizon\\horizon.exe (vazio = não configurado)\r
\r
settings-horizon-browse = Navegar…\r
\r
settings-horizon-save = Guardar\r
\r
settings-horizon-configured = Configurado\r
\r
settings-horizon-not-configured = Não configurado\r
\r
settings-horizon-missing = (arquivo não encontrado)\r
\r
settings-horizon-saved = Salvo. Instâncias Horizon serão lançadas com este binário.\r
\r
settings-horizon-cleared = Limpo. Instâncias de horizonte não podem iniciar até que um binário seja definido.\r
\r
settings-horizon-contract = Iniciar contrato:\r
\r
settings-horizon-contract-note = Streams de saída Horizon na gaveta de console; parar o motor usa o mesmo abate de árvore de processos que o Java.\r
\r
settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>\r
\r
settings-horizon-detect = Detectar instalado\r
\r
settings-horizon-detected = Compilações detectadas\r
\r
settings-horizon-none-detected = Nenhuma compilação local encontrada.\r
\r
settings-horizon-use = Utilizar\r
\r
settings-horizon-releases = Versões disponíveis\r
\r
settings-horizon-latest = Último estável\r
\r
settings-horizon-install = Instalar versão\r
\r
settings-horizon-installed = Instalado { $tag }. Agora é o binário Horizon ativo.\r
\r
settings-horizon-no-platform = Não existe nenhuma compilação publicada para esta plataforma.\r
\r
dev-mode-unlocked = Modo desenvolvedor desbloqueado.\r
\r
settings-dev-title = Desenvolvedores\r
\r
settings-dev-desc = As ferramentas avançadas de diagnóstico e depuração para desenvolvedores de lançador e mods. Alterações aqui afetam todos os lançamentos de JVM.\r
\r
settings-dev-hint = Versão TwilightMC\r
\r
settings-dev-mode = Modo de desenvolvedor\r
\r
settings-dev-mode-desc = Revela ferramentas de desenvolvedor e ativa o atalho de inspetor de WebView (F12 / Ctrl+Shift+I).\r
\r
settings-dev-open-devtools = Open Webview DevTools\r
\r
settings-dev-debugging = Modding & Depuração\r
\r
settings-dev-jdwp = Depurador JDWP (JVM launches)\r
\r
settings-dev-jdwp-port = Porta JDWP\r
\r
settings-dev-mixin = Exportação de depuração Mixin + registro detalhado\r
\r
settings-dev-filesystem = Diagnósticos de arquivos & CAS\r
\r
settings-dev-symlinks = Símbolos não privilegiados\r
\r
settings-dev-symlinks-na = Não aplicável a esta plataforma\r
\r
settings-dev-cas-root = CAS blob root\r
\r
settings-dev-link-strategy = Estratégia de ligação\r
\r
settings-dev-refresh = Atualizar diagnósticos\r
\r
settings-dev-storage = Armazenamento e staging\r
\r
settings-dev-inspect-config = Inspecionar twilight_config.json\r
\r
settings-dev-config-title = Configuração do launcher bruto\r
\r
settings-dev-close = FECHAR\r
\r
dev-actions-title = Ações do desenvolvedor\r
\r
dev-copy-command = Copiar Comando de Lançamento Raw\r
\r
dev-copy-id = Copiar ID da instância / Slug\r
\r
dev-copy-path = Copiar Caminho do Armazenamento\r
\r
dev-copied-command = Comando de inicialização bruto copiado.\r
\r
dev-copied-id = ID da instância copiado.\r
\r
dev-copied-path = Local de armazenamento copiado.\r
\r
settings-choose-horizon = Selecione o binário do motor Horizon\r
\r
filter-executable = Executável\r
\r
settings-folders-title = Pastas\r
\r
settings-folders-desc = Onde instâncias, bibliotecas, mods e downloads ao vivo. As entradas em branco mantêm o padrão dentro da pasta de dados do aplicativo.\r
\r
cas-title = CAS Globais & Zero-Copy Links\r
\r
cas-desc = Uma loja de conteúdo compartilhado (uv-style) deduplica os jars de mods entre instâncias enquanto o lançamento continua funcionando — link de mods a partir do CAS em vez de duplicar.\r
\r
cas-enable = Usar links físicos do CAS/juntos/junções\r
\r
cas-stats-blobs = CAS blobs: { $count }\r
\r
cas-stats-size = Tamanho do CAS: { $size}\r
\r
cas-refresh = atualizar\r
\r
cas-optimize = Otimizar e Desfazer Instâncias\r
\r
cas-done-deduplicate = Otimizado { $files } arquivo(s) — recuperado { $size}.\r
\r
cas-gc = Limpar Cache Não Utilizado (GC)\r
\r
cas-done-gc = Removido { $count } blob(s) CAS não utilizado(s) ({ $size } recuperado).\r
\r
settings-app-data = Pasta de dados app\r
\r
settings-open-app-data = Abrir a pasta de dados do aplicativo no gerenciador de arquivos\r
\r
settings-folder-default = (padrão)\r
\r
settings-folder-custom = (personalizado)\r
\r
settings-folder-reset-title = Voltar ao subdiretório padrão de dados do aplicativo\r
\r
settings-folder-pick = Escolha um diretório\r
\r
settings-folder-open = Abrir esta pasta no gerenciador de arquivos\r
\r
settings-staging = Atordoando: { $path}\r
\r
settings-purge = Limpar staging\r
\r
settings-purge-title = Limpa a área de teste\r
\r
settings-purge-running = Indisponível enquanto um jogo estiver em execução\r
\r
settings-folder-instances = Instâncias\r
\r
settings-folder-instances-hint = Biblioteca de instância; adota um Prism ou loja FreesmLauncher existente quando presente\r
\r
settings-folder-shared = Bibliotecas & Ativos Compartilhados\r
\r
settings-folder-shared-hint = A biblioteca de artefato lança empate de\r
\r
settings-folder-versions = Versões\r
\r
settings-folder-versions-hint = Metadados e jars da versão\r
\r
settings-folder-mods = Moderadores\r
\r
settings-folder-mods-hint = Pasta central de mods / cache\r
\r
settings-folder-icons = Ícones\r
\r
settings-folder-icons-hint = Ícones de instância personalizada\r
\r
settings-folder-java = Runtimes do Java\r
\r
settings-folder-java-hint = Java baixado automaticamente\r
\r
settings-folder-skins = Capas\r
\r
settings-folder-skins-hint = Skins locais e loja de capas grátis\r
\r
settings-folder-downloads = Downloads\r
\r
settings-folder-downloads-hint = Downloads & staging temporário\r
\r
settings-folder-servers = Servidores\r
\r
settings-folder-servers-hint = Raiz do gerenciador de servidores (uma pasta por servidor)\r
\r
settings-api-title = Serviços\r
\r
settings-api-desc = Chaves opcionais para APIs de terceiros. O launcher funciona completamente sem elas - todo fluxo padrão é keyless.\r
\r
settings-cf-key = Chave da API do CurseForge\r
\r
settings-cf-configured = (configurado)\r
\r
settings-cf-not-set = (não configurado)\r
\r
settings-cf-desc = Opcional: obtenha sua própria chave do CurseForge para Studios, ou obtenha uma via Freesm Launcher se preferir. Usado pelo navegador de mods no aplicativo CurseForge e para baixar automaticamente mods de pacotes importados do CurseForge; salvo localmente e nunca empacotado.\r
\r
settings-cf-enabled = Habilitar integração do CurseForge\r
\r
settings-cf-enabled-hint = Desativa todas as chamadas de API do CurseForge. Importações sem chaves e downloads do Modrinth continuam funcionando.\r
\r
settings-cf-get-key = Obtenha sua chave de API do CurseForge em console.curseforge.com\r
\r
settings-cf-placeholder-saved = ••••••••••••(salvo — cole uma nova chave para substituir)\r
\r
settings-cf-placeholder = Cole a sua chave de API do CurseForge\r
\r
settings-cf-save-title = Salvar a chave da API do CurseForge (limpa em branco)\r
\r
settings-cf-saved = Salvo. Os pacotes importados do CurseForge resolverão seus downloads de mods.\r
\r
settings-cf-cleared = Limpo. O fluxo de chaves zero (Modrinth core mods + importação manual) permanece ativo.\r
\r
settings-a11y-title = Acessibilidade\r
\r
settings-a11y-desc = Perfis assistivos que adaptam sugestões, instalações e configuração de pré-lançamento para leitores de tela e legendas.\r
\r
settings-blind-title = Modo cego\r
\r
settings-blind-desc = Navegação em leitor de tela e áudio. Sugira acesso ao Minecraft e mods de áudio espacial no Tecido; Tecido é altamente recomendado através de Vanilla ou Horizonte.\r
\r
settings-blind-aria = Modo Cego (leitor de tela e navegação em áudio): sugere acesso ao Minecraft no Fabric e recomenda Tecido sobre o Vanilla ou o Horizonte\r
\r
settings-blind-toggle = Ativar/desativar modo cego\r
\r
settings-deaf-title = Modo Padrão\r
\r
settings-deaf-desc = Legendas & covas sonoras visuais. Envia showSubtitles:true em options.txt antes de cada lançamento e sugere mods de tecido com som visual.\r
\r
settings-deaf-aria = Modo Deaf (legendas e cules sonoros visuais): impõe legendas verdadeiras em options.txt antes de serem lançadas e sugere mods de Tecido com som visual\r
\r
settings-deaf-toggle = Ativar/Desativar Modo de FC\r
\r
settings-a11y-status = O modo cego é { $blind }. O modo padrão é { $deaf}.\r
\r
settings-about-title = Sobre & Atualizações\r
\r
settings-about-desc = Construa informações e links de projetos.\r
\r
settings-about-version = TwilightMC { $version}\r
\r
settings-about-channel = Beta\r
\r
settings-github = GitHub repository\r
\r
settings-releases = Lançamentos (compilações estáveis)\r
\r
settings-report = Reportar um problema\r
\r
settings-kofi = Apoio ao Ko-fi\r
\r
settings-about-footer = Um lançador de Minecraft de código aberto. Vanilla, Tecido e Quilt hoje; mais carregadores aterrissam em marcos posteriores.\r
\r
## Edit instance\r
\r
edit-sections-aria = Instância de seções\r
\r
edit-back = Voltar ao início\r
\r
edit-components = Componentes de Versão\r
\r
edit-mods = Moderadores\r
\r
edit-screenshots = Screenshots\r
\r
edit-logs = Registros\r
\r
edit-settings = Confirgurações\r
\r
edit-components-title = Componentes de Versão\r
\r
edit-components-desc = A versão acumula esta instância com a qual se inicia.\r
\r
edit-components-mc = Minecraft { $version}\r
\r
edit-components-loader = Carregador: { $loader}\r
\r
edit-components-last = Última reprodução: { $date}\r
\r
edit-components-never = Nunca\r
\r
edit-components-future = A troca de componente de versão (cima/downgrade com progressão) fica em um marco posterior.\r
\r
edit-mods-desc = Todo .jar da pasta mods da instância; alterando renomeia no lugar.\r
\r
edit-mods-installed = Instalado ({ $count})\r
\r
edit-filter-mods = Filtrar mods instalados…\r
\r
edit-get-more-mods-title = Procurar e instalar mods diretamente do Modrinth\r
\r
edit-get-more-mods = Obter Mais Mods\r
\r
edit-enable = Habilitado\r
\r
edit-disable = Desligado\r
\r
edit-delete-mod = Excluir { $name}\r
\r
edit-mods-loading = Carregando mods…\r
\r
edit-mods-empty = Sem mods instalados - use Add Mod para escolher arquivos .jar ou Obter Mais Mods.\r
\r
edit-add-mod = Add Mod\r
\r
edit-open-mods = Abrir pasta de mods\r
\r
edit-open-mods-title = Abre a pasta de mods da instância\r
\r
edit-worlds = Mundos\r
\r
edit-worlds-title = Mundos\r
\r
edit-worlds-desc = Mundos de um jogador em minecraft/saves. Os backups são arquivos zipados na pasta de backups.\r
\r
worlds-installed = Mundos ({ $count})\r
\r
worlds-launch = Reproduzir\r
\r
worlds-launch-title = Lança o jogo diretamente em { $name}\r
\r
worlds-backup = Backup\r
\r
worlds-backup-title = Zips { $name } na pasta de backups\r
\r
worlds-backup-done = Foi feito backup de { $name } → { $path}\r
\r
worlds-loading = Carregando mundos…\r
\r
worlds-empty = Nenhum mundo ainda — crie um no jogo e apareça aqui.\r
\r
worlds-backups = Backups ({ $count})\r
\r
worlds-backups-empty = Nenhum backup ainda — use Backup para compactar um mundo.\r
\r
worlds-open-backups = Abrir Pasta Backups\r
\r
worlds-open-backups-title = Abrir a pasta de backups da instância\r
\r
worlds-restore-title = Restaura o mundo dentro de { $name } de volta para a pasta de saves\r
\r
worlds-restore-confirm-title = Restaurar este backup?\r
\r
worlds-restore-confirm = Restaurar o mundo dentro de { $name } substitui a pasta do mundo atual com o mesmo nome. O jogo não deve ser executado.\r
\r
worlds-restore-done = Restaurou o mundo a partir de { $name}.\r
\r
edit-resourcepacks = Pacotes de Recursos\r
\r
edit-resourcepacks-title = Pacotes de Recursos\r
\r
edit-resourcepacks-desc = Pacote de arquivos em minecraft/resourcepacks, a mais nova primeiro.\r
\r
edit-shaderpacks = Pacotes de Shader\r
\r
edit-shaderpacks-title = Pacotes de Shader\r
\r
edit-shaderpacks-desc = Arquivos de Shader em minecraft/shaderpacks, os mais novos primeiro.\r
\r
packs-installed = Instalado ({ $count})\r
\r
packs-loading = Carregando pacotes…\r
\r
packs-empty = Sem pacotes ainda — baixe um do Modrinth ou importe um .zip.\r
\r
packs-browse-packs = Navegue pelos pacotes de recursos no Modrinth\r
\r
packs-browse-shaders = Navegar pelos Pacotes de Shader no Modrinth\r
\r
packs-browse-title = Pesquisa Modrinth por pacotes compatíveis com esta construção\r
\r
packs-add = Importar .zip…\r
\r
packs-add-title = Escolha os arquivos dos pacotes para importar\r
\r
packs-open-packs = Abrir Pasta dos Pacotes de Recurso\r
\r
packs-open-packs-title = Abrir a pasta de recursos\r
\r
packs-open-shaders = Abrir Pasta de Pacotes de Shader\r
\r
packs-open-shaders-title = Abrir a pasta Shaderpacks\r
\r
packs-download = BAIXAR\r
\r
packs-download-title = Baixa o pacote selecionado na pasta de pacotes\r
\r
packs-downloaded = Baixado { $name}.\r
\r
packs-delete-confirm-title = Excluir este pacote?\r
\r
packs-delete-confirm = Remove { $name } da pasta de pacotes para sempre.\r
\r
packs-fonts-confirm-title = Pacote de recursos contém fontes\r
\r
packs-fonts-confirm =\r
    { $name } contém { $count } { $count ->\r
        [one] arquivo de fonte\r
       *[other] arquivos de fonte\r
    }: { $fonts }.\r
    \r
    \r
    \r
    Minecraft 1.20.5 e mais recente podem executar código de uma fonte maliciosa .ttf em um pacote de recursos (Minecraft2Shell). Apenas importe pacotes que você confia.\r
\r
packs-fonts-confirm-action = Importar mesmo assim\r
\r
packs-fonts-cancelled = Importação cancelada: { $name } contém fontes e não foi copiado.\r
\r
screenshots-copy-image = Copiar imagem\r
\r
screenshots-copy-path = Copiar Caminho\r
\r
screenshots-copied-image = Imagem copiada para área de transferência.\r
\r
screenshots-copied-path = Caminho copiado para área de transferência.\r
\r
screenshots-open-folder = Abrir pasta\r
\r
screenshots-copy-image-error = Captura de tela ainda não carregada.\r
\r
screenshots-preview-unavailable = Pré-visualização indisponível\r
\r
logs-copy-log = Copiar Log\r
\r
logs-copied-log = Log copiado para a área de transferência.\r
\r
logs-empty-content = (arquivo de log vazio)\r
\r
logs-select-hint = Selecione um relatório de log ou erro para visualizar seu conteúdo.\r
\r
screenshots-delete-confirm-title = Excluir captura de tela?\r
\r
screenshots-delete-confirm = Remove { $name } da pasta de capturas de tela para sempre.\r
\r
screenshots-deleted = Tela excluída.\r
\r
edit-screenshots-title = Screenshots\r
\r
edit-screenshots-desc = A cada PNG em minecraft/screenshots, a mais recente primeiro.\r
\r
edit-screenshots-loading = Carregando capturas de tela…\r
\r
edit-screenshots-empty = Nenhuma captura de tela ainda — pressione F2 no jogo para capturar uma.\r
\r
edit-open-screenshots = Abrir Pasta Capturas de Tela\r
\r
edit-open-screenshots-title = Abrir a pasta de capturas de tela\r
\r
edit-logs-title = Registros\r
\r
edit-logs-desc = Registre arquivos em minecraft/logs, os primeiros são os mais novos jogos ao vivo. A saída renderiza na gaveta do console.\r
\r
edit-logs-loading = Carregando logs…\r
\r
edit-logs-empty = Nenhum arquivo de log ainda — os logs aparecem depois do primeiro lançamento.\r
\r
edit-open-log-title = Abre este arquivo de log\r
\r
edit-open-console = Abrir console\r
\r
edit-open-logs = Abrir Pasta de Logs\r
\r
edit-open-logs-title = Abrir a pasta de logs\r
\r
edit-open-crash-reports = Relatórios de erros\r
\r
edit-open-crash-reports-title = Abrir a pasta de relatórios de travamento\r
\r
edit-settings-title = Configurações da Instância\r
\r
edit-settings-desc = Layout em disco desta instância.\r
\r
edit-name = Nome da instância\r
\r
edit-name-desc = O nome de exibição através da grade e do painel de contexto; o id da pasta permanece fixo.\r
\r
edit-game-folder = Pasta do jogo: { $path}\r
\r
edit-mods-folder = Pasta dos mods: { $path}\r
\r
edit-icon-title = Ícone da instância\r
\r
edit-icon-desc = Escolha um ícone do launcher empacotado, um Twemoji ou uma imagem personalizada.\r
\r
edit-change-icon = Alterar ícone…\r
\r
edit-export-title = Exportação\r
\r
edit-export-desc = Um .zip mantém todos os arquivos integrais. A . wpack é um pacote de 7z de mods, configurações, pacotes de recursos e sombreamento - logs, relatórios de falha e nativos são ignorados.\r
\r
edit-export-zip = Exportar .zip\r
\r
edit-export-twpack = Export .twpack\r
\r
edit-cleanroom-title = Aviso (Usuários Avançados)\r
\r
edit-cleanroom-body = CleanroomMC é executado 1.12.2 no Java moderno (21+). NÃO o use a menos que você entenda como ele funciona - é propenso a travar e apenas um subconjunto limitado de mods da Forja suportam isso.\r
\r
edit-future = Renomeando, alterando o carregador e por instância o java substitui o terreno em um marco posterior; use o painel de contexto para grupos e cópias.\r
\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] é\r
       *[other] estão\r
    } ainda não instalado — recomendado para o seu perfil de acessibilidade. Dependências necessárias (ex. Fabric API) instaladas automaticamente.\r
\r
edit-assist-install = Instalar Mods de Acessibilidade recomendados\r
\r
edit-assist-installing = Instalando…\r
\r
edit-assist-installed = Mods de acessibilidade instalados.\r
\r
## New instance wizard\r
\r
wizard-type-releases = Versões\r
\r
wizard-type-snapshots = Snapshots\r
\r
wizard-type-betas = Betas\r
\r
wizard-type-alphas = Alphas\r
\r
wizard-type-experiments = Experimentos\r
\r
wizard-loader-none = Nenhuma\r
\r
wizard-choose-icon = Escolha um ícone de instância\r
\r
wizard-change = Troca\r
\r
wizard-icon = Ícone\r
\r
wizard-instance-name-version = Nome da instância ({ $version})\r
\r
wizard-instance-name = Nome da instância\r
\r
wizard-group = grupo\r
\r
wizard-no-group = Sem grupo\r
\r
wizard-loading-versions = Carregando lista de versão…\r
\r
wizard-retry = Repetir\r
\r
wizard-type-release = Versão\r
\r
wizard-type-snapshot = Snapshot\r
\r
wizard-type-beta = Beta\r
\r
wizard-type-alpha = Transparência\r
\r
wizard-type-experiment = Experimento\r
\r
wizard-version = Versão\r
\r
wizard-released = Lançado\r
\r
wizard-type = tipo\r
\r
wizard-latest = último\r
\r
wizard-no-versions = Nenhuma versão corresponde a este filtro.\r
\r
wizard-search = Pesquisar versões…\r
\r
wizard-shown = { $count } mostrado\r
\r
wizard-types = Tipo\r
\r
wizard-mod-loader = Mod loader\r
\r
wizard-unsupported = Este mod loader ainda não é suportado.\r
\r
wizard-no-loader = Nenhum mod loader selecionado.\r
\r
wizard-horizon-note = Motor nativo do Rust lança: lança mundos baunilha sem Java, usando a loja de ativos verificada. Defina o caminho binário Horizon em Configurações > Motor Horizonon antes do primeiro lançamento.\r
\r
wizard-cleanroom-title = Aviso (Usuários Avançados)\r
\r
wizard-cleanroom-body = CleanroomMC é executado 1.12.2 no Java moderno (21+). NÃO o use a menos que você entenda como ele funciona - é propenso a travar e apenas um subconjunto limitado de mods da Forja suportam isso.\r
\r
wizard-cleanroom-version = A Limpeza executa apenas o Minecraft 1.12.2 — selecione essa versão para continuar.\r
\r
wizard-legacy-warning = O Fabric Legacy destina-se ao Minecraft { $version } e mais antigo; versões mais recentes devem usar o Tecido regular.\r
\r
wizard-legacy-recommended = O Minecraft { $version } remonta à Tecido moderno — Tecido Legado é o carregador recomendado para ele.\r
\r
wizard-blind-notice = Aviso no Modo Cego: o Narrador integrado do Minecraft Vanilla não possui navegação mundial 3D e inspeção de blocos. Recomendamos fortemente selecionar Tecido ou Quilt com Acesso ao Minecraft.\r
\r
wizard-a11y-mods = Mods de acessibilidade\r
\r
wizard-a11y-installed = Instalado logo após a instância ser criada.\r
\r
wizard-a11y-qfapi = Resolvidas dependências através de QFAPI.\r
\r
wizard-loader-version = Versão do carregador\r
\r
wizard-loading-builds = Carregando compilações…\r
\r
wizard-build-placeholder = versão (vazio = mais recente estável)\r
\r
wizard-build-unavailable = Lista de compilação indisponível - digite uma versão.\r
\r
wizard-latest-stable = Último estável\r
\r
wizard-unstable = (instável)\r
\r
wizard-help = Socorro\r
\r
wizard-help-title = Abre o README do projeto\r
\r
wizard-selected = Minecraft selecionado { $version}\r
\r
wizard-pick = Escolha uma versão para continuar\r
\r
wizard-create-title = Criar a instância\r
\r
wizard-creating = Criando…\r
\r
wizard-warning-icon = Instância criada, mas o ícone não pôde ser aplicado: { $error}\r
\r
wizard-warning-group = Instância criada, mas o grupo não pôde ser definido: { $error}\r
\r
wizard-warning-group-append = O grupo não pôde ser definido: { $error}\r
\r
wizard-warning-mod = Instância criada, mas { $mod } não pôde ser instalada: { $error}\r
\r
wizard-warning-mod-append = { $mod } não pôde ser instalado: { $error}\r
\r
wizard-platforms-aria = Fontes da instância\r
\r
wizard-custom = Personalizado\r
\r
wizard-import = Importação\r
\r
wizard-import-title = Importar um arquivo de instância\r
\r
wizard-import-filter = Arquivos da instância\r
\r
wizard-import-note = Inspecione um Prism/MultiMC ou um CurseForge .zip, ou um .mrpack / .twpack, então escolha o nome e o grupo da instância.\r
\r
wizard-import-url = Caminho ou URL do arquivo\r
\r
wizard-import-inspect = Visualizar\r
\r
wizard-import-inspecting = Inspecionando…\r
\r
wizard-import-browse = Navegar…\r
\r
wizard-import-source-required = Escolha um arquivo ou cole a URL primeiro.\r
\r
wizard-import-preview-hint = Inspecione um arquivo para visualizar seu formato, a versão do Minecraft e o mod loader.\r
\r
wizard-import-format-prism = Prisma / MultiMC\r
\r
wizard-import-format-curseforge = Fornalha\r
\r
wizard-import-format-modrinth = Mariposa\r
\r
wizard-import-format-twpack = TwilightPack\r
\r
wizard-import-loader-none = Vanilla\r
\r
wizard-import-loader-fabric = Tecido\r
\r
wizard-import-loader-quilt = Preto\r
\r
wizard-import-loader-forge = Forjar\r
\r
wizard-import-loader-neoforge = Forja\r
\r
wizard-import-loader-legacyfabric = Tecido Legado\r
\r
wizard-import-loader-cleanroom = Limpeza\r
\r
wizard-import-loader-horizon = Horizonte\r
\r
wizard-import-entries = { $count } arquivos\r
\r
wizard-import-overrides = { $count } sobrescritas\r
\r
wizard-import-missing-title = Mods que precisam de download manual\r
\r
wizard-import-missing-hint = Nenhuma chave de API do CurseForge está configurada, ou o autor bloqueia downloads de terceiros. Abra cada projeto em seu navegador e coloque os jars na pasta de mods da instância.\r
\r
wizard-import-open-mod = Abrir projeto { $id}\r
\r
wizard-import-required = Obrigatório\r
\r
wizard-import-success = Importado “{ $name}”.\r
\r
wizard-import-missing-status = { $count } mod(s) ainda precisam de um download manual.\r
\r
wizard-import-finish = Acabamento\r
\r
wizard-import-install = Importar instância\r
\r
wizard-import-installing = Importando…\r
\r
wizard-coming-soon = Em breve\r
\r
wizard-soon = Em breve\r
\r
wizard-refresh = atualizar\r
\r
wizard-refresh-versions-title = Recarregar a lista de versões do Minecraft\r
\r
wizard-refresh-loaders-title = Recarregar as compilações do mod loader\r
\r
wizard-loader-none-label = Nenhuma\r
\r
wizard-loader-neoforge = Forja\r
\r
wizard-loader-horizon = Horizonte (rust)\r
\r
wizard-unsupported-short = não suportado\r
\r
assist-minecraft-access-hint = Core: leitor de tela e navegação espacial 3D\r
\r
assist-sound-physics-hint = Opcional: acústica espacial e echoes direcionais\r
\r
assist-echosight-hint = Radar e legendas prioritárias de som direcional\r
\r
assist-subtitles-hint = Marcadores de legendas direcionais no mundo\r
\r
assist-visible-sound-hint = Sons de bloco/entidade no mundo\r
\r
assist-soundsight-hint = Anel e legendas aprimoradas de ameaças visuais\r
\r
## Modrinth browser\r
\r
modrinth-title = Navegar e Baixar Mods\r
\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}\r
\r
modrinth-categories = categorias\r
\r
modrinth-sort = Ordenar\r
\r
modrinth-sort-relevance = Relevância\r
\r
modrinth-sort-downloads = Mais Baixados\r
\r
modrinth-sort-updated = Mais recentemente atualizados\r
\r
modrinth-sort-newest = Recentes\r
\r
modrinth-search = Pesquisar mods de Modrinth…\r
\r
browser-search-modrinth-mod = Pesquisar mods de Modrinth…\r
\r
browser-search-modrinth-resourcepack = Pesquisar pacotes de recursos do Moeda,…\r
\r
browser-search-modrinth-shader = Pesquisar shaders de Modrinth…\r
\r
browser-search-curseforge-mod = Pesquisar mods do CurseForge…\r
\r
browser-search-curseforge-resourcepack = Pesquisar pacotes de recursos do CurseForge…\r
\r
browser-search-curseforge-shader = Pesquisar shaders do CurseForge…\r
\r
modrinth-searching = Procurando Modrinth…\r
\r
modrinth-type-to-search = Digite para pesquisar.\r
\r
modrinth-no-results = Nenhum mod para MC { $version }{ $loader } corresponde a "{ $query}".\r
\r
modrinth-installed = Instalado\r
\r
modrinth-queued = na fila\r
\r
modrinth-by = por { $author } · { $downloads } downloads\r
\r
modrinth-by-author = por { $author}\r
\r
modrinth-download-count = { $downloads } downloads\r
\r
modrinth-unknown-author = desconhecido\r
\r
modrinth-select = Selecione um mod para inspecioná-lo.\r
\r
modrinth-version = Versão\r
\r
modrinth-loading-versions = Carregando versões…\r
\r
modrinth-latest = Última ({ $version})\r
\r
modrinth-latest-compatible = Última compatibilidade\r
\r
modrinth-no-mods = Nenhum mod selecionado\r
\r
modrinth-selected =\r
    { $count } { $count ->\r
        [um] mod\r
       *[outros] mods\r
    } selecionado\r
\r
modrinth-clear = Limpar\r
\r
modrinth-review = Revisar e Confirmar…\r
\r
modrinth-review-title = Estágios cada mod enfileirado mais as suas dependências necessárias para confirmação\r
\r
modrinth-filters = Filtros\r
\r
modrinth-selected-version = Versão selecionada\r
\r
modrinth-select-for-download = Selecione para baixar\r
\r
modrinth-remove-from-queue = Remover da fila\r
\r
curseforge-key-required = A busca no CurseForge precisa da sua chave de API pessoal.\r
\r
curseforge-key-hint = Adicione-a nas Configurações → Chaves API ou instale mods manualmente: baixe o .jar no seu navegador e use Adicionar na aba Mods.\r
\r
curseforge-install = Instale\r
\r
curseforge-installed = Instalado { $name}.\r
\r
curseforge-imported = Importado { $name } para a pasta de mods.\r
\r
curseforge-blocked = Download bloqueado\r
\r
curseforge-fallback-title = Download manual necessário\r
\r
curseforge-fallback-desc = { $name } está bloqueado para distribuição direta, então o launcher não pode baixá-lo. Abra no seu navegador para baixar e, em seguida, importe o .jar baixado.\r
\r
curseforge-open-browser = Abrir no Navegador\r
\r
curseforge-import-jar = Importar .jar baixado…\r
\r
modrinth-category-optimization = Otimização\r
\r
modrinth-category-utility = Utilidade\r
\r
modrinth-category-library = Biblioteca\r
\r
modrinth-category-worldgen = Geração mundial\r
\r
modrinth-category-accessibility = Acessibilidade\r
\r
modrinth-category-technology = Tecnologia\r
\r
modrinth-category-adventure = Aventura\r
\r
modrinth-category-decoration = Decoração\r
\r
modrinth-category-mobs = Criaturas\r
\r
modrinth-category-equipment = Equipamentos\r
\r
modrinth-category-food = Alimentação\r
\r
modrinth-category-storage = Armazenamento\r
\r
modrinth-category-transportation = Transporte\r
\r
modrinth-category-game-mechanics = Mecânicas de jogo\r
\r
## Mod download review\r
\r
review-title = Confirmar download\r
\r
review-desc = Você está prestes a baixar os seguintes mods - apenas linhas com uma verificação serão baixados.\r
\r
review-resolving = Resolvendo mods e suas dependências…\r
\r
review-mod = Mod\r
\r
review-version = Versão\r
\r
review-file = Arquivo\r
\r
review-source = fonte\r
\r
review-size = Tamanho\r
\r
review-required-by = necessário por { $mods}\r
\r
review-already-installed = já está instalado\r
\r
review-selection = sua seleção\r
\r
review-advisory = Ignorado: { $note}\r
\r
review-empty = A fila está vazia.\r
\r
review-downloading =\r
    Baixando { $count } { $count ->\r
        [one] arquivo\r
       *[other] arquivos\r
    }…\r
\r
review-will-download = { $selected } de { $total } linhas serão baixadas\r
\r
review-back = Anterior\r
\r
review-confirm = Confirmar e baixar\r
\r
review-confirm-button = Baixando…\r
\r
review-confirm-title = Transferir todos os arquivos verificados (verificado) na pasta de mods desta instância\r
\r
review-downloaded =\r
    Baixado { $count } { $count ->\r
        [one] mod file\r
       *[other] mod files\r
    }.\r
\r
review-download-failed = Download falhou: { $error}\r
\r
## Pack install modals\r
\r
install-title = Install Modpack\r
\r
install-reading = Lendo o pacote…\r
\r
install-instance-name = Nome da instância\r
\r
install-busy = Instalando…\r
\r
install-confirm = Install Modpack\r
\r
install-title-attr = Estágio os downloads do pacote e substitui em uma nova instância\r
\r
install-files = { $count } arquivos\r
\r
install-downloaded-title = { $downloads } baixado, { $overrides } substituições extraídas\r
\r
install-vanilla = Vanilla\r
\r
install-latest-stable = (mais recente estável)\r
\r
twpack-title = Import .twpack\r
\r
twpack-reading = Lendo o pacote…\r
\r
twpack-desc = Os mods, configurações, pacotes de recursos e pacotes de shader — nunca registros, relatórios de falha ou nativos. Cada caminho de arquivo é validado antes da extração.\r
\r
twpack-import-busy = Importando…\r
\r
twpack-import = Import .twpack\r
\r
twpack-import-title = Valida cada caminho do arquivo e em seguida extrai uma nova instância\r
\r
twpack-entries = { $count } entradas\r
\r
## Icon picker\r
\r
icons-title = Ícone da instância\r
\r
icons-close = FECHAR\r
\r
icons-close-aria = Fechar seletor de ícones\r
\r
icons-sources-aria = Fontes dos ícones\r
\r
icons-tab-prism = Prisma / Freesm\r
\r
icons-tab-legacy = Clássico (Freism 32×32)\r
\r
icons-tab-twemoji = Twemoji\r
\r
icons-tab-custom = Imagem personalizada…\r
\r
icons-choose-aria = Escolha um ícone de instância\r
\r
icons-custom-desc = Escolha uma PNG, JPG, SVG, WEBP ou ICO a partir do disco. O arquivo foi copiado para o diretório de instância para que a instância permaneça auto-contida.\r
\r
icons-copying = Copiando…\r
\r
icons-choose-file = Escolher arquivo…\r
\r
## Accent picker\r
\r
accent-builtin = integrado\r
\r
accent-preset-title = { $name } sotaque\r
\r
accent-preset-aria = { $name } cor de destaque\r
\r
accent-custom = Cor de acento personalizada\r
\r
accent-hex = Valor hexadecimal de realce\r
\r
accent-invalid = hexadecimal inválido\r
\r
accent-live = visualização ao vivo\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = Visualização 3D indisponível\r
\r
skin-outer-toggle = Alternar a camada exterior do chapéu/jaqueta\r
\r
skin-outer = Camada externa: { $state}\r
\r
## Servers\r
\r
servers-title = Servidores e P2P\r
\r
servers-new = Novo Servidor\r
\r
servers-scanning = Verificando servidores…\r
\r
servers-empty-title = Ainda não há servidores locais\r
\r
servers-empty-body = Crie um com o mago — Vanilla, Papel Purpur, Tecido ou o Abóbora-nativo do Rust.\r
\r
server-state-running = Executando\r
\r
server-state-starting = Iniciando\r
\r
server-state-stopping = Parando\r
\r
server-state-stopped = Parado\r
\r
server-connect = Conectar Minekube\r
\r
server-tunnel-active = Túnel ativo\r
\r
server-waiting-endpoint = Aguardando o endpoint…\r
\r
server-offline = Desconectado\r
\r
server-copy-share = Copiar link de compartilhamento\r
\r
server-start-tunnel = Comece a ativar o túnel\r
\r
server-reinstall-connect = (Re)Instalar plugin Connect\r
\r
server-offline-notice = Aviso de servidor offline: Com o modo online-=false, qualquer um pode se conectar usando qualquer nome de usuário ou spoof administrator UUIDs.\r
\r
server-install-authme = Instalar AuthMeReloaded (Recomendado para servidores offline)\r
\r
server-graceful-stop = Parada de Gracioso\r
\r
server-start = Iniciar\r
\r
server-restart = Reiniciar\r
\r
server-open-folder = Abrir pasta\r
\r
server-edit-properties = Editar Propriedades\r
\r
server-delete = excluir\r
\r
server-no-output = Nenhuma saída ainda — inicie o servidor.\r
\r
server-console-running = comando do console…\r
\r
server-console-stopped = inicie o servidor primeiro\r
\r
server-props-aria = Editar propriedades do servidor\r
\r
server-props-title = server.properties — { $id}\r
\r
server-props-saved = Propriedades salvas — reinicie o servidor para aplicar.\r
\r
server-action-failed = Ação do servidor falhou\r
\r
server-save-failed = Falha ao salvar\r
\r
server-authme-installed = AuthMeReloaded instalado em plugins/.\r
\r
server-connect-installed = Plugin Minekube Connect instalado em plugins/.\r
\r
server-share-copied = Compartilhe o endereço copiado — envie para seus amigos!\r
\r
server-share-copy-failed = Falha ao copiar — selecione o endereço manualmente.\r
\r
server-delete-title = Excluir servidor?\r
\r
server-delete-message = Isto remove o diretório do servidor e todos os arquivos dentro dele.\r
\r
server-created = Servidor { $name } criado.\r
\r
server-orphaned-badge = Órfão (Executando)\r
\r
server-kill-orphaned = Matar Processo Órfão\r
\r
server-connect-status-disabled = Desabilitado\r
\r
server-connect-instructions = Amigos se juntam à internet através do endereço de compartilhamento enquanto o servidor roda — sem encaminhamento de porta. O endereço parece com seu nome.connect.minekube.net.\r
\r
server-connect-enable = Ativar conexão\r
\r
server-connect-disable = Desativar Conexão\r
\r
server-connect-install = Instalar Plugin\r
\r
server-connect-remove = Remover Conexão\r
\r
server-connect-enabled-toast = Minekube Connect ativado - o plugin instala no início do servidor.\r
\r
server-connect-disabled-toast = Conexão Minekube desativada.\r
\r
server-connect-removed = Plugin Minekube Connect removido.\r
# server control panel\r
\r
servers-manage = Administrar\r
\r
server-tab-console = Console\r
\r
server-tab-files = arquivos\r
\r
server-tab-properties = propriedades\r
\r
server-tab-startup = Startup\r
\r
server-tab-backups = Backups\r
\r
server-tab-network = Rede\r
\r
server-metric-cpu = cpu\r
\r
server-metric-memory = Memória\r
\r
server-metric-disk = Disco\r
\r
server-metric-uptime = Tempo em atividade\r
\r
server-metric-state = Estado:\r
\r
server-metric-disk-hint = Tamanho total da pasta do servidor.\r
\r
server-address-label = Endereço do Servidor\r
\r
server-address-copied = Endereço do servidor copiado.\r
\r
server-copy-address = Copiar endereço do servidor\r
\r
server-props-native-hint = Os servidores nativos mantêm sua porta em Pumpkin.toml — apenas a porta do servidor é aplicada aqui.\r
\r
server-startup-preview = Comando de inicialização\r
\r
server-startup-memory-min = Mínimo de memória (MiB)\r
\r
server-startup-memory-max = Máximo de memória (MiB)\r
\r
server-startup-port = Porta\r
\r
server-startup-jvm-flags = Sinalizadores JVM personalizados\r
\r
server-startup-jvm-hint = Separado por espaço; inserido antes dos sinalizadores de memória.\r
\r
server-startup-java = Executar Java\r
\r
server-startup-java-hint = Em branco escolhe o melhor tempo de execução auto-detectado para a versão do servidor.\r
\r
server-startup-eula = Aceitar automaticamente o EULA\r
\r
server-startup-eula-hint = Escreve eula=true no início; off mantém a aceitação pendente até você editar eula.txt.\r
\r
server-startup-running-block = Pare o servidor antes de editar sua inicialização.\r
\r
server-startup-saved = Inicialização salva — aplicada no próximo início.\r
\r
server-files-name = Nome:\r
\r
server-files-size = Tamanho\r
\r
server-files-modified = Modificado\r
\r
server-files-new-folder = Adicionar uma pasta\r
\r
server-files-folder-name = Nome Pasta\r
\r
server-files-folder-created = Pasta criada.\r
\r
server-files-upload = Enviar Arquivos\r
\r
server-files-uploaded = { $count } arquivo(s) enviado(s).\r
\r
server-files-archive = Arquivo selecionado\r
\r
server-files-archived = Arquivado para { $name}\r
\r
server-files-delete-selected = Excluir Selecionados\r
\r
server-files-delete-confirm = Excluir { $count } entradas selecionadas?\r
\r
server-files-deleted = { $count } item(s) excluído(s).\r
\r
server-files-not-editable = Apenas as configurações de texto podem ser editadas aqui - use a Pasta Aberta para outros arquivos.\r
\r
server-files-empty = Esta pasta está vazia.\r
\r
server-files-editor-title = Editor de texto\r
\r
server-files-unsaved = Alterações não salvas\r
\r
server-files-discard = Descartar\r
\r
server-files-saved = Arquivo salvo.\r
\r
server-backups-desc = Backups zip das configurações de mundo e identidade na pasta de backups do servidor.\r
\r
server-backups-create = Criar Backup\r
\r
server-backups-created = Criado\r
\r
server-backups-created-toast = Backup criado.\r
\r
server-backups-empty = Nenhum backup ainda.\r
\r
server-backups-restore = Restaurar backup?\r
\r
server-backups-restore-confirm = Restaurar { $name } sobre os arquivos atuais do servidor?\r
\r
server-backups-restored = Backup restaurado — reinicie o servidor para aplicar.\r
\r
server-backups-delete-confirm = Excluir { $name}?\r
\r
server-network-connect-desc = Minekube Connect fornece a este servidor um endereço de compartilhamento público. Habilite no assistente de criação.\r
\r
## New server wizard\r
\r
newserver-title = Novo Servidor\r
\r
newserver-aria = Novo servidor\r
\r
newserver-step1 = Escolha o software do servidor.\r
\r
newserver-checking = Verificando as versões disponíveis…\r
\r
newserver-cpu = Hospedar o alvo da CPU: { $target } — compilações nativas são correspondidas a ela ({ $label}).\r
\r
newserver-step2 = Escolha a versão de { $software}.\r
\r
newserver-fetching = Buscando versões…\r
\r
newserver-step3 = Nome, porta e memória.\r
\r
newserver-name = Nome do servidor\r
\r
newserver-name-placeholder = Meu Servidor\r
\r
newserver-port = Porta\r
\r
newserver-memory = Memória: { $min }-{ $max } MiB\r
\r
newserver-max-below-min = O máximo de memória está abaixo do min — a bandeira é ignorada.\r
\r
newserver-step4 = Quem pode acessar o servidor?\r
\r
newserver-local = Apenas Local\r
\r
newserver-local-desc = LAN e localhost — sem túnel.\r
\r
newserver-connect = Ativar o túnel Minekube Connect\r
\r
newserver-connect-desc = Amigos se juntam pela internet sem encaminhamento de portas (connect.minekube.com).\r
\r
newserver-offline = Modo Offline (online-mode=false)\r
\r
newserver-offline-desc = Permite clientes de terceiros ou rachados. TwilightMC recomenda AuthMeReloaded para esses servidores.\r
\r
newserver-offline-warning = Aviso de servidor offline: Com online-mode=false, qualquer pessoa pode conectar usando qualquer nome de usuário ou spoof administrator UIDs. Você pode instalar o AuthMeReloaded a partir do cartão do servidor 1 clique depois.\r
\r
newserver-create = Criar um servidor\r
\r
newserver-creating = Criando…\r
\r
newserver-next-networking = Próximo: Rede\r
\r
newserver-next = Próximo\r
\r
newserver-back = Anterior\r
\r
software-paper-note = Servidor Bukkit de alto desempenho\r
\r
software-purpur-note = Bifurcação de papel, máxima configurabilidade\r
\r
software-vanilla-note = Servidor oficial da Mojang\r
\r
software-fabric-note = Carregador de mods leve\r
\r
software-pumpkin-note = Servidor nativo multi-threaded\r
\r
software-velocity-note = Proxy moderno (sem mundo)\r
\r
software-forge-note = Carregador de mods — auto-instalador\r
\r
software-neoforge-note = Carregador de Mods, auto-instalador\r
\r
software-steel-note = Servidor nativo, download automático\r
\r
## BareBones gate\r
\r
barebones-title = Modelo de Ossos necessário\r
\r
barebones-aria = Modelo de Ossos necessário\r
\r
barebones-message = CleanroomMC requer os mods do BareBones Template (Cleanroom) (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) para inicializar 1.12.2 de forma segura.\r
\r
barebones-install = Instalar mods de núcleo do Modrinth — nenhuma chave necessária\r
\r
barebones-install-note = Fugue, MixinBooter, ConfigAnytime por 1.12.2 (forja)\r
\r
barebones-import = Importar ficheiro .zip descarregado…\r
\r
barebones-import-note = Pacote de CurseForge zip (manifest.json + substituições)\r
\r
barebones-open = Modelo de BareBones aberto no Forno CurseForge\r
\r
barebones-open-note = Baixe o arquivo zip aqui, então importe-o acima\r
\r
barebones-scalar = O legado para escala é apenas CurseForge: a instalação com um clique cobre os outros três e o portão passa sem ele.\r
\r
barebones-close = FECHAR\r
\r
barebones-launch = Inicie 1.12.2\r
\r
barebones-installed =\r
    Instalado { $count } { $count ->\r
        [one] core mod\r
       *[other] core mods\r
    }: Fugue, MixinBooter, ConfigAnytime.\r
\r
barebones-scalar-note = O "Scalar" é "CurseForge" e foi ignorado — o portão está satisfeito sem ele. Importe o zip completo de "Banhos" se você quiser, também.\r
\r
barebones-imported =\r
    Importado { $name } { $version }: { $count } { $count ->\r
        [one] override arquivo\r
       *[other] sobrescreve arquivos\r
    }.\r
\r
barebones-skipped =\r
    { $count } { $count ->\r
        [one] listado arquivo de mod era\r
       *[other] identificado como arquivos de mod\r
    } não foram baixados — adicione uma chave API CurseForge em Configurações > Chaves API para buscá-los automaticamente.\r
\r
barebones-import-filter = Modpack CurseForge\r
\r
barebones-import-title = Importar um zip de modpack CurseForge\r
\r
## Install prompts\r
\r
install-modpack-title = Install Modpack\r
\r
install-modpack-drop = Arraste um .mrpack ou .twpack aqui\r
\r
install-modpack-or-paste = ou cole o caminho / URL abaixo\r
\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack.https://modrinth.com/…\r
\r
install-modpack-installing = Instalando…\r
\r
install-modpack-install = Instalar .mrpack\r
\r
delete-title = Excluir instância\r
\r
delete-body = Excluir { $name } e todos os seus arquivos de jogo?\r
\r
delete-move-trash = Mover para a lixeira\r
\r
delete-move-trash-title = Move a pasta para .twilight-trash ao lado da raiz das instâncias\r
\r
delete-permanently = Excluir permanentemente\r
\r
delete-permanently-title = Remove o diretório da instância permanentemente\r
\r
prompt-rename-title = Renomear instância\r
\r
prompt-rename-message = Escolha um novo nome de exibição para { $name}.\r
\r
prompt-rename-placeholder = Nome da instância\r
\r
prompt-rename-confirm = Renomear\r
\r
dialog-export-instance = Exportar instância\r
\r
dialog-export-twpack = Exportar instância como .twpack\r
\r
dialog-export-zip = Exportar instância como .zip\r
\r
filter-zip-archive = Arquivo compactado\r
\r
filter-twilight-pack = Pacote do Crepúsculo\r
\r
filter-images = Imagens\r
\r
filter-mods = Moderadores\r
\r
edit-add-mods-title = Adicionar mods\r
\r
dev-warning-banner = Modo desenvolvedor/não suportado: Builds de desenvolvedor não assinadas, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, e --developer-single-player são não suportadas e podem corromper mundos ou quebrar saves.\r
\r
dev-copy-command-unredacted = Copiar Comando de Lançamento Não redted (contém tokens)\r
\r
dev-copied-command-unredacted = Comando de inicialização não redacted copiado - mantenha-o privado.\r
\r
dev-unredacted-warning = Este comando contém tokens de sessão ao vivo. Copie-o apenas para depuração local e nunca compartilhá-lo.\r
\r
dev-provenance = Proveniência\r
\r
settings-dev-horizon = Bandeiras de desenvolvedor Horizon\r
\r
settings-dev-horizon-desc = Essas bandeiras afetam apenas o Horizon (Rust) é lançado e só são injetados enquanto o Modo de Desenvolvedor está ativado.\r
\r
settings-dev-horizon-offline = Definir HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (compilação de origem / não assinada)\r
\r
settings-dev-horizon-single-player = Pass --developer-single-player\r
\r
settings-dev-horizon-allow-unsigned = Permitir binários horizon não assinados ou locais de compilação de origem\r
\r
settings-dev-rss = RSS do processo\r
\r
settings-dev-cas-blobs = CAS blobs\r
\r
settings-dev-cas-size = CAS size\r
\r
settings-dev-last-launch = Últimas fases de lançamento\r
\r
settings-dev-phase-preflight = Pré-voo\r
\r
settings-dev-phase-assets = Mídias\r
\r
settings-dev-phase-natives = Nativos\r
\r
settings-dev-phase-spawn = Invocar\r
\r
settings-dev-phase-total = Total:\r
\r
settings-dev-ms = { $value } ms\r
\r
settings-dev-no-launch = Nenhuma inicialização medida ainda.\r
\r
settings-dev-history = Histórico de lançamento do desenvolvedor\r
\r
settings-dev-history-desc = Log de origem limitada para lançamentos feitos no Modo de Desenvolvedor.\r
\r
settings-dev-history-clear = Limpar Histórico\r
\r
settings-dev-history-clear-confirm = Limpar todos os lançamentos de desenvolvedores gravados?\r
\r
settings-dev-history-cleared = Histórico de lançamento de desenvolvedores apagado.\r
\r
settings-dev-history-empty = Nenhum desenvolvedor carregado registrado.\r
\r
settings-dev-history-flags = Bandeiras\r
\r
settings-dev-config-redacted = Chaves e tokens confidenciais são editados automaticamente.\r
\r
dev-mode-tap-hint = Toque em { $remaining } mais vezes para desbloquear o Modo de Desenvolvedor.\r
\r
dev-mode-disabled = Modo de desenvolvedor desativado.\r
\r
dev-mode-active = Modo de desenvolvedor\r
\r
dev-mode-badge = Desenvolvedores\r
\r
settings-dev-master = Ativar o Modo de Desenvolvedor\r
\r
settings-dev-master-desc = Interruptor mestre para diagnósticos, debug flags e proveniência do desenvolvedor Horizon. Desativando esta opção esconde todas as ferramentas do desenvolvedor imediatamente.\r
\r
about-brand-title = TwilightMC { $channel } v{ $version}\r
\r
about-workspace = Área de trabalho v{ $version}\r
\r
about-host = Host { $os } / { $arch}\r
\r
about-updates-title = Atualizações\r
\r
about-updates-desc = As atualizações são sempre sua escolha: TwilightMC nunca enquete um servidor em segundo plano ou instala nada sem seu clique.\r
\r
about-updates-deferred = Um botão "Verificar Atualizações" manual e com conhecimento do canal está no planejamento pré-bolso. Até lá, use a página de lançamentos para revisar tags e checksums.\r
\r
about-update-channel = Atualizar canal\r
\r
about-update-check = Procurar por atualizações\r
\r
about-update-checking = Checking GitHub Releases…\r
\r
about-update-current = Versão atual: { $version}\r
\r
about-update-latest = Mais recente em { $channel }: { $tag}\r
\r
about-update-newer = Uma versão mais recente está disponível.\r
\r
about-update-current-ok = Você está atualizado neste canal.\r
\r
about-update-open = Abrir Página de Lançamento\r
\r
about-update-notes = Notas da versão\r
\r
about-update-error = Verificação da atualização falhou: { $error}\r
\r
about-update-checksums = Verifique checksums.sha256 antes de executar qualquer compilação baixada.\r
\r
about-channels-title = Resumo do canal\r
\r
about-channel-stable = Estável\r
\r
about-channel-stable-desc = Lançamentos totalmente suportados; correções de bugs caem apenas no último Stable Menor.\r
\r
about-channel-star = Estrela (Beta)\r
\r
about-channel-star-desc = Congelamento completo em recursos do ramo beta; apenas correções de erros e polimento de terreno lá.\r
\r
about-channel-bolide = Bolide (Alpha)\r
\r
about-channel-bolide-desc = Prédios de visualização rápidos; formatos e bandeiras podem mudar entre versões.\r
\r
about-channel-snapshot = Snapshot\r
\r
about-channel-snapshot-desc = Rolando compilação principal, substituída em cada push; nunca retalhada.\r
\r
about-ecosystem-title = Ecossistema & suporte\r
\r
about-link-issues = Reportar um erro\r
\r
about-link-crowdin = Traduções do Crowdin\r
\r
about-link-cas = twilight-cas em crates.io\r
\r
about-link-discord = Comunidade do Discord\r
\r
about-support-title = Suporte voluntário\r
\r
about-support-desc = TwilightMC é gratuito, sem anúncios e sem telemetrias: cosméticos nunca são vendidos. Contribuições Ko-fi são voluntárias e vão para futuros custos de assinatura de código.\r
\r
about-security-title = Segurança e licenciamento\r
\r
about-security-desc = Os binários não estão assinados. Verifique os downloads contra checksums.sha256 e reproduza os fluxos de trabalho do GitHub Actions públicos antes de executar.\r
\r
about-license-desc = Licenças múltiplas: caixas de utilitários (incluindo twilight-cas) são Apache-2.0; o launcher e as caixas de aplicativos são AGPL-3.0-ou posteriores.\r
\r
about-credits-desc = Créditos: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin e Twitter Twemoji (CC-BY 4.0); graças a cheryy_on_top e mimoji para inspiração de acessibilidade Blind/Deaf.\r
\r
about-credits-discord = Discórdia Sabatank\r
\r
## Java auto-download\r
\r
settings-java-autodownload-title = Baixar Java automaticamente\r
\r
settings-java-autodownload-desc = Baixar um JDK/JRE verificado de fornecedores oficiais na pasta Java Runtimes configurada. As somas de verificação publicadas são verificadas antes da extração.\r
\r
java-download-major = Versão do Java\r
\r
java-download-action = Baixar e instalar\r
\r
java-download-working = Baixando o Java { $major}.\r
\r
java-download-done = Java { $major }: { $path}\r
\r
java-download-error = Download falhou: { $error}\r
\r
## Launcher Home\r
\r
settings-crash-title = Relatórios de falha anônimos\r
\r
settings-crash-desc = Desativado por padrão. Nada é coletado ou enviado em segundo plano. Um erro abre uma prévia do relatório redact e você decide se quer copiá-lo, abrir uma issue ou enviá-lo.\r
\r
settings-crash-enabled = Ativar pré-visualizações do relatório de crash\r
\r
settings-crash-prompt = Perguntar antes de enviar um relatório de erro\r
\r
settings-crash-endpoint = Relatório final\r
\r
settings-crash-endpoint-hint = Final opcional do HTTPS usado pelo botão Enviar.\r
\r
settings-crash-saved = Configurações de relatório de erro salvas.\r
\r
crash-title = Relatório de erro (anônimo)\r
\r
crash-warning = Revise cada linha abaixo. Nada é enviado a menos que você clique em Enviar.\r
\r
crash-no-endpoint = Nenhum endpoint configurado — copie o relatório ou abra uma issue em vez disso.\r
\r
crash-disable = Não perguntar novamente\r
\r
crash-copy = Copiar relatório\r
\r
crash-copied = Copiado para a área de transferência.\r
\r
crash-issues = Abrir issue tracker\r
\r
crash-send = Enviar relatório\r
\r
## Developer debug protocol\r
\r
crash-sending = Enviando…\r
\r
crash-sent = Relatório enviado.\r
\r
crash-error = Envio falhou: { $error}\r
\r
crash-close = FECHAR\r
\r
header-back-home = Voltar ao início\r
\r
nav-back-home-title = Voltar à página inicial\r
\r
client-oneclient-attribution = Modpack comunitário por Polyfrost • buscado via Modrinth\r
\r
client-oneclient-attribution-polyfrost = Modpack comunitário por Polyfrost • buscado de Polyfrost CDN\r
\r
client-oneclient-mc-version = Versão do Minecraft\r
\r
client-oneclient-fetching = Buscando versões do OneClient…\r
\r
client-oneclient-fetching-detail = Lendo o catálogo assinado do Modrinth\r
\r
client-oneclient-refresh = Atualizar catálogo OneClient\r
\r
client-oneclient-empty = Nenhuma versão OneClient disponível agora.\r
\r
client-oneclient-install = Instalar e iniciar\r
\r
client-oneclient-installing = Instalando…\r
\r
client-oneclient-update = Atualizar e iniciar\r
\r
client-oneclient-installed = Instalado { $name}\r
\r
client-twilightmc-client-title = Modpack Cliente TwilightMC\r
\r
client-twilightmc-client-desc = Oficial otimização do vanilla+ e da combinação\r
\r
client-twilightmc-client-coming-soon = Em breve\r
\r
## Accounts\r
\r
settings-wallpaper = Plano de fundo\r
\r
settings-wallpaper-desc = Mostre um plano de fundo atrás do launcher: escolha uma cena empacotada ou use sua própria imagem.\r
\r
settings-wallpaper-none = Nenhum plano de fundo\r
\r
settings-wallpaper-custom = Imagem personalizada\r
\r
settings-wallpaper-choose-image = Escolher imagem\r
\r
settings-wallpaper-remove = Remover plano de fundo\r
\r
settings-wallpaper-dim = Força da sobreposição\r
\r
settings-wallpaper-blur = Blur\r
\r
settings-wallpaper-preset-aurora = Aurora\r
\r
settings-wallpaper-preset-dusk = Crepúsculo\r
\r
settings-wallpaper-preset-ocean = Oceano\r
\r
settings-wallpaper-preset-forest = Floresta\r
\r
settings-emoji-pack = Pacote de emojis\r
\r
settings-emoji-pack-desc = O trabalho de arte usado para emoji no lançador. Os glifos ausentes caem de volta para Twemoji.\r
\r
emoji-pack-twemoji = Twemoji\r
\r
emoji-pack-hint-twemoji = Arte do Twitter · o padrão\r
\r
emoji-pack-noto = Noto Color Emoji\r
\r
emoji-pack-hint-noto = Google artwork · cor plana\r
\r
emoji-pack-fluent-3d = Fluente 3D\r
\r
emoji-pack-hint-fluent-3d = Arte da Microsoft · 3D glossário\r
\r
emoji-pack-fluent-color = Cor fluente\r
\r
emoji-pack-hint-fluent-color = Arte da Microsoft · cor plana\r
\r
emoji-pack-fluent-flat = Fixo Fluente\r
\r
emoji-pack-hint-fluent-flat = Arte da Microsoft · plana mínima\r
\r
emoji-pack-fluent-high-contrast = Contraste Alto Fluente\r
\r
emoji-pack-hint-fluent-high-contrast = Arte da Microsoft · contraste negrito\r
\r
cas-stats-reflinks = Reflinks: { $count}\r
\r
cas-stats-hardlinks = Hardlinks: { $count}\r
\r
cas-stats-junctions = Junções: { $count}\r
\r
cas-stats-symlinks = Symlinks: { $count}\r
\r
cas-stats-copies = Cópias: { $count}\r
\r
server-tab-overview = Geral\r
\r
server-tab-analytics = Análises\r
\r
server-tab-filesystem = Sistema de arquivos\r
\r
server-tab-snapshots = Snapshots\r
\r
server-tab-schedules = Rotinas\r
\r
server-tab-resources = Recursos\r
\r
server-tab-settings = Confirgurações\r
\r
server-tab-activity = Atividade\r
\r
server-overview-loader = Carregador\r
\r
server-overview-software = Software\r
\r
server-overview-version = Versão\r
\r
server-overview-java = Executar Java\r
\r
server-overview-java-auto = Auto-detectado\r
\r
server-overview-port = Porta\r
\r
server-overview-disk-of = de { $total}\r
\r
server-overview-recent = Atividade mais recente\r
\r
server-overview-no-activity = Nenhuma atividade registrada ainda.\r
\r
server-analytics-desc = Amostras ao vivo enquanto o servidor é executado; o histórico é mantido nesta sessão.\r
\r
server-analytics-cpu = cpu\r
\r
server-analytics-memory = Memória (MiB)\r
\r
server-analytics-disk = Disco\r
\r
server-analytics-uptime = Tempo em atividade\r
\r
server-analytics-samples = { $count } amostras\r
\r
server-analytics-avg = média\r
\r
server-analytics-peak = pico\r
\r
server-analytics-session = sessão\r
\r
server-analytics-empty-title = Nenhuma amostra ainda\r
\r
server-analytics-empty = Inicie o servidor para coletar amostras de CPU ao vivo, memória, disco e uptime.\r
\r
server-snapshots-desc = Leve \`snapshots/\` snapshots pont-in-time (versão, tamanho, timestamp, nota, diff); diferente de \`backups/\`.\r
\r
server-snapshots-create = Criar Snapshot\r
\r
server-snapshots-created-toast = Instantâneo criado.\r
\r
server-snapshots-empty = Nenhum instantâneo ainda.\r
\r
server-snapshots-restore = Restore snapshot?\r
\r
server-snapshots-restore-confirm = Restaurar { $name } sobre os arquivos atuais do servidor?\r
\r
server-snapshots-restored = Snapshot restaurado - reinicie o servidor para aplicar.\r
\r
server-snapshots-delete-confirm = Excluir { $name}?\r
\r
server-schedules-desc = Tarefas recorrentes que o launcher executa enquanto o servidor está sendo executado.\r
\r
server-schedules-add = Adicionar programação\r
\r
server-schedules-empty = Nenhum cronograma ainda.\r
\r
server-schedules-action = Acão\r
\r
server-schedules-command = Enviar comando do console\r
\r
server-schedules-snapshot = Criar snapshot\r
\r
server-schedules-restart = Reiniciar servidor\r
\r
server-schedules-command-label = Comando do console\r
\r
server-schedules-interval = A cada (segundos)\r
\r
server-schedules-interval-hint = Mínimo de 10 segundos.\r
\r
server-schedules-enabled = Ativado\r
\r
server-schedules-run-now = Executar agora\r
\r
server-schedules-executed = Agenda executada.\r
\r
server-schedules-created = Programação adicionada.\r
\r
server-schedules-deleted = Agenda removida.\r
\r
server-schedules-needs-command = Entre com o comando do console para enviar.\r
\r
server-schedules-never = nunca\r
\r
server-schedules-on = Ligado\r
\r
server-schedules-off = Desligado\r
\r
server-schedules-toggle = Alternar esta programação\r
\r
server-schedules-delete-confirm = Excluir a agenda { $action}?\r
\r
server-schedules-col-action = Acão\r
\r
server-schedules-col-interval = Intervalo\r
\r
server-schedules-col-last = Última execução\r
\r
server-schedules-col-state = Estado:\r
\r
server-schedules-interval-value = { $secs }s\r
\r
server-schedules-running-only = Agenda-se apenas quando o servidor está em execução.\r
\r
server-resources-desc = Configuração do servidor visual e os plugins/mods instalados.\r
\r
server-resources-config = Configuração do Servidor\r
\r
server-resources-port = Porta\r
\r
server-resources-max-players = Máximo de jogadores\r
\r
server-resources-motd = MOTD\r
\r
server-resources-difficulty = Dificácia\r
\r
server-resources-gamemode = Gamemode\r
\r
server-resources-online-mode = Modo online\r
\r
server-resources-online-hint = O modo online rejeita clientes não autenticados. Desativando necessita do AuthMeReloaded.\r
\r
server-resources-saved = Configuração salva — reinicie o servidor para aplicar.\r
\r
server-resources-content = Plugins e mods\r
\r
server-resources-content-empty = Nenhum arquivo .jar instalado ainda.\r
\r
server-resources-content-hint = Alternar entre um jar para ativar ou desativá-lo; importe jars reais para adicionar conteúdo.\r
\r
server-resources-import = Importar .jar\r
\r
server-resources-imported = { $count } jar(s) importado(s).\r
\r
server-resources-enabled = Ativado\r
\r
server-resources-disabled = Desabilitado\r
\r
server-resources-folder = pasta\r
\r
server-settings-identity = Identidade do servidor\r
\r
server-settings-name = Nome do servidor\r
\r
server-settings-name-hint = Renomear move a pasta do servidor — pare o servidor primeiro.\r
\r
server-settings-rename = Renomear\r
\r
server-settings-renamed = Servidor renomeado.\r
\r
server-settings-maintenance = Manutenção\r
\r
server-settings-auto-eula = Aceitar automaticamente o EULA\r
\r
server-settings-auto-eula-hint = Escreve eula=true em todos os começos.\r
\r
server-settings-orphan-none = Nenhum processo órfão.\r
\r
server-settings-orphan-clean = Limpar órfão\r
\r
server-settings-danger = Zona de perigo\r
\r
server-settings-delete-hint = Remove o diretório do servidor e todos os arquivos dentro dele.\r
\r
server-activity-desc = Log de auditoria persistente de ações do launcher para este servidor (últimas 200 entradas).\r
\r
server-activity-empty = Nenhuma atividade registrada ainda.\r
\r
server-activity-col-time = Horário\r
\r
server-activity-col-event = Evento\r
\r
server-activity-col-detail = Detalhe\r
\r
server-activity-refresh = atualizar\r
\r
server-activity-started = Servidor iniciado\r
\r
server-activity-stopped = Servidor parado\r
\r
server-activity-killed = Servidor encerrado\r
\r
server-activity-orphan_cleaned = Órfão limpo\r
\r
server-activity-command = Comando enviado\r
\r
server-activity-snapshot_created = Instantâneo criado\r
\r
server-activity-snapshot_restored = Instantâneo restaurado\r
\r
server-activity-file_modified = Arquivo modificado\r
\r
server-activity-file_uploaded = Arquivo enviado\r
\r
server-activity-schedule_executed = Agenda executada\r
\r
server-activity-schedule_failed = Falha ao agendar\r
\r
server-activity-renamed = Servidor renomeado\r
\r
server-activity-eula = Configuração do EULA alterada\r
\r
about-link-tangled = Espelho inclinado (somente leitura)\r
\r
about-credits-emoji = Arte de emoji: Emoji do Google Noto (Apache-2.0), Emoji do Microsoft Fluent (MIT) e Twitter Twemoji (CC-BY 4.0).\r
\r
settings-java-autodownload-open = Baixar Auto-Java...\r
\r
java-download-vendor = Fornecedor\r
\r
java-download-image-type = Tipo de pacote\r
\r
nav-home = Residencial\r
\r
page-home-title = Residencial\r
\r
page-home-subtitle = Tua biblioteca de imediato\r
\r
home-eyebrow = Lançador TwilightMC\r
\r
home-welcome = Bem-vindo de volta, { $name}\r
\r
home-welcome-guest = Bem-vindo ao TwilightMC\r
\r
home-resume-hint = Sua última sessão: { $name}\r
\r
home-resume-empty = Escolha uma instância para começar a reproduzir\r
\r
home-resume-title = Iniciar a instância mais recente jogada\r
\r
home-resume = Retomar o último jogo\r
\r
home-recent = Voltar para dentro\r
\r
home-open-library = Abrir biblioteca\r
\r
home-play = Reproduzir\r
\r
home-open = Abertas\r
\r
home-open-title = Abrir a pasta da instância\r
\r
home-never-played = Nunca tocado\r
\r
home-playtime-minutes = { $count } min jogados\r
\r
home-playtime-hours = { $count } h jogada\r
\r
home-no-recent = Não há instâncias recentemente jogadas ainda. Adicione uma da biblioteca para começar.\r
\r
home-discover = Descubra na Bebida\r
\r
home-discover-desc = Projetos da comunidade em tendência, buscados sob demanda. Sem anúncios, sem patrocinadores.\r
\r
home-filter-mods = Moderadores\r
\r
home-filter-modpacks = Modpacks\r
\r
home-discover-loading = Carregando projetos…\r
\r
home-discover-offline = Offline — Não foi possível alcançar a Modrinth.\r
\r
home-discover-empty = Nada em alta no momento.\r
\r
home-retry = Repetir\r
\r
home-install = Instale\r
\r
home-installed = Instalado { $name}\r
\r
home-need-instance = Crie primeiro uma instância, depois instale mods pelo Home.\r
\r
home-view-project = Visualizar\r
\r
home-system = Sistema instantâneo\r
\r
home-servers-card = Servidores e P2P\r
\r
home-servers-card-desc = Gerencie seus servidores e conexões de par\r
\r
home-cas-card = Espaço CAS salvo\r
\r
home-cas-card-desc = { $size } na loja de links compartilhados\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-dev-debug-protocol = Debug protocol\r
\r
settings-dev-debug-protocol-warning = Somente o Modo Desenvolvedor. Estes endpoints expõem o estado do launcher local - ligue-os à localhost e exigem uma chave de API antes de expô-los em qualquer lugar.\r
\r
settings-dev-debug-http-plain-warning = HTTP simples: o tráfego não é criptografado.\r
\r
settings-dev-debug-no-auth-warning = Nenhum conjunto de chave de API: todo chamador local é confiável.\r
\r
settings-dev-debug-http-enabled = Ativar o endpoint de depuração HTTP\r
\r
settings-dev-debug-protocol-port = Porta\r
\r
settings-dev-debug-http-tls = Usar TLS\r
\r
settings-dev-debug-http-bind = Vincule 127.0.0.1 por padrão.\r
\r
settings-dev-debug-mcp-enabled = Ativar o ponto de extremidade MCP\r
\r
settings-dev-debug-mcp-port = Porta MCP\r
\r
settings-dev-debug-mcp-bind = Vincule 127.0.0.1 por padrão.\r
\r
settings-dev-debug-require-key = Exigir chave de API\r
\r
settings-dev-debug-no-key = Nenhuma chave gerada\r
\r
settings-dev-debug-generate-key = Gerar chave\r
\r
settings-dev-debug-clear-key = Limpar\r
\r
settings-dev-debug-copy-key = copiar\r
\r
settings-dev-debug-cert = Certificado\r
\r
settings-dev-debug-cert-pending = ainda não gerado\r
\r
settings-dev-debug-copy-cert = Copiar caminho\r
\r
settings-dev-debug-scopes = Ler escopos\r
\r
settings-dev-debug-copy-mcp = Copiar configuração do MCP\r
\r
settings-dev-debug-protocol-refresh = atualizar\r
\r
settings-dev-debug-protocol-export = Exportar rastro\r
\r
settings-dev-debug-skill-path = Debug skill\r
\r
settings-dev-debug-protocol-empty = Nenhum evento de depuração foi capturado ainda.\r
\r
settings-dev-debug-key-generated = Chave da API gerada.\r
\r
settings-dev-debug-copied = Copiado para a área de transferência.\r
\r
## Packs\r
\r
packs-delete-title = Remover { $name}\r
\r
wizard-modrinth-packs = Modpacks de Modrinth\r
\r
wizard-modrinth-search = Pesquisar modpacks de Modrinth…\r
\r
wizard-technic-packs = Modpacks Técnicos\r
\r
wizard-technic-search = Pesquisar modpacks da Técnica…\r
\r
wizard-atlauncher-packs = Modpacks ATLauncher\r
\r
wizard-atlauncher-search = Pesquisar modpacks de ATLauncher…\r
\r
wizard-atlauncher-loading = Carregando modpacks ATLauncher…\r
\r
wizard-atlauncher-empty = Nenhum modpacks de ATLauncher corresponde a esta pesquisa.\r
\r
wizard-atlauncher-mc = Minecraft { $version}\r
\r
wizard-ftb-title = Alimente a Besta\r
\r
wizard-ftb-import-only = Os pacotes FTB só são importados. Baixe o pacote com o aplicativo FTB ou de feed-the-beast. em seguida, importe o arquivo aqui. O TwilightMC não utiliza uma chave de API do FTB.\r
\r
wizard-ftb-import-action = Importar um pacote FTB\r
\r
wizard-pack-version = Versão\r
\r
wizard-pack-install = Instale\r
\r
wizard-pack-installing = Instalando…\r
\r
settings-services-pastebin = Serviço Pastebin\r
\r
settings-services-pastebin-desc = O log opcional / envio de erros e compartilhamento. Tipo, URL base e token persistem; URL base em branco usa o padrão do serviço.\r
\r
settings-pastebin-type = Colar tipo de serviço\r
\r
settings-pastebin-base-url = URL Base\r
\r
settings-pastebin-token = API token\r
\r
settings-pastebin-token-placeholder = opcional\r
\r
settings-services-servers = Servidores de Serviço\r
\r
settings-metadata-server = Servidor de Metadados\r
\r
settings-metadata-server-desc = URL base de meta v1; branco = padrão Mojang/Prism/Freesm falha na cadeia.\r
\r
settings-assets-server = Servidor de Ativos\r
\r
settings-fml-libraries-server = Servidor de Bibliotecas FML Legado\r
\r
settings-fml-libraries-server-desc = URL base das bibliotecas Legado Forge/FML personalizadas (Minecraft 1.5.2 e anterior); em branco = padrão.\r
\r
settings-user-agent = Agente do usuário\r
\r
settings-use-default = Usar padrão\r
\r
settings-services-api-keys = Chaves API\r
\r
settings-msa-client-id = Autenticação da Microsoft (ID do Cliente MSA)\r
\r
settings-msa-client-id-desc = Substituição personalizada; em branco = padrão do sistema.\r
\r
settings-modrinth-token = Modrinth (Modrinth Token)\r
\r
settings-modrinth-token-placeholder = token pessoal opcional\r
\r
settings-modrinth-token-desc = Símbolo pessoal opcional anexado via Autorização quando configurado; em branco = keyless. Nunca mais aparece depois de salvar.\r
\r
settings-technic-key = Técnico (API de Técnico/Chave da Plataforma)\r
\r
settings-technic-api-base = URL base da API Técnica\r
\r
settings-polyplus = PolyPlus\r
\r
settings-polyplus-url = PolyPlus URL\r
\r
settings-services-saved = Serviços salvos.\r
\r
wizard-curseforge-packs = Modpacks CurseForge\r
\r
wizard-curseforge-search = Pesquisar modpacks de CurseForge…\r
\r
wizard-curseforge-keyless = CurseForge precisa de uma chave de API e integração habilitada. Configure em Configurações -> Serviços -> Chaves API -> CurseForge.\r
\r
wizard-curseforge-manual-fallback = Abra no navegador para baixar manualmente\r
\r
worlds-browse-curseforge = Procurar Mundos do CurseForge\r
\r
worlds-curseforge-title = Mundos de CurseForge\r
\r
worlds-curseforge-notice = Os mundos CurseForge precisam do CurseForge ativado + uma chave de API. Se um mundo estiver bloqueado para distribuição, abra-o no seu navegador e importe manualmente.\r
\r
worlds-curseforge-install = Instale\r
\r
worlds-curseforge-blocked = Bloqueado para distribuição\r
\r
worlds-curseforge-installed = Mundo CurseForge instalado.\r
\r
settings-pastebin-type-custom = Personalizado\r
\r
platform-custom = Personalizado\r
\r
platform-import = Importação\r
\r
platform-atlauncher = TATLauncher\r
\r
platform-curseforge = Fornalha\r
\r
platform-ftb = FTB\r
\r
platform-modrinth = Mariposa\r
\r
platform-technic = Técnico\r
\r
loader-none = Nenhuma\r
\r
loader-neoforge = Forja\r
\r
loader-forge = Forjar\r
\r
loader-fabric = Tecido\r
\r
loader-quilt = Preto\r
\r
loader-ornithe = Ornithe\r
\r
loader-liteloader = LiteLoader\r
\r
loader-cleanroom = Limpeza\r
\r
loader-legacy-fabric = Tecido Legado\r
\r
loader-horizon = Horizonte (rust)\r
\r
browse-search-worlds-curseforge = Procure mundos CurseForge.\r
\r
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}\r
\r
browse-worlds-filter = Apenas para baixar\r
\r
browse-worlds-no-downloadable = Nenhum mundo para download corresponde a este filtro.\r
\r
browse-worlds-searching = Procurando CurseForge.\r
\r
browse-worlds-files-loading = Carregando arquivos do mundo.\r
\r
browse-worlds-select = Selecione um mundo para inspecioná-lo.\r
\r
browse-worlds-files-empty = Nenhum arquivo listado para este mundo.\r
\r
browse-worlds-file-version = Arquivo de mundo\r
\r
browse-worlds-download-install = Baixar e instalar o mundo\r
\r
browse-worlds-installing = Instalando mundo.\r
\r
browse-worlds-blocked-fallback = Este mundo está bloqueado para distribuição. Abra a página CurseForge no seu navegador para baixá-lo manualmente.\r
\r
browse-worlds-open-page = Abrir página do CurseForge\r
\r
browse-worlds-file-meta = MC { $versions } - { $date}\r
\r
browse-worlds-blocked-file = Bloqueado para distribuição\r
\r
download-stage-downloading = Baixando\r
\r
download-stage-installing = Instalando\r
\r
download-stage-resolving = Resolvendo\r
\r
download-stage-extracting = Extraindo\r
\r
edit-components-loader-version = Versão do carregador: { $version}\r
\r
edit-components-loader-latest = último estável\r
\r
edit-loader-title = Alterar carregamento de mods\r
\r
edit-loader-desc = Atualiza os metadados desta instância. Artefatos do carregador são baixados ao iniciar; nenhum arquivo foi copiado agora.\r
\r
edit-loader-horizon-note = Horizon é um mecanismo de Rust nativo e não pode ser trocado daqui.\r
\r
edit-select-loader = Mod loader\r
\r
edit-loader-version = Versão do carregador (em branco = mais recente estável)\r
\r
edit-loader-save = Aplicar carregador\r
\r
edit-loader-saving = Solicitando.\r
\r
edit-loader-saved = Carregador de mods atualizado.\r
\r
edit-vanilla-title = Nenhum carregamento de mods instalado\r
\r
edit-vanilla-desc = Instâncias Vanilla e Horizon não podem executar mods. Instale o Fabric, Quilt, Forge, NeoForge ou outro carregador suportado em Componentes de Versão e volte para adicionar mods.\r
\r
edit-vanilla-install = Install a mod loader\r
\r
edit-download-mods-vanilla = Instale um mod loader antes de baixar os mods.\r
\r
edit-show-incompatible = Mostrar incompatíveis\r
\r
edit-sort-enabled = Ativado\r
\r
edit-sort-name = Nome:\r
\r
edit-sort-version = Versão\r
\r
edit-sort-size = Tamanho\r
\r
edit-sort-modified = Modificado\r
\r
edit-mods-no-match = Nenhum mod instalado corresponde a esse filtro.\r
\r
edit-mod-actions = Ações.\r
\r
edit-mod-details = Mod details\r
\r
edit-mod-enabled = Ativado\r
\r
edit-mod-disabled = Desabilitado\r
\r
edit-mod-description-empty = Os metadados deste mod não possuem descrição.\r
\r
edit-mod-mc-version = Minecraft\r
\r
edit-mod-filename = Arquivo\r
\r
edit-mod-incompatible-badge = Incompatível\r
\r
edit-mod-incompatible-version = Este mod não foi construído para o Minecraft { $version}.\r
\r
edit-select-mod-hint = Selecione um mod para inspecionar seus metadados e habilitar, desativar ou excluí-lo.\r
\r
edit-view-configs = Ver configurações\r
\r
edit-view-configs-title = Abrir a pasta de configuração da instância\r
\r
mod-show-incompatible = Mostrar incompatíveis\r
\r
mod-incompatible = Incompatível\r
\r
mod-incompatible-title = Versão incompatível\r
\r
mod-incompatible-confirm = Esta versão não coincide com a versão ou o carregador de Minecraft da instância. Instalar mesmo assim?\r
\r
mod-install-anyway = Instalar mesmo assim\r
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)\r
\r
curse-blocked-title = Alguns mods não puderam ser baixados automaticamente\r
\r
curse-blocked-explain = Esses mods do CurseForge estão bloqueados para distribuição de terceiros ou não puderam ser resolvidos. Baixe-os no seu navegador, e então faça o TwilightMC instalar os jars correspondentes automaticamente em minecraft/mods.\r
\r
curse-blocked-mod-name = Mod\r
\r
curse-blocked-open = Abertas\r
\r
curse-blocked-open-all = Abrir Tudo\r
\r
curse-blocked-downloads-watcher = Observando a pasta de Downloads para arquivos .jar correspondentes\r
\r
curse-blocked-watching = Acompanhando Downloads\r
\r
curse-blocked-installed = Instalado\r
\r
curse-blocked-still-missing = Ainda faltando\r
\r
curse-blocked-exact-url = URL exata de download\r
# Modgrade security & malware checking (https://modgrade.com/api)\r
\r
modgrade-attribution = Dados de segurança do Modgrade\r
\r
modgrade-view-page = Ver no Modgrade\r
\r
modgrade-confirmed-malware = Malware confirmado\r
\r
modgrade-warning = Aviso de segurança\r
\r
modgrade-blocked-download = Download bloqueado: malware confirmado nesta plataforma\r
\r
modgrade-not-checked = Não verificado\r
\r
modgrade-offline = Offline: usando dados de segurança em cache\r
\r
modgrade-feed-enabled = Feed de malware Modgrade (offline, zero-telemetry)\r
\r
modgrade-live-lookup-enabled = Pesquisa Modgrade ao vivo do projeto (opt-in)\r
\r
modgrade-settings-section = Segurança Modgrade\r
\r
settings-instances-source = Origem do diretório da instância\r
\r
settings-instances-source-twilightmc = Diretório TwilightMC\r
\r
settings-instances-source-prism = Diretório Prisma / MultiMC\r
\r
settings-instances-source-freesm = Diretório livre\r
\r
settings-instances-source-auto = Auto (preferir Prism/Freesm)\r
\r
dialog-export-mrpack = Exportar pacote Modrinth\r
\r
filter-mrpack = Pacote de Modrinth (.mrpack)\r
\r
edit-export-mrpack = Exportar .mrpack\r
\r
settings-unlocked-secrets = Segredos Desbloqueados\r
\r
settings-unlocked-secrets-desc = Temas secretos que você descobriu.\r
\r
settings-secret-theme = Tema secreto\r
\r
easter-egg-unlocked = Tema secreto desbloqueado: { $name}\r
\r
badapple-title = Maçã Ruim!!\r
\r
badapple-play = Reproduzir\r
\r
badapple-pause = Suspender\r
\r
badapple-reset = Reset\r
\r
badapple-close = FECHAR\r
\r
badapple-canvas-label = Animação da silhueta Apple errada\r
\r
badapple-note = Uma tributo monocromático de silhueta sem áudio. Nenhum áudio foi carregado.\r
\r
theme-preset-christmas-dark = Noite de Natal\r
\r
theme-preset-christmas-light = Luz de Natal\r
\r
settings-seasonal-theme = Tema sazonal (Natal automático em dezembro)\r
\r
settings-seasonal-theme-desc = Mude automaticamente para Escuro ou Luz de Natal durante dezembro.\r
\r
settings-seasonal-enabled = Tema sazonal ativado.\r
\r
settings-seasonal-disabled = Tema sazonal desativado.\r
\r
settings-december-banner = É dezembro — tente o Natal escuro / Luz?\r
\r
settings-december-apply = Aplicar tema de Natal\r
\r
settings-december-dismiss = Descartar\r
# Version Components (Prism-style component stack)\r
\r
vc-loading = Carregando componentes.\r
\r
vc-filter-placeholder = Filtrar componentes.\r
\r
vc-col-name = Nome:\r
\r
vc-col-version = Versão\r
\r
vc-col-type = tipo\r
\r
vc-kind-minecraft = Minecraft\r
\r
vc-kind-loader = Mod Loader\r
\r
vc-kind-intermediary = Mapeamentos intermediários\r
\r
vc-kind-lwjgl = LWJGL\r
\r
vc-kind-jarmod = Jar Mod\r
\r
vc-kind-custom = Personalizado\r
\r
vc-badge-custom = Personalizado\r
\r
vc-badge-disabled = Desabilitado\r
\r
vc-toggle-enabled = Alternar habilitado\r
\r
vc-saved = Componente salvo.\r
\r
vc-removed = Componente removido.\r
\r
vc-customized = Componente personalizado em um patch local.\r
\r
vc-reverted = Atualização local revertida.\r
\r
vc-version-changed = Versão definida como { $version}.\r
\r
vc-patch-saved = Atualização salva.\r
\r
vc-added = Componente adicionado.\r
\r
vc-jarmod-added = Jar mod adicionado.\r
\r
vc-install-loader = Instalar Carregador...\r
\r
vc-change-version = Alterar versão...\r
\r
vc-move-up = Mover para cima\r
\r
vc-move-down = Mover para Baixo\r
\r
vc-remove = Excluir\r
\r
vc-customize = Personalizar\r
\r
vc-revert = Reverter\r
\r
vc-edit-json = Editar JSON...\r
\r
vc-add-empty = Adicionar vazio...\r
\r
vc-add-jarmod = Adicionar ao Minecraft.j...\r
\r
vc-download-all = Baixar tudo\r
\r
vc-reload = Reload\r
\r
vc-apply = Aplicar\r
\r
vc-add = Adicionar\r
\r
vc-loader-installed = Carregador instalado.\r
\r
vc-loader-note = Correspondência de mapeamentos intermediários e LWJGL são adicionados automaticamente quando necessário.\r
\r
vc-mapping-version = Versão intermediária (em branco = corresponde ao Minecraft)\r
\r
vc-mapping-version-hint = coincidir com Minecraft\r
\r
vc-change-version-title = Alterar versão: { $name}\r
\r
vc-version-search = Procurar versões.\r
\r
vc-version-manual = Ou insira uma versão manualmente.\r
\r
vc-no-versions = Nenhuma versão encontrada.\r
\r
vc-type-release = Versão\r
\r
vc-type-snapshot = Snapshot\r
\r
vc-type-old-beta = Beta Antigo\r
\r
vc-type-old-alpha = Alfa Antigo\r
\r
vc-recommended = recomendado\r
\r
vc-detail-kind = Tipo\r
\r
vc-detail-local-patch = Correção local\r
\r
vc-detail-requires = Exige\r
\r
vc-edit-json-hint = Editando a substituição de<uid>.json. UID não pode ser alterada.\r
\r
vc-empty-name = Nome do componente\r
\r
vc-download-all-done = Obteve { $count } componentes.\r
\r
vc-detail-provenance = Proveniência\r
\r
vc-provenance-upstream = Meta de upstream\r
\r
vc-detail-conflicts = Conflitos\r
\r
common-copied = Copiado\r
\r
server-copy-failed = Não foi possível copiar\r
\r
server-state-crashed = Crashou\r
\r
server-section-minecraft = Minecraft\r
\r
server-tab-software = Software\r
\r
server-tab-plugins = Complementos\r
\r
server-address = Endereço do Servidor\r
\r
server-backups-open = Abertas\r
\r
server-snapshots-note = Observação\r
\r
server-snapshots-meta = Versão / arquivos\r
\r
server-snapshots-created = Instantâneo criado.\r
\r
server-software-desc = Mude, upgrade, downgrade, ou reinstale o software de servidor e versão de Minecraft no lugar. \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, and \`eula.txt\` são preservados.\r
\r
server-software-current = Atual\r
\r
server-software-label = Software do servidor\r
\r
server-software-version = Versão do Minecraft\r
\r
server-software-loader-version = Versão do carregador (opcional)\r
\r
server-software-preserve = \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, \`eula.txt\` são preservados; o artefato obsoleto é resolvido novamente.\r
\r
server-software-blocked-running = Pare o servidor antes de alterar software.\r
\r
server-software-applying = Solicitando.\r
\r
server-software-apply = Aplicar software\r
\r
server-software-updated = Software do servidor atualizado.\r
\r
server-plugins-desc = Gerencie \`.jar\`s in \`plugins/\` (Paper/Purpur/Velocity) or \`mods/\` (Fabric/Forge/NeoForge); ative/disable (\`.jar.disabled\`), carrege, delete e 1-clique na instalação do Modrinth. Verificação de segurança do Modgrade.\r
\r
server-plugins-add-local = Carregar .jar\r
\r
server-plugins-empty = Nenhum plugins/mods instalado.\r
\r
server-plugins-added = Plugin adicionado.\r
\r
server-plugins-installed = Plugin instalado.\r
\r
server-plugins-delete-confirm = Excluir { $name}?\r
\r
server-plugins-enable = Habilitado\r
\r
server-plugins-disable = Desligado\r
\r
server-plugins-search-placeholder = Pesquisar plugins / mods do Modrinth...\r
\r
server-plugins-no-results = Nenhum resultado.\r
\r
server-plugins-install = Instale\r
\r
server-stop = Interromper\r
\r
security-passed = Seguro / Passado\r
\r
security-warning = ATENÇÃO\r
\r
security-confirmed-malware = Malware Confirmado\r
\r
security-unverified = Não-Verificado/Apurado\r
\r
security-not-checked = Não verificado\r
\r
security-scan-safety = Segurança do scaneamento\r
\r
security-scan-plugins-safety = Segurança dos Plugins\r
\r
security-scanning = Verificando.\r
\r
security-scanned = Verificação de segurança completa.\r
\r
security-scan-failed = Escaneamento falhou.\r
\r
security-attribution = Dados de segurança por Modgrade.\r
\r
security-section = Verificação de Segurança e Malware\r
\r
security-offline-note = O feed offline malware.json usa zero por mod telemetra; Pesquisa ao vivo apenas consultas públicas Modrinth/CurseForge ou hashes de arquivos selecionados quando acionado.\r
\r
security-modgrade-link = https://modgrade.com\r
\r
modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)\r
\r
modrinth-hash-check-enabled = Verificação do hash Modrinth (version_file SHA-1)\r
\r
security-block-malware = Malware especificado não pode ser baixado.\r
# Per-instance settings (Prism-style overrides)\r
\r
inst-settings-tab-java = Java e memória\r
\r
inst-settings-tab-window = Janela e Console\r
\r
inst-settings-tab-env = Ambiente e Comandos\r
\r
inst-settings-tab-notes = Observações\r
\r
inst-settings-override = Substituir as configurações globais\r
\r
inst-settings-reset = Restaurar padrões globais\r
\r
inst-settings-save = Salvar Configurações\r
\r
inst-settings-saved = Configurações da instância salvas.\r
\r
inst-settings-reset-done = A instância substitui os padrões globais.\r
\r
inst-settings-loading = Carregando configurações de instância...\r
\r
inst-settings-save-failed = Não foi possível salvar as configurações da instância.\r
\r
inst-settings-using-global = Usando configurações globais do lançador.\r
\r
inst-settings-java-title = Instalação do Java\r
\r
inst-settings-java-select = Runtime Java Descoberto\r
\r
inst-settings-java-auto = Auto-detectar/padrão global\r
\r
inst-settings-java-path = Executável Personalizado Java\r
\r
inst-settings-java-path-placeholder = Caminho para o executável do javaw / java\r
\r
inst-settings-java-browse = Navegar...\r
\r
inst-settings-java-skip-compat = Pular verificação de compatibilidade do Java\r
\r
inst-settings-memory-title = Memória e coletor de lixo\r
\r
inst-settings-memory-min = Memória Mínima (MiB)\r
\r
inst-settings-memory-max = Memória Máxima (MiB)\r
\r
inst-settings-gc-preset = GC Preset\r
\r
inst-settings-gc-default = Padrão\r
\r
inst-settings-gc-auto = Automático\r
\r
inst-settings-gc-zgc = ZGC geracional\r
\r
inst-settings-gc-shenandoah = Shenandoah\r
\r
inst-settings-gc-aikar = G1GC de Aikar\r
\r
inst-settings-gc-custom = Personalizado\r
\r
inst-settings-jvm-args-title = Extra JVM Arguments\r
\r
inst-settings-jvm-mode = Aplicação de Argumento\r
\r
inst-settings-jvm-mode-replace = Substituir argumentos globais da JVM\r
\r
inst-settings-jvm-mode-append = Acrescentar a argumentos globais de JVM\r
\r
inst-settings-jvm-args-placeholder = ex.: -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true\r
\r
inst-settings-window-title = Janela do Jogo\r
\r
inst-settings-window-maximized = Iniciar tela maximizada / Tela cheia\r
\r
inst-settings-window-width = Largura da Janela (px)\r
\r
inst-settings-window-height = Altura da Janela (px)\r
\r
inst-settings-console-title = Console & Conta\r
\r
inst-settings-console-inherit = Herdar global\r
\r
inst-settings-console-yes = sim\r
\r
inst-settings-console-no = Não\r
\r
inst-settings-show-console = Mostrar console enquanto estiver executando\r
\r
inst-settings-auto-close-console = Fechar console automaticamente quando o jogo sair corretamente\r
\r
inst-settings-account-label = Conta preferida\r
\r
inst-settings-account-global = Usar conta global ativa\r
\r
inst-settings-env-title = Variáveis de Ambiente\r
\r
inst-settings-env-desc = Variáveis de ambiente personalizadas passadas para o processo filho do Minecraft.\r
\r
inst-settings-env-key = Nome da Variável\r
\r
inst-settings-env-value = Valor\r
\r
inst-settings-env-add = Adicionar Variável\r
\r
inst-settings-env-empty = Não há variáveis de ambiente por instância definidas.\r
\r
inst-settings-commands-title = Lançar Comandos & Hooks\r
\r
inst-settings-commands-warning = Nota de segurança: Comandos de Wrapper, pré-lançamento e pós-saída são executados diretamente com seus privilégios de usuário locais. Apenas insira os comandos confiáveis.\r
\r
inst-settings-wrapper-cmd = Comando Wrapper\r
\r
inst-settings-wrapper-placeholder = ex.: gamemoderun ou mangohud --dlsym\r
\r
inst-settings-prelaunch-cmd = Comando de Pré-lançamento\r
\r
inst-settings-prelaunch-placeholder = Executa antes do Minecraft iniciar (não é zero exit aborts iniciados)\r
\r
inst-settings-postexit-cmd = Comando Pós-Saída\r
\r
inst-settings-postexit-placeholder = Executa após o Minecraft sair\r
\r
inst-settings-commands-vars-hint = Variáveis disponíveis: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA\r
\r
inst-settings-notes-title = Notas da Instância\r
\r
inst-settings-notes-desc = Notas pessoais, lembretes de modpack ou endereços de servidor para esta instância.\r
\r
inst-settings-notes-placeholder = Escrever notas para esta instância...\r
# Automatic CAS deduplication & on-demand Modgrade project lookup\r
\r
cas-auto-deduplicate-label = Otimizar automaticamente e desduplicar após instalações\r
\r
cas-auto-deduplicate-desc = Executa a deduplicação de fundo sem bloqueio de mods/, resourcepacks/, e shaderpacks/ na loja global do CAS sempre que a ligação com cópia zero é ativada.\r
\r
security-partly-checked = Parcialmente verificado\r
\r
security-modgrade-lookup = Pesquisa de Modgrade\r
\r
security-modgrade-lookup-title = Executar verificação de API do projeto Modgrade\r
\r
security-modgrade-looking-up = Em cima...\r
\r
security-modgrade-lookup-done = Pesquisa de Modgrade completa ({ $count } item(s) marcado).\r
\r
security-modgrade-lookup-failed = A pesquisa do Modgrade falhou.\r
\r
security-modgrade-view-page = Ver no Modgrade\r
`;export{r as default};
