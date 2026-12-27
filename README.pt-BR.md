> 🇺🇸 **English:** [Read this README in English](README.md)

# 🎬 VideoStudio Terminal Version

**Baixe, converta, legende e transcreva vídeos e áudios de mais de mil sites, direto no terminal, no Windows, macOS e Linux.**

Cole um link (YouTube, Vimeo, Instagram, TikTok, X, SoundCloud, Twitch, Reddit e [mais de mil outros](https://github.com/yt-dlp/yt-dlp/blob/master/supportedsites.md)) ou arraste um arquivo do seu computador, escolha o que deseja e o VideoStudio cuida do resto. Ele é o irmão do [BookStudio Terminal Version](https://github.com/thenauan/BookStudio-Terminal-Version): o mesmo visual, a mesma experiência, mas para vídeo e áudio.

```
╭──────────────────────────────────────────────╮
│   🎬  VideoStudio Terminal Version  v1.2.0   │
╰──────────────────────────────────────────────╯
› O que você quer fazer?
 » 🎬 Baixar vídeo
   🎧 Baixar áudio
   🖼️ Baixar imagens
   💬 Baixar legendas
   🔤 Gerar legendas
   🌐 Traduzir legendas
   📝 Transcrever
   …
```

## ✨ O que faz

| | |
|---|---|
| 🎬 **Baixar vídeo** | Qualquer qualidade de 144p a 8K, HDR, 60 fps, em MP4, MKV ou WebM. Playlists e canais inteiros, ou apenas um trecho (de 1:20 a 3:05). Capítulos, miniatura e metadados incluídos, e pode pular trechos patrocinados. |
| 🎧 **Baixar áudio** | MP3, M4A, Opus, FLAC ou WAV, na qualidade que escolher. Vem com a capa: a miniatura do vídeo cortada em quadrado, a miniatura inteira, uma capa genérica ou sua própria imagem. Também pode adicionar letra sincronizada com IA. |
| 🖼️ **Baixar imagens** | Miniaturas, fotos e publicações de imagens. |
| 💬 **Baixar legendas** | Com o vídeo ou separadas, em SRT, VTT, LRC ou TXT. Se o site não tiver no idioma que você quer, o VideoStudio traduz ou a IA gera a partir da fala. |
| 🔤 **Gerar legendas** | A IA ouve a fala e escreve as legendas, com o tempo de cada palavra: frases clássicas (até 2 linhas) ou **palavra por palavra**, estilo Reels. No idioma do vídeo ou **traduzidas para outro**. Coloque dentro do vídeo (ative/desative no player), grave na imagem, adicione ao áudio como letra sincronizada e/ou salve como arquivos separados. |
| 🌐 **Traduzir legendas** | Arquivos de legenda do seu computador (SRT, VTT, LRC), legendas de um site ou a fala de qualquer vídeo, para 24 idiomas. Google Tradutor gratuito, ou IA com sua própria chave para resultados mais naturais. |
| 📝 **Transcrever** | Vídeo ou áudio para texto (TXT, SRT, VTT), no seu computador, no idioma original ou **traduzido para outro**. |
| 🔄 **Converter** | Entre formatos de vídeo e áudio, usando sua placa de vídeo quando possível. |
| 🎵 **Extrair áudio** | A faixa de áudio de qualquer vídeo. |
| 📺 **Áudio para vídeo** | Transforma uma música ou podcast em um MP4 pronto para o YouTube: a capa do áudio (ou uma capa genérica com a onda sonora) sobre um fundo desfocado, em 1080p. Rápido, porque a imagem não muda. |
| ✂️ **Cortar** | Mantenha apenas um trecho, sem recodificar quando possível (instantâneo). |
| ✏️ **Editar metadados** | Título, artista, álbum, ano, gênero, descrição, capítulos e capa de arquivos de vídeo e áudio (MP4, MKV, MP3, M4A, FLAC, OGG, Opus, WAV…). As capas podem vir de um arquivo, uma imagem copiada, um link da web ou uma capa gerada. |
| 📉 **Comprimir** | Faça um vídeo caber em um tamanho específico (ex.: 10 MB para Discord ou 16 MB para WhatsApp) ou apenas ficar menor. |
| 🎞️ **GIF** | Transforme um trecho de vídeo em GIF ou WebP. |

### 🔁 Fazer mais com o mesmo vídeo

Quando uma tarefa termina, escolha **"Fazer mais com este vídeo"**: legende o vídeo que acabou de baixar, corte, extraia o áudio, traduza as legendas... sem precisar colar o link de novo.

### 🎨 Capas genéricas

Sem capa? O VideoStudio cria uma, no estilo dos cartões dos aplicativos desktop: um degradê suave, um ícone grande no canto, o título, o artista e, para áudio, a **onda sonora real do arquivo**. São 48 cores em 4 estilos (escuro, claro, vibrante e pastel), e o mesmo título sempre recebe a mesma capa.

### 🗣️ Idiomas

A interface fala **inglês, português, espanhol, russo, árabe, francês, italiano, turco, híndi, chinês e urdu**, e abre no idioma do seu sistema.

> ⚠️ Apenas inglês e português foram escritos manualmente. Os outros idiomas foram **traduzidos automaticamente** (Google Tradutor e Argos Translate), portanto **podem conter erros**. Correções são muito bem-vindas!

## 📦 Instalação

### Download (mais fácil)

Baixe a versão mais recente em **[Releases](https://github.com/thenauan/VideoStudio-Terminal-Version/releases/latest)**, extraia em qualquer pasta e dê um duplo clique em:

| Sistema | Abrir |
|---|---|
| 🪟 **Windows** | `VideoStudio Terminal Version.bat` |
| 🍎 **macOS** | `VideoStudio Terminal Version.command` |
| 🐧 **Linux** | `./videostudio.sh` |

Pronto. **Sem Python?** O inicializador instala para você (no Windows via winget; se não for possível, abre a Microsoft Store e o python.org). Na primeira vez que abrir, o VideoStudio instala tudo o que precisa: as bibliotecas Python, o **FFmpeg** e, para o YouTube, o **Deno**.

### Com pipx (um comando)

```bash
pipx install git+https://github.com/thenauan/VideoStudio-Terminal-Version.git
videostudio
```

### Ou clone

```bash
git clone https://github.com/thenauan/VideoStudio-Terminal-Version.git
cd VideoStudio-Terminal-Version
python -m pip install -r requirements.txt
python -m videostudio
```

> Em distribuições Linux que bloqueiam o `pip` do sistema (*externally-managed-environment*), use um ambiente virtual:
> `python3 -m venv .venv && . .venv/bin/activate && pip install -r requirements.txt`.

Extras pesados são instalados apenas na primeira vez que você usa o recurso que precisa deles: **faster-whisper** (transcrição e legendas com IA, ~200 MB mais o modelo) e **litellm** (tradução com IA).

## 🚀 Uso

Use as setas e Enter; **Esc**, **Ctrl+C**, **Enter** vazio nos campos de arquivo/link ou a opção **Voltar ao menu** retornam ao menu inicial. Cada tarefa tem as mesmas 4 etapas:

1. 🔗 **Links e arquivos**: cole um ou vários links (um por linha ou separados por espaço), arraste vários arquivos ou cole uma playlist/canal e escolha os vídeos. Tudo é processado **em paralelo**, 3 por vez por padrão (de 1 a 6 em ⚙️ Ajustes), cada um com sua própria barra de progresso.
2. 🎬 **O que foi encontrado**: um cartão para cada item, com miniatura, duração e tamanho, além de uma prévia.
3. ⚙️ **Opções**: qualidade, formato, trecho, legendas... Enter sempre seleciona a melhor escolha.
4. 💾 **Onde salvar**: sua pasta Downloads, uma pasta escolhida na janela de pastas do sistema ou um caminho digitado.

Antes de começar, você vê o tamanho e o tempo estimados de cada arquivo e o espaço livre em disco. **Ctrl+C** permite pausar (e continuar depois, mesmo após fechar o app) ou cancelar.

### Pela linha de comando

```bash
videostudio "https://youtu.be/..."                        # baixa o vídeo na melhor qualidade
videostudio "https://youtu.be/..." --audio mp3 -o ~/Music  # apenas o áudio
videostudio "https://youtu.be/..." --qualidade 720 --yes   # 720p, sem perguntas
videostudio palestra.mp4 --transcribe                      # transcreve um arquivo
```

| Opção | O que faz |
|---|---|
| `--audio [FORMATO]` | apenas áudio: `mp3` (padrão), `m4a`, `opus`, `flac` ou `wav` |
| `--quality N` | altura máxima do vídeo (ex.: `1080`, `720`) |
| `--transcribe` | transcreve em vez de baixar |
| `-y`, `--yes` | sem perguntas (usa suas últimas escolhas) |
| `-o`, `--output` | pasta de saída |
| `--lang` | idioma da interface |
| `--no-update-check` | não verifica se há nova versão |

## 🔒 Privacidade

- A transcrição e as legendas com IA (faster-whisper) rodam **no seu computador**: nada é enviado para fora.
- Traduzir com o Google envia o texto das legendas ao Google. Traduzir com IA envia ao provedor escolhido (incluindo modelos gratuitos **NVIDIA NIM** via `NVIDIA_API_KEY`, ou para lugar nenhum com o **Ollama** local).
- As chaves de API ficam no cofre do sistema (Gerenciador de Credenciais do Windows, Chaves do macOS…) ou em variáveis de ambiente, nunca em arquivo de texto.

## ⚖️ Uso responsável

Baixe apenas aquilo que você tem o direito de baixar: seus próprios vídeos, conteúdo em domínio público ou sob licença livre, ou conteúdo que o autor permite salvar. O VideoStudio **não burla DRM** (Netflix, Disney+, Spotify e semelhantes não são suportados) e respeita os limites de cada site.

## 👨‍👩‍👧 A família

| App | O que faz |
|---|---|
| 📚 [BookStudio](https://github.com/thenauan/book-studio) | Audiobooks, tradução de e-books e texto sincronizado, com interface |
| ⌨️ [BookStudio Terminal Version](https://github.com/thenauan/BookStudio-Terminal-Version) | As mesmas ferramentas de livros no terminal |
| 🎬 [VideoStudio](https://github.com/thenauan/video-studio) | Baixe, converta, corte e legende vídeos, com interface |
| ⌨️ **VideoStudio Terminal Version** | Este app |
| 🎧 [Audiobook Player](https://github.com/thenauan/audiobook-player) | Ouça seus audiobooks com texto sincronizado, na web ou no computador |

## 🛠️ Para desenvolvedores

```
VideoStudio Terminal Version.bat / .command, videostudio.sh   inicializadores
videostudio/app.py            menu, argumentos, retomada de tarefas pausadas
videostudio/ui.py             visual: painéis Rich, menus questionary, progresso
videostudio/fluxos/           um módulo por ação (download, legendas, conversão...)
videostudio/motor/            motores: yt-dlp, ffmpeg, whisper, sincronia, tradução, capas
videostudio/dados/            traduções da interface, provedores de IA
ferramentas/                  textos da interface e scripts de tradução
tests/                        pytest
```

```bash
python -m pip install pytest
python -m pytest                 # testes rápidos, offline
```

Os textos da interface ficam em `ferramentas/textos.py`. Execute `python ferramentas/traduzir_textos.py` para traduzir novos textos (adicione `--argos` para traduzir offline com o Argos Translate).

Feito com [yt-dlp](https://github.com/yt-dlp/yt-dlp), [FFmpeg](https://ffmpeg.org), [faster-whisper](https://github.com/SYSTRAN/faster-whisper), [Rich](https://github.com/Textualize/rich) e [questionary](https://github.com/tmbo/questionary). 💙
