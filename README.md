# NHS Trust Relational Database — CPU4

**Student ID:** G1410936
**Module:** Introduction to Database (CPU4:103)
**Institution:** Global Banking School / Bath Spa University

## Overview
This repository contains the SQL scripts for a relational database
system designed for an NHS Trust, replacing an unnormalised flat-file
dataset with a fully normalised (3NF) MySQL database.

## Contents
- `G1410936.sql` — full SQL script including:
  - DDL: database and table creation with primary and foreign keys
  - DML: sample data population (10+ records per table)
  - Advanced queries: aggregate functions, joins, a stored procedure,
    and a trigger
  - Security: role-based access control and SHA-256 password hashing

## Database Structure
Six tables: PATIENT, DOCTOR, CLINIC, APPOINTMENT, MEDICATION, and
PRESCRIPTION (a junction table resolving the many-to-many relationship
between appointments and medications).
