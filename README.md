# Breeze Dark Blue (KDE Plasma 6)

![Preview do Breeze Dark Blue](Dark_Blue_style.png)
![Preview do Breeze Dark Blue](Dark_Blue_collor.png)

Script simples e nativo, criado com a ajuda do Google Gemini, para configurar o estilo do plasma 6 com um painel azul escuro e o esquema de cores correspondente, mantendo janelas neutras (*Breeze Light*) e pastas com alto contraste — sem precisar instalar widgets ou aplicativos de terceiros.

## O que este script faz
- Cria uma cópia local segura do tema `breeze-dark` em `~/.local/share/plasma/desktoptheme/` com painel azul escuro (`#10253F`).
- Cria o esquema de cores **Breeze Dark Blue** com cabeçalho neutro e seleções/pastas em azul royal (`#234E82`).
- Atualiza o cache do Plasma 6 e aplica o visual automaticamente.

## Como instalar e aplicar

1. Clone este repositório ou baixe o arquivo `instalar-breeze-dark-blue.sh`:
   ```bash
   git clone https://github.com
   cd breeze-dark-blue-plasma6
   ```

2. Dê permissão de execução e rode o script:
   ```bash
   chmod +x instalar-breeze-dark-blue.sh
   ./instalar-breeze-dark-blue.sh
   ```

## Como reverter
Basta abrir **Configurações do Sistema > Cores e Temas** e selecionar novamente o tema **Breeze** ou **Breeze Twilight** padrão.
