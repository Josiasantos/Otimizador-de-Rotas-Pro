# 📋 Exemplos de Uso - Rotas Reais

Este arquivo contém exemplos práticos que você pode copiar e colar na aplicação.

---

## 🏙️ Exemplo 1: Entregas em Suzano, SP (Básico)

### Depósito
```
Rua Benjamin Constant, 800, Suzano, SP
```

### Entregas
1. Shopping Suzano, Suzano, SP
2. Santa Casa de Suzano, Suzano, SP
3. Parque Max Feffer, Suzano, SP

**Resultado Esperado:**
- Km Original: ~15 km
- Km Otimizado: ~12 km
- Economia: ~20%

---

## 🚚 Exemplo 2: Rota Comercial Completa (5 pontos)

### Depósito
```
Av. Brasil, 1000, Suzano, SP
```

### Entregas
1. Mercado Central, Suzano, SP
2. Distribuidora de Bebidas, Suzano, SP
3. Loja de Roupas, Suzano, SP
4. Oficina Mecânica, Suzano, SP
5. Supermercado Extra, Suzano, SP

**Resultado Esperado:**
- Km Original: ~35 km
- Km Otimizado: ~28 km
- Economia: ~20-25%

---

## 🏥 Exemplo 3: Rota de Serviços Médicos (3 pontos)

### Depósito
```
Hospital São Paulo, Suzano, SP
```

### Entregas
1. Clínica de Fisioterapia, Suzano, SP
2. Laboratório de Análises, Suzano, SP
3. Farmácia de Manipulação, Suzano, SP

**Nota:** Ótimo para serviços que precisam ser rápidos

---

## 📦 Exemplo 4: E-commerce - Muitos Pontos (10 entregas)

### Depósito
```
Depósito Logístico, Suzano, SP
```

### Entregas
1. Rua A, número 100, Suzano, SP
2. Rua B, número 200, Suzano, SP
3. Rua C, número 300, Suzano, SP
4. Rua D, número 400, Suzano, SP
5. Rua E, número 500, Suzano, SP
6. Rua F, número 600, Suzano, SP
7. Rua G, número 700, Suzano, SP
8. Rua H, número 800, Suzano, SP
9. Rua I, número 900, Suzano, SP
10. Rua J, número 1000, Suzano, SP

**Resultado Esperado:**
- Economia: **30-40%** (muito maior com mais pontos!)

---

## 🍕 Exemplo 5: Delivery de Restaurante

### Depósito
```
Pizzaria Central, Suzano, SP
```

### Entregas
1. Rua da Paz, 123, Suzano, SP
2. Rua do Comércio, 456, Suzano, SP
3. Av. Paulista (próxima a Suzano), SP
4. Parque Residencial, Suzano, SP

**Dica:** Ideal para testar em horários específicos do dia

---

## 🏢 Exemplo 6: Entrega B2B (Empresas)

### Depósito
```
Galpão Industrial, Suzano, SP
```

### Entregas
1. Empresa A LTDA, Suzano, SP
2. Fábrica B Textil, Suzano, SP
3. Distribuidora C, Suzano, SP
4. Indústria D Plásticos, Suzano, SP
5. Transportadora E, Suzano, SP

**Vantagem:** Entregas maiores, horários comerciais regulares

---

## 💻 Exemplo 7: Serviço Técnico (Manutenção)

### Depósito
```
Sede Técnica, Suzano, SP
```

### Entregas
1. Cliente 1 - Empresa X, Suzano, SP
2. Cliente 2 - Escritório Y, Suzano, SP
3. Cliente 3 - Loja Z, Suzano, SP

**Nota:** Geralmente requer horários confirmados

---

## 🌆 Exemplo 8: Multi-Cidades (se funcionar)

### Depósito
```
São Paulo, SP
```

### Entregas
1. Suzano, SP
2. Guarulhos, SP
3. Mogi das Cruzes, SP
4. Ferraz de Vasconcelos, SP

**⚠️ Nota:** Melhor usar este app para cidades grandes. Para multi-cidades, procure apps de rotas avançadas.

---

## 📋 Formato Recomendado

### ✅ Funciona Bem
```
Rua, Número, Cidade, Estado
Avenida Principal, 100, Suzano, SP
Shopping Nome, Suzano, SP
Prédio / Empresa Nome, Suzano, SP
```

### ❌ Não Funciona
```
Rua (falta cidade/estado)
São Paulo (falta endereço)
SP (muito vago)
@#$%^& (caracteres especiais)
```

---

## 🎯 Dicas Para Melhores Resultados

### 1. Agrupe por Proximidade
Se suas entregas estão espalhadas, terá menos economia.

### 2. Use Nomes Comerciais
```
✅ Shopping Suzano, Suzano, SP
❌ Av. Brasil, 5000, Suzano, SP (pode não encontrar)
```

### 3. Complete Sempre
```
✅ Rua Central, 100, Suzano, SP
❌ Rua Central, Suzano
```

### 4. Respeite o Delay
O app espera 1.2s entre buscas (regra do serviço gratuito).

### 5. Teste Primeiro
Com poucos pontos antes de adicionar muitos.

---

## 📊 Tabela de Economias Esperadas

| Num. Pontos | Economia Típica | Km Original | Km Otimizado |
|-------------|-----------------|------------|--------------|
| 3 | 15-20% | 15 km | 12 km |
| 5 | 20-25% | 30 km | 22 km |
| 10 | 25-35% | 60 km | 42 km |
| 15 | 30-40% | 90 km | 54 km |
| 20 | 35-50% | 120 km | 65 km |

*Nota: Valores aproximados, variam conforme proximidade dos pontos*

---

## 🔄 Como Usar Este Arquivo

1. **Copie um dos exemplos**
2. **Cole no app Streamlit**
3. **Adapte para seus endereços reais**
4. **Compare os resultados**

---

## 💾 Salvando Seus Dados

Para guardar uma rota que testou:
1. Faça print da tela
2. Anotee os endereços em um arquivo .txt
3. Guarde a data e hora
4. Acompanhe a economia ao longo do tempo

---

## 📈 Acompanhamento de Desempenho

Criar um arquivo como este:

```
Data,Rota,Km Original,Km Otimizado,Economia km,Economia %,Observações
21/04/2026,Suzano 5 pontos,35.5,28.3,7.2,20.3%,Teste inicial
21/04/2026,Suzano 3 pontos,15.2,12.1,3.1,20.4%,Teste básico
```

---

## 🚀 Próximas Ideias

- Teste com rotas do seu dia a dia
- Compare com GPS/Google Maps
- Valide com seus motoristas
- Calcule economia monetária (combustível, tempo)

---

**Versão:** 1.0  
**Data:** Abril 2026

Divirta-se testando! 🚚✨
