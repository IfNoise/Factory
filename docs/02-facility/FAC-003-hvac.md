---
document_id: FAC-003
document_type: Engineering Design Specification
title: HVAC System Design Specification
version: 1.0
status: Draft
effective_date: TBD
review_date: TBD

classification: Internal
language: English
---

# FAC-003 HVAC System Design Specification

---

# 1. Purpose

This document defines the engineering requirements for the Heating, Ventilation and Air Conditioning (HVAC) system serving the production facility.

The HVAC system shall maintain environmental conditions suitable for personnel, manufacturing equipment, material storage, and quality operations while supporting contamination control and stable production.

---

# 2. Scope

This specification applies to all conditioned spaces including:

- Production Rooms
- Material Storage
- QC Laboratory
- Equipment Cleaning Area
- Utility Rooms
- Administrative Areas

This document covers:

- Cooling
- Heating (if required)
- Humidity Control
- Air Distribution
- Air Filtration
- Pressure Control
- Environmental Monitoring
- Building Automation

Ventilation duct design is covered in **FAC-004 Ventilation**.

---

# 3. Design Basis

Unless otherwise required by local regulations, HVAC systems shall be designed for the following outdoor conditions.

## Outdoor Design Conditions

| Parameter            |      Design Value |
| -------------------- | ----------------: |
| Dry Bulb Temperature |             35 °C |
| Relative Humidity    |           75–90 % |
| Atmospheric Pressure | Local Atmospheric |

---

## Indoor Design Conditions

| Area          |         Temperature | Relative Humidity |
| ------------- | ------------------: | ----------------: |
| Production    |            20–22 °C |           45–55 % |
| QC Laboratory |            21–23 °C |           45–55 % |
| Warehouse     |            22–26 °C |             ≤60 % |
| Utility Rooms | Equipment dependent |               N/A |
| Offices       |            23–25 °C |           45–60 % |

Target humidity shall be maintained continuously during production.

---

# 4. HVAC Design Objectives

The HVAC system shall:

- Maintain stable room temperature.
- Control relative humidity.
- Remove sensible and latent heat.
- Support pressure zoning.
- Provide uniform air distribution.
- Prevent condensation.
- Minimize airborne contamination.
- Operate continuously during production.
- Allow maintenance without unnecessary production interruption.

---

# 5. Cooling Load Calculation

Cooling equipment shall be sized using the total room heat load.

Total cooling load shall include:

```
Qtotal =
Qpeople
+ Qlighting
+ Qequipment
+ Qfresh_air
+ Qsolar
+ Qtransmission
```

Where applicable, process equipment shall be considered the primary heat source.

Typical contributors include:

- Lighting
- Motors
- Vacuum pumps
- Refrigeration equipment
- Laboratory instruments
- Personnel
- Outside air

A minimum design safety factor of **10–15 %** is recommended.

---

# 6. Temperature Control

Temperature shall be controlled automatically.

Recommended control tolerance:

| Parameter              | Value |
| ---------------------- | ----: |
| Setpoint               | 21 °C |
| Normal Operating Range | ±1 °C |
| High Alarm             | +2 °C |
| Low Alarm              | -2 °C |

Sensors shall be located away from:

- Supply diffusers
- Exterior doors
- Heat sources
- Direct sunlight

---

# 7. Humidity Control

Humidity shall be controlled independently of temperature whenever practical.

Recommended operating range:

| Parameter  |   Value |
| ---------- | ------: |
| Target RH  | 45–55 % |
| High Alarm |    60 % |
| Low Alarm  |    40 % |

Humidity control may include:

- Cooling coil dehumidification
- Dedicated dehumidifiers
- Reheat coils
- Building automation control

The HVAC system shall prevent condensation on ceilings, ductwork, equipment, and glazing.

---

# 8. Pressure Cascade

Pressure relationships shall minimize uncontrolled air movement between rooms.

Example pressure cascade:

| Area             | Relative Pressure |
| ---------------- | ----------------: |
| QC Laboratory    |            +15 Pa |
| Production       |            +10 Pa |
| Preparation      |             +5 Pa |
| Corridor         |              0 Pa |
| Chemical Storage |             -5 Pa |
| Waste Storage    |            -10 Pa |

Pressure shall be continuously monitored where required.

---

# 9. Air Distribution

Supply air shall provide uniform room coverage.

Recommended terminal air velocity within occupied zones:

| Parameter    |         Value |
| ------------ | ------------: |
| Air Velocity | 0.20–0.35 m/s |

Air distribution shall avoid:

- Dead zones
- Direct drafts on operators
- Short-circuit airflow between supply and return
- Air stagnation

---

## Typical Airflow

```
      Supply Diffuser
            │
            ▼
 ┌─────────────────────┐
 │                     │
 │     Work Area       │
 │                     │
 │                     │
 └──────────┬──────────┘
            │
            ▼
      Return Grille
```

---

# 10. Air Filtration

Minimum recommended filtration:

| Filter Stage               | Typical Class   |
| -------------------------- | --------------- |
| Prefilter                  | G4 / ISO Coarse |
| Fine Filter                | F7–F9 / ePM1    |
| Final Filter (if required) | HEPA H13        |

Filters shall be installed to prevent bypass leakage.

Each filter shall have:

- Equipment ID
- Installation Date
- Replacement Record
- Inspection History

---

# 11. Fresh Air Requirements

Outdoor air shall be introduced to maintain indoor air quality.

Recommended minimum:

| Occupancy            |             Fresh Air |
| -------------------- | --------------------: |
| Production Personnel | 30–40 m³/h per person |
| Laboratory Personnel | 40–60 m³/h per person |

Fresh air quantity shall also satisfy local building regulations.

---

# 12. Condensate Management

Cooling equipment shall include:

- Condensate drain
- Trap
- Accessible cleaning point
- Overflow protection

Standing water shall not be permitted.

---

# 13. Building Automation

The HVAC control system should monitor:

- Room Temperature
- Relative Humidity
- Equipment Status
- Filter Alarm
- Differential Pressure
- Fan Status
- Alarm Conditions

Historical environmental data should be retained for quality investigations.

---

# 14. Typical HVAC Process Flow

```
 Outside Air
      │
      ▼
+----------------+
|  Pre Filter    |
+----------------+
      │
      ▼
+----------------+
| Cooling Coil   |
+----------------+
      │
      ▼
+----------------+
| Dehumidifier   |
+----------------+
      │
      ▼
+----------------+
| Reheat Coil    |
+----------------+
      │
      ▼
+----------------+
| Supply Fan     |
+----------------+
      │
      ▼
 Production Room
      │
      ▼
 Return Air
      │
      ▼
 Exhaust / Recirculation
```

---

# 15. Inspection Requirements

Routine inspections shall verify:

- Temperature stability
- Humidity stability
- Filter condition
- Fan operation
- Cooling coil cleanliness
- Condensate drainage
- Sensor calibration
- Alarm functionality

Inspection frequency shall be established by Engineering.

---

# 16. Records

Maintain:

- HVAC Equipment Register
- Environmental Monitoring Log
- Filter Replacement Log
- Preventive Maintenance Records
- Calibration Certificates
- Alarm History
- HVAC Trend Reports
- Change Control Records

---

# 17. Related Documents

| Document ID | Title                            |
| ----------- | -------------------------------- |
| FAC-001     | Facility Layout                  |
| FAC-002     | Room Requirements                |
| FAC-004     | Ventilation Design Specification |
| FAC-005     | Zoning                           |
| FAC-006     | Utilities                        |
| MNT-001     | Preventive Maintenance           |
| MNT-002     | HVAC Inspection Program          |

---

# 18. Revision History

| Version | Date | Author | Description     |
| ------- | ---- | ------ | --------------- |
| 1.0     | TBD  | TBD    | Initial Release |

---

# End of Document
