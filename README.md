<<<<<<< HEAD
# EcoIA — Assistente Inteligente de Descarte de Resíduos

## Integrantes
- Jonatan de Souza Ferreira (231071038)
- Laio Henrique Pereira da Silva (231071530)
- Pedro Henrique Moura dos Santos (231071326)
- Raphael Barreto Gomes (232070432)

## O Problema
Ajudar pessoas a descartarem resíduos corretamente, respondendo apenas dentro do tema de reciclagem e indicando as lixeiras corretas.

## Arquitetura
- **App Android (APK):** Interface nativa no celular (gerada a partir do PWA).
- **n8n:** Orquestra o fluxo, aplica regras de segurança e conecta o Gemini.
- **Google Gemini:** Processa a pergunta sobre reciclagem e devolve a orientação.
- **Banco de Dados:** Registra interações com dados fictícios, controle de permissões e índices de consulta.

## Como Instalar e Rodar
1. Instale o APK (pasta `app-android`) no celular Android.
2. Importe o arquivo `.json` da pasta `n8n` no seu ambiente n8n.
3. Execute os scripts SQL da pasta `banco-de-dados` para ver as permissões e auditoria.
=======
# EcoIA Mobile — versão PWA com painel de impacto

## Arquivos
- `index.html`: aplicativo EcoIA com chat, análise de fotos, histórico, guia e painel de impacto.
- `manifest.webmanifest`: configura o nome, ícone e comportamento de instalação.
- `sw.js`: cache básico para abrir a interface quando a conexão estiver indisponível.
- `icons/`: ícones do aplicativo.

## Antes de publicar
1. Abra `index.html` no editor.
2. Localize `const WEBHOOK_URL =`.
3. Cole a URL de PRODUÇÃO do seu Webhook n8n que já funciona.
4. Salve o arquivo.
5. Publique a pasta inteira em uma hospedagem HTTPS.

## Instalação no Android
1. Abra o endereço HTTPS no Chrome.
2. Aguarde o carregamento.
3. Abra o menu ⋮.
4. Toque em `Instalar app` ou `Adicionar à tela inicial`.

## Instalação no iPhone
1. Abra o endereço HTTPS no Safari.
2. Toque em Compartilhar.
3. Escolha `Adicionar à Tela de Início`.

## Teste local
Service Workers e instalação PWA exigem HTTPS ou localhost. Para teste local, use VS Code + Live Server.

## Sobre os indicadores
O painel contabiliza o histórico salvo no navegador deste dispositivo. Ele mede consultas e temas identificados no texto, não comprova reciclagem real, massa reciclada ou redução de CO2.
O histórico continua local. Para sincronizar entre aparelhos, será necessário adicionar autenticação e banco de dados posteriormente.
>>>>>>> 35c86f2d7ae9cca9093ec10575cb90fa09531db8
