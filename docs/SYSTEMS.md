# Documentación de Sistemas - Kaiju Brawler

## 🎯 Arquitectura del Juego

El juego se divide en 4 categorías principales:

### 1. Core Systems (Sistemas Centrales)
**Ubicación**: `scripts/core/`
- **KillCamManager.gd** - Sistema principal de cámara de muerte
  ```gdscript
  # Función clave para iniciar kill cam tras eliminar enemigo
  func on_kill(enemy: Node3D):
      KillCamManager.instance.start_post_mortem(
          victim = enemy,
          attacker = self
      )
  ```

### 2. Arena Systems (Sistema de Área)
**Ubicación**: `scripts/arena/`
- **ArenaHazard.gd** - Gestión de obstáculos y amenazas en el área
- **BlastZone.gd** - Zonas de explosión interactivas
  ```gdscript
  func trigger_explosion(position: Vector3, radius: float):
      # Activar secuencia predefinida según zona
      zone_state = ZoneState.BLASTING
      damage_radius = radius
      apply_area_damage(damage_radius)
  ```
- **DestructibleBuilding.gd** - Estructuras destructibles
  ```gdscript
  func take_damage(force: Vector3):
      # Crear fragmentos y modificar el nivel
      debris_system.spawn_parts(position, force)
      building_mesh.set_visible(false)
  ```

### 3. Character Systems (Sistemas de Personaje)
**Ubicación**: `scripts/characters/`
- **KaijuCharacter.gd** - Lógica principal del personaje
  ```gdscript
  # Sistema de ataque con proyectiles kaiju
  func fire_projectile(target: Node3D, projectile_type: str):
      spawn_kaiju_projectile(target.position, projectile_type)
  ```

### 4. Data Systems (Sistemas de Datos)
**Ubicación**: `scripts/data/`
- **KaijuSpecies.gd** - Gestión de especies kaiju
  ```gdscript
  extends Resource
  @export var species_id: String
  @export var monster_name: String
  @export var archetype: String
  @export var primary_color: Color
  ```

## 🔧 Sistemas Principales en Detalle

### KillCamManager (KillCamSystem)

**Propósito**: Mostrar visualización retroactiva de ataques letales tras la muerte de un rival.

```gdscript
extends Node3D

signal kill_completed(victim: Node3D, attacker: Node3D)

func start_post_mortem(victim: Node3D, attacker: Node3D):
    KillCam.active = true
    KillCam.victim = victim
    KillCam.attacker = attacker
    
    # Iniciar secuencia de cámara de muerte
    post_mortem_sequence.begin()
    
    emit_signal("kill_completed", victim, attacker)
```

**Características**:
- Cámara retroactiva mostrando trayectoria del ataque letal
- Revelación del asesino con flash y sonido
- Duración: 5 segundos antes de reiniciar vista normal

### BlastZone (ExplosionSystem)

**Propósito**: Áreas de explosión que detectan impactos cercanos.

```gdscript
extends Area3D

@export var blast_radius: float = 20.0
@export var explosion_duration: float = 3.0
var zone_state: ZoneState = ZoneState.IDLE

enum ZoneState { IDLE, BLASTING, COOLDOWN }
```

**Secuencia de Activación**:
1. Impacto cercano detectado por Area3D
2. Verificar si zona está en cooldown (< 4s)
3. Activar estado `BLASTING`
4. Aplicar daño y efectos a enemigos dentro del radio
5. Esperar `explosion_duration` antes de reiniciar

### Destructible Building (StructureSystem)

**Propósito**: Estructuras que se destruyen al recibir impactos, generando fragmentos.

```gdscript
extends RigidBody3D

@onready var original_shape = .shape  # Copia original del shape
var is_destroyed: bool = false
var fragment_count: int = 0

func take_damage(force: Vector3):
    if is_destroyed:
        return
    
    current_force += force
    apply_impact_effect(force)
    
    if current_force > threshold_force:
        destroy_building()
```

**Destrucción de Estructura**:
- Se generan fragmentos alrededor del punto de impacto
- La estructura desaparece y se reemplaza con un modelo diferente
- El nivel cambia dinámicamente cada ronda

### Kaiju Projectile (WeaponSystem)

**Propósito**: Proyectiles personalizados para ataque normal y especial.

```gdscript
extends CharacterBody3D

@export var projectile_speed: float = 80.0
@export var spawn_interval: float = 0.5  # Salidas por segundo

enum ProjectileType { NORMAL, SPECIAL }

func fire_projectile(target: Node3D, type: ProjectileType):
    if projectiles_in_flight >= max_capacity:
        return
    
    var proj: Node3D = preload("res://assets/proyectiles/kaiju.gdclass")
    proj.type = type
    proj.start_position = get_global_transform().origin
    
    add_child(proj)
```

## 📊 Flujo de Combate

### Turno 1: Preparación
```
1. Selección de especie kaiju desde menú
2. Configurar estadísticas según archetype (Tank/Fire/Swarm/Mecha)
3. Comenzar ronda con KillCamManager en idle
4. Arena inicial con building intacto
```

### Turno 2: Combate Activo
```
1. Movimiento con WASD
2. Ejecución de ataque especial o normal (mouse)
3. Activación de habilidad única según archetype
4. KillCam activa si se elimina rival
5. Zonas de explosión reaccionan a impactos
6. Building destruido genera fragmentos
```

### Turno 3: Fase Final
```
1. Rival muerto → KillCam muestra trayectoria del ataque
2. Arena destructible revela nueva configuración
3. Combinación de factores para victoria o derrota
4. Reiniciar ronda o progresión a siguiente fase
```

## 🎮 Interacciones entre Sistemas

### Impacto Destructivo
```gdscript
# Flujo cuando se ataca un building:
func on_building_impact(position: Vector3, force: Vector3):
    # 1. Verificar si hay BlastZone activa cerca
    if is_near_blast_zone(position):
        trigger_explosion(position)
    
    # 2. Detectar estructura destructible
    if is_destroying_building(position):
        apply_destructible_damage(position, force)
    
    # 3. Si hay daño crítico (KillCam activada)
    if kill_cam_active:
        record_attack_trayector(position, attacker)
```

### Sistema de Cooldown y Recovery
```gdscript
# Cada sistema tiene cooldowns que previenen spam
func register_cooldown(system_type: str):
    # KillCam no puede iniciarse mientras la cámara está activa
    if KillCamManager.active:
        return
    
    # BlastZone requiere 4 segundos entre explosiones
    if ZoneManager.cooldown[zone_id] > 0:
        await wait_for_cooldown()
```

## 🔍 Debugging y Testing

### Verificar Estado de Sistemas en Escena

```gdscript
# En la escena principal para debug:
@onready var kill_cam = KillCamManager.instance
@onready var zone_manager = ZoneManager.instance
@onready var building = get_node_or_null("Building")

func debug_print():
    print("KillCam Active:", kill_cam.active)
    print("BlastZone Cooldown:", ZoneManager.cooldown)
    print("Is Building Destroyed:", building.is_destroyed)
```

---

*Documentación para Antrueda - Kaiju Brawler*
