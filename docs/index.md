---
document_id: DOC-INDEX
document_type: Documentation Index
title: Manufacturing Documentation Index
version: 1.0
status: Draft
effective_date: TBD
review_date: TBD

author: TBD
reviewed_by: TBD
approved_by: TBD

classification: Internal
language: English
---

# Manufacturing Documentation Index

---

# 1. Purpose

This document provides the structure and navigation map for the complete Manufacturing Documentation System.

The documentation system defines controlled information required for:

- Manufacturing operations
- Equipment management
- Facility operation
- Safety management
- Quality control
- Maintenance
- Record keeping

---

# 2. Documentation Architecture

The documentation system follows:

```
Manufacturing Manual
        |
        |
        +── Safety System
        |
        +── Facility System
        |
        +── Equipment System
        |
        +── Material System
        |
        +── SOP System
        |
        +── Quality System
        |
        +── Maintenance System
        |
        +── Records System
        |
        +── Appendices
```

---

# 3. Document Categories

| Prefix | Category                     | Purpose                              |
| ------ | ---------------------------- | ------------------------------------ |
| CPM    | Manufacturing Manual         | Manufacturing system definition      |
| SAF    | Safety                       | Safety procedures and requirements   |
| FAC    | Facility                     | Facility engineering and utilities   |
| EQP    | Equipment                    | Equipment documentation              |
| MAT    | Materials                    | Material specifications and handling |
| SOP    | Standard Operating Procedure | Operational procedures               |
| QMS    | Quality Management System    | Quality processes                    |
| MNT    | Maintenance                  | Maintenance and reliability          |
| REC    | Records                      | Evidence and logs                    |
| APP    | Appendix                     | Technical references                 |
| TMP    | Templates                    | Controlled document templates        |

---

# 4. Document Tree

---

# 00 Introduction

Purpose:

Defines the manufacturing documentation framework.

Documents:

| ID      | Document             |
| ------- | -------------------- |
| CPM-000 | Manufacturing Manual |
| CPM-001 | Scope                |
| CPM-002 | Document Control     |
| CPM-003 | Abbreviations        |
| CPM-004 | Glossary             |

---

# 01 Safety

Purpose:

Defines safety requirements for personnel, equipment, and facility operation.

Documents:

| Document          |
| ----------------- |
| Chemical Spills   |
| Electrical Safety |
| Emergency Stop    |
| Ethanol Safety    |
| Hot Surfaces      |
| Vacuum Safety     |
| Waste Management  |

---

# 02 Facility

Purpose:

Defines controlled manufacturing areas and supporting infrastructure.

Documents:

| Document          |
| ----------------- |
| Room Requirements |
| HVAC              |
| Ventilation       |
| Zoning            |
| Utilities         |
| Equipment Layout  |

---

# 03 Equipment

Purpose:

Defines equipment specifications, operation requirements, and maintenance references.

Documents:

| Document                |
| ----------------------- |
| Equipment Register      |
| Balances                |
| Extraction Reactor      |
| Heater Chiller          |
| Rotary Evaporator       |
| Vacuum Filter           |
| Vacuum Oven             |
| Short Path Distillation |
| Vacuum System           |
| Circulating Vacuum Pump |
| Low Temperature Bath    |

---

# 04 Materials

Purpose:

Defines material handling, specifications, and requirements.

Documents:

| Document        |
| --------------- |
| Biomass         |
| Ethanol         |
| Filter Media    |
| Cleaning Agents |
| Consumables     |

---

# 05 Standard Operating Procedures

Purpose:

Defines controlled operational procedures.

Documents:

| ID      | Procedure           |
| ------- | ------------------- |
| SOP-000 | Receiving           |
| SOP-001 | Biomass Preparation |
| SOP-003 | Ethanol Preparation |
| SOP-004 | Cold Extraction     |
| SOP-005 | Primary Filtration  |
| SOP-006 | Winterization       |
| SOP-007 | Solvent Recovery    |
| SOP-008 | Decarboxylation     |
| SOP-009 | Feed Preparation    |
| SOP-010 | Short Path Setup    |
| SOP-011 | Vacuum Check        |
| SOP-012 | First Distillation  |
| SOP-013 | Second Distillation |
| SOP-014 | Shutdown            |
| SOP-015 | Cleaning            |
| SOP-016 | Ethanol Recovery    |
| SOP-017 | Quality Control     |
| SOP-018 | Storage             |

---

# 06 Quality Management

Purpose:

Defines quality processes and product control.

Documents:

| Document       |
| -------------- |
| Specifications |
| Sampling       |
| Deviations     |
| CAPA           |
| Change Control |
| Release        |

---

# 07 Maintenance

Purpose:

Defines equipment reliability management.

Documents:

| Document               |
| ---------------------- |
| Preventive Maintenance |
| Calibration            |
| Leak Test              |
| Spare Parts            |

---

# 08 Records

Purpose:

Defines controlled evidence generated during operations.

Documents:

| Record           |
| ---------------- |
| Batch Record     |
| Calibration Log  |
| Cleaning Log     |
| Deviation Report |
| Distillation Log |
| Extraction Log   |
| Maintenance Log  |
| Rotovap Log      |
| Solvent Log      |

---

# 09 Appendix

Purpose:

Provides technical references and engineering information.

Documents:

| ID      | Document             |
| ------- | -------------------- |
| APP-001 | Process Flow         |
| APP-002 | Conversion Tables    |
| APP-003 | Engineering Formulas |
| APP-004 | Mass Balance         |
| APP-005 | References           |
| APP-006 | Troubleshooting      |

---

# 10 Templates

Purpose:

Defines controlled formats used for documentation creation.

Documents:

| ID      | Template              |
| ------- | --------------------- |
| TMP-001 | SOP Template          |
| TMP-002 | Batch Record Template |
| TMP-003 | Log Template          |
| TMP-004 | Checklist Template    |
| TMP-005 | Maintenance Template  |

---

# 11 Document Control Principles

All documents shall:

- Have unique identification
- Maintain revision history
- Be approved before use
- Use current versions only
- Maintain traceability

---

# 12 Repository Structure

Recommended repository:

```
documentation/

├── assets/
│
├── docs/
│   ├── 00-introduction/
│   ├── 01-safety/
│   ├── 02-facility/
│   ├── 03-equipment/
│   ├── 04-materials/
│   ├── 05-sop/
│   ├── 06-quality/
│   ├── 07-maintenance/
│   ├── 08-records/
│   └── 09-appendix/
│
├── templates/
│
├── README.md
└── mkdocs.yml
```

---

# 13. Revision History

| Version | Date | Author | Description      |
| ------- | ---- | ------ | ---------------- |
| 1.0     | TBD  | TBD    | Initial document |

---

# End of Document
