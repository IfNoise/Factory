---
document_id: FAC-007
document_type: Engineering Design Specification
title: Equipment Layout and Installation Requirements
version: 1.0
status: Draft
effective_date: TBD
review_date: TBD

classification: Internal
language: English
---

# FAC-007 Equipment Layout and Installation Requirements

---

# 1. Purpose

This document defines the engineering requirements for equipment placement, installation, service access, utility connections, and workflow within the production facility.

The objective is to ensure safe operation, efficient maintenance, logical material flow, and future scalability.

---

# 2. Scope

This specification applies to all permanently installed production equipment including:

- Extraction Reactor
- Filter System
- Rotary Evaporator
- Vacuum Oven
- Short Path Distillation System
- Vacuum Pumps
- Chillers
- Air Compressors
- Storage Tanks
- Laboratory Equipment

Portable equipment shall comply with the same clearance requirements where applicable.

---

# 3. Equipment Layout Philosophy

Equipment shall be arranged to:

- Support one-way process flow.
- Minimize manual material handling.
- Reduce transfer distances.
- Provide safe operator access.
- Permit maintenance without equipment removal.
- Prevent interference between adjacent systems.
- Allow future expansion.

Production flow shall never require operators to cross contaminated process areas unnecessarily.

---

# 4. Process Layout

Recommended equipment sequence:

```text
Receiving
    │
    ▼
Biomass Preparation
    │
    ▼
Extraction Reactor
    │
    ▼
Primary Filtration
    │
    ▼
Winterization Storage
    │
    ▼
Rotary Evaporator
    │
    ▼
Vacuum Oven
    │
    ▼
Feed Preparation
    │
    ▼
Short Path Distillation
    │
    ▼
Quality Control
    │
    ▼
Finished Product Storage
```

Equipment shall follow the process sequence to avoid unnecessary material transport.

---

# 5. Equipment Identification

Each equipment item shall have a permanent Equipment ID.

Example:

| Equipment          | ID     |
| ------------------ | ------ |
| Extraction Reactor | EQ-101 |
| Filter System      | EQ-102 |
| Rotary Evaporator  | EQ-103 |
| Vacuum Oven        | EQ-104 |
| Short Path System  | EQ-105 |
| Vacuum Pump        | EQ-106 |
| Chiller            | EQ-107 |

Equipment IDs shall be referenced in:

- SOPs
- Maintenance Records
- Calibration Records
- P&ID Drawings
- ERP System

---

# 6. Installation Clearances

Minimum recommended clearances:

| Location                   | Minimum Clearance |
| -------------------------- | ----------------: |
| Operator Working Area      |           1000 mm |
| Service Access             |            800 mm |
| Rear Maintenance Access    |            600 mm |
| Electrical Panels          |           1000 mm |
| Emergency Exits            |           1200 mm |
| Between Adjacent Equipment |            600 mm |

No equipment shall obstruct:

- Exit routes
- Fire equipment
- Utility isolation valves
- Electrical panels

---

# 7. Utility Connections

Each equipment item shall have documented utility requirements.

Typical utility matrix:

| Utility          | Typical Requirement   |
| ---------------- | --------------------- |
| Electrical Power | 230/400 VAC           |
| Cooling Water    | Where required        |
| Vacuum           | Process dependent     |
| Compressed Air   | Pneumatic equipment   |
| Drain            | Condensate / Cleaning |
| Ethernet         | PLC / SCADA           |

Utility connections shall be clearly labeled and accessible.

---

# 8. Equipment Service Zones

Each machine shall include three dedicated areas:

### Operating Zone

Area used during normal production.

### Service Zone

Area required for preventive maintenance and repairs.

### Emergency Zone

Area required for emergency shutdown and evacuation.

These zones shall remain unobstructed.

---

# 9. Recommended Layout Example

```text
──────────────────────────────────────────────

RAW MATERIAL

      ▼

+-------------------------+
| Biomass Preparation     |
+-------------------------+

      ▼

+-------------------------+
| Extraction Reactor      |
+-------------------------+

      ▼

+-------------------------+
| Filtration              |
+-------------------------+

      ▼

+-------------------------+
| Rotary Evaporator       |
+-------------------------+

      ▼

+-------------------------+
| Vacuum Oven             |
+-------------------------+

      ▼

+-------------------------+
| Short Path Distillation |
+-------------------------+

      ▼

FINISHED PRODUCT

──────────────────────────────────────────────
```

---

# 10. Vacuum Equipment Placement

Vacuum pumps should:

- Be installed outside primary operator work areas where practical.
- Have unrestricted cooling airflow.
- Be easily accessible for oil changes and maintenance.
- Be connected using the shortest practical vacuum lines.
- Include vibration isolation mounts.

Cold traps shall be installed upstream of pumps where required.

---

# 11. Rotary Equipment Placement

Rotating equipment shall provide sufficient space for:

- Flask removal
- Glass assembly
- Condenser servicing
- Seal replacement
- Cleaning operations

Operators shall not be required to work in awkward or unsafe positions.

---

# 12. Glass Equipment Protection

Glass process equipment shall be protected from:

- Vehicle traffic
- Accidental impact
- Falling objects
- Excessive vibration

Where practical, equipment shall be installed on rigid laboratory benches or dedicated frames.

---

# 13. Maintenance Access

Maintenance personnel shall have unrestricted access to:

- Motors
- Pumps
- Control Panels
- Filters
- Cooling Units
- Vacuum Connections
- Isolation Valves

Routine maintenance shall not require relocation of adjacent equipment.

---

# 14. Instrument Location

Instrumentation shall remain visible during operation.

Typical instruments include:

- Temperature Indicators
- Pressure Gauges
- Vacuum Gauges
- Flow Meters
- Level Indicators
- Alarm Indicators

Displays should be readable from normal operating positions.

---

# 15. Safety Equipment

The following equipment shall remain immediately accessible:

- Emergency Stop
- Fire Extinguisher
- Spill Kit
- Eye Wash Station
- Safety Shower
- First Aid Kit

Emergency equipment shall never be blocked by installed machinery.

---

# 16. Equipment Relocation

Equipment relocation requires:

- Engineering Review
- Utility Verification
- Updated Layout Drawing
- Updated P&ID
- Updated Equipment Register
- Change Control Approval

All documentation shall be revised before equipment returns to service.

---

# 17. Inspection Requirements

Routine inspections shall verify:

- Equipment position
- Identification labels
- Utility connections
- Service clearances
- Structural supports
- Safety access
- Housekeeping
- Anchor integrity

Inspection results shall be documented.

---

# 18. Records

Maintain:

- Equipment Register
- Facility Layout Drawings
- Equipment Layout Drawings
- Utility Connection Register
- Installation Records
- Inspection Reports
- Preventive Maintenance Records
- Change Control Records

---

# 19. Related Documents

| Document ID | Title                                   |
| ----------- | --------------------------------------- |
| FAC-001     | Facility Layout                         |
| FAC-002     | Room Requirements                       |
| FAC-003     | HVAC System Design Specification        |
| FAC-004     | Ventilation System Design Specification |
| FAC-005     | Facility Zoning and Pressure Cascade    |
| EQP-001     | Equipment Register                      |
| EQP-002     | Equipment Specifications                |
| MNT-001     | Preventive Maintenance                  |

---

# 20. Revision History

| Version | Date | Author | Description     |
| ------- | ---- | ------ | --------------- |
| 1.0     | TBD  | TBD    | Initial Release |

---

# End of Document
