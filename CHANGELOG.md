# Changelog

## 0.1.0 — 2026-12-16

### Added

- Функція `hello()` та збірка sdist і wheel.
- Юніт systemd, збір журналів і сценарій Molotov.

### Fixed

- Закріплено робочий каталог юніта, щоб відносний шлях журналу був передбачуваним.

### Security

- Юніт запускається від `nobody` з `NoNewPrivileges=true`. Демосервер слухає loopback.
