# Indicador Trend + Wyckoff Accumulation

Indicador para TradingView (Pine Script v5) que combina análise de tendência com detecção de padrões Wyckoff.

## 📊 Funcionalidades

### Trend Indicator
- **Sinais Long/Short** baseados em RSI
- Cores dinâmicas baseadas na força da tendência
- Suporte a timeframe customizado
- Zona neutra configurável

### Wyckoff Accumulation
- **Detecção de Spring**: Varredura de suporte e retorno
- **Detecção de Test**: Teste do suporte com volume reduzido
- **Detecção de SOS**: Rompimento com força e volume
- **Detecção de LPS**: Reteste do nível com volume reduzido
- **Linhas de Suporte/Resistência**: Visualização do range

### Detecção de Fases
- **ACUMULAÇÃO**: Detecta fase de acumulação após queda
- **DISTRIBUIÇÃO**: Detecta início de fase de distribuição após alta

## 🚀 Como Usar

1. Abra o TradingView
2. Vá para o Pine Editor
3. Cole o código do arquivo `TrendIndicator.pine`
4. Salve o indicador
5. Adicione ao gráfico

## ⚙️ Configurações

### Trend Indicator
- **RSI Length**: Período do RSI (padrão: 14)
- **Timeframe Customizado**: Opção para usar timeframe diferente do gráfico
- **Zona Neutra**: Ativar/desativar zona neutra no RSI

### Wyckoff
- **Range Detection**: Configurações para detectar ranges laterais
- **Spring/Test/SOS/LPS**: Parâmetros de detecção de cada padrão
- **Volume Settings**: Configurações de volume para cada padrão
- **Display Options**: Opções de visualização (linhas S/R, labels, fases)

## 📝 Notas

- O indicador funciona melhor em timeframes maiores (1h, 4h, diário)
- Ajuste os parâmetros conforme o ativo e timeframe
- Os labels de fase aparecem quando as condições são detectadas

## 🔔 Alertas

O indicador inclui alertas para:
- Spring detectado
- Test detectado
- SOS detectado
- LPS detectado
- Fase de Acumulação detectada
- Fase de Distribuição detectada

