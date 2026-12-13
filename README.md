# Medieval Combat Overhaul

Forge mod for Minecraft Java Edition 1.20.1.

## Development environment

- Minecraft: 1.20.1
- Forge: 47.4.29
- Java: 17
- ForgeGradle: 6.0.47
- Gradle Wrapper: 8.1.1 (official wrapper JAR and scripts)
- Mappings: Mojang official 1.20.1
- PlayerAnimator: 1.0.2-rc1+1.20-forge

PlayerAnimator is resolved automatically by Gradle and deobfuscated for compilation and server-side testing; do not copy its JAR manually into the development workspace. Its dependency is optional in `mods.toml`. The current 1.20 Forge build has a Mixin target mismatch in ForgeGradle official-mappings `runClient`, so the default development client excludes that library while retaining the dependency for compilation. To deliberately include it in `runClient` and reproduce the compatibility issue, pass `-PwithPlayerAnimatorClient=true`. The mod currently has its own animation fallback and does not require PlayerAnimator to launch.

## Build

Install a 64-bit JDK 17. The official Gradle Wrapper downloads and verifies Gradle 8.1.1 on first use.

```sh
./gradlew build
```

## Run the development client

```sh
./gradlew runClient
```

## Run the dedicated development server

```sh
./gradlew runServer
```

Accept the Minecraft EULA in `run/eula.txt` before running the dedicated server.

## Phase 0 smoke test

1. Run `./gradlew build`.
2. Run `./gradlew runClient`.
3. Open the Mods screen and verify **Medieval Combat Overhaul** appears.
4. Create or enter a world in Creative mode.
5. Open the Ingredients creative tab and find **Medieval Combat Test Item**.
6. Alternatively, run `/give @s medievalcombat:test_item`.
7. Confirm the item uses the iron-ingot icon and appears without registry or missing-model errors.
8. Run `./gradlew runServer` and verify the mod initialization message appears in the server log.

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
