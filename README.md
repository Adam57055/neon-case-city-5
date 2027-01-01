# Neon Case City V3 — Technology Operations Platform

A futuristic, spatial operations interface for exploring fictional client environments and technology workstreams. This is a portfolio/demo application, not a production security operations product.

## V2 experience
- Three.js 3D city with orbit rotation, zoom, district selection and floating case markers.
- Eight technology districts and a searchable client/case directory.
- Client drill-down with case overview, editable status/priority, activity history and case-specific conceptual visualizations.
- Operational insights and workload views.
- Responsive layout and Roboto Mono typography.
- Express API with local demo data fallback.
- Optional Supabase/PostgreSQL persistence for case records and activity history.

## Run locally
Requires Node.js 20+.

```bash
npm install
npm run dev
```

Open http://localhost:5173. The API runs at http://localhost:4000.

## Supabase integration
1. Create a Supabase project.
2. Open the SQL Editor and run `supabase-schema.sql`.
3. Copy `.env.example` to `.env` and set `SUPABASE_URL` and `SUPABASE_SERVICE_ROLE_KEY`.
4. Restart the server. The API will use Supabase when credentials are present; otherwise it stays in local demo mode.

**Security:** The service-role key is server-only. Never put it in a `VITE_` variable or commit `.env`. Before using real customer data, add authentication, authorization, audit review, tenant isolation and appropriate privacy/security controls.

## Data and visualization notes
The bundled 100 client records are fictional. All threat maps, infrastructure topologies, access relationships, charts, risk matrices and recovery timelines are conceptual mock visualizations with synthetic values; they are not live telemetry or actual customer security findings. Connect approved, authenticated data sources before presenting these views as measured operational state.


## V3 metropolitan city update

The spatial interface now uses a larger procedural cyberpunk metropolis, eight expanded district hubs, a dense skyline, arterial roads, animated case markers, and hover cards. Active cases (any status other than Resolved) are labeled LIVE; resolved cases are labeled ARCHIVED. The included seed records are fictional demo records. Replace them with authorized client records in Supabase or the server seed file for real operational data.


## NEXUS cyberpunk map replacement

The main City view now embeds the supplied `client/public/nexus-city-map.html` design. It includes its own full-screen Three.js skyline, wet neon streets, distinct client towers, hover tooltips, camera orbit/zoom/pan, client directory, priority filters, and case inspection drawer. The React app sends its current case records into the map through a `postMessage` bridge; up to 10 client towers are populated from the current app records. The map's own demo content remains a fallback when no records are sent.


## Case-specific city drill-down (v3.2)

Selecting a client tower now performs a closer cinematic camera move and opens a case dossier containing the record's actual case number, priority, status, industry, assigned engineer, case type, city, delivery team, opened date, age, engagement value, technical summary, next recommended action, milestones, and activity history. The map currently has ten physical client towers, so it maps the first ten case records returned by the API; the full client directory and case workspace continue to expose the complete record set. Fields not present in a record are labelled as not specified rather than invented. Activity is shown as empty when no events have been logged.


## Demo mode

The application runs in demo mode by default. It uses the bundled fictional client records for the 3D map, client directory, districts, case details, and analytics. Case edits made in the browser are temporary and reset when the page reloads. To intentionally enable the optional Supabase connection, set `DEMO_MODE=false` alongside the Supabase credentials. Never use demo records as real operational telemetry.
