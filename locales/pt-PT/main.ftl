# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = cancelar

common-save = Guardar

common-close = FECHAR

common-open = Abertas

common-reset = Reset

common-restore = RESTAURAR

common-delete = excluir

common-clear = Limpar

common-copy = copiar

common-rename = Renomear

common-back = Anterior

common-next = Próximo

common-add = Adicionar

common-retry = Repetir

common-refresh = atualizar

common-loading = Carregando…

common-unknown = desconhecido

common-none = nenhuma

common-on = ligado

common-off = desligado

common-active = ativo

common-default = Padrão

common-custom = personalizado

common-ok = Certo

backend-unavailable = O backend Tauri não está disponível nesta visualização.

app-document-title = TwilightMC

## Alerts and toasts

alert-title = Avisos

alert-cancel = cancelar

alert-ok = Certo

toast-dismiss = Clique para descartar

toast-region-label = notificações

toast-logs-copied = Registros copiados para área de transferência.

toast-copy-failed = Falha na cópia: { $error}

toast-launch-failed = A inicialização falhou: { $error}

toast-renamed = Renomeado para { $name}.

toast-rename-failed = Falha ao renomear: { $error}

toast-exported-twpack = Exportado { $name } como .twpack.

toast-export-failed = Exportação falhou: { $error}

toast-shortcut-created = Atalho criado: { $path}

toast-shortcut-failed = Atalho falhou: { $error}

## Application shell

app-name = TwilightMC

app-channel = Beta

app-version = TwilightMC { $version}

nav-instances = Instâncias

nav-servers = Servidores e P2P

nav-downloads = Downloads

nav-settings = Confirgurações

nav-accounts = Organizações

nav-add-instance = Adicionar instância

nav-manage-accounts = Gerenciar contas

nav-manage-signin = gerenciar e fazer login

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = Fechar barra lateral

nav-back-instances-title = Voltar para a biblioteca de instância

mode-launcher = Lançador

mode-client = Cliente

status-ready = pronto

status-launching = Executando { $name }…

status-launching-server = Executando { $name } → { $server }…

status-launching-world = Executando { $name } → mundo "{ $world }"…

status-launch-failed = Falha na inicialização

status-modpack-installed = Modpack instalado.

status-instance-trash = Instância movida para o lixo.

status-instance-deleted = Instância excluída.

status-moved-group = Movido { $name } para { $group}.

status-ungrouped = { $name } não está agrupado.

status-copied = Copiado { $name}.

status-copy-failed = Falha na cópia: { $error}

status-renamed = Renomeado { $name } para { $newName}.

status-exported = Exportado para { $path}.

status-packing = Empacotando com 7z…

status-shortcut-created = Atalho criado: { $path}

status-instance-created = Instância { $name } criada.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = Selecionador de arquivo indisponível nesta compilação.

status-java-saved = Configurações do Java salvas.

status-folders-updated = Pastas atualizadas.

status-staging-cleaned = Staging limpo.

page-instances-title = Instâncias

page-instances-subtitle = Sua biblioteca - abra o assistente ou solte um pacote.

page-servers-title = Servidores e P2P

page-servers-subtitle = Crie e execute servidores locais com o túnel Minekube Connect.

page-downloads-title = Downloads

page-downloads-subtitle = Diretamente downloads aterrissagem em um marco posterior.

header-back-instances = Voltar para instâncias

action-add-instance = Adicionar instância

action-instance-folder = Pasta da instância

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Confirgurações

filter-instances = Filtrar instâncias…

console-title = Gaveta de Console (registros em tempo real)

console-running = executando

console-clear = Limpar

console-copy = copiar

console-kill = Matar

console-hide = Esconder

console-collapse = Recolher console

console-expand = Expandir console

console-collapse-short = Recolher

console-kill-title = Terminar o processo do jogo

console-empty = Saída do jogo aparece aqui quando você inicializa.

console-kill-requested = abate solicitado

console-exit-code = O lançador descobriu que o processo tinha terminado, com o código de saída { $code }, ou 0x{ $hex}.

## Instance grid and card

grid-aria = Instâncias

grid-no-match = Nenhuma instância corresponde a "{ $query}".

grid-empty-title = Ainda não há instâncias

grid-empty-body = Crie uma de uma lista de versões, ou solte um .mrpack / .twpack no assistente.

grid-add = Adicionar instância

instance-never-played = Nunca tocado

instance-menu = Menu

instance-play = Reproduzir

instance-edit = Editar instância

instance-open-folder = Abrir pasta

instance-view-logs = Visualizar registros

instance-delete = excluir

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }, jogado pela última vez em { $date }, total jogado por { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } instalado

instance-name = Nome da instância

## Instance context panel

ctx-aria = Detalhes da instância selecionada

ctx-close-title = Fechar painel (Esc)

ctx-close-aria = Limpar seleção e fechar o painel de instância

ctx-change-icon-title = Alterar ícone da instância

ctx-change-icon-aria = Alterar o ícone para esta instância

ctx-rename-title = Renomear instância

ctx-rename-aria = Renomear instância

ctx-group = grupo

ctx-launch-title = Iniciar { $name}

ctx-launch-running = Um jogo já está rodando

ctx-kill-title = Parar o jogo em execução

ctx-change-group-title = Mover esta instância para outro grupo

ctx-group-none = Sem grupo

ctx-new-group = Novo grupo…

ctx-add-group = Adicionar

ctx-folder-title = Abre a pasta da instância

ctx-folder-unknown = Armazenamento desconhecido

ctx-export-zip-title = Exportar esta instância como um .zip

ctx-export-twpack-title = Exportar esta instância como um .twpack compactado (7z)

ctx-copy-title = Clonar esta instância

ctx-shortcut-title = Criar um atalho de área de trabalho que lança esta instância

action-launch = Lançamento

action-kill = Matar

action-edit = Alterar

action-change-group = Alterar grupo

action-folder = pasta

action-export = Exportação

action-export-twpack = Export .twpack

action-copy = copiar

action-delete = excluir

action-shortcut = Criar Atalho

action-rename = Renomear

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [one] { $hours } hora
       *[other] { $hours } horas
    }

duration-minutes =
    { $minutes ->
        [one] { $minutes } minuto
       *[other] { $minutes } minutos
    }

duration-seconds =
    { $seconds ->
        [one] { $seconds } segundo
       *[other] { $seconds } segundos
    }

## Client mode

client-no-account = Nenhuma conta selecionada

client-no-account-body = Escolha ou crie uma conta para ver seu personagem aqui.

client-open-accounts = Abrir gerente de conta

client-skin-title = Trocar a pele PNG

client-cape-title = Trocar a capa PNG

client-reset-title = Voltar ao visual padrão

client-skin = Aparência…

client-cape = Capa…

client-reset = Reset

client-quick-launch = Início rápido

client-no-instances = Ainda não há instâncias

client-console-title = Abrir a gaveta de console

client-console = Console

client-launch = LANÇAR JOGO

client-game-running = FIM DO JOGO…

client-no-instance = nenhuma instância selecionada

client-my-servers = Meus servidores

client-servers-note = só você decide o que mora aqui

client-join = Juntar-se

client-join-title = Juntar-se a { $address } com { $instance}

client-remove-pin = Remover dos meus servidores

client-no-pins = Nenhum servidor fixado ainda — adicione um abaixo.

client-pin-name = Nome:

client-pin-address = host.or.ip[:porta]

client-pin = PIN

client-pin-invalid = O endereço deve ser um nome de host (opcionalmente host:port).

accounts-overview = Geral

accounts-add = Adicionar conta

accounts-saved = Contas Salvas

accounts-sections-aria = Seções de contas

accounts-overview-title = Resumo da conta

accounts-overview-desc = O personagem lança o uso, incluindo a camada de chapéu/jaqueta externa.

accounts-preview-title = Pré-visualização de { $name}

accounts-active-badge = ATIVO

accounts-uuid = UUID do perfil

accounts-skin-source = Fonte da skin

accounts-cape = Capa

accounts-renewable = Token de Renovável

accounts-skin-default = padrão (Steve/Alex)

accounts-skin-custom = Skin personalizada

accounts-cape-custom = paisagem personalizada

accounts-none = nenhuma

accounts-token-yes = sim — atualização silenciosa disponível

accounts-token-no = Não

accounts-empty-title = Ainda não há contas

accounts-empty-body = Adicione um perfil offline, entre com Ely.by ou Microsoft, ou aponte para qualquer servidor Yggdrasil personalizado — tudo vive na seção Adicionar Conta.

accounts-add-one = Adicionar uma conta

accounts-add-title = Adicionar conta

accounts-add-desc = Perfis offline, Ely.by (navegador ou código do dispositivo), Microsoft e servidores Yggdrasil personalizados.

accounts-saved-title = Contas Salvas

accounts-saved-desc = Definir o perfil ativo, renovar tokens silenciosamente, editar skins — ou remover contas.

account-type-offline = Desconectado

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Skin & Paisagem

account-refresh-title = Renovar silenciosamente o token desta conta

account-refreshing = Atualizando…

account-refresh = Atualizar token

account-set-active = Definir ativo

account-remove = Excluir

accounts-remove-confirm-title = Remover { $name}?

accounts-remove-confirm = Essa conta e seus dados de skin salvos serão removidos do launcher. Você pode adicioná-lo novamente mais tarde.

accounts-removed = Conta removida

account-no-accounts = Nenhuma conta ainda — adicione uma acima.

account-skin-label = Estilo:

account-cape-label = Cape:

account-editor-save = Guardar

account-editor-clear = Limpar

choose-skin = Escolha uma skin PNG

choose-cape = Escolha uma Paisagem PNG

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = Desconectado

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Personalizado

signin-offline-placeholder = Nome de usuário offline (3-16 letras, dígitos, _)

signin-offline-uuid = JVM UUID v3 pré-visualização:

signin-offline-note = Sem senha, sem validação — o jogo é executado como este nome de usuário com um UUID off-line determinístico.

signin-add = Adicionar

signin-ms = Entrar com a Microsoft

signin-ms-note = Um código de dispositivo abre o login no microsoft.com/link — nenhuma senha entra no launcher.

signin-requesting = Solicitando um código do dispositivo…

signin-enter-code = Digite este código em

signin-device-code = Código do dispositivo

signin-copied = Copiado

signin-copy-code = Copiar código

signin-restart = Reiniciar

signin-waiting = Esperando que você termine de fazer o login em…

signin-signed-in = Conectado - Conta salva.

signin-ely-done = Conectado - a conta Ely.by é salva e ativa.

signin-another = Fazer login em outra conta

signin-ely-title = Entrar com Ely.by

signin-ely-browser = Entrar com o navegador (recomendado)

signin-ely-waiting = Aguardando o navegador…

signin-ely-browser-note = Abre account.ely.by no seu navegador e retorna automaticamente — nenhuma senha entra no launcher.

signin-ely-device = Usar código do dispositivo

signin-ely-open = Abrir página

signin-ely-classic = Login clássico (fallback) — usuário e senha

signin-ely-classic-note = Sua skin, cape e UUID vêm diretamente de Ely.by. Lança uma injeta o agente authlib-injector verificado SHA-256 destinado a authserver.ely.by — nenhuma URL para configurar.

signin-username-email = Ely.by nome de usuário ou e-mail

signin-password = Palavra-passe

signin-signing-in = Fazendo login em…

signin-sign-in = Iniciar sessão

signin-custom-url = URL do servidor (authlib-injector)

signin-custom-username = Nome de usuário (3-16 letras, dígitos, _)

signin-skin-png = Skin PNG:

signin-cape-png = PNG do Cabo:

signin-add-custom = Adicionar conta personalizada

signin-custom-note = O lançador busca automaticamente o agente authlib-injector SHA-256 verificado em <shared>/libraries/ no próximo lançamento desta conta.

## Settings

settings-sections-aria = Seções de configurações

settings-back-title = Voltar para a biblioteca de instância

settings-appearance = Aparência

settings-java = Java e memória

settings-horizon = Motor Horizon

settings-storage = Pastas

settings-api = Serviços

settings-accessibility = Acessibilidade

settings-about = Sobre & Atualizações

settings-accounts-title = Abra a página Contas dedicadas

settings-appearance-title = Aparência

settings-appearance-desc = Modo tema e destaque que recolori todo o lançador.

settings-theme = Tema

settings-theme-ground-title = { $name }: { $ground}

settings-dark-ground = Terra escura

settings-light-ground = Terra clara

settings-accent = Cor de realce

settings-icon-pack = Pacote de ícones

settings-icon-pack-desc = O conjunto de glifos usado através do launcher. Fluente (automático) segue o tema.

pack-hint-fluent-auto = Fluxo Livre · segue o tema

pack-hint-fluent = Fluxo Livre · tinta luminosa

pack-hint-fluent_dark = Fluxo Livre · tinta branca

pack-hint-breeze_dark = Prisma · Brisa de KDE Brisa escuro

pack-hint-breeze_light = Prisma · Luz de Brisa KDE

pack-hint-pe_colored = Prisma · PI completo

pack-hint-twemoji = Glifos de emoji · o visual clássico

theme-preset-twilight-dark = Crepúsculo Escuro

theme-preset-twilight-light = Luz do Crepúsculo

theme-preset-catppuccin-latte = Latte de Catppuccin

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Gruvbox Escura

theme-preset-gruvbox-light = Luz Gruvbox

theme-preset-high-contrast = Alto Contraste

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = Luz Fluente

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Brisa Escura

icon-pack-breeze_light = Luz de brisa

icon-pack-pe_colored = Prisma PE Colorido

icon-pack-twemoji = Twemoji

settings-custom-theme = Criar um tema personalizado

settings-custom-theme-desc = Construa sua própria paleta; ela vive nesse navegador e entra na grade acima.

settings-theme-name = Nome do tema

settings-ground-type = Tipo do solo

settings-dark = Escuro

settings-light = Fino

settings-token-bg1 = Tela

settings-token-bg2 = Superfície

settings-token-bg3 = Sutil

settings-token-border1 = Border

settings-token-fg1 = texto

settings-token-fg2 = Texto silenciado

settings-token-accent1 = Sotaque

settings-token-accent2 = Realce de estrelas

settings-token-color-label = { $label } cor

settings-token-hex-label = { $label } hexadecimal

settings-clone-theme = Clonar tema ativo

settings-save-theme = Salvar tema

settings-import-export = Importar / exportar

settings-theme-json = Cole um tema JSON exportado aqui

settings-export-draft = Exportar rascunho

settings-import-json = Importar de JSON

settings-clone-title = Copiar as cores do tema ativo no construtor

settings-export-title = Escreve o rascunho do construtor no campo

settings-import-title = Salva o JSON no campo como um tema personalizado e o aplica

settings-custom-loaded = Carregado os tokens do tema ativo — ajuste e salve.

settings-theme-saved = Salvo "{ $name}".

settings-theme-deleted = Tema excluído.

settings-theme-exported = Tema JSON abaixo escrito — copie para compartilhar.

settings-theme-expected = Esperado um objeto de tema.

settings-theme-imported = Importado “{ $name}”.

settings-theme-import-failed = Importação falhou: { $error}

settings-delete-theme = Excluir { $name}

settings-language = IDIOMA

settings-language-desc = Escolha o idioma do lançador. As alterações se aplicam imediatamente.

language-en-US = Português Brasileiro (pt-BR)

language-vi-VN = Tie├_ng Viect, t (Em andamento)

settings-language-translations-title = Ajude a traduzir TwilightMC

settings-language-fluent-desc = Todas as frases são arquivos .ftl do projeto em locais/<lang>/main.ftl. As traduções são orientadas pela comunidade na Crowdin — idiomas ausentes voltam ao inglês.

settings-crowdin = Traduzir no Crowdin

settings-java-title = Java e memória

settings-java-desc = Qual JVM executa o jogo e quanto de memória tem.

settings-java-runtime = Executar Java

settings-java-auto = Descoberta automática (recomendado)

settings-java-option = Java { $major } — { $home}

settings-java-custom-option = Personalizado — { $path}

settings-java-probing = Propagando raízes do sistema…

settings-java-none = Nenhum runtimes detectado.

settings-java-rescan = Rescan JREs

settings-java-browse = Navegar / Adicionar Java personalizado…

settings-java-checking = Verificando…

settings-java-apply = Aplicar

settings-java-active = Tempo de execução ativo:

settings-java-auto-lower = descoberta automática

settings-java-not-applied = (seleção ainda não aplicada)

settings-java-added = Adicionado o Java { $major } ({ $version})

settings-java-applied = Aplicado. Lançamentos usarão este tempo de execução.

settings-java-reverted = Revertido para a descoberta automática.

settings-java-active-badge = Ativo

settings-memory-title = Alocação de memória

settings-memory-hint = 0 = padrão do lançador. Recomendado: 2048-4096.

settings-save-java = Salvar configurações de Java

settings-gc-preset = Predefinição de coletor de lixo

settings-gc-default = Padrão (JVM padrão)

settings-gc-auto = Auto (smart)

settings-gc-zgc = ZGC geracional

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = G1GC de Aikar

settings-gc-custom = Personalizado

settings-gc-extra = Extra JVM arguments

settings-gc-preview = Pré-visualização de sinalizadores de JVM ao vivo

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Selecione um executável Java

filter-java = Java

settings-horizon-title = Motor Horizon

settings-horizon-desc = O motor nativo da rave. Instâncias criadas com o Horizon loader executam mundos vanilla sem um JVM; o launcher baixa e verifica os arquivos da Mojang na loja compartilhada antes de cada lançamento. O binário nunca é empacotado - aponte o launcher para sua própria compilação.

settings-horizon-store = horizon-resources/ + ativos/objetos/…

settings-horizon-binary = Binário Horizon

settings-horizon-placeholder = C:\Horizon\horizon.exe (vazio = não configurado)

settings-horizon-browse = Navegar…

settings-horizon-save = Guardar

settings-horizon-configured = Configurado

settings-horizon-not-configured = Não configurado

settings-horizon-missing = (arquivo não encontrado)

settings-horizon-saved = Salvo. Instâncias Horizon serão lançadas com este binário.

settings-horizon-cleared = Limpo. Instâncias de horizonte não podem iniciar até que um binário seja definido.

settings-horizon-contract = Iniciar contrato:

settings-horizon-contract-note = Streams de saída Horizon na gaveta de console; parar o motor usa o mesmo abate de árvore de processos que o Java.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Detectar instalado

settings-horizon-detected = Compilações detectadas

settings-horizon-none-detected = Nenhuma compilação local encontrada.

settings-horizon-use = Utilizar

settings-horizon-releases = Versões disponíveis

settings-horizon-latest = Último estável

settings-horizon-install = Instalar versão

settings-horizon-installed = Instalado { $tag }. Agora é o binário Horizon ativo.

settings-horizon-no-platform = Não existe nenhuma compilação publicada para esta plataforma.

dev-mode-unlocked = Modo desenvolvedor desbloqueado.

settings-dev-title = Desenvolvedores

settings-dev-desc = As ferramentas avançadas de diagnóstico e depuração para desenvolvedores de lançador e mods. Alterações aqui afetam todos os lançamentos de JVM.

settings-dev-hint = Versão TwilightMC

settings-dev-mode = Modo de desenvolvedor

settings-dev-mode-desc = Revela ferramentas de desenvolvedor e ativa o atalho de inspetor de WebView (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = Modding & Depuração

settings-dev-jdwp = Depurador JDWP (JVM launches)

settings-dev-jdwp-port = Porta JDWP

settings-dev-mixin = Exportação de depuração Mixin + registro detalhado

settings-dev-filesystem = Diagnósticos de arquivos & CAS

settings-dev-symlinks = Símbolos não privilegiados

settings-dev-symlinks-na = Não aplicável a esta plataforma

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = Estratégia de ligação

settings-dev-refresh = Atualizar diagnósticos

settings-dev-storage = Armazenamento e staging

settings-dev-inspect-config = Inspecionar twilight_config.json

settings-dev-config-title = Configuração do launcher bruto

settings-dev-close = FECHAR

dev-actions-title = Ações do desenvolvedor

dev-copy-command = Copiar Comando de Lançamento Raw

dev-copy-id = Copiar ID da instância / Slug

dev-copy-path = Copiar Caminho do Armazenamento

dev-copied-command = Comando de inicialização bruto copiado.

dev-copied-id = ID da instância copiado.

dev-copied-path = Local de armazenamento copiado.

settings-choose-horizon = Selecione o binário do motor Horizon

filter-executable = Executável

settings-folders-title = Pastas

settings-folders-desc = Onde instâncias, bibliotecas, mods e downloads ao vivo. As entradas em branco mantêm o padrão dentro da pasta de dados do aplicativo.

cas-title = CAS Globais & Zero-Copy Links

cas-desc = Uma loja de conteúdo compartilhado (uv-style) deduplica os jars de mods entre instâncias enquanto o lançamento continua funcionando — link de mods a partir do CAS em vez de duplicar.

cas-enable = Usar links físicos do CAS/juntos/junções

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = Tamanho do CAS: { $size}

cas-refresh = atualizar

cas-optimize = Otimizar e Desfazer Instâncias

cas-done-deduplicate = Otimizado { $files } arquivo(s) — recuperado { $size}.

cas-gc = Limpar Cache Não Utilizado (GC)

cas-done-gc = Removido { $count } blob(s) CAS não utilizado(s) ({ $size } recuperado).

settings-app-data = Pasta de dados app

settings-open-app-data = Abrir a pasta de dados do aplicativo no gerenciador de arquivos

settings-folder-default = (padrão)

settings-folder-custom = (personalizado)

settings-folder-reset-title = Voltar ao subdiretório padrão de dados do aplicativo

settings-folder-pick = Escolha um diretório

settings-folder-open = Abrir esta pasta no gerenciador de arquivos

settings-staging = Atordoando: { $path}

settings-purge = Limpar staging

settings-purge-title = Limpa a área de teste

settings-purge-running = Indisponível enquanto um jogo estiver em execução

settings-folder-instances = Instâncias

settings-folder-instances-hint = Biblioteca de instância; adota um Prism ou loja FreesmLauncher existente quando presente

settings-folder-shared = Bibliotecas & Ativos Compartilhados

settings-folder-shared-hint = A biblioteca de artefato lança empate de

settings-folder-versions = Versões

settings-folder-versions-hint = Metadados e jars da versão

settings-folder-mods = Moderadores

settings-folder-mods-hint = Pasta central de mods / cache

settings-folder-icons = Ícones

settings-folder-icons-hint = Ícones de instância personalizada

settings-folder-java = Runtimes do Java

settings-folder-java-hint = Java baixado automaticamente

settings-folder-skins = Capas

settings-folder-skins-hint = Skins locais e loja de capas grátis

settings-folder-downloads = Downloads

settings-folder-downloads-hint = Downloads & staging temporário

settings-folder-servers = Servidores

settings-folder-servers-hint = Raiz do gerenciador de servidores (uma pasta por servidor)

settings-api-title = Serviços

settings-api-desc = Chaves opcionais para APIs de terceiros. O launcher funciona completamente sem elas - todo fluxo padrão é keyless.

settings-cf-key = Chave da API do CurseForge

settings-cf-configured = (configurado)

settings-cf-not-set = (não configurado)

settings-cf-desc = Opcional: obtenha sua própria chave do CurseForge para Studios, ou obtenha uma via Freesm Launcher se preferir. Usado pelo navegador de mods no aplicativo CurseForge e para baixar automaticamente mods de pacotes importados do CurseForge; salvo localmente e nunca empacotado.

settings-cf-enabled = Habilitar integração do CurseForge

settings-cf-enabled-hint = Desativa todas as chamadas de API do CurseForge. Importações sem chaves e downloads do Modrinth continuam funcionando.

settings-cf-get-key = Obtenha sua chave de API do CurseForge em console.curseforge.com

settings-cf-placeholder-saved = ••••••••••••(salvo — cole uma nova chave para substituir)

settings-cf-placeholder = Cole a sua chave de API do CurseForge

settings-cf-save-title = Salvar a chave da API do CurseForge (limpa em branco)

settings-cf-saved = Salvo. Os pacotes importados do CurseForge resolverão seus downloads de mods.

settings-cf-cleared = Limpo. O fluxo de chaves zero (Modrinth core mods + importação manual) permanece ativo.

settings-a11y-title = Acessibilidade

settings-a11y-desc = Perfis assistivos que adaptam sugestões, instalações e configuração de pré-lançamento para leitores de tela e legendas.

settings-blind-title = Modo cego

settings-blind-desc = Navegação em leitor de tela e áudio. Sugira acesso ao Minecraft e mods de áudio espacial no Tecido; Tecido é altamente recomendado através de Vanilla ou Horizonte.

settings-blind-aria = Modo Cego (leitor de tela e navegação em áudio): sugere acesso ao Minecraft no Fabric e recomenda Tecido sobre o Vanilla ou o Horizonte

settings-blind-toggle = Ativar/desativar modo cego

settings-deaf-title = Modo Padrão

settings-deaf-desc = Legendas & covas sonoras visuais. Envia showSubtitles:true em options.txt antes de cada lançamento e sugere mods de tecido com som visual.

settings-deaf-aria = Modo Deaf (legendas e cules sonoros visuais): impõe legendas verdadeiras em options.txt antes de serem lançadas e sugere mods de Tecido com som visual

settings-deaf-toggle = Ativar/Desativar Modo de FC

settings-a11y-status = O modo cego é { $blind }. O modo padrão é { $deaf}.

settings-about-title = Sobre & Atualizações

settings-about-desc = Construa informações e links de projetos.

settings-about-version = TwilightMC { $version}

settings-about-channel = Beta

settings-github = GitHub repository

settings-releases = Lançamentos (compilações estáveis)

settings-report = Reportar um problema

settings-kofi = Apoio ao Ko-fi

settings-about-footer = Um lançador de Minecraft de código aberto. Vanilla, Tecido e Quilt hoje; mais carregadores aterrissam em marcos posteriores.

## Edit instance

edit-sections-aria = Instância de seções

edit-back = Voltar ao início

edit-components = Componentes de Versão

edit-mods = Moderadores

edit-screenshots = Screenshots

edit-logs = Registros

edit-settings = Confirgurações

edit-components-title = Componentes de Versão

edit-components-desc = A versão acumula esta instância com a qual se inicia.

edit-components-mc = Minecraft { $version}

edit-components-loader = Carregador: { $loader}

edit-components-last = Última reprodução: { $date}

edit-components-never = Nunca

edit-components-future = A troca de componente de versão (cima/downgrade com progressão) fica em um marco posterior.

edit-mods-desc = Todo .jar da pasta mods da instância; alterando renomeia no lugar.

edit-mods-installed = Instalado ({ $count})

edit-filter-mods = Filtrar mods instalados…

edit-get-more-mods-title = Procurar e instalar mods diretamente do Modrinth

edit-get-more-mods = Obter Mais Mods

edit-enable = Habilitado

edit-disable = Desligado

edit-delete-mod = Excluir { $name}

edit-mods-loading = Carregando mods…

edit-mods-empty = Sem mods instalados - use Add Mod para escolher arquivos .jar ou Obter Mais Mods.

edit-add-mod = Add Mod

edit-open-mods = Abrir pasta de mods

edit-open-mods-title = Abre a pasta de mods da instância

edit-worlds = Mundos

edit-worlds-title = Mundos

edit-worlds-desc = Mundos de um jogador em minecraft/saves. Os backups são arquivos zipados na pasta de backups.

worlds-installed = Mundos ({ $count})

worlds-launch = Reproduzir

worlds-launch-title = Lança o jogo diretamente em { $name}

worlds-backup = Backup

worlds-backup-title = Zips { $name } na pasta de backups

worlds-backup-done = Foi feito backup de { $name } → { $path}

worlds-loading = Carregando mundos…

worlds-empty = Nenhum mundo ainda — crie um no jogo e apareça aqui.

worlds-backups = Backups ({ $count})

worlds-backups-empty = Nenhum backup ainda — use Backup para compactar um mundo.

worlds-open-backups = Abrir Pasta Backups

worlds-open-backups-title = Abrir a pasta de backups da instância

worlds-restore-title = Restaura o mundo dentro de { $name } de volta para a pasta de saves

worlds-restore-confirm-title = Restaurar este backup?

worlds-restore-confirm = Restaurar o mundo dentro de { $name } substitui a pasta do mundo atual com o mesmo nome. O jogo não deve ser executado.

worlds-restore-done = Restaurou o mundo a partir de { $name}.

edit-resourcepacks = Pacotes de Recursos

edit-resourcepacks-title = Pacotes de Recursos

edit-resourcepacks-desc = Pacote de arquivos em minecraft/resourcepacks, a mais nova primeiro.

edit-shaderpacks = Pacotes de Shader

edit-shaderpacks-title = Pacotes de Shader

edit-shaderpacks-desc = Arquivos de Shader em minecraft/shaderpacks, os mais novos primeiro.

packs-installed = Instalado ({ $count})

packs-loading = Carregando pacotes…

packs-empty = Sem pacotes ainda — baixe um do Modrinth ou importe um .zip.

packs-browse-packs = Navegue pelos pacotes de recursos no Modrinth

packs-browse-shaders = Navegar pelos Pacotes de Shader no Modrinth

packs-browse-title = Pesquisa Modrinth por pacotes compatíveis com esta construção

packs-add = Importar .zip…

packs-add-title = Escolha os arquivos dos pacotes para importar

packs-open-packs = Abrir Pasta dos Pacotes de Recurso

packs-open-packs-title = Abrir a pasta de recursos

packs-open-shaders = Abrir Pasta de Pacotes de Shader

packs-open-shaders-title = Abrir a pasta Shaderpacks

packs-download = BAIXAR

packs-download-title = Baixa o pacote selecionado na pasta de pacotes

packs-downloaded = Baixado { $name}.

packs-delete-confirm-title = Excluir este pacote?

packs-delete-confirm = Remove { $name } da pasta de pacotes para sempre.

packs-fonts-confirm-title = Pacote de recursos contém fontes

packs-fonts-confirm =
    { $name } contém { $count } { $count ->
        [one] arquivo de fonte
       *[other] arquivos de fonte
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 e mais recente podem executar código de uma fonte maliciosa .ttf em um pacote de recursos (Minecraft2Shell). Apenas importe pacotes que você confia.

packs-fonts-confirm-action = Importar mesmo assim

packs-fonts-cancelled = Importação cancelada: { $name } contém fontes e não foi copiado.

screenshots-copy-image = Copiar imagem

screenshots-copy-path = Copiar Caminho

screenshots-copied-image = Imagem copiada para área de transferência.

screenshots-copied-path = Caminho copiado para área de transferência.

screenshots-open-folder = Abrir pasta

screenshots-copy-image-error = Captura de tela ainda não carregada.

screenshots-preview-unavailable = Pré-visualização indisponível

logs-copy-log = Copiar Log

logs-copied-log = Log copiado para a área de transferência.

logs-empty-content = (arquivo de log vazio)

logs-select-hint = Selecione um relatório de log ou erro para visualizar seu conteúdo.

screenshots-delete-confirm-title = Excluir captura de tela?

screenshots-delete-confirm = Remove { $name } da pasta de capturas de tela para sempre.

screenshots-deleted = Tela excluída.

edit-screenshots-title = Screenshots

edit-screenshots-desc = A cada PNG em minecraft/screenshots, a mais recente primeiro.

edit-screenshots-loading = Carregando capturas de tela…

edit-screenshots-empty = Nenhuma captura de tela ainda — pressione F2 no jogo para capturar uma.

edit-open-screenshots = Abrir Pasta Capturas de Tela

edit-open-screenshots-title = Abrir a pasta de capturas de tela

edit-logs-title = Registros

edit-logs-desc = Registre arquivos em minecraft/logs, os primeiros são os mais novos jogos ao vivo. A saída renderiza na gaveta do console.

edit-logs-loading = Carregando logs…

edit-logs-empty = Nenhum arquivo de log ainda — os logs aparecem depois do primeiro lançamento.

edit-open-log-title = Abre este arquivo de log

edit-open-console = Abrir console

edit-open-logs = Abrir Pasta de Logs

edit-open-logs-title = Abrir a pasta de logs

edit-open-crash-reports = Relatórios de erros

edit-open-crash-reports-title = Abrir a pasta de relatórios de travamento

edit-settings-title = Configurações da Instância

edit-settings-desc = Layout em disco desta instância.

edit-name = Nome da instância

edit-name-desc = O nome de exibição através da grade e do painel de contexto; o id da pasta permanece fixo.

edit-game-folder = Pasta do jogo: { $path}

edit-mods-folder = Pasta dos mods: { $path}

edit-icon-title = Ícone da instância

edit-icon-desc = Escolha um ícone do launcher empacotado, um Twemoji ou uma imagem personalizada.

edit-change-icon = Alterar ícone…

edit-export-title = Exportação

edit-export-desc = Um .zip mantém todos os arquivos integrais. A . wpack é um pacote de 7z de mods, configurações, pacotes de recursos e sombreamento - logs, relatórios de falha e nativos são ignorados.

edit-export-zip = Exportar .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = Aviso (Usuários Avançados)

edit-cleanroom-body = CleanroomMC é executado 1.12.2 no Java moderno (21+). NÃO o use a menos que você entenda como ele funciona - é propenso a travar e apenas um subconjunto limitado de mods da Forja suportam isso.

edit-future = Renomeando, alterando o carregador e por instância o java substitui o terreno em um marco posterior; use o painel de contexto para grupos e cópias.

edit-assist-missing =
    { $mods } { $count ->
        [one] é
       *[other] estão
    } ainda não instalado — recomendado para o seu perfil de acessibilidade. Dependências necessárias (ex. Fabric API) instaladas automaticamente.

edit-assist-install = Instalar Mods de Acessibilidade recomendados

edit-assist-installing = Instalando…

edit-assist-installed = Mods de acessibilidade instalados.

## New instance wizard

wizard-type-releases = Versões

wizard-type-snapshots = Snapshots

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = Experimentos

wizard-loader-none = Nenhuma

wizard-choose-icon = Escolha um ícone de instância

wizard-change = Troca

wizard-icon = Ícone

wizard-instance-name-version = Nome da instância ({ $version})

wizard-instance-name = Nome da instância

wizard-group = grupo

wizard-no-group = Sem grupo

wizard-loading-versions = Carregando lista de versão…

wizard-retry = Repetir

wizard-type-release = Versão

wizard-type-snapshot = Snapshot

wizard-type-beta = Beta

wizard-type-alpha = Transparência

wizard-type-experiment = Experimento

wizard-version = Versão

wizard-released = Lançado

wizard-type = tipo

wizard-latest = último

wizard-no-versions = Nenhuma versão corresponde a este filtro.

wizard-search = Pesquisar versões…

wizard-shown = { $count } mostrado

wizard-types = Tipo

wizard-mod-loader = Mod loader

wizard-unsupported = Este mod loader ainda não é suportado.

wizard-no-loader = Nenhum mod loader selecionado.

wizard-horizon-note = Motor nativo do Rust lança: lança mundos baunilha sem Java, usando a loja de ativos verificada. Defina o caminho binário Horizon em Configurações > Motor Horizonon antes do primeiro lançamento.

wizard-cleanroom-title = Aviso (Usuários Avançados)

wizard-cleanroom-body = CleanroomMC é executado 1.12.2 no Java moderno (21+). NÃO o use a menos que você entenda como ele funciona - é propenso a travar e apenas um subconjunto limitado de mods da Forja suportam isso.

wizard-cleanroom-version = A Limpeza executa apenas o Minecraft 1.12.2 — selecione essa versão para continuar.

wizard-legacy-warning = O Fabric Legacy destina-se ao Minecraft { $version } e mais antigo; versões mais recentes devem usar o Tecido regular.

wizard-legacy-recommended = O Minecraft { $version } remonta à Tecido moderno — Tecido Legado é o carregador recomendado para ele.

wizard-blind-notice = Aviso no Modo Cego: o Narrador integrado do Minecraft Vanilla não possui navegação mundial 3D e inspeção de blocos. Recomendamos fortemente selecionar Tecido ou Quilt com Acesso ao Minecraft.

wizard-a11y-mods = Mods de acessibilidade

wizard-a11y-installed = Instalado logo após a instância ser criada.

wizard-a11y-qfapi = Resolvidas dependências através de QFAPI.

wizard-loader-version = Versão do carregador

wizard-loading-builds = Carregando compilações…

wizard-build-placeholder = versão (vazio = mais recente estável)

wizard-build-unavailable = Lista de compilação indisponível - digite uma versão.

wizard-latest-stable = Último estável

wizard-unstable = (instável)

wizard-help = Socorro

wizard-help-title = Abre o README do projeto

wizard-selected = Minecraft selecionado { $version}

wizard-pick = Escolha uma versão para continuar

wizard-create-title = Criar a instância

wizard-creating = Criando…

wizard-warning-icon = Instância criada, mas o ícone não pôde ser aplicado: { $error}

wizard-warning-group = Instância criada, mas o grupo não pôde ser definido: { $error}

wizard-warning-group-append = O grupo não pôde ser definido: { $error}

wizard-warning-mod = Instância criada, mas { $mod } não pôde ser instalada: { $error}

wizard-warning-mod-append = { $mod } não pôde ser instalado: { $error}

wizard-platforms-aria = Fontes da instância

wizard-custom = Personalizado

wizard-import = Importação

wizard-import-title = Importar um arquivo de instância

wizard-import-filter = Arquivos da instância

wizard-import-note = Inspecione um Prism/MultiMC ou um CurseForge .zip, ou um .mrpack / .twpack, então escolha o nome e o grupo da instância.

wizard-import-url = Caminho ou URL do arquivo

wizard-import-inspect = Visualizar

wizard-import-inspecting = Inspecionando…

wizard-import-browse = Navegar…

wizard-import-source-required = Escolha um arquivo ou cole a URL primeiro.

wizard-import-preview-hint = Inspecione um arquivo para visualizar seu formato, a versão do Minecraft e o mod loader.

wizard-import-format-prism = Prisma / MultiMC

wizard-import-format-curseforge = Fornalha

wizard-import-format-modrinth = Mariposa

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = Tecido

wizard-import-loader-quilt = Preto

wizard-import-loader-forge = Forjar

wizard-import-loader-neoforge = Forja

wizard-import-loader-legacyfabric = Tecido Legado

wizard-import-loader-cleanroom = Limpeza

wizard-import-loader-horizon = Horizonte

wizard-import-entries = { $count } arquivos

wizard-import-overrides = { $count } sobrescritas

wizard-import-missing-title = Mods que precisam de download manual

wizard-import-missing-hint = Nenhuma chave de API do CurseForge está configurada, ou o autor bloqueia downloads de terceiros. Abra cada projeto em seu navegador e coloque os jars na pasta de mods da instância.

wizard-import-open-mod = Abrir projeto { $id}

wizard-import-required = Obrigatório

wizard-import-success = Importado “{ $name}”.

wizard-import-missing-status = { $count } mod(s) ainda precisam de um download manual.

wizard-import-finish = Acabamento

wizard-import-install = Importar instância

wizard-import-installing = Importando…

wizard-coming-soon = Em breve

wizard-soon = Em breve

wizard-refresh = atualizar

wizard-refresh-versions-title = Recarregar a lista de versões do Minecraft

wizard-refresh-loaders-title = Recarregar as compilações do mod loader

wizard-loader-none-label = Nenhuma

wizard-loader-neoforge = Forja

wizard-loader-horizon = Horizonte (rust)

wizard-unsupported-short = não suportado

assist-minecraft-access-hint = Core: leitor de tela e navegação espacial 3D

assist-sound-physics-hint = Opcional: acústica espacial e echoes direcionais

assist-echosight-hint = Radar e legendas prioritárias de som direcional

assist-subtitles-hint = Marcadores de legendas direcionais no mundo

assist-visible-sound-hint = Sons de bloco/entidade no mundo

assist-soundsight-hint = Anel e legendas aprimoradas de ameaças visuais

## Modrinth browser

modrinth-title = Navegar e Baixar Mods

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}

modrinth-categories = categorias

modrinth-sort = Ordenar

modrinth-sort-relevance = Relevância

modrinth-sort-downloads = Mais Baixados

modrinth-sort-updated = Mais recentemente atualizados

modrinth-sort-newest = Recentes

modrinth-search = Pesquisar mods de Modrinth…

browser-search-modrinth-mod = Pesquisar mods de Modrinth…

browser-search-modrinth-resourcepack = Pesquisar pacotes de recursos do Moeda,…

browser-search-modrinth-shader = Pesquisar shaders de Modrinth…

browser-search-curseforge-mod = Pesquisar mods do CurseForge…

browser-search-curseforge-resourcepack = Pesquisar pacotes de recursos do CurseForge…

browser-search-curseforge-shader = Pesquisar shaders do CurseForge…

modrinth-searching = Procurando Modrinth…

modrinth-type-to-search = Digite para pesquisar.

modrinth-no-results = Nenhum mod para MC { $version }{ $loader } corresponde a "{ $query}".

modrinth-installed = Instalado

modrinth-queued = na fila

modrinth-by = por { $author } · { $downloads } downloads

modrinth-by-author = por { $author}

modrinth-download-count = { $downloads } downloads

modrinth-unknown-author = desconhecido

modrinth-select = Selecione um mod para inspecioná-lo.

modrinth-version = Versão

modrinth-loading-versions = Carregando versões…

modrinth-latest = Última ({ $version})

modrinth-latest-compatible = Última compatibilidade

modrinth-no-mods = Nenhum mod selecionado

modrinth-selected =
    { $count } { $count ->
        [um] mod
       *[outros] mods
    } selecionado

modrinth-clear = Limpar

modrinth-review = Revisar e Confirmar…

modrinth-review-title = Estágios cada mod enfileirado mais as suas dependências necessárias para confirmação

modrinth-filters = Filtros

modrinth-selected-version = Versão selecionada

modrinth-select-for-download = Selecione para baixar

modrinth-remove-from-queue = Remover da fila

curseforge-key-required = A busca no CurseForge precisa da sua chave de API pessoal.

curseforge-key-hint = Adicione-a nas Configurações → Chaves API ou instale mods manualmente: baixe o .jar no seu navegador e use Adicionar na aba Mods.

curseforge-install = Instale

curseforge-installed = Instalado { $name}.

curseforge-imported = Importado { $name } para a pasta de mods.

curseforge-blocked = Download bloqueado

curseforge-fallback-title = Download manual necessário

curseforge-fallback-desc = { $name } está bloqueado para distribuição direta, então o launcher não pode baixá-lo. Abra no seu navegador para baixar e, em seguida, importe o .jar baixado.

curseforge-open-browser = Abrir no Navegador

curseforge-import-jar = Importar .jar baixado…

modrinth-category-optimization = Otimização

modrinth-category-utility = Utilidade

modrinth-category-library = Biblioteca

modrinth-category-worldgen = Geração mundial

modrinth-category-accessibility = Acessibilidade

modrinth-category-technology = Tecnologia

modrinth-category-adventure = Aventura

modrinth-category-decoration = Decoração

modrinth-category-mobs = Criaturas

modrinth-category-equipment = Equipamentos

modrinth-category-food = Alimentação

modrinth-category-storage = Armazenamento

modrinth-category-transportation = Transporte

modrinth-category-game-mechanics = Mecânicas de jogo

## Mod download review

review-title = Confirmar download

review-desc = Você está prestes a baixar os seguintes mods - apenas linhas com uma verificação serão baixados.

review-resolving = Resolvendo mods e suas dependências…

review-mod = Mod

review-version = Versão

review-file = Arquivo

review-source = fonte

review-size = Tamanho

review-required-by = necessário por { $mods}

review-already-installed = já está instalado

review-selection = sua seleção

review-advisory = Ignorado: { $note}

review-empty = A fila está vazia.

review-downloading =
    Baixando { $count } { $count ->
        [one] arquivo
       *[other] arquivos
    }…

review-will-download = { $selected } de { $total } linhas serão baixadas

review-back = Anterior

review-confirm = Confirmar e baixar

review-confirm-button = Baixando…

review-confirm-title = Transferir todos os arquivos verificados (verificado) na pasta de mods desta instância

review-downloaded =
    Baixado { $count } { $count ->
        [one] mod file
       *[other] mod files
    }.

review-download-failed = Download falhou: { $error}

## Pack install modals

install-title = Install Modpack

install-reading = Lendo o pacote…

install-instance-name = Nome da instância

install-busy = Instalando…

install-confirm = Install Modpack

install-title-attr = Estágio os downloads do pacote e substitui em uma nova instância

install-files = { $count } arquivos

install-downloaded-title = { $downloads } baixado, { $overrides } substituições extraídas

install-vanilla = Vanilla

install-latest-stable = (mais recente estável)

twpack-title = Import .twpack

twpack-reading = Lendo o pacote…

twpack-desc = Os mods, configurações, pacotes de recursos e pacotes de shader — nunca registros, relatórios de falha ou nativos. Cada caminho de arquivo é validado antes da extração.

twpack-import-busy = Importando…

twpack-import = Import .twpack

twpack-import-title = Valida cada caminho do arquivo e em seguida extrai uma nova instância

twpack-entries = { $count } entradas

## Icon picker

icons-title = Ícone da instância

icons-close = FECHAR

icons-close-aria = Fechar seletor de ícones

icons-sources-aria = Fontes dos ícones

icons-tab-prism = Prisma / Freesm

icons-tab-legacy = Clássico (Freism 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Imagem personalizada…

icons-choose-aria = Escolha um ícone de instância

icons-custom-desc = Escolha uma PNG, JPG, SVG, WEBP ou ICO a partir do disco. O arquivo foi copiado para o diretório de instância para que a instância permaneça auto-contida.

icons-copying = Copiando…

icons-choose-file = Escolher arquivo…

## Accent picker

accent-builtin = integrado

accent-preset-title = { $name } sotaque

accent-preset-aria = { $name } cor de destaque

accent-custom = Cor de acento personalizada

accent-hex = Valor hexadecimal de realce

accent-invalid = hexadecimal inválido

accent-live = visualização ao vivo

## 3D skin viewer

skin-3d-unavailable = Visualização 3D indisponível

skin-outer-toggle = Alternar a camada exterior do chapéu/jaqueta

skin-outer = Camada externa: { $state}

## Servers

servers-title = Servidores e P2P

servers-new = Novo Servidor

servers-scanning = Verificando servidores…

servers-empty-title = Ainda não há servidores locais

servers-empty-body = Crie um com o mago — Vanilla, Papel Purpur, Tecido ou o Abóbora-nativo do Rust.

server-state-running = Executando

server-state-starting = Iniciando

server-state-stopping = Parando

server-state-stopped = Parado

server-connect = Conectar Minekube

server-tunnel-active = Túnel ativo

server-waiting-endpoint = Aguardando o endpoint…

server-offline = Desconectado

server-copy-share = Copiar link de compartilhamento

server-start-tunnel = Comece a ativar o túnel

server-reinstall-connect = (Re)Instalar plugin Connect

server-offline-notice = Aviso de servidor offline: Com o modo online-=false, qualquer um pode se conectar usando qualquer nome de usuário ou spoof administrator UUIDs.

server-install-authme = Instalar AuthMeReloaded (Recomendado para servidores offline)

server-graceful-stop = Parada de Gracioso

server-start = Iniciar

server-restart = Reiniciar

server-open-folder = Abrir pasta

server-edit-properties = Editar Propriedades

server-delete = excluir

server-no-output = Nenhuma saída ainda — inicie o servidor.

server-console-running = comando do console…

server-console-stopped = inicie o servidor primeiro

server-props-aria = Editar propriedades do servidor

server-props-title = server.properties — { $id}

server-props-saved = Propriedades salvas — reinicie o servidor para aplicar.

server-action-failed = Ação do servidor falhou

server-save-failed = Falha ao salvar

server-authme-installed = AuthMeReloaded instalado em plugins/.

server-connect-installed = Plugin Minekube Connect instalado em plugins/.

server-share-copied = Compartilhe o endereço copiado — envie para seus amigos!

server-share-copy-failed = Falha ao copiar — selecione o endereço manualmente.

server-delete-title = Excluir servidor?

server-delete-message = Isto remove o diretório do servidor e todos os arquivos dentro dele.

server-created = Servidor { $name } criado.

server-orphaned-badge = Órfão (Executando)

server-kill-orphaned = Matar Processo Órfão

server-connect-status-disabled = Desabilitado

server-connect-instructions = Amigos se juntam à internet através do endereço de compartilhamento enquanto o servidor roda — sem encaminhamento de porta. O endereço parece com seu nome.connect.minekube.net.

server-connect-enable = Ativar conexão

server-connect-disable = Desativar Conexão

server-connect-install = Instalar Plugin

server-connect-remove = Remover Conexão

server-connect-enabled-toast = Minekube Connect ativado - o plugin instala no início do servidor.

server-connect-disabled-toast = Conexão Minekube desativada.

server-connect-removed = Plugin Minekube Connect removido.
# server control panel

servers-manage = Administrar

server-tab-console = Console

server-tab-files = arquivos

server-tab-properties = propriedades

server-tab-startup = Startup

server-tab-backups = Backups

server-tab-network = Rede

server-metric-cpu = cpu

server-metric-memory = Memória

server-metric-disk = Disco

server-metric-uptime = Tempo em atividade

server-metric-state = Estado:

server-metric-disk-hint = Tamanho total da pasta do servidor.

server-address-label = Endereço do Servidor

server-address-copied = Endereço do servidor copiado.

server-copy-address = Copiar endereço do servidor

server-props-native-hint = Os servidores nativos mantêm sua porta em Pumpkin.toml — apenas a porta do servidor é aplicada aqui.

server-startup-preview = Comando de inicialização

server-startup-memory-min = Mínimo de memória (MiB)

server-startup-memory-max = Máximo de memória (MiB)

server-startup-port = Porta

server-startup-jvm-flags = Sinalizadores JVM personalizados

server-startup-jvm-hint = Separado por espaço; inserido antes dos sinalizadores de memória.

server-startup-java = Executar Java

server-startup-java-hint = Em branco escolhe o melhor tempo de execução auto-detectado para a versão do servidor.

server-startup-eula = Aceitar automaticamente o EULA

server-startup-eula-hint = Escreve eula=true no início; off mantém a aceitação pendente até você editar eula.txt.

server-startup-running-block = Pare o servidor antes de editar sua inicialização.

server-startup-saved = Inicialização salva — aplicada no próximo início.

server-files-name = Nome:

server-files-size = Tamanho

server-files-modified = Modificado

server-files-new-folder = Adicionar uma pasta

server-files-folder-name = Nome Pasta

server-files-folder-created = Pasta criada.

server-files-upload = Enviar Arquivos

server-files-uploaded = { $count } arquivo(s) enviado(s).

server-files-archive = Arquivo selecionado

server-files-archived = Arquivado para { $name}

server-files-delete-selected = Excluir Selecionados

server-files-delete-confirm = Excluir { $count } entradas selecionadas?

server-files-deleted = { $count } item(s) excluído(s).

server-files-not-editable = Apenas as configurações de texto podem ser editadas aqui - use a Pasta Aberta para outros arquivos.

server-files-empty = Esta pasta está vazia.

server-files-editor-title = Editor de texto

server-files-unsaved = Alterações não salvas

server-files-discard = Descartar

server-files-saved = Arquivo salvo.

server-backups-desc = Backups zip das configurações de mundo e identidade na pasta de backups do servidor.

server-backups-create = Criar Backup

server-backups-created = Criado

server-backups-created-toast = Backup criado.

server-backups-empty = Nenhum backup ainda.

server-backups-restore = Restaurar backup?

server-backups-restore-confirm = Restaurar { $name } sobre os arquivos atuais do servidor?

server-backups-restored = Backup restaurado — reinicie o servidor para aplicar.

server-backups-delete-confirm = Excluir { $name}?

server-network-connect-desc = Minekube Connect fornece a este servidor um endereço de compartilhamento público. Habilite no assistente de criação.

## New server wizard

newserver-title = Novo Servidor

newserver-aria = Novo servidor

newserver-step1 = Escolha o software do servidor.

newserver-checking = Verificando as versões disponíveis…

newserver-cpu = Hospedar o alvo da CPU: { $target } — compilações nativas são correspondidas a ela ({ $label}).

newserver-step2 = Escolha a versão de { $software}.

newserver-fetching = Buscando versões…

newserver-step3 = Nome, porta e memória.

newserver-name = Nome do servidor

newserver-name-placeholder = Meu Servidor

newserver-port = Porta

newserver-memory = Memória: { $min }-{ $max } MiB

newserver-max-below-min = O máximo de memória está abaixo do min — a bandeira é ignorada.

newserver-step4 = Quem pode acessar o servidor?

newserver-local = Apenas Local

newserver-local-desc = LAN e localhost — sem túnel.

newserver-connect = Ativar o túnel Minekube Connect

newserver-connect-desc = Amigos se juntam pela internet sem encaminhamento de portas (connect.minekube.com).

newserver-offline = Modo Offline (online-mode=false)

newserver-offline-desc = Permite clientes de terceiros ou rachados. TwilightMC recomenda AuthMeReloaded para esses servidores.

newserver-offline-warning = Aviso de servidor offline: Com online-mode=false, qualquer pessoa pode conectar usando qualquer nome de usuário ou spoof administrator UIDs. Você pode instalar o AuthMeReloaded a partir do cartão do servidor 1 clique depois.

newserver-create = Criar um servidor

newserver-creating = Criando…

newserver-next-networking = Próximo: Rede

newserver-next = Próximo

newserver-back = Anterior

software-paper-note = Servidor Bukkit de alto desempenho

software-purpur-note = Bifurcação de papel, máxima configurabilidade

software-vanilla-note = Servidor oficial da Mojang

software-fabric-note = Carregador de mods leve

software-pumpkin-note = Servidor nativo multi-threaded

software-velocity-note = Proxy moderno (sem mundo)

software-forge-note = Carregador de mods — auto-instalador

software-neoforge-note = Carregador de Mods, auto-instalador

software-steel-note = Servidor nativo, download automático

## BareBones gate

barebones-title = Modelo de Ossos necessário

barebones-aria = Modelo de Ossos necessário

barebones-message = CleanroomMC requer os mods do BareBones Template (Cleanroom) (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) para inicializar 1.12.2 de forma segura.

barebones-install = Instalar mods de núcleo do Modrinth — nenhuma chave necessária

barebones-install-note = Fugue, MixinBooter, ConfigAnytime por 1.12.2 (forja)

barebones-import = Importar ficheiro .zip descarregado…

barebones-import-note = Pacote de CurseForge zip (manifest.json + substituições)

barebones-open = Modelo de BareBones aberto no Forno CurseForge

barebones-open-note = Baixe o arquivo zip aqui, então importe-o acima

barebones-scalar = O legado para escala é apenas CurseForge: a instalação com um clique cobre os outros três e o portão passa sem ele.

barebones-close = FECHAR

barebones-launch = Inicie 1.12.2

barebones-installed =
    Instalado { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = O "Scalar" é "CurseForge" e foi ignorado — o portão está satisfeito sem ele. Importe o zip completo de "Banhos" se você quiser, também.

barebones-imported =
    Importado { $name } { $version }: { $count } { $count ->
        [one] override arquivo
       *[other] sobrescreve arquivos
    }.

barebones-skipped =
    { $count } { $count ->
        [one] listado arquivo de mod era
       *[other] identificado como arquivos de mod
    } não foram baixados — adicione uma chave API CurseForge em Configurações > Chaves API para buscá-los automaticamente.

barebones-import-filter = Modpack CurseForge

barebones-import-title = Importar um zip de modpack CurseForge

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = Arraste um .mrpack ou .twpack aqui

install-modpack-or-paste = ou cole o caminho / URL abaixo

install-modpack-placeholder = C:\downloads\pack.mrpack.https://modrinth.com/…

install-modpack-installing = Instalando…

install-modpack-install = Instalar .mrpack

delete-title = Excluir instância

delete-body = Excluir { $name } e todos os seus arquivos de jogo?

delete-move-trash = Mover para a lixeira

delete-move-trash-title = Move a pasta para .twilight-trash ao lado da raiz das instâncias

delete-permanently = Excluir permanentemente

delete-permanently-title = Remove o diretório da instância permanentemente

prompt-rename-title = Renomear instância

prompt-rename-message = Escolha um novo nome de exibição para { $name}.

prompt-rename-placeholder = Nome da instância

prompt-rename-confirm = Renomear

dialog-export-instance = Exportar instância

dialog-export-twpack = Exportar instância como .twpack

dialog-export-zip = Exportar instância como .zip

filter-zip-archive = Arquivo compactado

filter-twilight-pack = Pacote do Crepúsculo

filter-images = Imagens

filter-mods = Moderadores

edit-add-mods-title = Adicionar mods

dev-warning-banner = Modo desenvolvedor/não suportado: Builds de desenvolvedor não assinadas, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, e --developer-single-player são não suportadas e podem corromper mundos ou quebrar saves.

dev-copy-command-unredacted = Copiar Comando de Lançamento Não redted (contém tokens)

dev-copied-command-unredacted = Comando de inicialização não redacted copiado - mantenha-o privado.

dev-unredacted-warning = Este comando contém tokens de sessão ao vivo. Copie-o apenas para depuração local e nunca compartilhá-lo.

dev-provenance = Proveniência

settings-dev-horizon = Bandeiras de desenvolvedor Horizon

settings-dev-horizon-desc = Essas bandeiras afetam apenas o Horizon (Rust) é lançado e só são injetados enquanto o Modo de Desenvolvedor está ativado.

settings-dev-horizon-offline = Definir HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (compilação de origem / não assinada)

settings-dev-horizon-single-player = Pass --developer-single-player

settings-dev-horizon-allow-unsigned = Permitir binários horizon não assinados ou locais de compilação de origem

settings-dev-rss = RSS do processo

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = Últimas fases de lançamento

settings-dev-phase-preflight = Pré-voo

settings-dev-phase-assets = Mídias

settings-dev-phase-natives = Nativos

settings-dev-phase-spawn = Invocar

settings-dev-phase-total = Total:

settings-dev-ms = { $value } ms

settings-dev-no-launch = Nenhuma inicialização medida ainda.

settings-dev-history = Histórico de lançamento do desenvolvedor

settings-dev-history-desc = Log de origem limitada para lançamentos feitos no Modo de Desenvolvedor.

settings-dev-history-clear = Limpar Histórico

settings-dev-history-clear-confirm = Limpar todos os lançamentos de desenvolvedores gravados?

settings-dev-history-cleared = Histórico de lançamento de desenvolvedores apagado.

settings-dev-history-empty = Nenhum desenvolvedor carregado registrado.

settings-dev-history-flags = Bandeiras

settings-dev-config-redacted = Chaves e tokens confidenciais são editados automaticamente.

dev-mode-tap-hint = Toque em { $remaining } mais vezes para desbloquear o Modo de Desenvolvedor.

dev-mode-disabled = Modo de desenvolvedor desativado.

dev-mode-active = Modo de desenvolvedor

dev-mode-badge = Desenvolvedores

settings-dev-master = Ativar o Modo de Desenvolvedor

settings-dev-master-desc = Interruptor mestre para diagnósticos, debug flags e proveniência do desenvolvedor Horizon. Desativando esta opção esconde todas as ferramentas do desenvolvedor imediatamente.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Área de trabalho v{ $version}

about-host = Host { $os } / { $arch}

about-updates-title = Atualizações

about-updates-desc = As atualizações são sempre sua escolha: TwilightMC nunca enquete um servidor em segundo plano ou instala nada sem seu clique.

about-updates-deferred = Um botão "Verificar Atualizações" manual e com conhecimento do canal está no planejamento pré-bolso. Até lá, use a página de lançamentos para revisar tags e checksums.

about-update-channel = Atualizar canal

about-update-check = Procurar por atualizações

about-update-checking = Checking GitHub Releases…

about-update-current = Versão atual: { $version}

about-update-latest = Mais recente em { $channel }: { $tag}

about-update-newer = Uma versão mais recente está disponível.

about-update-current-ok = Você está atualizado neste canal.

about-update-open = Abrir Página de Lançamento

about-update-notes = Notas da versão

about-update-error = Verificação da atualização falhou: { $error}

about-update-checksums = Verifique checksums.sha256 antes de executar qualquer compilação baixada.

about-channels-title = Resumo do canal

about-channel-stable = Estável

about-channel-stable-desc = Lançamentos totalmente suportados; correções de bugs caem apenas no último Stable Menor.

about-channel-star = Estrela (Beta)

about-channel-star-desc = Congelamento completo em recursos do ramo beta; apenas correções de erros e polimento de terreno lá.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = Prédios de visualização rápidos; formatos e bandeiras podem mudar entre versões.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = Rolando compilação principal, substituída em cada push; nunca retalhada.

about-ecosystem-title = Ecossistema & suporte

about-link-issues = Reportar um erro

about-link-crowdin = Traduções do Crowdin

about-link-cas = twilight-cas em crates.io

about-link-discord = Comunidade do Discord

about-support-title = Suporte voluntário

about-support-desc = TwilightMC é gratuito, sem anúncios e sem telemetrias: cosméticos nunca são vendidos. Contribuições Ko-fi são voluntárias e vão para futuros custos de assinatura de código.

about-security-title = Segurança e licenciamento

about-security-desc = Os binários não estão assinados. Verifique os downloads contra checksums.sha256 e reproduza os fluxos de trabalho do GitHub Actions públicos antes de executar.

about-license-desc = Licenças múltiplas: caixas de utilitários (incluindo twilight-cas) são Apache-2.0; o launcher e as caixas de aplicativos são AGPL-3.0-ou posteriores.

about-credits-desc = Créditos: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin e Twitter Twemoji (CC-BY 4.0); graças a cheryy_on_top e mimoji para inspiração de acessibilidade Blind/Deaf.

about-credits-discord = Discórdia Sabatank

## Java auto-download

settings-java-autodownload-title = Baixar Java automaticamente

settings-java-autodownload-desc = Baixar um JDK/JRE verificado de fornecedores oficiais na pasta Java Runtimes configurada. As somas de verificação publicadas são verificadas antes da extração.

java-download-major = Versão do Java

java-download-action = Baixar e instalar

java-download-working = Baixando o Java { $major}.

java-download-done = Java { $major }: { $path}

java-download-error = Download falhou: { $error}

## Launcher Home

settings-crash-title = Relatórios de falha anônimos

settings-crash-desc = Desativado por padrão. Nada é coletado ou enviado em segundo plano. Um erro abre uma prévia do relatório redact e você decide se quer copiá-lo, abrir uma issue ou enviá-lo.

settings-crash-enabled = Ativar pré-visualizações do relatório de crash

settings-crash-prompt = Perguntar antes de enviar um relatório de erro

settings-crash-endpoint = Relatório final

settings-crash-endpoint-hint = Final opcional do HTTPS usado pelo botão Enviar.

settings-crash-saved = Configurações de relatório de erro salvas.

crash-title = Relatório de erro (anônimo)

crash-warning = Revise cada linha abaixo. Nada é enviado a menos que você clique em Enviar.

crash-no-endpoint = Nenhum endpoint configurado — copie o relatório ou abra uma issue em vez disso.

crash-disable = Não perguntar novamente

crash-copy = Copiar relatório

crash-copied = Copiado para a área de transferência.

crash-issues = Abrir issue tracker

crash-send = Enviar relatório

## Developer debug protocol

crash-sending = Enviando…

crash-sent = Relatório enviado.

crash-error = Envio falhou: { $error}

crash-close = FECHAR

header-back-home = Voltar ao início

nav-back-home-title = Voltar à página inicial

client-oneclient-attribution = Modpack comunitário por Polyfrost • buscado via Modrinth

client-oneclient-attribution-polyfrost = Modpack comunitário por Polyfrost • buscado de Polyfrost CDN

client-oneclient-mc-version = Versão do Minecraft

client-oneclient-fetching = Buscando versões do OneClient…

client-oneclient-fetching-detail = Lendo o catálogo assinado do Modrinth

client-oneclient-refresh = Atualizar catálogo OneClient

client-oneclient-empty = Nenhuma versão OneClient disponível agora.

client-oneclient-install = Instalar e iniciar

client-oneclient-installing = Instalando…

client-oneclient-update = Atualizar e iniciar

client-oneclient-installed = Instalado { $name}

client-twilightmc-client-title = Modpack Cliente TwilightMC

client-twilightmc-client-desc = Oficial otimização do vanilla+ e da combinação

client-twilightmc-client-coming-soon = Em breve

## Accounts

settings-wallpaper = Plano de fundo

settings-wallpaper-desc = Mostre um plano de fundo atrás do launcher: escolha uma cena empacotada ou use sua própria imagem.

settings-wallpaper-none = Nenhum plano de fundo

settings-wallpaper-custom = Imagem personalizada

settings-wallpaper-choose-image = Escolher imagem

settings-wallpaper-remove = Remover plano de fundo

settings-wallpaper-dim = Força da sobreposição

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Crepúsculo

settings-wallpaper-preset-ocean = Oceano

settings-wallpaper-preset-forest = Floresta

settings-emoji-pack = Pacote de emojis

settings-emoji-pack-desc = O trabalho de arte usado para emoji no lançador. Os glifos ausentes caem de volta para Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Arte do Twitter · o padrão

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = Google artwork · cor plana

emoji-pack-fluent-3d = Fluente 3D

emoji-pack-hint-fluent-3d = Arte da Microsoft · 3D glossário

emoji-pack-fluent-color = Cor fluente

emoji-pack-hint-fluent-color = Arte da Microsoft · cor plana

emoji-pack-fluent-flat = Fixo Fluente

emoji-pack-hint-fluent-flat = Arte da Microsoft · plana mínima

emoji-pack-fluent-high-contrast = Contraste Alto Fluente

emoji-pack-hint-fluent-high-contrast = Arte da Microsoft · contraste negrito

cas-stats-reflinks = Reflinks: { $count}

cas-stats-hardlinks = Hardlinks: { $count}

cas-stats-junctions = Junções: { $count}

cas-stats-symlinks = Symlinks: { $count}

cas-stats-copies = Cópias: { $count}

server-tab-overview = Geral

server-tab-analytics = Análises

server-tab-filesystem = Sistema de arquivos

server-tab-snapshots = Snapshots

server-tab-schedules = Rotinas

server-tab-resources = Recursos

server-tab-settings = Confirgurações

server-tab-activity = Atividade

server-overview-loader = Carregador

server-overview-software = Software

server-overview-version = Versão

server-overview-java = Executar Java

server-overview-java-auto = Auto-detectado

server-overview-port = Porta

server-overview-disk-of = de { $total}

server-overview-recent = Atividade mais recente

server-overview-no-activity = Nenhuma atividade registrada ainda.

server-analytics-desc = Amostras ao vivo enquanto o servidor é executado; o histórico é mantido nesta sessão.

server-analytics-cpu = cpu

server-analytics-memory = Memória (MiB)

server-analytics-disk = Disco

server-analytics-uptime = Tempo em atividade

server-analytics-samples = { $count } amostras

server-analytics-avg = média

server-analytics-peak = pico

server-analytics-session = sessão

server-analytics-empty-title = Nenhuma amostra ainda

server-analytics-empty = Inicie o servidor para coletar amostras de CPU ao vivo, memória, disco e uptime.

server-snapshots-desc = Leve `snapshots/` snapshots pont-in-time (versão, tamanho, timestamp, nota, diff); diferente de `backups/`.

server-snapshots-create = Criar Snapshot

server-snapshots-created-toast = Instantâneo criado.

server-snapshots-empty = Nenhum instantâneo ainda.

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = Restaurar { $name } sobre os arquivos atuais do servidor?

server-snapshots-restored = Snapshot restaurado - reinicie o servidor para aplicar.

server-snapshots-delete-confirm = Excluir { $name}?

server-schedules-desc = Tarefas recorrentes que o launcher executa enquanto o servidor está sendo executado.

server-schedules-add = Adicionar programação

server-schedules-empty = Nenhum cronograma ainda.

server-schedules-action = Acão

server-schedules-command = Enviar comando do console

server-schedules-snapshot = Criar snapshot

server-schedules-restart = Reiniciar servidor

server-schedules-command-label = Comando do console

server-schedules-interval = A cada (segundos)

server-schedules-interval-hint = Mínimo de 10 segundos.

server-schedules-enabled = Ativado

server-schedules-run-now = Executar agora

server-schedules-executed = Agenda executada.

server-schedules-created = Programação adicionada.

server-schedules-deleted = Agenda removida.

server-schedules-needs-command = Entre com o comando do console para enviar.

server-schedules-never = nunca

server-schedules-on = Ligado

server-schedules-off = Desligado

server-schedules-toggle = Alternar esta programação

server-schedules-delete-confirm = Excluir a agenda { $action}?

server-schedules-col-action = Acão

server-schedules-col-interval = Intervalo

server-schedules-col-last = Última execução

server-schedules-col-state = Estado:

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Agenda-se apenas quando o servidor está em execução.

server-resources-desc = Configuração do servidor visual e os plugins/mods instalados.

server-resources-config = Configuração do Servidor

server-resources-port = Porta

server-resources-max-players = Máximo de jogadores

server-resources-motd = MOTD

server-resources-difficulty = Dificácia

server-resources-gamemode = Gamemode

server-resources-online-mode = Modo online

server-resources-online-hint = O modo online rejeita clientes não autenticados. Desativando necessita do AuthMeReloaded.

server-resources-saved = Configuração salva — reinicie o servidor para aplicar.

server-resources-content = Plugins e mods

server-resources-content-empty = Nenhum arquivo .jar instalado ainda.

server-resources-content-hint = Alternar entre um jar para ativar ou desativá-lo; importe jars reais para adicionar conteúdo.

server-resources-import = Importar .jar

server-resources-imported = { $count } jar(s) importado(s).

server-resources-enabled = Ativado

server-resources-disabled = Desabilitado

server-resources-folder = pasta

server-settings-identity = Identidade do servidor

server-settings-name = Nome do servidor

server-settings-name-hint = Renomear move a pasta do servidor — pare o servidor primeiro.

server-settings-rename = Renomear

server-settings-renamed = Servidor renomeado.

server-settings-maintenance = Manutenção

server-settings-auto-eula = Aceitar automaticamente o EULA

server-settings-auto-eula-hint = Escreve eula=true em todos os começos.

server-settings-orphan-none = Nenhum processo órfão.

server-settings-orphan-clean = Limpar órfão

server-settings-danger = Zona de perigo

server-settings-delete-hint = Remove o diretório do servidor e todos os arquivos dentro dele.

server-activity-desc = Log de auditoria persistente de ações do launcher para este servidor (últimas 200 entradas).

server-activity-empty = Nenhuma atividade registrada ainda.

server-activity-col-time = Horário

server-activity-col-event = Evento

server-activity-col-detail = Detalhe

server-activity-refresh = atualizar

server-activity-started = Servidor iniciado

server-activity-stopped = Servidor parado

server-activity-killed = Servidor encerrado

server-activity-orphan_cleaned = Órfão limpo

server-activity-command = Comando enviado

server-activity-snapshot_created = Instantâneo criado

server-activity-snapshot_restored = Instantâneo restaurado

server-activity-file_modified = Arquivo modificado

server-activity-file_uploaded = Arquivo enviado

server-activity-schedule_executed = Agenda executada

server-activity-schedule_failed = Falha ao agendar

server-activity-renamed = Servidor renomeado

server-activity-eula = Configuração do EULA alterada

about-link-tangled = Espelho inclinado (somente leitura)

about-credits-emoji = Arte de emoji: Emoji do Google Noto (Apache-2.0), Emoji do Microsoft Fluent (MIT) e Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Baixar Auto-Java...

java-download-vendor = Fornecedor

java-download-image-type = Tipo de pacote

nav-home = Residencial

page-home-title = Residencial

page-home-subtitle = Tua biblioteca de imediato

home-eyebrow = Lançador TwilightMC

home-welcome = Bem-vindo de volta, { $name}

home-welcome-guest = Bem-vindo ao TwilightMC

home-resume-hint = Sua última sessão: { $name}

home-resume-empty = Escolha uma instância para começar a reproduzir

home-resume-title = Iniciar a instância mais recente jogada

home-resume = Retomar o último jogo

home-recent = Voltar para dentro

home-open-library = Abrir biblioteca

home-play = Reproduzir

home-open = Abertas

home-open-title = Abrir a pasta da instância

home-never-played = Nunca tocado

home-playtime-minutes = { $count } min jogados

home-playtime-hours = { $count } h jogada

home-no-recent = Não há instâncias recentemente jogadas ainda. Adicione uma da biblioteca para começar.

home-discover = Descubra na Bebida

home-discover-desc = Projetos da comunidade em tendência, buscados sob demanda. Sem anúncios, sem patrocinadores.

home-filter-mods = Moderadores

home-filter-modpacks = Modpacks

home-discover-loading = Carregando projetos…

home-discover-offline = Offline — Não foi possível alcançar a Modrinth.

home-discover-empty = Nada em alta no momento.

home-retry = Repetir

home-install = Instale

home-installed = Instalado { $name}

home-need-instance = Crie primeiro uma instância, depois instale mods pelo Home.

home-view-project = Visualizar

home-system = Sistema instantâneo

home-servers-card = Servidores e P2P

home-servers-card-desc = Gerencie seus servidores e conexões de par

home-cas-card = Espaço CAS salvo

home-cas-card-desc = { $size } na loja de links compartilhados

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = Somente o Modo Desenvolvedor. Estes endpoints expõem o estado do launcher local - ligue-os à localhost e exigem uma chave de API antes de expô-los em qualquer lugar.

settings-dev-debug-http-plain-warning = HTTP simples: o tráfego não é criptografado.

settings-dev-debug-no-auth-warning = Nenhum conjunto de chave de API: todo chamador local é confiável.

settings-dev-debug-http-enabled = Ativar o endpoint de depuração HTTP

settings-dev-debug-protocol-port = Porta

settings-dev-debug-http-tls = Usar TLS

settings-dev-debug-http-bind = Vincule 127.0.0.1 por padrão.

settings-dev-debug-mcp-enabled = Ativar o ponto de extremidade MCP

settings-dev-debug-mcp-port = Porta MCP

settings-dev-debug-mcp-bind = Vincule 127.0.0.1 por padrão.

settings-dev-debug-require-key = Exigir chave de API

settings-dev-debug-no-key = Nenhuma chave gerada

settings-dev-debug-generate-key = Gerar chave

settings-dev-debug-clear-key = Limpar

settings-dev-debug-copy-key = copiar

settings-dev-debug-cert = Certificado

settings-dev-debug-cert-pending = ainda não gerado

settings-dev-debug-copy-cert = Copiar caminho

settings-dev-debug-scopes = Ler escopos

settings-dev-debug-copy-mcp = Copiar configuração do MCP

settings-dev-debug-protocol-refresh = atualizar

settings-dev-debug-protocol-export = Exportar rastro

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = Nenhum evento de depuração foi capturado ainda.

settings-dev-debug-key-generated = Chave da API gerada.

settings-dev-debug-copied = Copiado para a área de transferência.

## Packs

packs-delete-title = Remover { $name}

wizard-modrinth-packs = Modpacks de Modrinth

wizard-modrinth-search = Pesquisar modpacks de Modrinth…

wizard-technic-packs = Modpacks Técnicos

wizard-technic-search = Pesquisar modpacks da Técnica…

wizard-atlauncher-packs = Modpacks ATLauncher

wizard-atlauncher-search = Pesquisar modpacks de ATLauncher…

wizard-atlauncher-loading = Carregando modpacks ATLauncher…

wizard-atlauncher-empty = Nenhum modpacks de ATLauncher corresponde a esta pesquisa.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = Alimente a Besta

wizard-ftb-import-only = Os pacotes FTB só são importados. Baixe o pacote com o aplicativo FTB ou de feed-the-beast. em seguida, importe o arquivo aqui. O TwilightMC não utiliza uma chave de API do FTB.

wizard-ftb-import-action = Importar um pacote FTB

wizard-pack-version = Versão

wizard-pack-install = Instale

wizard-pack-installing = Instalando…

settings-services-pastebin = Serviço Pastebin

settings-services-pastebin-desc = O log opcional / envio de erros e compartilhamento. Tipo, URL base e token persistem; URL base em branco usa o padrão do serviço.

settings-pastebin-type = Colar tipo de serviço

settings-pastebin-base-url = URL Base

settings-pastebin-token = API token

settings-pastebin-token-placeholder = opcional

settings-services-servers = Servidores de Serviço

settings-metadata-server = Servidor de Metadados

settings-metadata-server-desc = URL base de meta v1; branco = padrão Mojang/Prism/Freesm falha na cadeia.

settings-assets-server = Servidor de Ativos

settings-fml-libraries-server = Servidor de Bibliotecas FML Legado

settings-fml-libraries-server-desc = URL base das bibliotecas Legado Forge/FML personalizadas (Minecraft 1.5.2 e anterior); em branco = padrão.

settings-user-agent = Agente do usuário

settings-use-default = Usar padrão

settings-services-api-keys = Chaves API

settings-msa-client-id = Autenticação da Microsoft (ID do Cliente MSA)

settings-msa-client-id-desc = Substituição personalizada; em branco = padrão do sistema.

settings-modrinth-token = Modrinth (Modrinth Token)

settings-modrinth-token-placeholder = token pessoal opcional

settings-modrinth-token-desc = Símbolo pessoal opcional anexado via Autorização quando configurado; em branco = keyless. Nunca mais aparece depois de salvar.

settings-technic-key = Técnico (API de Técnico/Chave da Plataforma)

settings-technic-api-base = URL base da API Técnica

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = Serviços salvos.

wizard-curseforge-packs = Modpacks CurseForge

wizard-curseforge-search = Pesquisar modpacks de CurseForge…

wizard-curseforge-keyless = CurseForge precisa de uma chave de API e integração habilitada. Configure em Configurações -> Serviços -> Chaves API -> CurseForge.

wizard-curseforge-manual-fallback = Abra no navegador para baixar manualmente

worlds-browse-curseforge = Procurar Mundos do CurseForge

worlds-curseforge-title = Mundos de CurseForge

worlds-curseforge-notice = Os mundos CurseForge precisam do CurseForge ativado + uma chave de API. Se um mundo estiver bloqueado para distribuição, abra-o no seu navegador e importe manualmente.

worlds-curseforge-install = Instale

worlds-curseforge-blocked = Bloqueado para distribuição

worlds-curseforge-installed = Mundo CurseForge instalado.

settings-pastebin-type-custom = Personalizado

platform-custom = Personalizado

platform-import = Importação

platform-atlauncher = TATLauncher

platform-curseforge = Fornalha

platform-ftb = FTB

platform-modrinth = Mariposa

platform-technic = Técnico

loader-none = Nenhuma

loader-neoforge = Forja

loader-forge = Forjar

loader-fabric = Tecido

loader-quilt = Preto

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Limpeza

loader-legacy-fabric = Tecido Legado

loader-horizon = Horizonte (rust)

browse-search-worlds-curseforge = Procure mundos CurseForge.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}

browse-worlds-filter = Apenas para baixar

browse-worlds-no-downloadable = Nenhum mundo para download corresponde a este filtro.

browse-worlds-searching = Procurando CurseForge.

browse-worlds-files-loading = Carregando arquivos do mundo.

browse-worlds-select = Selecione um mundo para inspecioná-lo.

browse-worlds-files-empty = Nenhum arquivo listado para este mundo.

browse-worlds-file-version = Arquivo de mundo

browse-worlds-download-install = Baixar e instalar o mundo

browse-worlds-installing = Instalando mundo.

browse-worlds-blocked-fallback = Este mundo está bloqueado para distribuição. Abra a página CurseForge no seu navegador para baixá-lo manualmente.

browse-worlds-open-page = Abrir página do CurseForge

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = Bloqueado para distribuição

download-stage-downloading = Baixando

download-stage-installing = Instalando

download-stage-resolving = Resolvendo

download-stage-extracting = Extraindo

edit-components-loader-version = Versão do carregador: { $version}

edit-components-loader-latest = último estável

edit-loader-title = Alterar carregamento de mods

edit-loader-desc = Atualiza os metadados desta instância. Artefatos do carregador são baixados ao iniciar; nenhum arquivo foi copiado agora.

edit-loader-horizon-note = Horizon é um mecanismo de Rust nativo e não pode ser trocado daqui.

edit-select-loader = Mod loader

edit-loader-version = Versão do carregador (em branco = mais recente estável)

edit-loader-save = Aplicar carregador

edit-loader-saving = Solicitando.

edit-loader-saved = Carregador de mods atualizado.

edit-vanilla-title = Nenhum carregamento de mods instalado

edit-vanilla-desc = Instâncias Vanilla e Horizon não podem executar mods. Instale o Fabric, Quilt, Forge, NeoForge ou outro carregador suportado em Componentes de Versão e volte para adicionar mods.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = Instale um mod loader antes de baixar os mods.

edit-show-incompatible = Mostrar incompatíveis

edit-sort-enabled = Ativado

edit-sort-name = Nome:

edit-sort-version = Versão

edit-sort-size = Tamanho

edit-sort-modified = Modificado

edit-mods-no-match = Nenhum mod instalado corresponde a esse filtro.

edit-mod-actions = Ações.

edit-mod-details = Mod details

edit-mod-enabled = Ativado

edit-mod-disabled = Desabilitado

edit-mod-description-empty = Os metadados deste mod não possuem descrição.

edit-mod-mc-version = Minecraft

edit-mod-filename = Arquivo

edit-mod-incompatible-badge = Incompatível

edit-mod-incompatible-version = Este mod não foi construído para o Minecraft { $version}.

edit-select-mod-hint = Selecione um mod para inspecionar seus metadados e habilitar, desativar ou excluí-lo.

edit-view-configs = Ver configurações

edit-view-configs-title = Abrir a pasta de configuração da instância

mod-show-incompatible = Mostrar incompatíveis

mod-incompatible = Incompatível

mod-incompatible-title = Versão incompatível

mod-incompatible-confirm = Esta versão não coincide com a versão ou o carregador de Minecraft da instância. Instalar mesmo assim?

mod-install-anyway = Instalar mesmo assim
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Alguns mods não puderam ser baixados automaticamente

curse-blocked-explain = Esses mods do CurseForge estão bloqueados para distribuição de terceiros ou não puderam ser resolvidos. Baixe-os no seu navegador, e então faça o TwilightMC instalar os jars correspondentes automaticamente em minecraft/mods.

curse-blocked-mod-name = Mod

curse-blocked-open = Abertas

curse-blocked-open-all = Abrir Tudo

curse-blocked-downloads-watcher = Observando a pasta de Downloads para arquivos .jar correspondentes

curse-blocked-watching = Acompanhando Downloads

curse-blocked-installed = Instalado

curse-blocked-still-missing = Ainda faltando

curse-blocked-exact-url = URL exata de download
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Dados de segurança do Modgrade

modgrade-view-page = Ver no Modgrade

modgrade-confirmed-malware = Malware confirmado

modgrade-warning = Aviso de segurança

modgrade-blocked-download = Download bloqueado: malware confirmado nesta plataforma

modgrade-not-checked = Não verificado

modgrade-offline = Offline: usando dados de segurança em cache

modgrade-feed-enabled = Feed de malware Modgrade (offline, zero-telemetry)

modgrade-live-lookup-enabled = Pesquisa Modgrade ao vivo do projeto (opt-in)

modgrade-settings-section = Segurança Modgrade

settings-instances-source = Origem do diretório da instância

settings-instances-source-twilightmc = Diretório TwilightMC

settings-instances-source-prism = Diretório Prisma / MultiMC

settings-instances-source-freesm = Diretório livre

settings-instances-source-auto = Auto (preferir Prism/Freesm)

dialog-export-mrpack = Exportar pacote Modrinth

filter-mrpack = Pacote de Modrinth (.mrpack)

edit-export-mrpack = Exportar .mrpack

settings-unlocked-secrets = Segredos Desbloqueados

settings-unlocked-secrets-desc = Temas secretos que você descobriu.

settings-secret-theme = Tema secreto

easter-egg-unlocked = Tema secreto desbloqueado: { $name}

badapple-title = Maçã Ruim!!

badapple-play = Reproduzir

badapple-pause = Suspender

badapple-reset = Reset

badapple-close = FECHAR

badapple-canvas-label = Animação da silhueta Apple errada

badapple-note = Uma tributo monocromático de silhueta sem áudio. Nenhum áudio foi carregado.

theme-preset-christmas-dark = Noite de Natal

theme-preset-christmas-light = Luz de Natal

settings-seasonal-theme = Tema sazonal (Natal automático em dezembro)

settings-seasonal-theme-desc = Mude automaticamente para Escuro ou Luz de Natal durante dezembro.

settings-seasonal-enabled = Tema sazonal ativado.

settings-seasonal-disabled = Tema sazonal desativado.

settings-december-banner = É dezembro — tente o Natal escuro / Luz?

settings-december-apply = Aplicar tema de Natal

settings-december-dismiss = Descartar
# Version Components (Prism-style component stack)

vc-loading = Carregando componentes.

vc-filter-placeholder = Filtrar componentes.

vc-col-name = Nome:

vc-col-version = Versão

vc-col-type = tipo

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Loader

vc-kind-intermediary = Mapeamentos intermediários

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = Personalizado

vc-badge-custom = Personalizado

vc-badge-disabled = Desabilitado

vc-toggle-enabled = Alternar habilitado

vc-saved = Componente salvo.

vc-removed = Componente removido.

vc-customized = Componente personalizado em um patch local.

vc-reverted = Atualização local revertida.

vc-version-changed = Versão definida como { $version}.

vc-patch-saved = Atualização salva.

vc-added = Componente adicionado.

vc-jarmod-added = Jar mod adicionado.

vc-install-loader = Instalar Carregador...

vc-change-version = Alterar versão...

vc-move-up = Mover para cima

vc-move-down = Mover para Baixo

vc-remove = Excluir

vc-customize = Personalizar

vc-revert = Reverter

vc-edit-json = Editar JSON...

vc-add-empty = Adicionar vazio...

vc-add-jarmod = Adicionar ao Minecraft.j...

vc-download-all = Baixar tudo

vc-reload = Reload

vc-apply = Aplicar

vc-add = Adicionar

vc-loader-installed = Carregador instalado.

vc-loader-note = Correspondência de mapeamentos intermediários e LWJGL são adicionados automaticamente quando necessário.

vc-mapping-version = Versão intermediária (em branco = corresponde ao Minecraft)

vc-mapping-version-hint = coincidir com Minecraft

vc-change-version-title = Alterar versão: { $name}

vc-version-search = Procurar versões.

vc-version-manual = Ou insira uma versão manualmente.

vc-no-versions = Nenhuma versão encontrada.

vc-type-release = Versão

vc-type-snapshot = Snapshot

vc-type-old-beta = Beta Antigo

vc-type-old-alpha = Alfa Antigo

vc-recommended = recomendado

vc-detail-kind = Tipo

vc-detail-local-patch = Correção local

vc-detail-requires = Exige

vc-edit-json-hint = Editando a substituição de<uid>.json. UID não pode ser alterada.

vc-empty-name = Nome do componente

vc-download-all-done = Obteve { $count } componentes.

vc-detail-provenance = Proveniência

vc-provenance-upstream = Meta de upstream

vc-detail-conflicts = Conflitos

common-copied = Copiado

server-copy-failed = Não foi possível copiar

server-state-crashed = Crashou

server-section-minecraft = Minecraft

server-tab-software = Software

server-tab-plugins = Complementos

server-address = Endereço do Servidor

server-backups-open = Abertas

server-snapshots-note = Observação

server-snapshots-meta = Versão / arquivos

server-snapshots-created = Instantâneo criado.

server-software-desc = Mude, upgrade, downgrade, ou reinstale o software de servidor e versão de Minecraft no lugar. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, and `eula.txt` são preservados.

server-software-current = Atual

server-software-label = Software do servidor

server-software-version = Versão do Minecraft

server-software-loader-version = Versão do carregador (opcional)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` são preservados; o artefato obsoleto é resolvido novamente.

server-software-blocked-running = Pare o servidor antes de alterar software.

server-software-applying = Solicitando.

server-software-apply = Aplicar software

server-software-updated = Software do servidor atualizado.

server-plugins-desc = Gerencie `.jar`s in `plugins/` (Paper/Purpur/Velocity) or `mods/` (Fabric/Forge/NeoForge); ative/disable (`.jar.disabled`), carrege, delete e 1-clique na instalação do Modrinth. Verificação de segurança do Modgrade.

server-plugins-add-local = Carregar .jar

server-plugins-empty = Nenhum plugins/mods instalado.

server-plugins-added = Plugin adicionado.

server-plugins-installed = Plugin instalado.

server-plugins-delete-confirm = Excluir { $name}?

server-plugins-enable = Habilitado

server-plugins-disable = Desligado

server-plugins-search-placeholder = Pesquisar plugins / mods do Modrinth...

server-plugins-no-results = Nenhum resultado.

server-plugins-install = Instale

server-stop = Interromper

security-passed = Seguro / Passado

security-warning = ATENÇÃO

security-confirmed-malware = Malware Confirmado

security-unverified = Não-Verificado/Apurado

security-not-checked = Não verificado

security-scan-safety = Segurança do scaneamento

security-scan-plugins-safety = Segurança dos Plugins

security-scanning = Verificando.

security-scanned = Verificação de segurança completa.

security-scan-failed = Escaneamento falhou.

security-attribution = Dados de segurança por Modgrade.

security-section = Verificação de Segurança e Malware

security-offline-note = O feed offline malware.json usa zero por mod telemetra; Pesquisa ao vivo apenas consultas públicas Modrinth/CurseForge ou hashes de arquivos selecionados quando acionado.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Verificação do hash Modrinth (version_file SHA-1)

security-block-malware = Malware especificado não pode ser baixado.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java e memória

inst-settings-tab-window = Janela e Console

inst-settings-tab-env = Ambiente e Comandos

inst-settings-tab-notes = Observações

inst-settings-override = Substituir as configurações globais

inst-settings-reset = Restaurar padrões globais

inst-settings-save = Salvar Configurações

inst-settings-saved = Configurações da instância salvas.

inst-settings-reset-done = A instância substitui os padrões globais.

inst-settings-loading = Carregando configurações de instância...

inst-settings-save-failed = Não foi possível salvar as configurações da instância.

inst-settings-using-global = Usando configurações globais do lançador.

inst-settings-java-title = Instalação do Java

inst-settings-java-select = Runtime Java Descoberto

inst-settings-java-auto = Auto-detectar/padrão global

inst-settings-java-path = Executável Personalizado Java

inst-settings-java-path-placeholder = Caminho para o executável do javaw / java

inst-settings-java-browse = Navegar...

inst-settings-java-skip-compat = Pular verificação de compatibilidade do Java

inst-settings-memory-title = Memória e coletor de lixo

inst-settings-memory-min = Memória Mínima (MiB)

inst-settings-memory-max = Memória Máxima (MiB)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = Padrão

inst-settings-gc-auto = Automático

inst-settings-gc-zgc = ZGC geracional

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = G1GC de Aikar

inst-settings-gc-custom = Personalizado

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = Aplicação de Argumento

inst-settings-jvm-mode-replace = Substituir argumentos globais da JVM

inst-settings-jvm-mode-append = Acrescentar a argumentos globais de JVM

inst-settings-jvm-args-placeholder = ex.: -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Janela do Jogo

inst-settings-window-maximized = Iniciar tela maximizada / Tela cheia

inst-settings-window-width = Largura da Janela (px)

inst-settings-window-height = Altura da Janela (px)

inst-settings-console-title = Console & Conta

inst-settings-console-inherit = Herdar global

inst-settings-console-yes = sim

inst-settings-console-no = Não

inst-settings-show-console = Mostrar console enquanto estiver executando

inst-settings-auto-close-console = Fechar console automaticamente quando o jogo sair corretamente

inst-settings-account-label = Conta preferida

inst-settings-account-global = Usar conta global ativa

inst-settings-env-title = Variáveis de Ambiente

inst-settings-env-desc = Variáveis de ambiente personalizadas passadas para o processo filho do Minecraft.

inst-settings-env-key = Nome da Variável

inst-settings-env-value = Valor

inst-settings-env-add = Adicionar Variável

inst-settings-env-empty = Não há variáveis de ambiente por instância definidas.

inst-settings-commands-title = Lançar Comandos & Hooks

inst-settings-commands-warning = Nota de segurança: Comandos de Wrapper, pré-lançamento e pós-saída são executados diretamente com seus privilégios de usuário locais. Apenas insira os comandos confiáveis.

inst-settings-wrapper-cmd = Comando Wrapper

inst-settings-wrapper-placeholder = ex.: gamemoderun ou mangohud --dlsym

inst-settings-prelaunch-cmd = Comando de Pré-lançamento

inst-settings-prelaunch-placeholder = Executa antes do Minecraft iniciar (não é zero exit aborts iniciados)

inst-settings-postexit-cmd = Comando Pós-Saída

inst-settings-postexit-placeholder = Executa após o Minecraft sair

inst-settings-commands-vars-hint = Variáveis disponíveis: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Notas da Instância

inst-settings-notes-desc = Notas pessoais, lembretes de modpack ou endereços de servidor para esta instância.

inst-settings-notes-placeholder = Escrever notas para esta instância...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Otimizar automaticamente e desduplicar após instalações

cas-auto-deduplicate-desc = Executa a deduplicação de fundo sem bloqueio de mods/, resourcepacks/, e shaderpacks/ na loja global do CAS sempre que a ligação com cópia zero é ativada.

security-partly-checked = Parcialmente verificado

security-modgrade-lookup = Pesquisa de Modgrade

security-modgrade-lookup-title = Executar verificação de API do projeto Modgrade

security-modgrade-looking-up = Em cima...

security-modgrade-lookup-done = Pesquisa de Modgrade completa ({ $count } item(s) marcado).

security-modgrade-lookup-failed = A pesquisa do Modgrade falhou.

security-modgrade-view-page = Ver no Modgrade
