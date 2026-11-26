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
