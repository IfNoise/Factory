---
document_id: APP-004
document_type: Technical Reference
title: Mass Balance
version: 1.0
status: Draft
effective_date: TBD
review_date: TBD

classification: Internal
language: English
---

# APP-004 Mass Balance

---

# 1. Purpose

This document defines the principles and methodology for performing mass balance calculations within controlled operations.

Mass balance provides a systematic method for tracking material inputs, outputs, transfers, losses, and inventory changes throughout the process.

---

# 2. Scope

This document applies to:

- Process evaluation
- Batch documentation
- Material reconciliation
- Equipment performance analysis
- Process improvement
- Investigation of discrepancies

---

# 3. General Principle

The fundamental relationship:

```
Input = Output + Accumulation + Losses
```

Where:

- Input = material entering a process stage
- Output = material leaving a process stage
- Accumulation = material retained within equipment or system
- Losses = unidentified or unavoidable losses

---

# 4. Process Mass Balance Structure

General flow:

```
                INPUT MATERIAL

                     |
                     v

              PROCESS OPERATION

          /          |          \

         v           v           v

     Product     Recovered    Losses

         |
         v

      OUTPUT MATERIAL
```

---

# 5. Batch-Level Mass Balance

Each batch shall maintain traceability between:

- Starting material
- Intermediate materials
- Final materials
- Recovered materials
- Waste streams

---

# 6. Input Material Record

| Parameter         | Value |
| ----------------- | ----- |
| Batch ID          |       |
| Material ID       |       |
| Starting Quantity |       |
| Unit              |       |
| Date              |       |
| Operator          |       |

---

# 7. Output Material Record

| Material | Quantity | Unit | Destination |
| -------- | -------- | ---- | ----------- |
|          |          |      |             |

---

# 8. Loss Calculation

Formula:

```
Loss = Input - Output - Accumulation
```

---

# 9. Recovery Efficiency

Formula:

```
Recovery (%) =
(Output Quantity / Input Quantity) × 100
```

Example:

Input:

```
100 kg
```

Output:

```
90 kg
```

Recovery:

```
90 %
```

---

# 10. Stage-by-Stage Balance

Each process stage may be evaluated independently.

Example:

```
Stage 1

Input
 |
 v
Processing
 |
 +---- Output
 |
 +---- Intermediate Hold-up
 |
 +---- Loss
```

---

# 11. Equipment Hold-Up

Equipment may retain material.

Examples:

- Vessels
- Tubing
- Filters
- Collection containers
- Transfer lines

Recorded as:

```
Accumulation = Material remaining inside system
```

---

# 12. Solvent Balance

Solvent systems require separate tracking.

General relationship:

```
Initial Solvent
+
Added Solvent
=
Recovered Solvent
+
Consumed Solvent
+
Losses
```

---

# 13. Solvent Inventory Reconciliation

| Parameter         | Quantity |
| ----------------- | -------- |
| Opening Inventory |          |
| Received          |          |
| Used              |          |
| Recovered         |          |
| Disposed          |          |
| Closing Inventory |          |

---

# 14. Material Transfer Balance

All transfers shall maintain:

| Field                | Information |
| -------------------- | ----------- |
| Source Location      |             |
| Destination Location |             |
| Material ID          |             |
| Quantity             |             |
| Date                 |             |
| Responsible Person   |             |

---

# 15. Balance Difference

Formula:

```
Difference =
Expected Quantity - Actual Quantity
```

---

# 16. Investigation Threshold

If balance difference exceeds defined limits:

Required actions:

☐ Verify records

☐ Check equipment condition

☐ Review transfer history

☐ Investigate possible causes

☐ Create deviation report if required

---

# 17. Example Mass Balance Table

| Stage   | Input | Output | Loss | Difference |
| ------- | ----: | -----: | ---: | ---------: |
| Stage 1 |       |        |      |            |
| Stage 2 |       |        |      |            |
| Stage 3 |       |        |      |            |

---

# 18. Data Sources

Mass balance calculations may use:

- Batch Records
- Equipment Logs
- Material Logs
- Solvent Logs
- Inventory Records
- Maintenance Records

---

# 19. Documentation Requirements

All calculations shall include:

- Date
- Responsible person
- Source records
- Units
- Calculation method
- Review status

---

# 20. Related Documents

| Document ID | Title                |
| ----------- | -------------------- |
| APP-003     | Engineering Formulas |
| APP-005     | References           |
| REC-001     | Batch Record         |
| REC-006     | Process Log          |
| REC-009     | Solvent Log          |
| QMS-003     | Deviation Management |

---

# 21. Revision History

| Version | Date | Author | Description     |
| ------- | ---- | ------ | --------------- |
| 1.0     | TBD  | TBD    | Initial Release |

---

# End of Document
