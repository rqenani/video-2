# FIX1 — Railway crash fix
- Heq TypeScript `as any` brenda `page.evaluate` (ishte syntax error në Node v20).
- Shton `CAPTURE_JPEG` për të ulur disk‑un dhe RAM‑in gjatë renderimit (më i lehtë për Railway).

## Deploy (Railway)
1) Ngarko këtë ZIP në repo → lidh në Railway.
2) Opsionale: te Variables shto `CAPTURE_JPEG=1` (dhe `JPEG_QUALITY=90`).

Test:
- `/ping` → ok:true
- POST `/convert` me HTML ose URL → shkarkohet `ad.mp4`.
