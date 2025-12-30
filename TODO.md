# **Lab 2: Motor de Física de Hechizos y Sistema de Estados (Standalone)**

**Objetivo:** Implementar y validar la arquitectura de "Action-Reaction" mediante 6 arquetipos de hechizos fundamentales. El foco es la interacción física (colisiones, desplazamientos) y lógica (aplicación de estados), ignorando por ahora el consumo de recursos (maná).

**Configuración de la Escena:**

* **Entorno:** Arena vacía 2D/3D (Vista cenital).  
* **Actores:**  
  * Player 1 (Caster): Controlado por el usuario. Emisor de los hechizos.  
  * Player 2 (Dummy/Enemigo): IA básica o estático con física activa. Receptor de impactos.

**Entradas (Inputs):**

* **Teclas 1-3 (Instant Cast/Skillshot):** Disparan proyectiles direccionales hacia el cursor.  
* **Tecla 4 (Vector Cast):** Sistema "Press-Click-Drag-Release" para crear estructuras lineales.  
* **Tecla 5 (Ground Target):** Creación de zonas de efecto en la posición del cursor.  
* **Tecla 6 (Self Cast):** Aplicación directa sobre el emisor.

## **Especificaciones de Hechizos (Mecánicas)**

| Input | Hechizo | Tipo | Comportamiento Físico | Efecto de Estado (OnHit) |
| :---- | :---- | :---- | :---- | :---- |
| **1** | **Fireball** | Proyectil Lineal | Velocidad media, se destruye al impacto. | **Quemadura (DoT):** Daño por segundo durante X tiempo. |
| **2** | **Windball** | Proyectil Lineal | Alta velocidad. | **Knockback:** Aplica un vector de fuerza opuesto al impacto, empujando al enemigo. |
| **3** | **Waterball** | Proyectil Lineal | Velocidad baja. | **Mojado (Debuff):** Reduce la velocidad de movimiento del objetivo (preparación para combo de congelación). |
| **4** | **Stone Wall** | Estructura Física | Se crea entre p1 (click) y p2 (soltar). Tiene colisión sólida. **Desplazamiento:** Si se crea sobre una unidad, la empuja hacia el lado más cercano fuera del muro. | **Bloqueo:** Impide el paso de unidades y proyectiles no etéreos. Temporal. |
| **5** | **Earth Hole** | Trampa de Terreno | Área circular en el suelo. | **Snare/Capture:** Si el enemigo pisa el área, su velocidad se vuelve 0 o queda "enterrado" temporalmente. |
| **6** | **Life Bloom** | Self-Buff | N/A (Instantáneo). | **Restauración:** Recupera X puntos de vida al usuario inmediatamente. |

## **Master Prompt para IA (Para iteraciones futuras)**

"Actúa como un Ingeniero de Gameplay. Necesito un script para gestionar un sistema de combate basado en físicas.

1. **Sistema de Estados:** Crea una clase base StatusEffect que pueda manejar 'Duración', 'TickRate' (para quemadura) y 'Modificadores' (velocidad para mojado).  
2. **Sistema de Proyectiles:** Los proyectiles deben detectar colisiones. Al colisionar, deben buscar si el objeto tiene un componente Damageable y aplicar el efecto correspondiente.  
3. **Logica del Muro (Compleja):** El muro debe calcular su 'BoundingBox'. Al instanciarse, debe hacer un 'OverlapCheck'. Si detecta al jugador o enemigo dentro, debe calcular el vector de salida más corto y trasladar la unidad fuera antes de activar su colisión física."