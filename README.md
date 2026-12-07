# OldGo

OldGo is a Nintendo 3DS homebrew application for selecting the network-service profile used by compatible OldTendo/AzaharPlus setups.

## Planned profiles

- **Nintendo Network** — original/default profile.
- **OldTendo Network** — the OldTendo community network.
- **Pretendo** — supported setup path using a compatible Nimbus configuration.
- **Custom** — user-provided configuration.

## Project status

Early prototype. The current build is only a navigation/UI scaffold. It does **not** change console settings, install patches, edit network files, or connect to any service yet.

## Development

Built with devkitPro, devkitARM and libctru.

From a devkitPro 3DS development environment:

```sh
make
```

The initial milestone is a working 3DS menu. Later milestones will add profile detection, safe configuration backup/restore, and provider-specific integration. Any system configuration change must be explicit, reversible, and tested on a backed-up setup.

## Compatibility

Target: Nintendo 3DS homebrew. AzaharPlus support and exact integration points are to be validated during development.

## Licensing

License and third-party notices will be added before distributing builds. OldGo is an independent community project and is not affiliated with Nintendo.
