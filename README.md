# HomeoCare Pro — Offline Classical Homeopathic Clinic Management Suite

A 100% offline, production-grade desktop application built for Homeopathic Doctors, Receptionists, and In-House Dispensaries using **Tauri v2 (Rust + React/TypeScript + Tailwind CSS + Embedded SQLite)**.

## Features Implemented
- **Role-Based Offline Security:** PIN login for `Doctor (1234)`, `Reception (1111)`, and `Dispensary (2222)` (changeable in Settings).
- **Dashboard & OPD Queue:** Live token queue (`Waiting → In Consultation → Dispensing → Completed`), daily appointments, low-stock alerts, and revenue overview.
- **Classical Homeopathic Case-Taking (EMR):**
  - Quick **Acute Mode** & full **Chronic Constitutional Mode** + **Follow-Up Mode** (*Hering's Law* & Kent's 2nd Prescription decisions).
  - Complete Symptom structure (Location, Sensation, `< Aggravation`, `> Amelioration`, Concomitants).
  - Physical Generals (Thermal state, Thirst, Desires/Aversions, Eliminations, Sleep/Dreams), Mental Generals, Past/Suppression/Family History, and Miasmatic tagging (*Psora, Sycosis, Syphilis, Tubercular*).
  - Skin lesion photo / lab report attachments with side-by-side Before/After comparison.
- **Offline Repertory & Materia Medica Engine (`data/knowledge.db`):**
  - **74,662 rubrics** across **41 chapters** and **735,443 rubric-remedy grade mappings** (*Repertorium Publicum* / Kent-derived via OOREP).
  - **2,566 remedies** and **725 Boericke Materia Medica** entries (with sections, potencies, and relationships).
  - Instant FTS5 search (`< 5 ms`), symptom weights (`1–4`), Eliminating rubric filter, Small-Remedy boost, and side-by-side Remedy Comparison.
- **Bilingual Prescription (Rx) & Printing:**
  - Potency scales (`C, X, M, LM, Ø/Q, Placebo`), Vehicles (`Globules #30/#20`, `Sac Lac`, `Distilled Water`, `Drops`), English + বাংলা dosage & dietary regimen presets.
  - Optional remedy-name masking on Patient Copy + full Dispensary Slip printing.
- **In-House Dispensary & Billing:**
  - Pending dispense queue with automatic stock deduction & movement audit log.
  - Invoices, partial/due payments (`Cash`, `bKash`, `Nagad`, `Card`), printable receipts, and 30-day revenue/remedy analytics.
- **Portable Linux ↔ Windows Backups:**
  - 1-click hot SQLite + attachments `.zip` backup export & restore.

## Running on CachyOS (Linux)
```bash
# Development mode (hot reload)
npm run tauri dev

# Or run the compiled native release binary directly:
./src-tauri/target/release/homeocare-pro
```

## Building for Windows Later
1. Copy this project folder to a Windows 10/11 PC with Node.js, Rust, and WebView2 (pre-installed on Windows 10/11), or push to GitHub using the included `.github/workflows/build.yml`.
2. Run `npm ci && npm run tauri build` on Windows to generate `.msi` and `.exe` installers.
3. Use **Settings & Backup → Create Backup ZIP Now** on Linux, then **Restore from ZIP** on Windows to transfer all patients, cases, photos, stock, and bills seamlessly.
