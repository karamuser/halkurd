# Security Policy

## Supported Versions

Only the latest release of Halkurd is actively supported with security updates.

| Version | Supported          |
| ------- | ------------------ |
| 1.2.x   | :white_check_mark: |
| 1.1.x   | :x:                |
| 1.0.f   | :x:                |

## Reporting a Vulnerability

The Halkurd team takes security seriously. If you discover a security vulnerability, please report it privately using one of the following methods:

- Preferred: Open a private report on GitHub: https://github.com/karamuser/halkurd/security/advisories/new
- Email: albarekaram206@gmail.com

Please do not open a public issue for security problems. This gives us time to fix the problem before it becomes public knowledge.

### What to include

When reporting, please provide:

- A clear description of the vulnerability
- Steps to reproduce it
- Affected version(s) and component(s)
- Any potential impact you can imagine
- (optional) A proposed fix or mitigation

### What to expect

- Acknowledgment: within 72 hours
- Initial assessment: within 7 days
- Fix timeline: within 30 days for confirmed issues
- Credit: we will credit reporters in the changelog unless you prefer otherwise

## Scope

Security issues in scope:

- The halkurd-update system (integrity checks, patch application)
- Tools in /usr/local/bin/halkurd-*
- System configuration (/etc/halkurd/*)
- The update server / GitHub repository integrity
- The halkurd_sys_incode source distribution

Out of scope:

- Vulnerabilities in upstream Debian packages (report to Debian)
- Vulnerabilities in third-party software (report to the upstream project)
- Social engineering
- Physical access attacks
- Issues requiring already-root privileges on the user's machine

## Known limitations

- Unsigned updates: GPG signing of update manifests is not yet implemented. This is a known limitation and is planned for a future release. Track progress in the repository.
- Client-side content filtering: The word filter in the community application (CMC) is client-side only and is not a security boundary.

## History

No security advisories have been published as of v1.2.

---

Thank you for helping keep Halkurd safe.

