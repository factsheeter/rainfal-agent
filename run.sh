# 🌧️ Rainfall Data Agent v2
## Domakonda & Bibipet Mandals — Kamareddy District

---

## What This Does

1. **Enter** Manual + Automatic rainfall for both mandals
2. **Auto-calculates** Integrated Rainfall = (Manual + Automatic) ÷ 2, rounded to 1 decimal
3. **Generates 3 WhatsApp messages** ready to copy/send:
   - KMR Division Group
   - Domakonda Mandal Group
   - Bibipet Mandal Group
4. **Saves to Excel** — Separate files for each mandal, one sheet per month

---

## Setup (One-Time)

### Requirements
- Python 3.8 or later → https://python.org/downloads
- No API key needed — no AI cost!

### Installation

**Windows:**
1. Extract `rainfall_agent_v2` folder anywhere
2. Double-click `run_windows.bat`
3. Open browser → http://localhost:5050

**Mac/Linux:**
```bash
cd rainfall_agent_v2
chmod +x run.sh
./run.sh
```
Then open → http://localhost:5050

---

## Daily Workflow (8:30 AM)

1. Double-click `run_windows.bat` (or `./run.sh`)
2. Open http://localhost:5050 in browser
3. Confirm today's date (auto-filled)
4. Enter:
   - Domakonda Manual Gauge reading
   - Domakonda Automatic Station reading
   - Bibipet Manual Gauge reading
   - Bibipet Automatic Station reading
5. Click **"Calculate & Generate WhatsApp Messages"**
6. You'll see:
   - Calculated integrated values
   - 3 ready WhatsApp messages
7. Click **"Open WhatsApp"** or **"Copy"** for each group

---

## WhatsApp Messages Format

### 1. KMR Division Group
```
Good morning Sir.
Date: DD-MM-YYYY
Today's Rainfall at
Domakonda: X mm
Bibipet: X mm
```

### 2. Domakonda Mandal Group
```
Good morning Sir.
Date: DD-MM-YYYY
Today Rainfall:
Manual: X mm
Integrated: X mm
Cumulative Rainfall: X mm
```

### 3. Bibipet Mandal Group
```
Good morning Sir.
Date: DD-MM-YYYY
Today Rainfall:
Manual: X mm
Integrated: X mm
Cumulative Rainfall: X mm
```

---

## Excel Files

| File | Location | Sheets |
|------|----------|--------|
| Domakonda_Rainfall.xlsx | data/ | One per month (e.g., "April 2026") |
| Bibipet_Rainfall.xlsx | data/ | One per month (e.g., "April 2026") |

**Columns:** Date | Manual (mm) | Automatic (mm) | Integrated (mm) | Cumulative (mm)

Download anytime from the app via the ⬇️ buttons.

---

## Cumulative Rainfall Logic
- Cumulative shown in the message = **previous day's cumulative**
- Today's cumulative is stored internally = yesterday's cumulative + today's integrated
- This resets to 0 automatically when starting a new season/year if no previous data exists

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| Port 5050 in use | Change `port=5050` in app.py to 5051 |
| Python not found | Install from python.org, check "Add to PATH" |
| Data not saving | Make sure `data/` folder exists (auto-created) |
