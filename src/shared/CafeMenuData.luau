local CafeMenuData = {}

CafeMenuData.Items = {
	{
		id = "matcha_latte",
		name = "Matcha Latte",
		emoji = "🍵",
		category = "Bebida",
		desc = "Té verde cremoso con espuma de leche",
		kind = "cup",
		mainColor = Color3.fromRGB(172, 216, 178),
		accentColor = Color3.fromRGB(252, 250, 246),
	},
	{
		id = "strawberry_milk",
		name = "Leche de Fresa",
		emoji = "🍓",
		category = "Bebida",
		desc = "Dulce leche rosa con fresas frescas",
		kind = "cup",
		mainColor = Color3.fromRGB(248, 178, 196),
		accentColor = Color3.fromRGB(255, 242, 246),
	},
	{
		id = "caramel_boba",
		name = "Boba Caramelo",
		emoji = "🧋",
		category = "Bebida",
		desc = "Té con leche y perlas dulces de tapioca",
		kind = "boba",
		mainColor = Color3.fromRGB(218, 174, 134),
		accentColor = Color3.fromRGB(92, 60, 44),
	},
	{
		id = "sakura_cupcake",
		name = "Cupcake Sakura",
		emoji = "🧁",
		category = "Postre",
		desc = "Bizcocho esponjoso con crema de cerezo",
		kind = "cupcake",
		mainColor = Color3.fromRGB(250, 192, 210),
		accentColor = Color3.fromRGB(235, 98, 118),
	},
	{
		id = "cat_macaron",
		name = "Macaron Gatito",
		emoji = "🐾",
		category = "Postre",
		desc = "Macaron pastel con orejitas de gato",
		kind = "macaron",
		mainColor = Color3.fromRGB(226, 206, 246),
		accentColor = Color3.fromRGB(255, 184, 204),
	},
	{
		id = "berry_cake",
		name = "Pastelito Fresa",
		emoji = "🍰",
		category = "Postre",
		desc = "Rebanada suave con crema batida",
		kind = "cake",
		mainColor = Color3.fromRGB(255, 244, 214),
		accentColor = Color3.fromRGB(244, 134, 156),
	},
}

CafeMenuData.SocialTableVibes = {
	"👋 Buscando nuevos amigos",
	"☕ Charla tranquila entre amigos",
	"💕 Café de dos / Cita tierna",
	"🎲 Jugando juegos de mesa",
	"📚 Grupo de estudio y lectura",
	"🎂 Celebrando un momento especial",
	"🎤 Open Mic / Contando historias",
	"🌸 Mesa abierta: ¡Siéntate con nosotros!",
}

CafeMenuData.Icebreakers = {
	"💭 ¿Cuál sería tu bebida o postre ideal en un día lluvioso?",
	"💭 Si pudieras viajar mañana a cualquier lugar, ¿a dónde irías?",
	"💭 ¿Cuál es tu canción o película reconfortante favorita?",
	"💭 ¿Prefieres el té matcha, el café dulce o la leche de fresa?",
	"💭 ¿Qué pasatiempo nuevo te encantaría aprender este año?",
	"💭 ¿Cuál es el recuerdo más bonito o divertido de tu semana?",
	"💭 Si tuvieras una cafetería propia, ¿cómo la llamarías?",
	"💭 ¿Eres más de mañanas soleadas o de atardeceres tranquilos?",
}

CafeMenuData.PlayerBadges = {
	{ id = "none", label = "Sin etiqueta" },
	{ id = "friends", label = "🌸 Buscando amigos" },
	{ id = "chat", label = "☕ Con ganas de charlar" },
	{ id = "study", label = "📚 Leyendo / Estudiando" },
	{ id = "games", label = "🎲 ¿Jugamos algo?" },
	{ id = "photos", label = "📸 Tomando fotos cute" },
	{ id = "party", label = "🎂 Celebrando hoy" },
}

return CafeMenuData
