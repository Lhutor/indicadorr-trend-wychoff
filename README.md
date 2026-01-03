# Indicador de Tendência - Long/Short com Força

Indicador para TradingView em Pine Script v5 que identifica tendências de alta e baixa usando duas médias móveis configuráveis, com setas e texto "Long/Short" que variam de cor conforme a força da tendência.

## Características

- **Identificação de Tendência**: Usa duas médias móveis (fast e slow) para determinar tendências de alta (Long) e baixa (Short)
- **Setas e Labels**: Mostra setas e texto "Long/Short" nos cruzamentos das médias móveis
- **Cores Dinâmicas**: As cores das setas variam de claro para escuro conforme a força da tendência
  - **Tendência Forte**: Cores mais escuras (intensas)
  - **Tendência Fraca**: Cores mais claras (transparentes)
- **Timeframe Configurável**: Permite usar dados de diferentes timeframes
- **Sem Repaint**: Opção para confirmar sinais apenas no fechamento do candle
- **Zona Neutra**: Opcional para evitar sinais falsos

## Configurações

### Médias Móveis
- **Fast MA Length**: Comprimento da média rápida (padrão: 20)
- **Slow MA Length**: Comprimento da média lenta (padrão: 80)
- **MA Type**: Tipo de média móvel (EMA, SMA, WMA, RMA, VWMA)

### Timeframe
- **Use Custom Timeframe**: Ativa/desativa timeframe customizado
- **Custom Timeframe**: Timeframe personalizado (ex: "15", "30", "60", "240", "D", "W")

### Sinalização
- **Confirm on Close**: Evita repaint confirmando sinais apenas no fechamento
- **Show Only on Trend Change**: Mostra sinais apenas em mudanças de tendência

### Cores
- **Long Color Base**: Cor base para sinais Long (verde)
- **Short Color Base**: Cor base para sinais Short (vermelho)

### Outras Opções
- **Zona Neutra**: Para evitar sinais em condições neutras
- **Posicionamento**: Ajuste do offset das setas/labels usando ATR
- **Strength Scale**: Fator de escala para cálculo da força da tendência

## Como Usar

1. Abra o TradingView e vá para o Pine Editor
2. Copie e cole o código do arquivo `TrendIndicator.pine`
3. Clique em "Salvar" e depois "Adicionar ao Gráfico"
4. Configure os parâmetros conforme sua preferência nas configurações do indicador

## Sinais

- **Long (Tendência de Alta)**: Quando a média rápida cruza acima da média lenta
  - Seta verde para cima
  - Label "Long"
  
- **Short (Tendência de Baixa)**: Quando a média rápida cruza abaixo da média lenta
  - Seta vermelha para baixo
  - Label "Short"

## Requisitos

- TradingView (conta gratuita ou paga)
- Pine Script v5

## Licença

Este indicador é fornecido como está, para uso pessoal e educacional.

## Autor

Lhutor

## Repositório

https://github.com/Lhutor/indicadorr-trend-wychoff.git
