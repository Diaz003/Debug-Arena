<p align="center"><img src="docs/portada.webp" alt="Debug Arena: el programador dispara a los bugs con un teclado" width="100%"></p>

<p align="center">Eres un programador atrapado en su propio código.<br>Acaba con los bugs antes de que acaben contigo.</p>

<p align="center"><img src="docs/partida.webp" alt="Una partida: tres oleadas, el jefe y la pantalla de victoria" width="100%"></p>

## Los bugs

<p align="center">
<img src="docs/bug.webp" width="49%" alt="Oleada 1, Bug: va derecho a por ti">
<img src="docs/null-pointer.webp" width="49%" alt="Oleada 2, Null Pointer: desaparece y sale por otro lado">
<img src="docs/infinite-loop.webp" width="49%" alt="Oleada 3, Infinite Loop: corre mucho, pero gira mal">
<img src="docs/segmentation-fault.webp" width="49%" alt="Jefe final, Segmentation Fault: embiste, escupe y pide ayuda">
</p>

Son cinco oleadas: en la cuarta salen los tres a la vez. Entre una y otra recuperas algo de vida, y si caes, vuelves a la misma.

## Cómo se juega

<p align="center"><img src="docs/controles.webp" alt="W A S D para moverte, el ratón para apuntar, clic o espacio para disparar y ESC para la pausa" width="100%"></p>

Deja el botón apretado y dispara solo. **F11** lo pone a pantalla completa, y los menús también van con las flechas e **INTRO**.

## Cómo se abre

1. Descarga [Godot 4.6](https://godotengine.org/download) o más nuevo. Es gratis.
2. Pulsa *Import* y elige el `project.godot` de esta carpeta.
3. Dale a ▶.

## Por dentro

| Archivo | Qué lleva |
|---|---|
| `Scenes/main/bugs_spawner.gd` | Qué sale en cada oleada. Para cambiarlas basta con tocar esa lista |
| `Scenes/main/main.gd` | La partida: oleadas, victoria y derrota |
| `Characters/enemy/` | Los bugs. Todos parten de `bug.gd` y solo cambian cómo se mueven |
| `Characters/Player/` y `Weapons/` | El programador y su arma |
| `UI/` | El marcador, los botones y el resumen del final |
| `Globals/` | Lo que dura toda la partida: opciones, sonidos y cambios de pantalla |

## Créditos

- **Dibujos:** pixel art con Pixelorama. Los originales son los archivos `.pxo`.
- **Disparos, golpes y avisos:** hechos para este juego.
- **Música del menú:** [Drone hostile alien lands ambient background track](https://pixabay.com/es/sound-effects/pel%c3%adculas-y-efectos-especiales-drone-hostile-alien-lands-ambient-background-track-376124/), en Pixabay.
- **Música del juego:** [Neon Dreams](https://pixabay.com/music/techno-trance-neon-dreams-227580/), en Pixabay.
- **Sonido de derrota:** [Musical Game Over](https://pixabay.com/es/sound-effects/musical-game-over-401236/), de [calango_fx_official](https://pixabay.com/es/users/calango_fx_official-52172903/), en Pixabay.
- **Sonido de victoria:** [Jingle_Win_00](https://freesound.org/people/LittleRobotSoundFactory/sounds/270528/), de [LittleRobotSoundFactory](https://freesound.org/people/LittleRobotSoundFactory/), en Freesound.
- **Letras:** [Press Start 2P](https://fonts.google.com/specimen/Press+Start+2P) y [VT323](https://fonts.google.com/specimen/VT323), con licencia OFL.

Hecho como trabajo de clase.
