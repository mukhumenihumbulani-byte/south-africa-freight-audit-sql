# South Africa Freight Billing & Volumetric Weight Audit (PostgreSQL & Excel)

**Case Study:** Gauteng Electrical & Industrial Distributor (Simulated 50-Shipment Spot Audit)  
**Tools Used:** PostgreSQL 18 (pgAdmin 4), Microsoft Excel (`INDEX/MATCH`, Pivot Tables), Power BI

---

## Executive Summary & Financial Impact
An end-to-end carrier billing reconciliation was conducted across **50 domestic road freight shipments (R28,071 total invoiced spend)** spanning five South African commercial corridors (Cape Town, Durban, Johannesburg, Richards Bay, and Pietermaritzburg).

By cross-checking carrier invoices against an independent contractual rate card and auditing invoice line-item arithmetic in **PostgreSQL 18**, the model isolated **R1,591 in recoverable overbilling (5.67% of total freight spend)** across **12 disputed invoices**:

* **Contract Base-Rate Overcharges:** **R880** (carriers billing higher weight brackets than contracted)
* **Unexplained Invoice Total Padding:** **R711** (final invoice totals exceeding line-item sums)
* **Volumetric Weight Exposure:** **84% of shipments (42/50)** were billed on dimensional/volumetric weight rather than physical scale weight—highlighting an immediate packaging optimization opportunity for Procurement and Warehouse Operations.

---

## SQL Audit Queries & Live PostgreSQL Output

### 1. Executive Route Reconciliation (`PostgreSQL_Route_Audit.png`)
Aggregates total freight spend, invoice padding, and claimable rate breaches by destination corridor (`GROUP BY`, `SUM`, `ORDER BY`).

![PostgreSQL Route Audit](PostgreSQL_Route_Audit.png)

### 2. Granular Invoice Dispute Exception Report (`PostgreSQL_Invoice_Exceptions.png`)
Filters out clean waybills (`WHERE pad_discrepancy > 0 OR claimable_overcharge > 0`) to isolate the exact 12 disputed invoices and waybills for Finance recovery.

![PostgreSQL Invoice Exceptions](PostgreSQL_Invoice_Exceptions.png)

### 3. Fuel Surcharge & Dimensional Weight Compliance (`PostgreSQL_Volumetric_Fuel_Audit.png`)
Audits effective fuel levy percentages (`15.0%` contracted benchmark) and classifies shipments billed on volumetric vs. physical weight using `CASE WHEN`.

![PostgreSQL Volumetric & Fuel Audit](PostgreSQL_Volumetric_Fuel_Audit.png)

---

## Repository Contents
* `freight_audit_queries.sql` — Complete PostgreSQL 18 schema creation, CSV ingestion, and audit query script.
* `freight_audit_utf8.csv` — Cleaned 50-row freight audit dataset.
