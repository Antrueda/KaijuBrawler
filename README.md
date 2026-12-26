# Kaiju Brawler

Un juego de brawling en Godot 4.x con temática de monos kaiju. El objetivo es derrocar al rival antes de que te destruyan a ti mismo, usando mecánicas de combate táctico y poder destructivo.

![Kaiju Brawler](https://raw.githubusercontent.com/Antrueda/KaijuBrawler/main/assets/ui/game_logo.png)

## 🎮 Características Principales

- **Combate Táctico**: Combina ataque normal, especial, guarda y esquiva para dominar cada combate
- **Kill Cam System**: El sistema de cámara de muerte revela los ataques letales al rival
- **Sespecies Kaiju Destructibles**: Las estructuras del nivel se destruyen con los impactos, cambiando dinámicamente el entorno de batalla
- **Blast Zones**: Áreas de explosión interactivas que afectan la mecánica de combate
- **Hazard System**: Obstáculos y amenazas en el área de combate
- **Proyectoiles Kaiju**: Tiro de proyectiles personalizado para ataques especiales

## 📋 Controles

| Acción | Tecla | Descripción |
|---------|-------|-------------|
| Mover Izquierda/Derecha | A / D | Movimiento lateral |
| Mover Adelante/Atrás | W / S | Movimiento frontal y retrógrado |
| Saltar | Espacio | Salto vertical |
| Ataque Normal | Mouse 1 (Clic izquierdo) | Ataque básico con proyectiles kaiju |
| Ataque Especial | Mouse 2 (Clic derecho) | Proyectil de energía especial |
| Guardar | Shift + Clic Izquierdo | Preparar contraataque |
| Esquiva | E | Movilidad táctica para evitar daño |
| Agarrar | F | Mecánica de captura/interacción |

## 🏃 Mecánicas del Juego

### KillCamManager
El `KillCamManager` es un sistema autoload que gestiona las cámaras de muerte al eliminar enemigos. Muestra una visualización retroactiva de los ataques letales y revela quién mató a cada rival.

### Destructible Building
Los edificios en el área son completamente destructibles. Los impactos generan fragmentos que se dispersan alrededor del punto de impacto, cambiando dinámicamente la disposición del nivel durante cada ronda.

### BlastZone
Las zonas de explosión detectan impactos cercanos y activan secuencias predefinidas de daño y desplazamiento de enemigos. Cada explosión tiene un radio de efecto personalizado según la zona específica.

## 🗺️ Estructura del Proyecto

```
KaijuBrawler/
├── project.godot              # Configuración principal del proyecto Godot 4.x
├── assets/                     # Recursos gráficos y sonoros
│   └── ui/                    # Interfaz de usuario
├── scenes/                    # Escenas del juego
│   ├── arena/                 # Área de combate
│   └── characters/            # Personajes (Kaiju)
└── scripts/                   # Lógica en GDScript
    ├── core/                  # Sistemas centrales (KillCamManager)
    ├── data/                  # Datos y configuraciones (species, mutations)
    ├── arena/                 # Lógica de área (hazards, blast zones)
    └── characters/            # Personajes (KaijuCharacter)
```

## 🔧 Requisitos del Motor

- **Godot Engine**: 4.3+ con shaders Forward Plus activados

## 📦 Archivos del Juego

### Escenas Principales

1. **test_arena.tscn** - Escena principal de demostración de arena completa
2. **kaiju_character.tscn** - Personaje Kaiju base para combate
3. **destructible_building.tscn** - Estructura destructible del nivel

### Archivos de Script Clave

1. **KaijuCharacter.gd** - Lógica principal del personaje con sistema de combate
2. **KillCamManager.gd** - Sistema central de cámara de muerte
3. **BlastZone.gd** - Gestión de zonas de explosión y efectos
4. **KaijuProjectile.gd** - Proyectiles personalizados de ataque

### Archivos de Datos

1. **KaijuSpecies.gd** - Definiciones de especies kaiju con atributos
2. **KaijuMutation.gd** - Mecánicas de mutación y progresión evolutiva

## 🚀 Ejecución del Juego

1. Abre Godot 4.x
2. Carga el proyecto desde `project.godot`
3. La escena principal (`test_arena.tscn`) se ejecutará automáticamente

## 📜 Licencia

Proyecto de desarrollo personal, todos los derechos reservados.

---

*Desarrollado con ❤️ por Antrueda*
