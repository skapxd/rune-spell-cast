# 🧙‍♂️ Rune Spell Cast: Data-Driven Ability System

## 🎯 Propósito del Proyecto
Este proyecto es un laboratorio de ingeniería de software enfocado en la **Arquitectura de Sistemas de Habilidades** en Godot 4.

El objetivo principal es demostrar cómo pasar de un código "Hardcoded" (rígido y difícil de mantener) a una arquitectura **Data-Driven** (basada en datos), modular y reutilizable. Este sistema permite a diseñadores y programadores crear nuevos hechizos, efectos de estado y combos elementales sin necesidad de escribir nueva lógica de programación para cada variante.

## 🏗 Arquitectura del Sistema

El sistema se basa en la separación de responsabilidades, utilizando una analogía de "Restaurante":

### 1. El Menú (`SpellResource`) 📜
Recursos `.tres` que contienen solo **Datos**. Definen *qué* es el hechizo, no *cómo* funciona.
- **Configuración:** Daño, Cooldown, Icono, Color.
- **Comportamiento:** Tipo de lanzamiento (Proyectil, Vector, Instantáneo, Suelo).
- **Payload:** Efectos de estado que aplica (Quemadura, Ralentización).

### 2. El Chef (`SpellCaster`) 👨‍🍳
Un componente genérico que procesa Inputs y ejecuta las "recetas".
- No conoce los hechizos específicos (no hay `func cast_fireball()`).
- Itera sobre una lista de `SpellResources` asignados.
- Instancia las escenas correspondientes e inyecta los datos del recurso.

### 3. El Plato (`Projectile` / `Wall` / `Hole`) 🍔
Las entidades físicas en el juego.
- Lógica de movimiento y colisión.
- Sistema de **Reacción Elemental**: Detectan impactos y se comunican con el `StatusManager` del objetivo.

---

## 🔥 Características Implementadas

### Sistema de Combate Físico
- **Proyectiles (Skillshots):** Balas físicas que viajan y colisionan.
- **Vectores (Vector Cast):** Creación de muros mediante Click-Arrastrar-Soltar, con lógica de empuje para no atrapar unidades.
- **Área (Ground Target):** Trampas de suelo que afectan a quien las pisa.

### Sistema de Estados y Reacciones (Chemistry Engine)
El motor permite combinaciones de elementos dinámicas:
1.  **Burn (Fuego):** Daño por segundo (Amarillo).
2.  **Wet (Agua):** Ralentización (Azul).
3.  **Combos:**
    -   **Water + Wind:** El objetivo se **Congela** (Cyan) y no puede moverse.
    -   **Burn + Wind:** La quemadura se **Intensifica** (Rojo), aumentando el daño drásticamente.

---

## 🚀 Cómo reutilizar en otro proyecto

El núcleo del sistema está aislado para facilitar su portabilidad.

1.  Copia la carpeta `scripts/spell_system` a tu nuevo proyecto.
2.  Añade el nodo `SpellCaster` a tu personaje.
3.  Crea nuevos recursos `SpellResource` en el inspector de Godot.
4.  Asigna los recursos al `SpellCaster`.

¡Listo! Tienes un sistema de habilidades funcional sin escribir código nuevo.
