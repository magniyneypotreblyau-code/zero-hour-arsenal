# Zero-Hour Arsenal 0.1.5

- Rebuilt 18 vehicle cab models as separate sheet-metal shells. Wide MZKT cabs use three raked windscreen panes. Door recesses, corner folds, roof access hatch, mirror supports, tread steps and grille fins use geometry.
- Removed the broad painted white window streaks. Added restrained glass gradients, fine matte enamel, ribbed lamp lenses, metal retaining rings and fasteners. Preserved deterministic tactical numbers and registration IDs.
- Rebuilt 30 stabilisers across Iskander, Kalibr, Pantsir, S-300, S-400, Tochka, Topol and Yars. Each moving beam carries its barrel and piston on one axis. Deployment extends beams before lowering the feet; stowing reverses this sequence. Feet meet the same flat-ground height without piston protrusion below the plates.
- Reversed all four Kalibr cap animations so the caps swing in front of their container mouths and outward. Each cap retains its independent channel and launch timing.
- Regenerated the 18 affected item icons.

Validation: Java 17 / Gradle 8.8 assemble (including Forge reobfuscation), complete PNG decoding, UV and animation-bone references, offline geometry and previews. Minecraft, game sessions and gameplay tests were not run. Stabiliser alignment is calculated for a flat surface; terrain adaptation was not added.

This is the complete 0.1.4 source with these changes applied; earlier mechanics are retained. The migration scripts are development tools and must not be rerun on the already migrated resources.
