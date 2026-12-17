# 🌸 Sweet Paw & Matcha Café — Experiencia Social en Roblox

![Roblox](https://img.shields.io/badge/Roblox-Studio-FF6B8B?style=for-the-badge&logo=roblox&logoColor=white)
![Luau](https://img.shields.io/badge/Lenguaje-Luau-8CC8A2?style=for-the-badge)
![Rojo](https://img.shields.io/badge/Rojo-7.8.0-F6A6B8?style=for-the-badge)

**Sweet Paw & Matcha Café** es una experiencia social acogedora para **Roblox**, inspirada en cafeterías estilo pastel, *matcha bakeries* y bistrós parisinos. Está diseñada como un punto de encuentro cálido y tierno donde los jugadores pueden pedir bebidas y postres en 3D, personalizar su vibra social y reunirse en distintos ambientes pensados para cada tipo de interacción.

---

## ✨ Características Principales

- 🏡 **Arquitectura Pastel de Dos Pisos**:
  - Fachada en tonos rosa pastel, crema y verde *matcha* con molduras blancas, contraventanas, toldo festoneado a rayas, jardineras de tulipanes rosas, enredaderas de *sakura* y medallón superior con gatito en relieve.
  - Atrio interior de doble altura con escalera rosa arquitectónica, luces de corazón en neón, cortinas traslúcidas y guirnaldas de luz cálida.
- 🧁 **Mostrador y Vitrina Pastelera Interactiva**:
  - Barra acanalada con cubierta de mármol, máquina de espresso rosa, pantalla POS, refrigerador rosa de bebidas frías y vitrina iluminada con pasteles, *cupcakes*, *macarons* y rollos dulces.
  - Menú interactivo para ordenar bebidas y postres **sostenibles en 3D** (`Tool`) con animación al beber/comer y partículas brillantes.
- 💬 **Sistema de Encuentros Sociales**:
  - **Tarjetas flotantes en cada zona social**: Muestran el estado actual de la mesa (por ejemplo, *"👋 Buscando nuevos amigos"*, *"💕 Café de dos"*, *"🎲 Jugando juegos de mesa"*) junto con **preguntas rompehielos** para iniciar conversaciones.
  - **Etiqueta personal (`🌸 Mi Vibra Social`)**: Selector en pantalla para colocar una insignia pastel sobre tu avatar e indicar qué tipo de encuentro buscas.
- 🌳 **Entorno Exterior y Límites del Mapa**:
  - Bulevar frontal adoquinado con medallón rosa en el punto de aparición, árboles de cerezo (*sakura*), senderos de piedra y jardín trasero con una **fuente de los deseos** y bancas funcionales.
  - Perímetro cerrado con muros bajos de piedra crema, setos floridos, cercas blancas con faroles, arco ornamental, casitas pastel en el horizonte y barreras físicas invisibles de seguridad.

---

## ☕ Zonas de Encuentros Sociales

| Zona | Ubicación | Ideal para |
| :--- | :--- | :--- |
| **1. Barra Social "Nuevos Amigos"** | Planta baja (frente al mostrador) | Charlas casuales y conocer jugadores nuevos |
| **2. Cabinas de Ventana** | Planta baja (ventanales frontales) | Grupos de 3 a 4 amigos |
| **3. Rincón de Lectura y Juegos de Mesa** | Planta baja (librero pastel) | Club de lectura, estudio grupal y juegos de mesa (6 personas) |
| **4. Terraza Parisina** | Exterior frontal izquierdo | Citas y conversaciones 1 a 1 bajo sombrillas pastel |
| **5. Pérgola Jardín Matcha** | Terraza lateral cubierta | Círculos relajados de té bajo techo de cristal |
| **6. Lounge de Sofás y Peluches** | Segundo piso interior | Reuniones grandes, fiestas y celebraciones (10+ personas) |
| **7. Escenario Acústico + Rooftop Sunset** | Segundo piso y balcón exterior | *Open Mic*, karaoke, rincón de fotos y charlas al atardecer |

---

## 🍵 Menú Disponible en la Cafetería

- 🍵 **Matcha Latte** — *Té verde cremoso con espuma de leche*
- 🍓 **Leche de Fresa** — *Dulce leche rosa con fresas frescas*
- 🧋 **Boba Caramelo** — *Té con leche y perlas dulces de tapioca*
- 🧁 **Cupcake Sakura** — *Bizcocho esponjoso con crema de cerezo*
- 🐾 **Macaron Gatito** — *Macaron pastel con orejitas de gato*
- 🍰 **Pastelito Fresa** — *Rebanada suave con crema batida*

---

## 🎮 Controles e Interacción

| Acción | Control (PC / Móvil / Control) |
| :--- | :--- |
| **Pedir bebida o postre** | Interactuar en el mostrador/vitrina (`E` / toque) o botón **`🧁 Menú Café`** |
| **Tomar bebida / probar postre** | Clic izquierdo / tocar pantalla con el ítem equipado |
| **Cambiar etiqueta sobre tu avatar** | Botón superior derecho **`🌸 Mi Vibra Social`** |
| **Cambiar estado social de una mesa** | Acercarse a la mesa y presionar **`E`** |
| **Sacar nueva pregunta rompehielos** | Acercarse a la mesa y presionar **`R`** (o `Y` en control) |

> La interfaz se adapta automáticamente a teclado/ratón, pantalla táctil y mando utilizando `UserInputService.PreferredInput`.

---

## 📁 Estructura del Proyecto

```text
Prueba Roblox/
├── src/
│   ├── client/
│   │   └── init.client.luau       # HUD pastel adaptable, menú del café y selector de vibra social
│   ├── server/
│   │   └── init.server.luau       # Entrega de Tools 3D, insignias sobre avatares y tarjetas sociales en mesas
│   └── shared/
│       └── CafeMenuData.luau      # Catálogo de bebidas/postres, estados sociales y preguntas rompehielos
├── default.project.json           # Configuración de Rojo (preserva el mapa 3D con $ignoreUnknownInstances)
├── aftman.toml                    # Configuración opcional de herramientas (Aftman)
└── README.md
```

Dentro de Roblox Studio, toda la construcción 3D está organizada modularmente en `Workspace.PastelCafe`:
- `ExteriorAndGrounds` — Pradera base, bulevar adoquinado, jardines de sakura, fuente trasera y límites del mapa.
- `Architecture` — Estructura de dos pisos, ventanas francesas, escalera rosa, toldo a rayas y pérgola.
- `CounterAndBakery` — Mostrador acanalado, máquina de espresso, refrigerador rosa y vitrina de postres.
- `SocialZones_GroundFloor`, `SocialZones_SecondFloor`, `SocialZones_OutdoorAndRooftop` — Mobiliario y asientos (`Seat`) de las 7 zonas sociales.
- `CuteDecorAndLighting` — Letreros, flores, caballetes, corazones neón y guirnaldas cálidas.

---

## 🚀 Instalación y Uso con Rojo

### Requisitos previos
- [Roblox Studio](https://create.roblox.com/)
- [Rojo](https://rojo.space/) `7.8.0` (extensión de editor o CLI + plugin en Roblox Studio)

### Pasos para ejecutar y editar el proyecto
1. Clona este repositorio:
   ```bash
   git clone <URL_DE_TU_REPOSITORIO>
   cd "Prueba Roblox"
   ```
2. Abre el archivo del lugar (`.rbxl`) en **Roblox Studio** para cargar la arquitectura 3D de `Workspace.PastelCafe`.
   *(Nota: `default.project.json` utiliza `"$ignoreUnknownInstances": true` en `Workspace` y `Lighting` para sincronizar el código sin sobrescribir la construcción 3D del mapa).*
3. Inicia el servidor de sincronización de Rojo en la carpeta del proyecto:
   ```bash
   rojo serve
   ```
4. En Roblox Studio, abre el plugin de **Rojo** y haz clic en **Connect**.
5. Presiona **Play (F5)** para recorrer la cafetería, pedir del menú y probar las mesas sociales.

---

## 💡 Nota para subir el mapa 3D a GitHub

Rojo sincroniza los scripts de la carpeta `src/`, mientras que las partes 3D viven en el archivo del lugar de Roblox Studio. Si deseas que el mapa 3D completo también quede respaldado en GitHub:
1. En Roblox Studio ve a **Archivo → Guardar en archivo como...** (`Ctrl + Shift + S`).
2. Guárdalo dentro de esta carpeta como `SweetPawCafe.rbxl` (el formato binario `.rbxl` es ligero e ideal para Git).
3. Agrégalo a tu commit junto con el código (`git add . && git commit -m "Add Sweet Paw & Matcha Cafe"`).
