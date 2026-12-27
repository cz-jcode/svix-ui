# Changelog

All notable changes to this project will be documented in this file.

## [1.0.7] - 2026-12-27

### Added
- Dependency licenses workflow (npm equivalent of llama-trunk's go-licenses check): fails CI on disallowed licenses in production dependencies, with SPDX AND/OR expression support.
- Dependency licenses badge in README.

## [1.0.6] - 2026-12-27

### Security
- `react-router-dom` 7.14.0 → 7.18.8 (resolves open react-router advisories affecting shipped runtime code).
- Overrides raised: `hono` `>=4.13.26` (resolved 5.0.6), `postcss` `>=8.5.23` (resolved 8.5.35). Dependabot alerts reduced from 119 to 68; the remainder are build-time-only tooling with no compatible upgrade path.

### Added
- CI: TypeScript typecheck (`tsc --noEmit`), Trivy container image scan (blocking on fixable CRITICAL), informational npm audit.
- Codacy grade badge in README.

## [1.0.5] - 2026-12-27

### Dependency upgrades (Dependabot)
- `lucide-react` 1.8.0 → 1.96.0
- `tailwind-merge` 3.5.0 → 3.7.3
- `tailwindcss` 4.2.2 → 4.3.5
- `globals` 17.5.0 → 17.15.1
- `@types/node` 25.6.0 → 26.6.12
- Docker build stage: `node:20-alpine` → `node:26-alpine` (CI Node version aligned to 26)
- GitHub Actions: `actions/checkout` 6 → 7, `actions/setup-node` 6 → 7

## [1.0.4] - 2026-12-27

### Security
- Added hardened nginx configuration: security headers (CSP, `X-Frame-Options`, `X-Content-Type-Options`, `Referrer-Policy`, `Permissions-Policy`), nginx version banner hidden, hidden files blocked.
- `env-config.js` (runtime config, may contain the API token) is now served with `Cache-Control: no-store`.
- Entry script now sanitizes environment variable values before writing them into `env-config.js` (prevents script injection via crafted values).
- Added container `HEALTHCHECK`.

### Added
- CI workflow: ESLint, production build, and Docker build smoke test on every push/PR.
- CodeQL analysis for JavaScript/TypeScript (push, PR, and weekly schedule).
- Dependabot updates for npm dependencies, GitHub Actions, and Docker base images.

## [1.0.3] - 2026-05-05

### Security
- Updated `hono` to `>=4.12.14` to resolve GHSA-458j-xx4x-4375 (HTML Injection).
- Updated `postcss` to `>=8.5.10` to resolve GHSA-qx2v-qp2m-jg93 (XSS).

## [1.0.2] - 2026-04-21

### Added
- Added status badges to "Target Endpoints" list for better delivery visibility.
- Added quick "Resend" action directly to individual delivery attempts and target endpoints.
- Added descriptive empty state message when no target endpoints match a message's filters.

### Changed
- Renamed "Destinations" to "Target Endpoints" throughout the application for better clarity and consistency with Svix terminology.

## [1.0.1] - 2026-04-14

### Added
- Added support for Message Producers.
- Added screenshots to documentation.
- Automatic version loading from `package.json` into the UI.
- Change history (`CHANGELOG.md`).

### Changed
- Optimized message polling and data loading in `SvixAdmin`.
- Improved API resilience, state management, and documentation.
- Streamlined UI: added timestamps to delivery attempts, improved event filters.
- User-friendly menu (close on double-click).
- Security: Docker ports are now bound to localhost.

### Fixed
- Fixed message count display when total amount is unknown.
- Fixed Docker configuration errors and missing files.
- Resolved dependency conflicts in Docker build.

## [1.0.0] - 2026-04-14
- Initial release of Svix Admin UI.
