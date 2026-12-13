# Medieval Combat Overhaul

Forge mod for Minecraft Java Edition 1.20.1.

## Development environment

- Minecraft: 1.20.1
- Forge: 47.4.29
- Java: 17
- ForgeGradle: 6.0.47
- Gradle: 8.1.1
- Mappings: Mojang official 1.20.1
- PlayerAnimator: 1.0.2-rc1+1.20-forge

PlayerAnimator is a mandatory dependency (mod id: `playeranimator`) and is not bundled with Jar-in-Jar. Install its Forge 1.20.1 jar on both client and server.

## Build

Install a 64-bit JDK 17 and ensure `curl` (or `wget`) and `unzip` are available. The `gradlew` bootstrap script downloads the pinned Gradle 8.1.1 distribution on first use.

```sh
./gradlew build
```

## Run the development client

```sh
./gradlew runClient
```

The first launch downloads Minecraft, Forge, mappings and dependencies and may take several minutes.

## Phase 0 smoke test

1. Launch with `./gradlew runClient`.
2. Open the Mods screen and verify **Medieval Combat Overhaul** appears.
3. Create or enter a world in Creative mode.
4. Open the Ingredients creative tab and find **Medieval Combat Test Item**.
5. Alternatively, run `/give @s medievalcombat:test_item`.
6. Confirm the item uses the iron-ingot icon and appears without registry or missing-model errors.

## Architecture notes

- The server will remain authoritative for combat and health state.
- `combat/damage` will calculate a `DamageResult`; `health/organs` will apply it to the entity's organ capability.
- `OrganDamageHandler` will only bridge Forge damage events to `HealthOrganService`; it will not implement health rules.
- `OrganSyncPacket` belongs only in `network/packet/`.
- Epic Fight integration is optional and isolated under `compat/epicfight/`; it will replace conflicting animation presentation only, never core combat rules.
- Visceral compatibility is optional and event-based unless a supported public API is verified. The mod's own regional damage system remains the fallback and default.
- Custom projectile entities and mob AI will be introduced in later phases.

## Phase 0 scope

This branch establishes the ForgeGradle workspace, mod metadata, resources, entry point, package layout, and one registered test item. It does not yet implement combat, capabilities, animations, projectiles, or AI.
