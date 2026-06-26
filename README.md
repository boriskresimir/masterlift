# Bucket & Procedure Management System

## Overview

The Bucket & Procedure Management System is a Java Swing-based desktop application designed to manage organizational procedures through categorized buckets. The system allows users to create and manage buckets, assign procedures to buckets, track revision changes through audit records, and manage supporting document attachments.

The application uses a relational database for data storage and provides an intuitive graphical user interface (GUI) for end users.

---

## Features

### Bucket Management

* Create new buckets
* Edit existing buckets
* Delete buckets
* View bucket information
* Associate procedures with buckets

### Procedure Management

* View available procedures
* Assign procedures to buckets
* Retrieve procedure numbers from the database
* Display procedures associated with selected buckets

### Audit Tracking

* Record procedure revision changes
* Store previous and new revision numbers
* Maintain change history
* Generate audit reports

### Attachment Management

* Upload supporting documents
* Track attached files
* Display attachment count
* Manage procedure-related documentation

### Database Integration

* JDBC-based database connectivity
* CRUD operations for buckets and procedures
* Relationship management between buckets and procedures
* Audit record storage and retrieval

---

## Technology Stack

| Component             | Technology                                     |
| --------------------- | ---------------------------------------------- |
| Programming Language  | Java                                           |
| UI Framework          | Java Swing                                     |
| Database Connectivity | JDBC                                           |
| Database              | SQL Database (MySQL / SQL Server / PostgreSQL) |
| Architecture          | Desktop Application                            |

---

## Project Structure

text
src/
│
├── helpers/
│   ├── AreaModel.java
│   ├── AttachmentPanel.java
│   ├── AuditRecord.java
│   ├── BucketModel.java
│   └── BucketProcedureGUI.java
│
└── DatabaseHelper.java


---

## Main Components

### AreaModel

Responsible for area-related data models and future expansion of area management functionality.

### AttachmentPanel

Provides attachment upload functionality.

Features:

* File selection using JFileChooser
* Multiple attachment support
* Dynamic attachment count display

### AuditRecord

Handles procedure revision history.

Responsibilities:

* Store audit information
* Retrieve audit reports
* Maintain change tracking records

### BucketModel

Core business logic for bucket management.

Capabilities:

* Create buckets
* Update bucket information
* Delete buckets
* Retrieve bucket data
* Associate procedures with buckets

### BucketProcedureGUI

Graphical interface for viewing bucket and procedure relationships.

Features:

* Bucket selection dropdown
* Procedure listing panel
* Dynamic procedure updates

---

## Database Design

### Buckets Table

| Column      | Description        |
| ----------- | ------------------ |
| bucket_id   | Primary Key        |
| name        | Bucket Name        |
| description | Bucket Description |

### Procedures Table

| Column           | Description             |
| ---------------- | ----------------------- |
| procedure_id     | Primary Key             |
| procedure_number | Unique Procedure Number |
| name             | Procedure Name          |

### Bucket_Procedures Table

| Column       | Description         |
| ------------ | ------------------- |
| bucket_id    | Bucket Reference    |
| procedure_id | Procedure Reference |

### ProcedureAudit Table

| Column         | Description          |
| -------------- | -------------------- |
| audit_id       | Audit Record ID      |
| procedure_id   | Procedure Reference  |
| old_rev_number | Previous Revision    |
| new_rev_number | New Revision         |
| change_date    | Revision Change Date |

---

## Installation

### Prerequisites

* Java JDK 8 or later
* IDE (IntelliJ IDEA, Eclipse, NetBeans)
* SQL Database
* JDBC Driver

## Screenshots

### Dashboard / Main Screen


<img width="1806" height="752" alt="image" src="https://github.com/user-attachments/assets/e5dd8f1d-4bde-491e-9997-02b39e3ec72e" />

---

### User Management Screen


> <img width="1885" height="984" alt="image" src="https://github.com/user-attachments/assets/0147e0e4-f16c-493c-a1a4-1c371ed6e754" />

### Training management Screen
<img width="1790" height="745" alt="image" src="https://github.com/user-attachments/assets/1286c6f1-5ce9-4f14-a614-d687c10ac663" />

### Bucket management Screen


> <img width="1871" height="773" alt="image" src="https://github.com/user-attachments/assets/78e63cca-7190-4dfc-b9a2-c478f1893186" />

### Site management Screen

> <img width="1822" height="791" alt="image" src="https://github.com/user-attachments/assets/3e98cbd7-8d2c-4690-b9a5-49afe8b58f47" />

### Audit Report Screen

<img width="1853" height="855" alt="image" src="https://github.com/user-attachments/assets/4d789c6d-ef92-4853-89bc-8561c8107ec4" />

## Workflow

text
Create Bucket
      │
      ▼
Assign Procedures
      │
      ▼
Upload Attachments
      │
      ▼
Manage Revisions
      │
      ▼
Track Audit History


---

## Future Enhancements

* User authentication and authorization
* Role-based access control
* Procedure approval workflow
* Email notifications
* Export reports to PDF/Excel
* Advanced search and filtering
* Dashboard analytics
* Cloud document storage

---

## Error Handling

The application includes handling for:

* Database connection failures
* Invalid bucket selections
* Missing procedures
* File upload errors
* SQL exceptions

---

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to your branch
5. Create a Pull Request

---

## Author

*Boris*

Computer Science
Java Developer | Software Engineer

---

## Version History

### Version 1.0

* Bucket management
* Procedure assignment
* Attachment support
* Audit tracking
* Database integration
