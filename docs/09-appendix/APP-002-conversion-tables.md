---
document_id: APP-002
document_type: Technical Reference
title: Engineering Conversion Tables
version: 1.0
status: Draft
effective_date: TBD
review_date: TBD

classification: Internal
language: English
---

# APP-002 Engineering Conversion Tables

---

# 1. Purpose

This document provides standardized engineering conversion references used throughout facility documentation, equipment specifications, operating procedures, maintenance records, and technical calculations.

The purpose is to ensure consistency of units and avoid errors caused by mixed measurement systems.

---

# 2. Scope

This document covers common conversions for:

- Temperature
- Pressure and Vacuum
- Mass
- Volume
- Flow
- Energy
- Power
- Length
- Area
- Volume Flow
- Concentration

---

# 3. Temperature Conversion

## Celsius and Fahrenheit

Formula:

```
°F = (°C × 9/5) + 32

°C = (°F - 32) × 5/9
```

| Celsius | Fahrenheit |
| ------- | ---------- |
| -80 °C  | -112 °F    |
| -40 °C  | -40 °F     |
| -20 °C  | -4 °F      |
| 0 °C    | 32 °F      |
| 20 °C   | 68 °F      |
| 25 °C   | 77 °F      |
| 30 °C   | 86 °F      |
| 50 °C   | 122 °F     |
| 100 °C  | 212 °F     |

---

# 4. Absolute Temperature

Temperature calculations involving gas laws shall use Kelvin.

Formula:

```
K = °C + 273.15
```

Examples:

| Celsius | Kelvin   |
| ------- | -------- |
| 0 °C    | 273.15 K |
| 25 °C   | 298.15 K |
| 100 °C  | 373.15 K |

---

# 5. Pressure Conversion

## Common Pressure Units

| Unit  | Equivalent  |
| ----- | ----------- |
| 1 bar | 100 kPa     |
| 1 bar | 14.50 psi   |
| 1 atm | 101.325 kPa |
| 1 atm | 760 mmHg    |
| 1 psi | 6.895 kPa   |

---

# 6. Vacuum Conversion

Vacuum may be expressed as:

- Absolute pressure
- Gauge pressure
- mmHg
- Torr
- mbar
- Pa

Reference:

| Unit     | Equivalent |
| -------- | ---------- |
| 1 Torr   | 1 mmHg     |
| 1 Torr   | 133.322 Pa |
| 1 mbar   | 100 Pa     |
| 1 micron | 0.001 Torr |

---

# 7. Mass Conversion

| Unit | Equivalent |
| ---- | ---------- |
| 1 kg | 1000 g     |
| 1 g  | 1000 mg    |
| 1 lb | 453.592 g  |
| 1 oz | 28.349 g   |

---

# 8. Volume Conversion

| Unit          | Equivalent |
| ------------- | ---------- |
| 1 L           | 1000 mL    |
| 1 m³          | 1000 L     |
| 1 gallon (US) | 3.785 L    |
| 1 quart (US)  | 0.946 L    |

---

# 9. Flow Conversion

## Liquid Flow

| Unit      | Equivalent    |
| --------- | ------------- |
| 1 L/min   | 0.264 gal/min |
| 1 gal/min | 3.785 L/min   |

---

## Gas Flow

Common references:

| Unit   | Equivalent   |
| ------ | ------------ |
| 1 CFM  | 28.317 L/min |
| 1 m³/h | 0.5886 CFM   |

---

# 10. Length Conversion

| Unit   | Equivalent |
| ------ | ---------- |
| 1 m    | 1000 mm    |
| 1 inch | 25.4 mm    |
| 1 ft   | 304.8 mm   |

---

# 11. Area Conversion

| Unit  | Equivalent |
| ----- | ---------- |
| 1 m²  | 10.764 ft² |
| 1 ft² | 0.0929 m²  |

---

# 12. Energy Conversion

| Unit   | Equivalent |
| ------ | ---------- |
| 1 kWh  | 3.6 MJ     |
| 1 BTU  | 1055 J     |
| 1 kcal | 4184 J     |

---

# 13. Power Conversion

| Unit    | Equivalent |
| ------- | ---------- |
| 1 kW    | 1000 W     |
| 1 HP    | 745.7 W    |
| 1 BTU/h | 0.293 W    |

---

# 14. Cooling Capacity

HVAC reference:

| Unit                | Equivalent       |
| ------------------- | ---------------- |
| 1 ton refrigeration | 12000 BTU/h      |
| 1 ton refrigeration | 3.517 kW cooling |

---

# 15. Density Conversion

Formula:

```
Density = Mass / Volume
```

Common units:

| Unit    | Equivalent |
| ------- | ---------- |
| g/mL    | kg/L       |
| 1 g/cm³ | 1000 kg/m³ |

---

# 16. Concentration Units

## Percentage

```
1% = 1 part per 100 parts
```

---

## Parts Per Million

```
1 ppm = 1 part per million
```

Common relationship:

```
1% = 10000 ppm
```

---

# 17. Electrical Conversion

## Power

Formula:

```
P = V × I
```

Where:

- P = Power (W)
- V = Voltage (V)
- I = Current (A)

---

## Resistance

Formula:

```
R = V / I
```

Where:

- R = Resistance (Ω)
- V = Voltage (V)
- I = Current (A)

---

# 18. Documentation Rules

The following rules shall apply:

- SI units are preferred.
- Manufacturer units shall be preserved where required.
- Conversion factors shall be documented when used.
- Calculations shall include units.
- Rounding shall not affect critical decisions.

---

# 19. Related Documents

| Document ID | Title                  |
| ----------- | ---------------------- |
| APP-003     | Engineering Formulas   |
| APP-004     | Mass Balance           |
| EQP-001     | Equipment Register     |
| FAC-002     | HVAC Requirements      |
| MNT-002     | Calibration Management |

---

# 20. Revision History

| Version | Date | Author | Description     |
| ------- | ---- | ------ | --------------- |
| 1.0     | TBD  | TBD    | Initial Release |

---

# End of Document
