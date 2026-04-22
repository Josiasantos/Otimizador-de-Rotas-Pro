# ❓ FAQ - Perguntas Frequentes

## 🚀 Instalação e Execução

### P: Como instalo o aplicativo?
**R:** Siga os passos em [QUICKSTART.md](QUICKSTART.md) ou [README.md](README.md).

### P: Qual versão de Python preciso?
**R:** Python 3.8+ (testado em 3.14.3 com uv)

### P: Posso usar em macOS ou Linux?
**R:** Sim! Os comandos são praticamente iguais, apenas ajuste os caminhos.

### P: Quanto espaço em disco preciso?
**R:** ~500 MB (dependências + ambiente virtual)

---

## 📍 Geocodificação e Endereços

### P: Por que meu endereço não é encontrado?
**R:** Verifique:
1. Formato correto: "Rua/Endereço, Cidade, Estado"
2. Use abreviação do estado (SP, RJ, MG)
3. Digite um endereço conhecido/comercial

### P: O serviço de geocodificação é gratuito?
**R:** Sim! Usa OpenStreetMap (Nominatim). Tem limite de ~1 requisição/segundo.

### P: Por que tem delay de 1.2 segundos entre buscas?
**R:** É a regra do serviço gratuito para não ser bloqueado.

### P: Funciona com endereços internacionais?
**R:** A versão atual é configurada para Brasil. Pode funcionar com outros países, mas sem garantia.

### P: Posso usar CEP ao invés de endereço?
**R:** Não recomendado. Use formato completo: "Rua, Número, Cidade, Estado"

---

## 🚚 Rotas e Otimização

### P: Como funciona a otimização?
**R:** Usa algoritmo **Vizinho Mais Próximo**: sai do depósito, vai para a entrega mais próxima, repete até visitar todas.

### P: Por que não é sempre melhor que minha rota?
**R:** O algoritmo é heurístico, não garante solução ótima. Funciona melhor com ~10-50 pontos.

### P: Posso ter múltiplos depósitos?
**R:** Atualmente não. Versão 1.1.0 terá esse recurso.

### P: A rota lida com restrições (capacidade, tempo)?
**R:** Não na versão 1.0. Versão 1.2.0 terá esse recurso.

### P: Como calcula a distância?
**R:** Usa **Haversine formula** (distância em linha reta entre dois pontos no globo).

---

## 🗺️ Mapa

### P: O mapa não carrega?
**R:** Verifique:
1. Conexão com internet (precisa download de tiles do mapa)
2. Proximidade de endereços (zoom automático)
3. Limpe cache: `uv cache clean`

### P: Por que os marcadores têm cores diferentes?
**R:** Vermelho = Depósito (saída) | Azul = Pontos de entrega

### P: Posso customizar as cores do mapa?
**R:** Sim! Edite o código onde cria os marcadores (linha ~184 em app_logistica.py)

### P: A linha azul é a rota otimizada ou original?
**R:** É a **rota otimizada** (melhor resultado).

---

## 💻 Uso e Interface

### P: Como remover uma entrega?
**R:** Clique no ícone 🗑️ ao lado do endereço na coluna "Sequência Original".

### P: Como alterar o depósito?
**R:** Clique no botão "🔄 Alterar Depósito" (aparece quando depósito está ativo).

### P: Posso editar um endereço após adicionar?
**R:** Não direto. Remova e adicione novamente com o endereço correto.

### P: Quantas entregas posso adicionar?
**R:** Teoricamente, várias. Mas a otimização fica lenta com >100 pontos (próximas versões usarão TSP).

### P: Onde ficam salvos meus dados?
**R:** Em memória da sessão do navegador. Ao recarregar, perdem tudo.

---

## 📊 Resultados e Métricas

### P: O que significa "Economia %"?
**R:** Percentual de quilometragem economizada. Ex: 15% = 15% menos km.

### P: Por que a rota otimizada às vezes é pior?
**R:** Com poucos pontos ou geograficamente dispersos, pode não haver otimização significativa.

### P: Como exportar a rota?
**R:** Atualmente só pode fazer screenshot. Versão 1.1.0 terá PDF/Excel.

---

## 🐛 Problemas e Erros

### P: Erro "ModuleNotFoundError"?
**R:** Instale as dependências:
```powershell
uv pip install streamlit pandas folium geopy streamlit-folium
```

### P: Erro "Permission denied" ao ativar venv?
**R:** Execute:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### P: Streamlit não abre no navegador?
**R:** Acesse manualmente: **http://localhost:8501**

### P: "Address not found" para endereço válido?
**R:** Tente:
1. Nomear de forma diferente
2. Usar nome de ponto de referência (Shopping, Hospital, etc)
3. Formato: "Nome do Lugar, Cidade, Estado"

### P: Aplicação congela ao adicionar endereço?
**R:** Aguarde alguns segundos (está geocodificando). Se passar de 10s, algo errou. Recarregue.

---

## 🔐 Privacidade

### P: Meus dados são salvos em nuvem?
**R:** Não! Tudo roda localmente no seu PC.

### P: O OpenStreetMap coleta dados meus?
**R:** Você faz uma requisição anônima. Eles podem coletar seu IP, mas não os endereços.

### P: Posso rodar offline?
**R:** Não, precisa internet para geocodificação e mapas.

---

## 💡 Dicas e Truques

### Tip 1: Teste com Endereços Conhecidos
```
Shopping Suzano, SP
Prefeitura de Suzano, SP
Santa Casa de Suzano, SP
```

### Tip 2: Agrupe Entregas Geograficamente
Você terá melhores economias agrupando pontos próximos.

### Tip 3: Monitore a Métrica de Economia
Nem sempre 1 km a menos é bom. Considere:
- Tempo de entrega
- Facilidade de estacionamento
- Ordem de prioridade do cliente

### Tip 4: Copie a Rota para Papel/Anotações
Faça print da sequência antes de fechar o app.

### Tip 5: Reinicie o App Regularmente
Limpa cache e libera memória.

---

## 📞 Ainda com Dúvida?

1. Releia [README.md](README.md) - guia completo
2. Veja [QUICKSTART.md](QUICKSTART.md) - início rápido
3. Confira [DEVELOPMENT.md](DEVELOPMENT.md) - detalhes técnicos
4. Reporte bugs com detalhes dos endereços

---

## 🚀 Próximas Versões

**Planejado para v1.1.0:**
- Exportar em PDF
- Múltiplos depósitos
- Histórico de rotas

**Planejado para v1.2.0:**
- Algoritmo TSP melhorado
- Dashboard com estatísticas

**Planejado para v2.0.0:**
- API REST
- App mobile

---

**Última atualização:** 21 de abril de 2026

---

### 🎯 Não encontrou sua pergunta?

Considere reportar como "sugestão de melhoria" e ajude a melhorar este FAQ! 😊
