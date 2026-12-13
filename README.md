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

PlayerAnimator is resolved and deobfuscated automatically by Gradle as a `compileOnly` dependency; no manual JAR installation is needed for the Phase 0 development build. It remains optional in `mods.toml` and is not loaded by the default development client. The Forge 1.20.1 artifact currently fails during `runClient` with a Mixin target mismatch against official mappings (`Player.tick` / `m_8119_()V`). This is an open compatibility risk for the animation phase, not a resolved issue. A compatible runtime build must be identified and tested before enabling the integration. The mod's core functionality must not depend on PlayerAnimator.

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

## Phase 0 automated validation

CI runs `./gradlew build` and `./gradlew runGameTestServer`. The GameTest verifies that the test item is registered, without requiring a graphical client or GPU. The test template is supplied as SNBT and copied into `run/gameteststructures/empty.snbt` before `runGameTestServer`, matching the 1.20.1 test-structure fallback lookup. Its payload follows the StructureTemplate schema (`size` as a list of three TAG_Int values, plus `palette`, `blocks`, and `entities`). The development client remains a manual local check (`./gradlew runClient`); it is intentionally not part of CI.

## Open risks

- **PlayerAnimator runtime compatibility (animation phase):** the currently selected Forge 1.20.1 artifact triggers a Mixin target mismatch against `Player.tick` (`m_8119_()V`) when loaded at runtime. This remains unresolved. Keep PlayerAnimator optional/compile-only until a compatible artifact is verified; do not treat the Phase 0 build passing as proof of runtime compatibility.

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
