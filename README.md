# Comparador de Diretórios Windows (.bat)

Script para comparar dois diretórios de rede utilizando ROBOCOPY (modo auditoria).

## 🔧 Funcionalidades

- Limpa conexões de rede
- Autentica em compartilhamentos
- Testa acesso
- Compara diretórios (sem copiar arquivos)
- Gera relatório
- Mostra diferenças (Extras, Mismatch, Failed)

## 🚀 Como usar

1. Execute o arquivo `.bat`
2. Informe:
   - Caminho de origem (ex: \\servidor\pasta)
   - Caminho de destino
3. Aguarde o resultado

## 📄 Saída

Arquivo `resultado.txt` com diagnóstico completo.

## ⚠️ Observações

- Não armazene senhas no script
- Requer permissão de acesso às pastas

## 💻 Requisitos

- Windows
- Robocopy (já nativo)