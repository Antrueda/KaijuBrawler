# Documentación de Roster - Kaiju Brawler

## 🎯 Estructura del Archivo .tres

Los archivos en `data/roster/` son recursos Godot personalizados que heredan de `KaijuSpecies`. Cada archivo contiene:
- Definición de la especie kaiju
- Atributos físicos y tácticos
- Referencias a recursos gráficos externos
- Configuración de mutaciones por defecto

## 📋 Base de Datos de Especies

### 1. Bramble Titan (Tank)
**Archivo**: `bramble_titan.tres`

```gdscript
species_id = "bramble_titan"
monster_name = "Bramble Titan"
archetype = "Bio Tank"
base_weight = 135.0        # kg
walk_speed = 8.5            # m/s
jump_velocity = 12.0        # m/s²
air_control = 0.55          # Factor de control aéreo (0-1)
portrait_path = "res://assets/ui/portrait_bramble_titan.png"
unlocked_by_default = true   # Disponible sin requisito
primary_color = Color(0.2, 0.9, 0.3, 1)  # Verde brillante
```

**Características**:
- **Tipo**: Tanque Bio-orgánico
- **Puntos Fuertes**: Alta resistencia, carga pesada
- **Puntos Débiles**: Baja velocidad de desplazamiento y control aéreo reducido

### 2. Mecha Kong (Mecha)
**Archivo**: `mecha_kong.tres`

```gdscript
species_id = "mecha_kong"
monster_name = "Mecha Kong"
archetype = "Heavy Armament"
base_weight = 180.0        # kg
walk_speed = 9.2            # m/s
jump_velocity = 14.0        # m/s²
air_control = 0.75          # Factor de control aéreo (0-1)
portrait_path = "res://assets/ui/portrait_mecha_kong.png"
unlocked_by_default = false   # Requiere mutación especial
primary_color = Color(0.4, 0.6, 0.8, 1)  # Gris acero/azul

# Propiedades especiales de mecha:
max_armor = 50.0           # Puntos de armadura física
energy_capacity = 200.0    # Unidades de energía para sistemas activos
```

### 3. Pyroclast (Fuego)
**Archivo**: `pyroclast.tres`

```gdscript
species_id = "pyroclast"
monster_name = "Pyroclast"
archetype = "Fire Assault"
base_weight = 85.0          # kg
walk_speed = 14.0           # m/s
jump_velocity = 20.0        # m/s² (alto)
air_control = 0.90          # Factor de control aéreo (0-1)
portrait_path = "res://assets/ui/portrait_pyroclast.png"
unlocked_by_default = true   # Disponible sin requisito
primary_color = Color(0.8, 0.25, 0.15, 1)  # Naranja/rojo

# Propiedades especiales de fuego:
burn_duration = 3.5         # Segundos de tiempo activo
fire_rate = 2.0             # Salidas por segundo (FPS)
```

### 4. Cyber Drake (Ciber)
**Archivo**: `cyber_drake.tres`

```gdscript
species_id = "cyber_drake"
monster_name = "Cyber Drake"
archetype = "Tech Swarm"
base_weight = 60.0          # kg
walk_speed = 15.0           # m/s (máximo)
jump_velocity = 22.0        # m/s² (alto)
air_control = 0.95          # Factor de control aéreo (0-1)
portrait_path = "res://assets/ui/portrait_cyber_drake.png"
unlocked_by_default = false   # Requiere mutación avanzada
primary_color = Color(0.4, 0.0, 0.8, 1)  # Púrpura neón

# Propiedades especiales de ciber:
swarm_size = 8              # Número máximo de drones
tech_efficiency = 1.5       # Factor de eficiencia tecnológica (>1 es mejor)
```

## 🏗️ Atributos Físicos

### Base Weight (kg)
Peso base del kaiju en kg. Determina:
- Impacto destructivo al atacar
- Resistencia a fuerza y cargas destructibles

### Walk Speed (m/s)
Velocidad de desplazamiento normal. Comparación con otros kaiju:
- **Móvil**: >12 m/s (Cyber Drake, Pyroclast)
- **Medio**: 8-14 m/s (Bramble Titan, Mecha Kong)

### Jump Velocity (m/s²)
Aceleración vertical al saltar. Alta aceleración permite:
- Saltos de distancia mayor
- Desplazamiento aéreo más largo
- Acrobacias en combate

## 🔬 Sistemas de Mutación

Los archivos .tres heredan desde `KaijuSpecies.gd` para manejar mutaciones dinámicas:

```gdscript
# Ejemplo de mutación disponible
@export_enum("Speed", "Strength", "Technology")
var current_mutation = Mutation.Speed  # Mutación actual del kaiju

# Atributos modificados por mutación
current_weight = base_weight * (1 + mutation_factor)
current_speed = walk_speed * (1 + mutation_factor)
```

## 📁 Estructura de Directorios

```
data/roster/
├── README_ROSTER.md        # Esta documentación
├── bramble_titan.tres     # Tanque Bio-orgánico (verde)
├── mecha_kong.tres        # Armamento Pesado Gris/Azul
├── pyroclast.tres         # Asalto Fuego Naranja/Verde
└── cyber_drake.tres       # Enjambre Tech Púrpura

scripts/data/
├── kaiju_species.gd       # Script base para gestión de especies
└── kaiju_mutation.gd      # Gestión de mutaciones y progresión
```

## 🎮 Uso en Combate

### Selección de Especie
Los usuarios seleccionan su kaiju desde el menú principal usando los retratos correspondientes.

### Personalización
Los jugadores pueden modificar atributos mediante:
- Mutaciones activadas durante el juego
- Equipamiento adicional
- Combinación con otros kaiju del roster

### Visualización
- Retratos en miniatura en menús principales
- Iconos de color según la clase (verde=Tank, azul=Mecha, naranja=Fuego, púrpura=Cyber)
- Barras de progreso mutacional durante combate activo

---

*Documentación generada para Antrueda - Kaiju Brawler*
