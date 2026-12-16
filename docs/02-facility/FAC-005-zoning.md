---
document_id: FAC-005
document_type: Engineering Design Specification
title: Facility Zoning and Pressure Cascade
version: 1.0
status: Draft
effective_date: TBD
review_date: TBD

classification: Internal
language: English
---

# FAC-005 Facility Zoning and Pressure Cascade

---

# 1. Purpose

This document defines the zoning philosophy of the facility to ensure logical separation of manufacturing activities, controlled movement of personnel and materials, contamination prevention, and safe operation.

The zoning concept establishes pressure relationships, access control, cleanliness expectations, and functional segregation between areas.

---

# 2. Scope

This specification applies to all facility areas including:

- Warehouse
- Production
- Utility Areas
- Quality Control
- Solvent Handling
- Waste Storage
- Maintenance
- Administrative Areas

---

# 3. Design Philosophy

Facility zoning shall ensure:

- Unidirectional material movement where practical.
- Separation of clean and contaminated activities.
- Controlled personnel access.
- Prevention of cross-contamination.
- Efficient emergency evacuation.
- Safe handling of flammable liquids.
- Logical production workflow.

---

# 4. Functional Zones

The facility shall be divided into independent operational zones.

| Zone   | Description                    |
| ------ | ------------------------------ |
| Zone A | Administrative Areas           |
| Zone B | Warehouse and Material Storage |
| Zone C | Production                     |
| Zone D | Quality Control Laboratory     |
| Zone E | Utility and Engineering        |
| Zone F | Chemical Storage               |
| Zone G | Waste Management               |

---

# 5. Production Zoning

Recommended production sequence:

```text
Raw Material Storage
          │
          ▼
Biomass Preparation
          │
          ▼
Extraction
          │
          ▼
Primary Filtration
          │
          ▼
Winterization
          │
          ▼
Solvent Recovery
          │
          ▼
Decarboxylation
          │
          ▼
Feed Preparation
          │
          ▼
Distillation
          │
          ▼
Quality Control
          │
          ▼
Finished Product Storage
```

Material flow shall not reverse under normal operation.

---

# 6. Personnel Flow

Personnel movement should minimize unnecessary traffic through production areas.

Recommended sequence:

```text
Entrance
    │
    ▼
Locker Room
    │
    ▼
Gowning Area
    │
    ▼
Production Corridor
    │
    ▼
Assigned Production Room
```

Personnel shall avoid unnecessary movement between production stages during active operations.

---

# 7. Material Flow

Materials shall move through designated routes.

Recommended sequence:

```text
Receiving
     │
     ▼
Quarantine
     │
     ▼
Approved Storage
     │
     ▼
Production
     │
     ▼
Intermediate Storage
     │
     ▼
Quality Control
     │
     ▼
Finished Goods Storage
```

Crossing of incoming raw materials with finished products should be avoided.

---

# 8. Pressure Cascade

Pressure relationships shall direct airflow from cleaner to less controlled areas.

Recommended pressure hierarchy:

| Area                  | Pressure |
| --------------------- | -------: |
| QC Laboratory         |   +15 Pa |
| Finished Product Area |   +12 Pa |
| Distillation Room     |   +10 Pa |
| Preparation Room      |    +8 Pa |
| Extraction Room       |    +5 Pa |
| Production Corridor   |     0 Pa |
| Solvent Storage       |    -5 Pa |
| Waste Storage         |   -10 Pa |

Pressure differences shall normally be maintained within **5–15 Pa** between adjacent rooms.

---

# 9. Access Control

Access shall be based on operational responsibility.

| Level   | Access               |
| ------- | -------------------- |
| Level 1 | Visitors             |
| Level 2 | Warehouse Personnel  |
| Level 3 | Production Operators |
| Level 4 | Quality Personnel    |
| Level 5 | Engineering          |
| Level 6 | Facility Management  |

Access permissions shall be documented and reviewed periodically.

---

# 10. Separation Requirements

The following areas should be physically separated:

- Production and Administration
- Warehouse and QC Laboratory
- Chemical Storage and Offices
- Waste Storage and Production
- Utility Rooms and Finished Product Storage
- Maintenance Workshop and Controlled Production Areas

Dedicated barriers may include:

- Walls
- Self-closing doors
- Controlled access systems
- Pressure differentials

---

# 11. Airflow Philosophy

Air movement shall follow the pressure cascade.

Typical airflow:

```text
Supply Air
      │
      ▼
QC
      │
      ▼
Production
      │
      ▼
Extraction
      │
      ▼
Solvent Handling
      │
      ▼
Waste
      │
      ▼
Exhaust
```

Uncontrolled reverse airflow shall not occur during normal operation.

---

# 12. Room Classification

Each room shall be assigned:

- Room ID
- Functional Name
- Zone ID
- Pressure Classification
- Cleaning Classification
- Access Level
- Environmental Monitoring Requirement

Room classifications shall be maintained in the Facility Register.

---

# 13. Emergency Zoning

Emergency planning shall identify:

- Emergency exits
- Fire compartments
- Assembly points
- Chemical isolation areas
- Emergency shutdown locations

Emergency routes shall remain unobstructed.

---

# 14. Inspection Requirements

Routine inspections shall verify:

- Correct room identification
- Access control functionality
- Pressure relationships
- Door operation
- Signage condition
- Barrier integrity
- Personnel flow compliance
- Material flow compliance

---

# 15. Change Control

The following changes require formal approval:

- Room reclassification
- Pressure cascade modification
- New production areas
- Door relocation
- Wall modification
- Change of room function
- New access restrictions

Facility zoning documents shall be updated following approval.

---

# 16. Records

Maintain:

- Facility Zoning Plan
- Pressure Cascade Register
- Room Classification Register
- Access Authorization Records
- Personnel Training Records
- Change Control Records
- Facility Inspection Reports

---

# 17. Related Documents

| Document ID | Title                                   |
| ----------- | --------------------------------------- |
| FAC-001     | Facility Layout                         |
| FAC-002     | Room Requirements                       |
| FAC-003     | HVAC System Design Specification        |
| FAC-004     | Ventilation System Design Specification |
| FAC-006     | Utilities                               |
| SAF-001     | Emergency Procedures                    |
| QMS-002     | Environmental Monitoring                |

---

# 18. Revision History

| Version | Date | Author | Description     |
| ------- | ---- | ------ | --------------- |
| 1.0     | TBD  | TBD    | Initial Release |

---

# End of Document
