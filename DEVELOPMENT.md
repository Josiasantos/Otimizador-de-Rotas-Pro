# 🛠️ Guia de Desenvolvimento

## 📋 Pré-requisitos

- Python 3.8+
- Git (opcional)
- VS Code ou editor de sua escolha
- Conhecimento básico de Python e Streamlit

## 🚀 Setup para Desenvolvimento

### 1. Clone o repositório (ou copie os arquivos)
```powershell
cd c:\Users\IsisG
```

### 2. Crie um ambiente virtual
```powershell
uv venv
```

### 3. Instale dependências de desenvolvimento
```powershell
uv pip install -r requirements.txt
```

### 4. Inicie em modo desenvolvimento
```powershell
uv run streamlit run app_logistica.py --logger.level=debug
```

---

## 📁 Estrutura de Código

### Funções Principais

#### `validar_texto(texto)` - Linha ~29
- Valida entrada de endereços
- Bloqueia caracteres especiais
- Exige vírgula (Cidade, Estado)

#### `buscar_coords(valor_busca)` - Linha ~36
- Geocodifica endereço → coordenadas
- Usa OpenStreetMap (Nominatim)
- Retorna dicionário com `id`, `Local`, `lat`, `lon`

#### Cálculo de Rotas - Linha ~121+
- **Rota Original**: sequência do usuário
- **Rota Otimizada**: algoritmo Vizinho Mais Próximo

---

## 🎯 Fluxo da Aplicação

```
┌─────────────────────────────────────────────┐
│  Usuário insere Depósito                    │
└──────────────┬──────────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────────┐
│  Busca coordenadas (Nominatim)              │
└──────────────┬──────────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────────┐
│  Usuário adiciona Entregas                  │
│  (cada uma com ID único)                    │
└──────────────┬──────────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────────┐
│  Calcula Rota Original (ordem inserção)     │
│  + Rota Otimizada (Vizinho Mais Próximo)    │
└──────────────┬──────────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────────┐
│  Exibe métricas e comparação                │
│  + Mapa interativo                          │
└─────────────────────────────────────────────┘
```

---

## 🔧 Modificações Comuns

### Alterar o Delay de Geocodificação
```python
# Linha ~41 (buscar_coords)
time.sleep(1.2)  # Altere para outro valor
```

### Mudar Cores do Mapa
```python
# Linha ~184 (marcadores)
cor = 'red' if idx == 0 else 'blue'  # Altere as cores
```

### Adicionar Mais Validações
```python
# Função validar_texto (linha ~29)
# Adicione mais regex ou condições
```

### Aumentar Zoom do Mapa
```python
# Linha ~175
m = folium.Map(..., zoom_start=14)  # Mude de 12 para 14
```

---

## 🧪 Testing Manual

### Teste 1: Validação de Entrada
1. Tente inserir caracteres especiais (@, #, $)
2. Esperado: Erro de validação

### Teste 2: Formato de Endereço
1. Digite endereço sem vírgula
2. Esperado: Erro pedindo Cidade, Estado

### Teste 3: Remoção de Entregas
1. Adicione 3 entregas
2. Remova a do meio
3. Esperado: Sem duplicidade, ordem mantida

### Teste 4: Alteração de Depósito
1. Informe um depósito
2. Clique "🔄 Alterar Depósito"
3. Esperado: Lista de entregas limpa, pronto para novo depósito

---

## 🚨 Debugging

### Ver Saída de Debug
```powershell
uv run streamlit run app_logistica.py --logger.level=debug
```

### Inspecionar Session State
Adicione no código:
```python
st.write(st.session_state)  # Mostra todos os estados
```

### Ver IDs das Entregas
```python
st.write([e['id'] for e in st.session_state.entregas])
```

---

## 📦 Dependências

| Pacote | Versão | Uso |
|--------|--------|-----|
| streamlit | >=1.0.0 | Framework web |
| pandas | >=2.0.0 | Dados tabulares |
| folium | >=0.20.0 | Mapas |
| geopy | >=2.4.0 | Geocodificação |
| streamlit-folium | >=0.15.0 | Integração Streamlit-Folium |
| openpyxl | >=3.0.0 | Exportar Excel (opcional) |

### Atualizar Dependências
```powershell
uv pip install --upgrade streamlit pandas folium geopy
```

---

## 🎨 Padrões de Código

### Nomes de Variáveis
- `geolocator`: Instância do geocodificador
- `st.session_state`: Estado persistente entre reruns
- `rota_original`: Lista com depósito + entregas + retorno
- `rota_otimizada`: Rota otimizada pelo algoritmo

### Comentários
- Seções: `# --- NOME DA SEÇÃO ---`
- Funções: Use docstrings
- Lógica complexa: Explique o porquê

### Estrutura de Dicionários
```python
{
    "id": int,           # ID único
    "Local": str,        # Endereço completo
    "lat": float,        # Latitude
    "lon": float         # Longitude
}
```

---

## 📈 Otimizações Futuras

1. **Cache de Geocodificação**: Armazenar endereços já consultados
2. **Algoritmo TSP**: Para rotas mais otimizadas (NP-difícil)
3. **Multi-threading**: Paralelizar geocodificação
4. **Banco de Dados**: Histórico de rotas
5. **API**: Expor funcionamento como API REST

---

## 📚 Referências

- [Streamlit Docs](https://docs.streamlit.io/)
- [Folium Docs](https://python-visualization.github.io/folium/)
- [Geopy Docs](https://geopy.readthedocs.io/)
- [Nearest Neighbor Algorithm](https://en.wikipedia.org/wiki/Nearest_neighbor_graph)

---

## ⚖️ Licença

Este projeto é fornecido como está para fins educacionais.

---

**Última atualização:** 21 de abril de 2026
