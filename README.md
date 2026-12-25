# Debug Arena

Juego 2D de disparos por oleadas, hecho con Godot 4. Eres un programador atrapado en su propio código: acaba con los bugs antes de que acaben contigo.

![Una partida: el programador, armado con un teclado, contra los bugs y contra el jefe](docs/partida.webp)

## Cómo se juega

| Qué | Con qué |
|---|---|
| Moverse | W A S D |
| Apuntar | Ratón |
| Disparar | Clic izquierdo o espacio. Déjalo apretado y dispara solo |
| Pausa | ESC |

Son cinco oleadas. Al acabar cada una recuperas algo de vida, y si caes, *RETRY* te devuelve a la misma.

## Los enemigos

| Enemigo | Sale en | Qué hace |
|---|:---:|---|
| Bug | 1 | Lento, pero no para. Aguanta tres tiros |
| NullPointer | 2 | Anda a tirones, desaparece y sale por otro lado |
| Infinite Loop | 3 | Corre mucho y gira mal: si te mueves, da la vuelta y vuelve |
| Los tres a la vez | 4 | Entran en tres tandas |
| Segmentation Fault | 5 | El jefe. Embiste, escupe balas y pide ayuda. La franja roja te dice por dónde va a pasar |

## Cómo se abre

1. Descarga [Godot 4.6](https://godotengine.org/download) o más nuevo. Es gratis.
2. Pulsa *Import* y elige el `project.godot` de esta carpeta.
3. Dale a ▶.

## Por dentro

| Archivo | Qué lleva |
|---|---|
| `Scenes/main/bugs_spawner.gd` | Qué sale en cada oleada. Para cambiarlas basta con tocar esa lista |
| `Scenes/main/main.gd` | La partida: oleadas, victoria y derrota |
| `Characters/enemy/bug.gd` | El enemigo base. Los demás parten de él y solo cambian cómo se mueven |
| `Characters/Player/` y `Weapons/` | El programador y su arma |

## Créditos

**Música del menú**
- "Películas y efectos especiales - Drone hostile alien lands ambient background track"  
  Fuente: Pixabay  
  Enlace: [https://pixabay.com/es/sound-effects/pel%c3%adculas-y-efectos-especiales-drone-hostile-alien-lands-ambient-background-track-376124/](https://pixabay.com/es/sound-effects/pel%c3%adculas-y-efectos-especiales-drone-hostile-alien-lands-ambient-background-track-376124/)

**Música del juego**
- "Neon Dreams"  
  Fuente: Pixabay  
  Enlace: [https://pixabay.com/music/techno-trance-neon-dreams-227580/](https://pixabay.com/music/techno-trance-neon-dreams-227580/)

**Sonido de derrota**
- "Musical Game Over"  
  Autor: [calango_fx_official](https://pixabay.com/es/users/calango_fx_official-52172903/)  
  Fuente: Pixabay  
  Enlace: https://pixabay.com/es/sound-effects/musical-game-over-401236/

**Sonido de victoria**
- "Jingle_Win_00.wav" – [LittleRobotSoundFactory](https://freesound.org/people/LittleRobotSoundFactory/) (Freesound)  
  Enlace: https://freesound.org/people/LittleRobotSoundFactory/sounds/270528/

**Disparos, golpes y avisos**
- Hechos para este juego.

**Letra**
- ArcadeClassic, de Jakob Fischer ([pizzadude.dk](https://www.pizzadude.dk))

---

Hecho como trabajo de clase.
