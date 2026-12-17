# PMS HRM — HR and Payroll Software

PMS HRM is a polished, responsive HR operations product demo for Northstar Labs, a fictional company. It is designed for a management presentation and includes a populated 50-person directory, animated charts, and interactive HR workflows.

## Demo experience

- Executive overview with team, payroll, attendance, department, and approval snapshots.
- Searchable people directory with list and card views, profile details, add/edit/delete, CSV export, and generated employee IDs.
- Attendance status updates; leave requests, balances, request review, and calendar.
- Illustrative salary calculator, payroll history and salary structures.
- Department overview, recruitment pipeline, performance snapshot, analytics reports, and workspace settings.
- Responsive sidebar, light/dark theme, micro-interactions, notifications, and device-local persistence.

**This repository currently contains a frontend demo, not a production HR system.** The demo uses fictional sample data and browser `localStorage`; it has no connected API, MySQL database, production authentication, or server-side role permissions. The demo role selector changes the displayed role only and is not an access control mechanism. Do not enter real employee or payroll data. Salary/tax figures are illustrative and not legally verified.

## Run locally

Requirements: Node.js 22+ and npm.

```bash
npm install
npm run dev
```

Vite prints the local address. The demo data is created on first load and changes are kept in that browser. To reset to the fictional seed data, clear site storage for the local address.

## Production build

```bash
npm run build
npm run preview
```

The static production files are written to `dist/`.

## GitHub Pages

The included Actions workflow builds the frontend and deploys `dist` on pushes to `main`. Set **Settings → Pages → Build and deployment → GitHub Actions**. The Vite base path is derived from GitHub Actions' repository name so this project can be deployed under its GitHub Pages path. GitHub Pages serves the frontend only; it cannot host the Python API or MySQL database.

## Backend and database direction

For production, deploy a Python FastAPI service to a managed application host and MySQL 8 to a managed database provider. Keep the database private, enable TLS, use a restricted database account, set `DATABASE_URL` and allowed frontend origins in the backend host's secret configuration, and connect the frontend through a server-side API URL. Never put credentials in Vite variables or browser code. `database/schema.sql` is the initial relational schema. `.env.example` documents the local backend configuration shape; no backend is wired into this demo yet.

Before real use, implement and review server-side authentication, password hashing or an identity provider, session/token handling, tenant isolation, role/permission checks, audit logging, input validation, CSRF/CORS protections, backup/retention policy, and payroll rules reviewed for the applicable jurisdiction. Do not use the illustrative payroll calculator for actual salary processing.

## Data and privacy

Names, roles, salaries, and requests are fictional. Profile photos are served by `i.pravatar.cc` in this demo. UI choices and demo records are stored in browser local storage and are not encrypted or shared between devices. Avoid entering confidential information.

## Stack

React, TypeScript, Vite, Framer Motion, Recharts, Lucide, and custom responsive CSS. The selected deployment target is GitHub Pages for this static demo frontend; a backend would need separate hosting.

