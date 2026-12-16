---
document_id: FAC-006
document_type: Engineering Design Specification
title: Utility Systems Design Specification
version: 1.0
status: Draft
effective_date: TBD
review_date: TBD

classification: Internal
language: English
---

# FAC-006 Utility Systems Design Specification

---

# 1. Purpose

This document defines the engineering requirements for all utility systems supporting the manufacturing facility.

Utility systems shall provide reliable, safe, and maintainable services to production equipment while minimizing downtime and supporting continuous operation.

---

# 2. Scope

This specification applies to all facility utility systems, including:

- Electrical Distribution
- Grounding System
- UPS
- Emergency Power
- Process Cooling
- Potable Water
- Process Water
- Compressed Air
- Vacuum System
- Drainage
- Network Infrastructure
- Building Automation System (BAS)

Fire protection systems are covered separately.

---

# 3. Utility Design Philosophy

Utility systems shall be designed to:

- Support continuous production.
- Allow safe isolation for maintenance.
- Permit future expansion.
- Provide sufficient operating capacity.
- Minimize single points of failure.
- Ensure easy inspection and servicing.
- Clearly identify every utility connection.

---

# 4. Utility Overview

```text
                 Electrical Grid
                       │
            Main Distribution Board
                       │
     ┌─────────┬──────────┬──────────┐
     ▼         ▼          ▼          ▼
 HVAC      Process      Lighting   Utilities
            Equipment

────────────────────────────────────────────

Chilled Water
       │
       ▼
 Air Conditioning
 Cooling Equipment

────────────────────────────────────────────

Compressed Air
       │
       ▼
 Pneumatic Equipment

────────────────────────────────────────────

Vacuum System
       │
       ▼
 Vacuum Equipment

────────────────────────────────────────────

Network
       │
       ▼
 PLC / HMI / BAS / SCADA
```

---

# 5. Electrical Distribution

Electrical systems shall comply with applicable national electrical codes.

Recommended supply:

| Parameter      | Typical Value |
| -------------- | ------------: |
| Supply Voltage |   400/230 VAC |
| Frequency      |         50 Hz |
| Phase          |   3P + N + PE |

Production equipment shall be supplied from dedicated distribution panels.

Separate circuits are recommended for:

- HVAC
- Lighting
- Process Equipment
- Laboratory Equipment
- Utility Equipment
- Emergency Systems

---

# 6. Grounding System

The facility shall include:

- Protective Earth (PE)
- Equipment Ground
- Lightning Protection (where applicable)

Ground continuity shall be verified periodically.

Metal process equipment shall be bonded to the facility grounding system.

---

# 7. Emergency Power

Critical equipment should remain operational during short-duration power failures.

Recommended backup loads:

- PLC
- SCADA
- Environmental Monitoring
- Network Switches
- Data Servers
- Alarm System
- Emergency Lighting

UPS autonomy:

**15–30 minutes** minimum.

---

# 8. Cooling Water

Where process equipment requires liquid cooling, a dedicated cooling loop is recommended.

Typical users:

- Rotary Evaporator Condenser
- Vacuum Pump Cooling
- Laboratory Equipment
- Process Condensers

Typical design conditions:

| Parameter          |                       Value |
| ------------------ | --------------------------: |
| Supply Temperature |                     5–15 °C |
| Return Temperature |                    10–20 °C |
| Design Pressure    | Per equipment specification |

Cooling systems shall include:

- Circulation Pump
- Expansion Tank
- Temperature Monitoring
- Isolation Valves

---

# 9. Water Supply

Water services may include:

- Potable Water
- Utility Water
- Process Water

Water quality requirements shall be defined according to equipment manufacturer recommendations.

Cross-connections between potable and process water shall not be permitted.

---

# 10. Compressed Air

Compressed air shall be clean and dry.

Recommended operating pressure:

| Parameter        |   Value |
| ---------------- | ------: |
| Working Pressure | 6–8 bar |

Compressed air systems should include:

- Air Compressor
- Air Receiver
- Dryer
- Particulate Filter
- Pressure Regulator
- Condensate Drain

Each outlet shall be identified.

---

# 11. Vacuum System

Vacuum systems shall support process equipment requiring reduced pressure.

Typical equipment:

- Rotary Evaporator
- Vacuum Oven
- Short Path Distillation
- Vacuum Filtration

The system shall include:

- Vacuum Pump
- Isolation Valves
- Vacuum Gauge
- Cold Trap (where required)
- Exhaust Connection

Vacuum lines shall be as short as practical to minimize pressure losses.

---

# 12. Drainage

Drainage systems shall safely remove:

- Condensate
- Cleaning Water
- Process Wastewater (where applicable)

Drain systems shall:

- Prevent backflow.
- Include traps where required.
- Be accessible for inspection.
- Be chemically compatible with expected waste streams.

Chemical waste shall not discharge directly into sanitary drains unless permitted by local regulations.

---

# 13. Network Infrastructure

Industrial network infrastructure should support:

- PLC Communication
- HMI
- SCADA
- Environmental Monitoring
- CCTV
- Access Control
- ERP Integration

Recommended network architecture:

```text
Internet
     │
Firewall
     │
Core Switch
     │
 ┌───┴──────────────┐
 │                  │
Office LAN     Industrial LAN
                    │
      ┌─────────────┴─────────────┐
      ▼             ▼             ▼
     PLC           HMI          SCADA
                    │
                    ▼
          Environmental Monitoring
```

Industrial equipment should be isolated from office networks using VLANs or dedicated network segments.

---

# 14. Utility Identification

Each utility shall have a unique identification.

Example:

| Prefix | Utility            |
| ------ | ------------------ |
| EL     | Electrical         |
| CW     | Cooling Water      |
| PW     | Potable Water      |
| CA     | Compressed Air     |
| VAC    | Vacuum             |
| NET    | Industrial Network |
| DR     | Drainage           |

Labels shall identify:

- Service
- Flow Direction
- Isolation Point

---

# 15. Isolation Requirements

Each major utility connection shall include an accessible isolation point.

Isolation devices shall be clearly identified.

Examples include:

- Electrical Disconnect
- Water Valve
- Air Valve
- Vacuum Valve
- Network Patch Panel

Isolation locations shall appear on facility utility drawings.

---

# 16. Inspection Requirements

Routine inspections shall verify:

- Electrical Panels
- Utility Labels
- Pipe Supports
- Leakage
- Vacuum Performance
- Air Pressure
- Cooling System Operation
- Drainage
- Network Equipment Status

Inspection frequency shall be defined within the Preventive Maintenance Program.

---

# 17. Records

Maintain:

- Utility Register
- Utility Drawings
- Single-Line Electrical Diagram
- Piping and Instrumentation Diagrams (P&ID)
- Preventive Maintenance Records
- Calibration Certificates
- Utility Inspection Reports
- Energy Consumption Reports
- Utility Failure Reports

---

# 18. Related Documents

| Document ID | Title                                   |
| ----------- | --------------------------------------- |
| FAC-001     | Facility Layout                         |
| FAC-002     | Room Requirements                       |
| FAC-003     | HVAC System Design Specification        |
| FAC-004     | Ventilation System Design Specification |
| FAC-005     | Facility Zoning and Pressure Cascade    |
| EQP-001     | Equipment Register                      |
| MNT-001     | Preventive Maintenance                  |

---

# 19. Revision History

| Version | Date | Author | Description     |
| ------- | ---- | ------ | --------------- |
| 1.0     | TBD  | TBD    | Initial Release |

---

# End of Document
