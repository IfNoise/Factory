---
document_id: APP-003
document_type: Technical Reference
title: Engineering Formulas
version: 1.0
status: Draft
effective_date: TBD
review_date: TBD

classification: Internal
language: English
---

# APP-003 Engineering Formulas

---

# 1. Purpose

This document defines standardized engineering formulas used for facility calculations, equipment evaluation, process documentation, maintenance activities, and technical assessments.

The purpose is to provide a consistent reference for calculations performed within controlled documentation.

---

# 2. Scope

Applicable calculations include:

- Mass balance
- Energy balance
- Heating and cooling requirements
- Vacuum calculations
- Flow calculations
- Equipment performance
- Electrical calculations
- HVAC calculations

---

# 3. General Calculation Rules

All calculations shall include:

- Input values
- Units
- Formula used
- Result
- Assumptions
- Calculation date
- Responsible person

---

# 4. Mass Calculation

## Mass Balance

General relationship:

```
Input Mass = Output Mass + Losses
```

Where:

- Input Mass = starting material quantity
- Output Mass = recovered material quantity
- Losses = material not recovered

---

# 5. Recovery Efficiency

Formula:

```
Efficiency (%) = (Recovered Quantity / Input Quantity) × 100
```

Example:

Input:

```
100 kg
```

Recovered:

```
85 kg
```

Efficiency:

```
85%
```

---

# 6. Density Calculation

Formula:

```
ρ = m / V
```

Where:

- ρ = density
- m = mass
- V = volume

Units:

- kg/m³
- g/mL

---

# 7. Volume Calculation

## Cylindrical Vessel

Formula:

```
V = π × r² × h
```

Where:

- r = radius
- h = height

---

# 8. Pressure Calculation

## Ideal Gas Relationship

Formula:

```
PV = nRT
```

Where:

- P = pressure
- V = volume
- n = amount of substance
- R = gas constant
- T = absolute temperature

---

# 9. Vacuum Pump Performance

## Pumping Speed

Formula:

```
S = Q / P
```

Where:

- S = pumping speed
- Q = gas flow rate
- P = pressure

---

# 10. Leak Rate Calculation

Formula:

```
Leak Rate = Pressure Change × Volume / Time
```

Where:

- Pressure Change = ΔP
- Volume = system volume
- Time = test duration

---

# 11. Electrical Power

## DC Power

Formula:

```
P = V × I
```

Where:

- P = power (W)
- V = voltage (V)
- I = current (A)

---

# 12. Electrical Resistance

Formula:

```
R = V / I
```

Where:

- R = resistance (Ω)
- V = voltage
- I = current

---

# 13. Heating Energy

Formula:

```
Q = m × Cp × ΔT
```

Where:

- Q = energy required
- m = mass
- Cp = specific heat capacity
- ΔT = temperature difference

---

# 14. Heating Power

Formula:

```
Power = Energy / Time
```

Where:

- Power = W
- Energy = J
- Time = seconds

---

# 15. Cooling Load Calculation

General relationship:

```
Cooling Load = Sensible Heat + Latent Heat
```

---

# 16. Sensible Heat

Formula:

```
Q = m × Cp × ΔT
```

Used for:

- Temperature change
- Equipment cooling
- Fluid cooling

---

# 17. Latent Heat

Formula:

```
Q = m × L
```

Where:

- m = mass
- L = latent heat

Used for:

- Phase changes
- Evaporation
- Condensation

---

# 18. HVAC Airflow Calculation

Formula:

```
Airflow = Heat Load / (Air Density × Specific Heat × Temperature Difference)
```

Used for:

- Ventilation calculations
- Cooling distribution
- Air handling systems

---

# 19. Air Exchange Rate

Formula:

```
ACH = Airflow × 60 / Room Volume
```

Where:

- ACH = air changes per hour
- Airflow = m³/min
- Room Volume = m³

---

# 20. Pressure Drop

General relationship:

```
ΔP = P1 - P2
```

Where:

- ΔP = pressure difference
- P1 = upstream pressure
- P2 = downstream pressure

---

# 21. Flow Velocity

Formula:

```
Velocity = Flow Rate / Area
```

Where:

- Velocity = m/s
- Flow Rate = m³/s
- Area = m²

---

# 22. Thermal Transfer

Formula:

```
Q = U × A × ΔT
```

Where:

- Q = heat transfer rate
- U = heat transfer coefficient
- A = surface area
- ΔT = temperature difference

---

# 23. Equipment Utilization

Formula:

```
Utilization (%) = Operating Time / Available Time × 100
```

---

# 24. Documentation Requirements

Calculations affecting:

- Process decisions
- Equipment selection
- Safety systems
- Quality decisions

shall be reviewed and approved.

---

# 25. Related Documents

| Document ID | Title                         |
| ----------- | ----------------------------- |
| APP-002     | Engineering Conversion Tables |
| APP-004     | Mass Balance                  |
| FAC-002     | HVAC Requirements             |
| EQP-001     | Equipment Register            |
| MNT-002     | Calibration Management        |

---

# 26. Revision History

| Version | Date | Author | Description     |
| ------- | ---- | ------ | --------------- |
| 1.0     | TBD  | TBD    | Initial Release |

---

# End of Document
