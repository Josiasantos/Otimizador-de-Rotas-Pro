# 🚚 Otimizador de Rotas Pro

Um aplicativo web inteligente para otimizar rotas de entrega usando algoritmo de **Vizinho Mais Próximo** e mapas interativos em tempo real.

## 📋 Índice

- [Visão Geral](#visão-geral)
- [Funcionalidades](#funcionalidades)
- [Requisitos](#requisitos)
- [Instalação](#instalação)
- [Como Usar](#como-usar)
- [Tecnologias](#tecnologias)
- [Estrutura do Projeto](#estrutura-do-projeto)
- [Algoritmo de Otimização](#algoritmo-de-otimização)
- [Suporte](#suporte)

---

## 🎯 Visão Geral

O **Otimizador de Rotas Pro** é uma solução web desenvolvida com **Streamlit** que permite aos gerentes logísticos:

✅ Comparar sua rota atual com uma rota otimizada  
✅ Visualizar economia de quilometragem  
✅ Ver a melhor sequência de entregas em um mapa interativo  
✅ Adicionar/remover endereços dinamicamente  

---

## ✨ Funcionalidades

### 1. **Cadastro de Endereços**
- Informe o depósito (ponto de partida)
- Adicione múltiplos pontos de entrega
- Validação automática de formato (Rua, Cidade, Estado)
- Bloqueio de caracteres especiais

### 2. **Cálculo de Rotas**
- **Rota Original**: sequência que você insere
- **Rota Otimizada**: sequência mais eficiente (algoritmo Vizinho Mais Próximo)
- Cálculo automático de distância em km

### 3. **Métricas de Economia**
- Quilometragem original vs otimizada
- Economia em km
- Percentual de redução de distância

### 4. **Visualização em Mapa**
- Mapa interativo com Folium
- Marcador **vermelho** = Depósito (saída)
- Marcadores **azuis** = Pontos de entrega
- Linha azul = Rota otimizada

### 5. **Gerenciamento de Pontos**
- Botão para alterar depósito
- Botão para remover entregas individuais
- Lista visual de endereços com IDs únicos

---

## 📦 Requisitos

### Python
- **Python 3.8+** (testado em 3.14.3)

### Dependências
- `streamlit` >= 1.0
- `pandas` >= 2.0
- `folium` >= 0.20
- `geopy` >= 2.4
- `streamlit-folium` (para integração de mapas)

---

## 🚀 Instalação

### Passo 1: Clone ou baixe o projeto
```bash
cd "c:\Users\IsisG"
```

### Passo 2: Crie um ambiente virtual (recomendado)
```powershell
uv venv
```

### Passo 3: Instale as dependências
```powershell
uv pip install streamlit pandas folium geopy streamlit-folium
```

### Passo 4: Verifique a instalação
```powershell
uv pip list
```

---

## 💻 Como Usar

### Executar o Aplicativo
```powershell
cd "c:\Users\IsisG"
uv run streamlit run app_logistica.py
```

O navegador abrirá automaticamente em: **http://localhost:8501**

### Fluxo de Uso

1. **Informe o Depósito**
   - Digite o endereço de partida (ex: "Rua Benjamin Constant, 800, Suzano, SP")
   - Clique em "📍 Fixar Depósito"
   - Aguarde a validação da localização

2. **Adicione Entregas**
   - Digite o endereço de entrega (ex: "Shopping Suzano, SP")
   - Clique em "➕ Adicionar Entrega"
   - Repita para cada ponto de entrega

3. **Compare Rotas**
   - Veja lado a lado: **Sequência Original vs Otimizada**
   - Analise a economia de km e percentual

4. **Visualize no Mapa**
   - Explore a rota otimizada de forma interativa
   - Zoom, pan e clique nos marcadores para detalhes

5. **Gerencie Pontos** (opcional)
   - Clique no ícone 🗑️ para remover uma entrega
   - Clique em "🔄 Alterar Depósito" para resetar

---

## 🛠️ Tecnologias

| Tecnologia | Uso |
|-----------|-----|
| **Streamlit** | Framework web para interface |
| **Folium** | Mapas interativos |
| **Geopy** | Geocodificação (converter endereço → coordenadas) |
| **Geodesic** | Cálculo de distância entre pontos (km) |
| **Pandas** | Manipulação de dados |
| **Python 3.14** | Linguagem base |

---

## 🧠 Algoritmo de Otimização

### Vizinho Mais Próximo (Nearest Neighbor)

O aplicativo usa o algoritmo **Greedy Nearest Neighbor** para otimizar a rota:

```
1. Comece no depósito
2. Encontre a entrega mais próxima do ponto atual
3. Vá para essa entrega
4. Repita até visitar todas as entregas
5. Retorne ao depósito
```

**Vantagens:**
- ✅ Rápido e simples
- ✅ Funciona bem para até ~50 pontos
- ✅ Reduz distância média 15-40%

**Limitações:**
- ⚠️ Não é garantido ser a solução ótima (problema NP-difícil)
- ⚠️ Funciona melhor com clusters de entregas próximas

---

## 📁 Estrutura do Projeto

```
c:\Users\IsisG\
├── app_logistica.py          # Arquivo principal da aplicação
├── README.md                 # Este arquivo
├── .venv\                    # Ambiente virtual (criado com uv venv)
├── otimizador_rota.py        # Script auxiliar (versão desktop)
└── plano_de_entrega.xlsx     # Saída gerada (quando aplicável)
```

---

## ⚙️ Configurações Personalizáveis

### Modificar o User-Agent do Geocodificador
```python
geolocator = Nominatim(user_agent="seu_nome_app")
```

### Aumentar/Diminuir Zoom do Mapa
Procure por:
```python
m = folium.Map(..., zoom_start=12)
# Altere 12 para outro valor (1-18)
```

### Validação de Caracteres Especiais
A função `validar_texto()` controla quais caracteres são aceitos.

---

## 🐛 Troubleshooting

### Erro: "ModuleNotFoundError: No module named 'streamlit'"
**Solução:**
```powershell
uv pip install streamlit
```

### Erro: "No virtual environment found"
**Solução:**
```powershell
uv venv
uv run streamlit run app_logistica.py
```

### Endereço não encontrado
- Verifique o formato: "Rua/Endereço, Cidade, Estado"
- Use abreviações de estado (SP, RJ, MG, etc)
- Tente com endereços mais conhecidos

### Mapa não carrega
- Verifique conexão com a internet (precisa baixar dados do mapa)
- Limpe o cache: `uv cache clean`

---

## 📊 Exemplo de Saída

```
Entrada:
- Depósito: Rua Benjamin Constant, 800, Suzano, SP
- Entrega 1: Shopping Suzano, SP
- Entrega 2: Santa Casa de Suzano, SP
- Entrega 3: Parque Max Feffer, Suzano, SP

Saída:
Km Original:    45.32 km
Km Otimizado:   38.15 km
Economia:       7.17 km (15.8%)
```

---

## 🔐 Privacidade e Dados

- Os endereços são geocodificados via **OpenStreetMap** (Nominatim)
- Nenhum dado é armazenado no servidor
- Cada sessão é independente

---

## 📝 Licença

Este projeto é fornecido como está para fins educacionais e comerciais.

---

## 👤 Autor

Desenvolvido para otimização de rotas logísticas.

---

## 📞 Suporte

Para problemas ou dúvidas:
1. Verifique a seção [Troubleshooting](#troubleshooting)
2. Valide o formato dos endereços
3. Teste com endereços conhecidos primeiro

---

## 🎓 Melhorias Futuras

- [ ] Algoritmo TSP (Traveling Salesman Problem) para melhor otimização
- [ ] Exportar rota em PDF/Excel
- [ ] Integração com Google Maps / Mapbox
- [ ] Suporte para múltiplos veículos
- [ ] Restrições de tempo e capacidade
- [ ] Histórico de rotas
- [ ] App mobile
- [ ] API REST

---

**Versão:** 1.0  
**Data:** Abril 2026  
**Status:** ✅ Funcional

