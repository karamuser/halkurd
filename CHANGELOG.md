# Changelog

All notable changes to Halkurd are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Planned
- GUI Updates Centre (v1.3)
- GPG signing for update manifests
- Default Halkurd wallpaper
- Full ckb_IQ locale support

## [1.2] - 2026-12-20 (ZGO)

### Added
- Arabic and Kurdish locale support (ar_IQ, ckb_IQ partial)
- Arabic fonts: fonts-noto-core, fonts-sil-sheherazade
- Keyboard switching: us,ara (Alt+Shift toggle)
- network-manager-gnome integration + nm-applet autostart
- halkurd-net: interactive WiFi helper (nmcli)
- halkurd-update v2.2: chain-aware, idempotent, SHA256-verified, auto-backup
- halkurd-ltd: fill missed updates (hash-based skip)
- halkurd-rollback: restore from /var/backups/halkurd/patches/
- halkurd-selftest: 14-point system health check
- index.json for release chain tracking
- manifest.json v2 with declarative ops (pkg_install, file_add, file_remove, script)
- update.conf: update policy (auto_apply_minor, auto_apply_major)
- systemd timer for hourly auto-update check
- APT backports pinning (priority 100, safe)

### Changed
- halkurd-update now reads index.json (chain-aware) instead of only latest.json
- Update flow: backup -> verify -> apply -> record version
- install.sh retained as fallback for v1.1 updater compatibility

### Removed
- Debian default wallpapers (dpkg-safe removal)

### Fixed
- Non-existent package reference (fonts-noto-naskh-arabic -> fonts-sil-sheherazade)
- Syntax error in update script (grep -E regex -> Python tarfile check)

### Known Issues
- Default Halkurd wallpaper not yet included
- ckb_IQ locale partially supported
- GPG signing for update manifests not yet implemented

## [1.1] - 2026-11-12 (Zagros)

### Added
- Full Arabic language support (fonts, locale)
- LibreOffice integration
- halkurd-klc: C-based system repair tool (Kill-Liberate-Clean)

### Changed
- Welcome and how-to-use screens rewritten in Python/Tkinter

## [1.0.f] - 2026-09-26 (Halgurd)

### Added
- Initial stable release
- Based on Debian 12 (Bookworm)
- XFCE desktop environment
- Calamares installer
- halkurd-update, halkurd-notify, halkurd-backup, halkurd-refresh, halkurd-refreshsys, halkurd-fetch
- halkurd-welcome.py, halkurd-how-to-use.py
- Halkurd branding (logo, wallpaper, green theme)

---

[Unreleased]: https://github.com/karamuser/halkurd/compare/v1.2...HEAD
[1.2]: https://github.com/karamuser/halkurd/compare/v1.1...v1.2
[1.1]: https://github.com/karamuser/halkurd/compare/v1.0.f...v1.1
[1.0.f]: https://github.com/karamuser/halkurd/releases/tag/v1.0.f

