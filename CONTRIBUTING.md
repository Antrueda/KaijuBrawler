# Contributing to Kaiju Brawler

Este repositorio contiene el código fuente del juego Kaiju Brawler, un proyecto de desarrollo personal. 

## 📝 Estado Actual

El proyecto está en fase de **Desarrollo Activo**. Se aceptan contribuciones solo para:
- Corrección de errores críticos
- Documentación y recursos adicionales
- Mejoras técnicas que no rompan la funcionalidad existente

## 🔧 Requisitos para Contribuir

### Código Base
- Godot Engine 4.3+ con shaders Forward Plus
- GDScript (versión 2.x)
- Conocimientos básicos de física 3D en Godot

### Recursos Gráficos
- PNG transparente para sprites/portraits
- Resolución recomendada: 1024x1024px
- Paleta consistente con el tema del juego

## 📂 Estructura del Proyecto

```
KaijuBrawler/
├── README.md              # Documentación principal (ACTUALIZAR)
├── CONTRIBUTING.md        # Guía de contribución (nuevo)
├── docs/                 # Documentación técnica interna
│   └── SYSTEMS.md       # Descripción de sistemas
├── assets/ui/            # Recursos gráficos UI
│   └── README_UI.md     # Documentación de assets UI
├── data/roster/          # Configuración de especies kaiju
│   ├── README_ROSTER.md # Documentación de roster
│   └── *.tres           # Archivos de recursos Godot
├── scripts/              # Lógica GDScript
│   ├── core/            # Sistemas centrales (KillCamManager)
│   ├── arena/           # Sistemas de área (BlastZone, DestructibleBuilding)
│   ├── characters/      # Personajes
│   └── data/            # Datos y configuraciones
├── scenes/               # Escenas del juego (.tscn)
└── project.godot        # Configuración principal

## 🚀 Cómo Contribuir

### 1. Reportar Bug o Sugerencia

```git
# Si detectas un bug crítico, puedes reportarlo
# En el futuro se crearán issues en GitHub
```

### 2. Mejorar Documentación

Para actualizar la documentación existente:
```bash
# Verificar estado actual de archivos
ls -la README.md docs/
```

Las áreas documentadas:
- `README.md` - Información para usuarios finales
- `docs/SYSTEMS.md` - Descripción técnica de sistemas
- `assets/ui/README_UI.md` - Recursos gráficos UI
- `data/roster/README_ROSTER.md` - Especies kaiju y datos

### 3. Añadir Nueva Funcionalidad

1. Crea un commit en una rama nueva: `git checkout -b feature/nueva-caracteristica`
2. Prueba el código localmente
3. Sube la rama: `git push origin feature/nueva-caracteristica`
4. Abre un Pull Request para revisión

## 📦 Build y Ejecución Local

```bash
# Clonar o descargar proyecto completo
git clone https://github.com/Antrueda/KaijuBrawler.git

# Abrir en Godot Editor
godot project.godot

# La escena test_arena.tscn se ejecutará automáticamente
```

## 🐛 Known Issues

- Algunos assets aún por generarse (los 5 PNGs del logo y portraits)
- El building no tiene modelos adicionales de reemplazo post-destrucción
- El KillCam puede requerir ajustes en Godot 4.3+

## 📧 Contacto

Para consultas sobre el proyecto, contribuciones o errores críticos:
- Revisa los problemas abiertos en GitHub
- Abre un nuevo issue con detalles completos

---

*Desarrollado por Antrueda*
