# EcoIA — Assistente Inteligente de Descarte de Resíduos

O **EcoIA** é uma solução completa (PWA e APK Android) desenvolvida para ajudar a população a identificar a destinação correta de resíduos recicláveis. O sistema utiliza Inteligência Artificial (Google Gemini) para responder dúvidas e analisar fotos de objetos, além de contar com uma infraestrutura de banco de dados segura e auditável.

## 👥 Integrantes do Grupo
- Jonatan de Souza Ferreira — Matrícula: 231071038
- Laio Henrique Pereira da Silva — Matrícula: 231071530
- Pedro Henrique Moura dos Santos — Matrícula: 231071326
- Raphael Barreto Gomes — Matrícula: 232070432

---

## 🚀 Arquitetura do Projeto
O projeto é dividido em três camadas principais:
1. **Interface (Frontend):** Aplicativo PWA (Progressive Web App) que pode ser instalado como APK no Android. Interface construída em HTML, CSS e JavaScript.
2. **Orquestração (Backend):** Fluxo no **n8n** que recebe as requisições do app, aplica regras de segurança (RAG e filtros de conteúdo) e gerencia a comunicação com a IA.
3. **Inteligência Artificial:** Integração com a API do **Google Gemini** para processamento de linguagem natural (texto) e visão computacional (análise de imagens).
4. **Banco de Dados (Segurança):** Modelagem relacional (SQL) com dados anonimizados, controle de permissões (RBAC), trilha de auditoria e otimização de consultas.

---

## 🛠️ Como Instalar e Rodar

### 1. O Aplicativo (PWA / APK)
- **Acesso Web:** Acesse o link do GitHub Pages: `https://Natanjhon7.github.io/ecoia/`
- **Instalação Android:** Abra o link no Chrome do celular e toque em "Adicionar à tela inicial" (ou utilize o arquivo `.apk` gerado via PWABuilder).
- **Instalação Local (Dev):** Clone o repositório e abra o `index.html` com a extensão "Live Server" no VS Code. Lembre-se de configurar a URL do Webhook no arquivo `index.html`.

### 2. Fluxo do n8n (IA)
1. Importe o arquivo `.json` localizado na pasta `n8n/` para o seu ambiente n8n.
2. Configure as credenciais do Google Gemini no nó do modelo.
3. Publique o workflow para gerar a URL de produção do Webhook.
4. Cole essa URL no seu aplicativo (`index.html`).

### 3. Banco de Dados (Segurança)
1. Abra o seu SGBD (PostgreSQL, MySQL, etc.).
2. Execute o script `banco_ecoia.sql` localizado na pasta `banco-de-dados/`.
3. O script criará as tabelas, os papéis de acesso, os índices de otimização e a trilha de auditoria.

---

## 📂 Estrutura do Repositório
```text
ecoia/
├── app-android/           # Arquivo .apk para instalação no Android
├── banco-de-dados/        # Scripts SQL (Criação, Segurança, Índices e Auditoria)
├── documentacao/          # Relatórios, PDFs de entrega e documentação extra
├── icons/                 # Ícones do aplicativo (192x192 e 512x512)
├── index.html             # Código da interface do aplicativo (Frontend)
├── manifest.webmanifest   # Configuração do PWA (nome, cores, ícones)
├── sw.js                  # Service Worker (cache offline)
└── README.md              # Este arquivo de documentação