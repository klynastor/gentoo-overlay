# Winds.org Gentoo Overlay

Gentoo overlay for winds.org's open source Linux development tools.

## Installation

### Using eselect repository (recommended)
```bash
emerge --ask app-eselect/eselect-repository
eselect repository add winds git https://github.com/klynastor/gentoo-overlay.git
emerge --sync winds
```

### Manual installation
```bash
mkdir -p /etc/portage/repos.conf
cat > /etc/portage/repos.conf/winds.conf << 'EOF'
[winds]
location = /var/db/repos/winds
sync-type = git
sync-uri = https://github.com/klynastor/gentoo-overlay.git
auto-sync = yes
EOF

emerge --sync winds
```

## Packages

- **sys-fs/dedupe** - File deduplicator for extent-based filesystems
