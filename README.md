# 🗄️ PostgreSQL Production-Simulated DBA Project

## E-Commerce Database Architecture & Administration

---

## 📌 Project Overview

This project simulates a **production-grade PostgreSQL database environment** for an e-commerce platform. It demonstrates real-world **Database Administrator (DBA)** responsibilities including schema design, performance optimization, indexing strategy, procedural logic, security management, monitoring, and disaster recovery.

The objective was to build and manage a system that mirrors enterprise-level database operations.

---

## 🏗️ System Architecture

### 🛠️ Environment

- PostgreSQL 15
- pgAdmin
- Windows OS
- PL/pgSQL

### 🗂️ Database Structure

**Database Name:** `ecommerce_db`  
**Schema Name:** `ecommerce`

### 📊 Core Tables

- `users`
- `products`
- `orders`
- `order_items`
- `audit_logs`

The schema-based design ensures modularity, scalability, and logical separation of objects.

---

## 📈 Data Simulation

To replicate production workload, synthetic data was generated using PostgreSQL’s `generate_series()`.

### Dataset Size

- 👤 5,000 Users
- 🛒 20,000 Orders
- 📦 50,000 Order Items

This volume enabled realistic performance testing and execution plan analysis.

---

## 🧱 Schema Design & Data Modeling

- Implemented normalized relational design (3NF)
- Defined Primary & Foreign Keys
- Applied NOT NULL & CHECK constraints
- Enforced referential integrity

The design ensures transactional consistency and efficient JOIN operations.

---

## ⚡ Indexing Strategy

To optimize query performance, the following indexes were implemented:

- Single-column indexes
- Composite indexes (e.g., `(user_id, order_date)`)
- Partial indexes
- Foreign key indexes

### 🔍 Performance Validation

Query performance was analyzed using:

```sql
EXPLAIN ANALYZE
```

Scan types compared:

- Sequential Scan
- Index Scan
- Bitmap Heap Scan

This demonstrates PostgreSQL’s cost-based query planner behavior.

---

## 🔧 Stored Procedures & Functions

Developed PL/pgSQL functions for:

- Order placement logic
- Revenue calculation
- Customer activity summary

### Benefits

- Encapsulated business logic at DB layer
- Reduced application dependency
- Improved maintainability

---

## 📝 Trigger-Based Audit Logging

Implemented triggers for:

- INSERT
- UPDATE
- DELETE

All changes are logged into `audit_logs` capturing:

- Operation type
- Timestamp
- Database user
- Modified data

This simulates enterprise-level auditing and compliance mechanisms.

---

## 🔐 Role-Based Access Control (RBAC)

Configured multiple roles:

| Role        | Access Level    |
|------------|-----------------|
| Admin      | Full privileges |
| Analyst    | Read-only       |
| Application| Restricted DML  |

Privileges managed using:

```sql
GRANT
REVOKE
```

Ensures secure access segmentation similar to production systems.

---

## 📊 Performance Monitoring

Utilized PostgreSQL system views:

- `pg_stat_activity`
- `pg_stat_user_tables`
- `pg_stat_user_indexes`

Monitored:

- Active queries
- Table scans
- Index usage
- Dead tuples

Performed basic configuration tuning for performance stability.

---

## 💾 Backup & Disaster Recovery

Logical backup performed using:

```bash
pg_dump
```

### 🔁 Disaster Simulation

- Dropped database
- Restored from dump file
- Validated data integrity and object restoration

Demonstrates practical recovery planning.

---

## 🧠 Core Concepts Demonstrated

- Query Optimization
- Execution Plan Analysis
- Cost-Based Query Planning
- Index vs Sequential Scan
- Role-Based Security
- Transaction Management
- Backup & Restore
- Production-Style DBA Administration

---

## 🎯 Business Impact

If deployed in production, this system would:

- Support high-volume transactional workloads
- Maintain secure multi-role access
- Ensure compliance via audit logging
- Deliver optimized query performance
- Provide reliable disaster recovery mechanisms

---

## 🚀 Skills Demonstrated

- PostgreSQL Administration
- Performance Tuning
- Index Optimization
- PL/pgSQL Development
- Database Security
- Monitoring & Diagnostics
- Backup & Recovery Strategy

---

## 📌 Conclusion

This project showcases end-to-end PostgreSQL DBA capabilities in a production-simulated environment, reflecting real-world database administration practices.
