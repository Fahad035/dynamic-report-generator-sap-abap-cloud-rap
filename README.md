# Dynamic Report Generator and Execution Tracking System using SAP ABAP Cloud RAP

## Project Overview

The **Dynamic Report Generator and Execution Tracking System** is a cloud-native SAP application developed using **SAP ABAP Cloud**, **ABAP RESTful Application Programming Model (RAP)**, **CDS View Entities**, **OData V4 Services**, and **SAP Fiori Elements**.

The application enables users to manage report configurations, execute reports based on predefined definitions, and maintain execution history for auditing and monitoring purposes.

This project demonstrates modern SAP development practices using SAP BTP ABAP Environment and follows SAP Clean Core principles.

---

## Problem Statement

In many organizations, reporting solutions are developed as static ABAP programs. Whenever a new report requirement arises, developers need to create or modify existing programs.

This approach leads to:

* Increased development effort
* Reduced flexibility
* Difficult maintenance
* Lack of centralized report management

The Dynamic Report Generator solves this problem by providing a configurable reporting framework where report definitions are maintained separately from report execution logic.

---

## Project Objectives

* Develop a cloud-ready reporting application using SAP ABAP Cloud RAP.
* Manage report definitions through RAP Business Objects.
* Generate reports using configurable report metadata.
* Track report execution history.
* Expose business objects using OData V4 services.
* Provide a responsive SAP Fiori Elements user interface.
* Follow SAP Clean Core and ABAP Cloud development guidelines.

---

## Technology Stack

| Component        | Technology                                       |
| ---------------- | ------------------------------------------------ |
| Platform         | SAP BTP ABAP Environment                         |
| Framework        | ABAP RESTful Application Programming Model (RAP) |
| Language         | ABAP Cloud                                       |
| Data Modeling    | CDS View Entity                                  |
| Service Layer    | OData V4                                         |
| UI               | SAP Fiori Elements                               |
| Development Tool | Eclipse ADT                                      |
| Database         | SAP HANA Cloud                                   |

---

## Project Architecture

```text
User
↓
SAP Fiori Elements Application
↓
OData V4 Service
↓
Service Binding (ZUI_DYN_RPT_BIND)
↓
Service Definition (ZUI_DYN_RPT)
↓
RAP Business Objects
↓
CDS View Entities
↓
ABAP Classes
↓
Database Tables
```

---

## Database Tables

### ZDYN_RPT_REQ

Stores report configuration details.

Fields:

* Request ID
* Report Name
* Table Name
* Selected Fields
* Created By
* Created On
* Status

### ZDYN_RPT_LOG

Stores report execution history.

Fields:

* Log ID
* Request ID
* Report Name
* Executed By
* Execution Date
* Execution Status

---

## RAP Artifacts

### CDS View Entities

* ZI_DYN_RPT_REQ
* ZI_DYN_RPT_LOG

### Behavior Definitions

* ZI_DYN_RPT_REQ Behavior
* ZI_DYN_RPT_LOG Behavior

### Behavior Pools

* ZBP_I_DYN_RPT_REQ
* ZBP_I_DYN_RPT_LOG

### Service Layer

#### Service Definition

```text
ZUI_DYN_RPT
```

#### Service Binding

```text
ZUI_DYN_RPT_BIND
```

Binding Type:

```text
OData V4 - UI
```

---

## ABAP Classes

### ZCL_INSERT_DYN_DATA

Purpose:

* Insert sample report definitions
* Populate report request table
* Initialize test data

### ZCL_DYNAMIC_REPORT

Purpose:

* Read report configurations
* Generate report output
* Create execution logs
* Maintain execution history

---

## Key Features

### Report Configuration Management

Users can maintain report definitions using RAP-managed business objects.

### Dynamic Report Processing

Report execution is based on configurable report metadata.

### Execution Tracking

Every report execution is automatically recorded.

### Search Functionality

Users can search reports using report names.

### SAP Fiori Interface

Modern responsive UI generated using Fiori Elements.

### OData V4 Services

Business objects are exposed through REST-based services.

### Audit Trail

Execution logs provide complete traceability.

---

## Sample Report Requests

| Request ID | Report Name             |
| ---------- | ----------------------- |
| REQ001     | Airline Master Report   |
| REQ002     | Flight Route Report     |
| REQ003     | Flight Price Report     |
| REQ004     | Booking Report          |
| REQ005     | Customer Report         |
| REQ006     | Business Partner Report |
| REQ007     | Sales Order Report      |
| REQ008     | Product Report          |

---

## Project Structure

```text
ZDYN_REPORT_GEN
│
├── Database Tables
│   ├── ZDYN_RPT_REQ
│   └── ZDYN_RPT_LOG
│
├── CDS View Entities
│   ├── ZI_DYN_RPT_REQ
│   └── ZI_DYN_RPT_LOG
│
├── RAP Layer
│   ├── Behavior Definitions
│   ├── Behavior Pools
│   ├── Service Definition
│   └── Service Binding
│
├── ABAP Classes
│   ├── ZCL_INSERT_DYN_DATA
│   └── ZCL_DYNAMIC_REPORT
│
└── SAP Fiori Elements UI
```

---

## Screenshots

Add screenshots in the Screenshots folder:

* Database Tables
* CDS Views
* Behavior Definitions
* Service Binding
* Fiori Preview
* Report Execution Log

---

## Future Enhancements

* Dynamic Field Selection
* Advanced Filtering
* Export to Excel and PDF
* Email Integration
* Scheduled Report Execution
* Workflow Approvals
* SAP Analytics Cloud Integration
* Machine Learning-Based Reporting Insights

---

## Learning Outcomes

This project provided practical experience with:

* SAP ABAP Cloud Development
* RAP Architecture
* CDS View Entities
* OData V4 Services
* SAP Fiori Elements
* SAP BTP ABAP Environment
* Object-Oriented ABAP
* Clean Core Development

---

## Conclusion

The Dynamic Report Generator and Execution Tracking System successfully demonstrates the implementation of a cloud-ready enterprise application using SAP ABAP Cloud RAP. The project integrates RAP Business Objects, CDS Views, OData Services, Fiori Elements, and Object-Oriented ABAP to provide a scalable and maintainable reporting solution. It serves as a strong foundation for future enhancements and showcases modern SAP development practices aligned with SAP BTP and Clean Core principles.

---

## Author

**Md Fahad**

SAP Educate to Employ (E2E)

Software Development Track

SAP BTP ABAP Cloud Developer
