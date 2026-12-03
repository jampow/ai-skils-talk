# Output de referência — v6: scripts

## Saída de `calculate_trip.py`

```json
{
  "flight_brl": 5800.0,
  "hotel_brl": 3300.0,
  "meals_brl": 750.0,
  "local_transport_brl": 900.0,
  "extras_brl": 500.0,
  "total_brl": 11250.0
}
```

## Saída de `convert_currency.py`

```json
{
  "amount": 3600.0,
  "source": "BRL",
  "target": "EUR",
  "rate": 0.185185,
  "converted": 666.67
}
```

## Saída de `validate_dates.py`

O script recebe as datas exatas da demonstração e registra o fuso da reunião em Paris.

## Custos

O total calculado é R$ 11.250, dentro do limite de R$ 12.000.

## Opções descartadas

- Hotel de R$ 1.450 por diária: excede R$ 1.200.
- Escala de 7 horas: excede a preferência operacional.

## Pendências

- Cotação real.
- Datas exatas.
- Endereço da reunião.

## Premissas

- Conversão ilustrativa: R$ 3.600 em euros usa taxa 5,40 EUR→BRL ou o inverso informado pela apresentação.
