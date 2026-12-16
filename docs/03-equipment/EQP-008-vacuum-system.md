---
document_id: EQP-008
document_type: Equipment Specification
title: Vacuum System
version: 1.0
status: Draft
effective_date: TBD
review_date: TBD

classification: Internal
language: English
---

# EQP-008 Vacuum System

---

# 1. Purpose

This document defines the engineering specification, installation requirements, inspection criteria, maintenance requirements, and performance expectations for the facility vacuum system.

The vacuum system provides reduced-pressure service to process equipment requiring controlled vacuum operation.

---

# 2. Scope

This specification applies to the complete process vacuum infrastructure including:

- Rotary Vane Vacuum Pumps
- Circulating Water Vacuum Pump
- Vacuum Distribution Piping
- Vacuum Gauges
- Isolation Valves
- Vacuum Hoses
- Cold Trap
- Vacuum Connections
- Vent Valves

---

# 3. Supported Equipment

The vacuum system provides service to:

| Equipment ID | Equipment               |
| ------------ | ----------------------- |
| EQ-103       | Rotary Evaporator       |
| EQ-104       | Vacuum Filter           |
| EQ-105       | Vacuum Drying Oven      |
| EQ-106       | Short Path Distillation |

---

# 4. System Architecture

```text

                Facility Vacuum System

                +----------------+
                | Rotary Pump #1 |
                +-------+--------+
                        │
                        │
                 Vacuum Manifold
                        │
      ┌─────────────────┴────────────────┐
      │                                  │
      ▼                                  ▼
Vacuum Oven                      Short Path
      |                                  │
   Cold Trap #1                 Cold Trap #2
      |                                  │

-----------------------------------------------------

                +----------------+
                | SHZ-C Pump     |
                +-------+--------+
                        │
                 Vacuum Manifold
                        │
           ┌────────────┴────────────┐
           ▼                         ▼
    Rotary Evaporator         Vacuum Filter

```

---

# 5. System Components

The vacuum system consists of:

- Rotary Vane Vacuum Pumps
- Circulating Water Vacuum Pump
- Vacuum Manifolds
- Isolation Valves
- Vacuum Gauges
- Vacuum Hoses
- Cold Trap
- Vent Valves
- Hose Connectors
- Equipment Connection Ports

---

# 6. Vacuum Distribution

Each process connection shall include:

- Isolation Valve
- Vacuum Hose
- Vacuum Gauge (where required)
- Mechanical Support
- Identification Label

Cross-connections between independent vacuum circuits shall not be permitted unless specifically approved.

---

# 7. Vacuum Piping

Vacuum piping shall:

- Minimize pressure losses
- Use the shortest practical routing
- Avoid unnecessary elbows
- Be mechanically supported
- Remain accessible for inspection

Dead-end sections shall be avoided.

---

# 8. Vacuum Hoses

Vacuum hoses shall be:

- Vacuum rated
- Chemically compatible
- Resistant to collapse
- Resistant to solvents
- Free from cracks
- Properly secured

Flexible tubing shall not be subjected to excessive bending.

---

# 9. Valves

The vacuum system shall include:

- Isolation Valves
- Vent Valves
- Equipment Shutoff Valves

Valves shall be clearly identified and accessible.

---

# 10. Vacuum Measurement

Vacuum measurement points should be installed:

- At the pump
- At the manifold
- At critical process equipment
- Upstream of the cold trap (where installed)

Vacuum gauges shall be periodically verified.

---

# 11. Cold Trap

Where installed, the cold trap shall:

- Protect vacuum pumps
- Capture condensable vapors
- Remain vertically installed
- Be easy to isolate
- Be easy to drain

The cold trap shall be inspected after each production campaign.

---

# 12. Vacuum Integrity

The vacuum system shall maintain leak-free operation.

Routine verification shall include:

- Valve sealing
- Hose inspection
- Clamp inspection
- Joint inspection
- Gauge response
- Leak testing

Loss of vacuum integrity shall require corrective maintenance.

---

# 13. Engineering Acceptance Criteria

Following installation or maintenance, the vacuum system shall demonstrate:

| Test                   | Acceptance Criteria        |
| ---------------------- | -------------------------- |
| Leak Test              | No detectable leakage      |
| Isolation Valve Test   | Full shutoff               |
| Vacuum Gauge Response  | Stable indication          |
| Hose Integrity         | No collapse or deformation |
| Cold Trap Installation | Leak free                  |
| Pump Connections       | Secure                     |

Acceptance testing shall be documented.

---

# 14. Safety Requirements

The vacuum system shall provide:

- Controlled venting
- Vacuum isolation
- Mechanical support for glassware
- Clearly identified valves
- Grounded electrical equipment

Vacuum shall never be released abruptly into glass process equipment.

---

# 15. Inspection Requirements

Routine inspections shall verify:

- Pump condition
- Hose condition
- Valve operation
- Gauge condition
- Clamp integrity
- Cold trap condition
- Mechanical supports
- Identification labels

Inspection findings shall be documented.

---

# 16. Preventive Maintenance

Routine maintenance shall include:

- Vacuum hose replacement as required
- Valve inspection
- Vacuum gauge verification
- Leak testing
- Clamp inspection
- Cold trap cleaning
- Connection tightening
- Manifold inspection

Maintenance intervals shall follow the Preventive Maintenance Program.

---

# 17. Typical Failure Modes

| Failure                | Possible Cause          |
| ---------------------- | ----------------------- |
| Poor Vacuum            | System Leak             |
| Slow Evacuation        | Restricted Line         |
| Vacuum Instability     | Loose Connection        |
| Pump Oil Contamination | Vapor Carryover         |
| Hose Collapse          | Incorrect Hose Material |
| Vacuum Loss            | Valve Failure           |

The system shall not be returned to production until vacuum integrity has been restored.

---

# 18. Records

Maintain:

- Vacuum System Inspection Log
- Leak Test Records
- Maintenance Records
- Hose Replacement Records
- Vacuum Gauge Verification Records
- Pump Service Records

---

# 19. Related Documents

| Document ID | Title                          |
| ----------- | ------------------------------ |
| EQP-007     | Short Path Distillation System |
| EQP-009     | Circulating Water Vacuum Pump  |
| SOP-011     | Vacuum Check                   |
| SOP-015     | Equipment Cleaning             |
| MNT-001     | Preventive Maintenance         |

---

# 20. Revision History

| Version | Date | Author | Description     |
| ------- | ---- | ------ | --------------- |
| 1.0     | TBD  | TBD    | Initial Release |

---

# End of Document
