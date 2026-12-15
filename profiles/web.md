# Profile: web app (e.g. Next.js / React / Vite + a backend-as-a-service)

## Gates
- Unit: `{{npm run test:run}}` · Types: `{{npx tsc --noEmit}}` · Lint: `{{npm run lint}}` (0 errors) · Build: `{{npm run build}}` (with production flags)
- Framework checks: {{e.g. Next `npm run insights` after route/layout changes; bundle size}}
- E2E: Playwright on WebKit/iPhone + one desktop project, against a local database with seeded test users; AI/paid calls stubbed.
- Accessibility: WCAG 2.2 AA target; Lighthouse CI on public pages (accessibility < 0.9 fails).

## Device / visual pass
iOS Simulator Safari (iPhone SE, standard, Pro Max, iPad, foldables if supported) + desktop 1280/1440. Screenshot script
that fails on signed-out redirect, 404, white or empty screen. A resized desktop browser is never the final check.

## Mutation
StrykerJS (`npm run mutate -- --mutate <file>`); light = changed files; check module-level constants by hand.

## Caution areas
Cache/SSR privacy (nothing user-specific in a cached shell), session refresh, secrets in client bundles, service-role
clients, webhooks, preview deploys hitting production data, function duration costs.

## Release
Deploy production only from `main`; migrations with the release; day-one function cost check.
