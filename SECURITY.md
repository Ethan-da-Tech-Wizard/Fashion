# Security Policy

## Supported Versions

Only the latest commit on the `main` branch is actively maintained and supported with security fixes.

## Reporting a Vulnerability

If you discover a security vulnerability in Fashion City:

1. **Do not** open a public GitHub issue with exploit details.
2. Report it privately using GitHub Security Advisories (**Security** → **Advisories** → **Report a vulnerability**) on this repository.
3. Include a clear description of the issue, steps to reproduce, and any suggested remediation.

We aim to acknowledge reports within 72 hours and provide a fix or mitigation promptly.

## Security Architecture

- **100% Static & Offline:** Fashion City runs completely locally in the browser with no backend, no analytics, and no external CDN or font requests.
- **Content Security Policy (CSP):** `index.html` enforces a strict `<meta http-equiv="Content-Security-Policy">` blocking external network connections (`connect-src 'none'`), plugins (`object-src 'none'`), and third-party assets.
- **Local Persistence Only:** Game progress is stored solely in browser `localStorage` under the `fashion_state` key.
