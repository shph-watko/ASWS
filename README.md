# ASWS — AI Smart Waste Sorting

เว็บไซต์ช่วยตรวจจับและคัดแยกขยะด้วย AI สำหรับผู้ใช้งานในประเทศไทย

## Production URLs
- Website: https://asws.mywebapp.website/
- Superadmin dashboard: https://asws.mywebapp.website/dashboard

## Infrastructure
- GitHub: `shph-watko/ASWS`
- Cloudflare Worker: `asws`
- Cloudflare D1: `asws-db`
- D1 binding: `DB`
- Workers AI binding: `AI`
- Vision model: `@cf/meta/llama-3.2-11b-vision-instruct`

## Current features
- No public account or login; browser receives a random device ID in localStorage.
- Camera capture and image upload.
- AI classification into organic, recyclable, hazardous, and general waste.
- Thai disposal guidance, bin color, confidence score, and browser speech synthesis.
- Scan history, EXP, levels, and claimable missions.
- Superadmin dashboard with overview, scan records, mission management, waste-item reference management, and knowledge article management.
- Admin authentication uses an HttpOnly, Secure, SameSite cookie and a Cloudflare Worker secret.

## Secrets
Set `ASWS_ADMIN_PASSWORD` as a Cloudflare Worker secret. Never put the dashboard password in source code, frontend JavaScript, or GitHub.

## Database
Run `schema.sql` against the `asws-db` D1 database. Production currently includes the required tables and initial sample missions, waste reference items, and knowledge articles.

## AI model first-use requirement
Cloudflare's `@cf/meta/llama-3.2-11b-vision-instruct` model requires accepting Meta's license and acceptable-use policy before first inference. The first scan may return a setup message until that is completed in the Cloudflare AI interface.

## Safety
AI image classification is advisory, not a guarantee. Hazardous waste must be checked against product labels and local collection guidance. Visual appearance alone may not identify chemical contents or contamination.
