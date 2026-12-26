# Documentación de Interfaz de Usuario - Kaiju Brawler

## 📁 Recursos UI Generados

La interfaz de usuario del juego incluye 5 assets principales:

### Logo del Juego
- **Archivo**: `logo_kaijubrawler.png`
- **Formato**: PNG transparente (1024x1024px)
- **Uso**: Pantalla de título, logo en pantalla completa, UI overlay

### Retratos de Personajes

#### Pyroclast (Fuego)
- **Archivo**: `portrait_pyroclast.png`
- **Formato**: PNG transparente (512x512px)
- **Paleta**: Naranjas, rojos, amarillos
- **Uso**: Menú de selección, inventario, menú principal

#### Mecha Kong (Metal/Robótico)
- **Archivo**: `portrait_mecha_kong.png`
- **Formato**: PNG transparente (512x512px)
- **Paleta**: Gris acero, azul cian, plateado
- **Uso**: Menú de selección, inventario, menú principal

#### Bramble Titan (Vegetal)
- **Archivo**: `portrait_bramble_titan.png`
- **Formato**: PNG transparente (512x512px)
- **Paleta**: Verde, marrón, beige
- **Uso**: Menú de selección, inventario, menú principal

#### Cyber Drake (Mecánico/Cyberpunk)
- **Archivo**: `portrait_cyber_drake.png`
- **Formato**: PNG transparente (512x512px)
- **Paleta**: Púrpura, verde neón, negro
- **Uso**: Menú de selección, inventario, menú principal

## 🎨 Especificaciones Técnicas

### Tamaño y Formato
- Todos los assets tienen formato PNG con fondo transparente
- Dimensiones: 1024x1024px (logo), 512x512px (retratos)
- Opacidad variable para efectos visuales en animaciones

### Paleta de Colores
La paleta del juego utiliza 6 familias principales:
- Fuego: Rojo #FF4444, Naranja #FF8800, Amarillo #FFFF00
- Metal: Gris #555555, Azul #3399CC, Plata #CCCCCC
- Vegetal: Verde #2D5A27, Marrón #6B4423, Beige #F5DEB3
- Cyberpunk: Púrpura #800080, Verde Neón #00FF00, Negro #000000

## 📍 Uso en el Juego

### Menú Principal
Los retratos se utilizan para seleccionar especies kaiju antes de la partida. Cada retrato muestra un único personaje de cada raza disponible.

### Invéntariodete
El sistema de inventario muestra los retratos junto con sus estadísticas actuales (mutaciones activas, nivel de salud).

### HUD de Combate
Los logos y retratos se utilizan como marcadores visuales durante el combate para identificar a los personajes en la pantalla.

## 🔧 Implementación en Godot

### Usando Control.Image
```gdscript
# Ejemplo básico de carga en escena
@onready var character_portrait = $UI/CharacterPortrait
character_portrait.texture = load("res://assets/ui/portraits/[ESPECIE].png")
```

### Usando Theme para Escalas Variables
```gdscript
# Ajustar tamaño según resolución de pantalla
var icon_size = max(width, height) * 0.05
UI/CharacterPortrait.scale_x = icon_size
UI/CharacterPortrait.scale_y = icon_size
```

## 📦 Importación a Godot 4.x

Los assets ya están optimizados para carga inmediata en el sistema de recursos de Godot:
- Carga desde `res://assets/ui/portraits/`
- Soporta transcodificación automática si son PNG
- Compatible con Sprite2D o TextSprite2D según el caso de uso

---

*Documento generado para Antrueda - Kaiju Brawler*
