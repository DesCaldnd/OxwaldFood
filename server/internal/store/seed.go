package store

import (
	"context"
	"fmt"
	"time"

	pb "github.com/oxwald/oxwaldfood/server/gen/oxwaldfood/v1"
)

type seedCategory struct {
	ID                  string
	Slug                string
	TitleRu             string
	RequiresChestnyZnak bool
	ExpiryPolicy        pb.ExpiryPolicy
	FreezePolicy        pb.FreezePolicy
	FreezeNoteRu        string
	ShelfDaysFridge     int32
	ShelfDaysPantry     int32
	ShelfDaysFreezer    int32
	AfterOpenHours      int32
	IconKey             string
	DefaultZone         pb.StorageZone
}

type seedProduct struct {
	ID           string
	IsWeighted   bool
	Title        string
	Variety      string
	CategoryID   string
	Kcal100g     float64
	Proteins100g float64
	Fats100g     float64
	Carbs100g    float64
	IconKey      string
}

var defaultCategories = []seedCategory{
	{
		ID:                  "cat-milk-cream",
		Slug:                "milk_cream",
		TitleRu:             "Молоко и сливки",
		RequiresChestnyZnak: true,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_PACKAGE_DATE,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_WARN_QUALITY,
		FreezeNoteRu:        "При заморозке молоко и сливки могут расслоиться — подойдут для выпечки и готовки",
		ShelfDaysFridge:     10,
		ShelfDaysPantry:     0,
		ShelfDaysFreezer:    60,
		AfterOpenHours:      72,
		IconKey:             "milk",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_FRIDGE,
	},
	{
		ID:                  "cat-fermented-dairy",
		Slug:                "fermented_dairy",
		TitleRu:             "Кисломолочные и йогурты",
		RequiresChestnyZnak: true,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_PACKAGE_DATE,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_WARN_QUALITY,
		FreezeNoteRu:        "Кисломолочные продукты после разморозки расслаиваются, лучше использовать в смузи или тесте",
		ShelfDaysFridge:     12,
		ShelfDaysPantry:     0,
		ShelfDaysFreezer:    30,
		AfterOpenHours:      24,
		IconKey:             "yogurt",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_FRIDGE,
	},
	{
		ID:                  "cat-sour-cream-cottage",
		Slug:                "sour_cream_cottage",
		TitleRu:             "Сметана и творог",
		RequiresChestnyZnak: true,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_PACKAGE_DATE,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_FORBIDDEN,
		FreezeNoteRu:        "Сметана и мягкий творог теряют структуру и расслаиваются при заморозке",
		ShelfDaysFridge:     10,
		ShelfDaysPantry:     0,
		ShelfDaysFreezer:    0,
		AfterOpenHours:      48,
		IconKey:             "cottage_cheese",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_FRIDGE,
	},
	{
		ID:                  "cat-hard-cheese",
		Slug:                "hard_cheese",
		TitleRu:             "Сыры твёрдые и полутвёрдые",
		RequiresChestnyZnak: true,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_PACKAGE_DATE,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_ALLOWED,
		FreezeNoteRu:        "Сыры хорошо хранятся в морозилке до 90 дней, удобно натереть заранее",
		ShelfDaysFridge:     21,
		ShelfDaysPantry:     0,
		ShelfDaysFreezer:    90,
		AfterOpenHours:      120,
		IconKey:             "cheese",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_FRIDGE,
	},
	{
		ID:                  "cat-butter",
		Slug:                "butter",
		TitleRu:             "Сливочное масло",
		RequiresChestnyZnak: true,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_PACKAGE_DATE,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_ALLOWED,
		FreezeNoteRu:        "Сливочное масло отлично переносит заморозку до 120 дней в герметичной упаковке",
		ShelfDaysFridge:     30,
		ShelfDaysPantry:     0,
		ShelfDaysFreezer:    120,
		AfterOpenHours:      0,
		IconKey:             "butter",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_FRIDGE,
	},
	{
		ID:                  "cat-drinks-water",
		Slug:                "drinks_water",
		TitleRu:             "Вода и напитки/соки",
		RequiresChestnyZnak: true,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_PACKAGE_DATE,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_FORBIDDEN,
		FreezeNoteRu:        "Жидкость в закрытой таре разорвёт упаковку при заморозке",
		ShelfDaysFridge:     30,
		ShelfDaysPantry:     180,
		ShelfDaysFreezer:    0,
		AfterOpenHours:      72,
		IconKey:             "bottle",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_PANTRY,
	},
	{
		ID:                  "cat-canned-caviar",
		Slug:                "canned_caviar",
		TitleRu:             "Консервы и икра",
		RequiresChestnyZnak: true,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_PACKAGE_DATE,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_FORBIDDEN,
		FreezeNoteRu:        "Консервы в закрытых банках нельзя замораживать — банка может лопнуть",
		ShelfDaysFridge:     180,
		ShelfDaysPantry:     365,
		ShelfDaysFreezer:    0,
		AfterOpenHours:      72,
		IconKey:             "can",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_PANTRY,
	},
	{
		ID:                  "cat-vegetable-oils",
		Slug:                "vegetable_oils",
		TitleRu:             "Растительные масла",
		RequiresChestnyZnak: true,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_PACKAGE_DATE,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_FORBIDDEN,
		FreezeNoteRu:        "Растительные масла мутнеют и теряют вкус при заморозке",
		ShelfDaysFridge:     0,
		ShelfDaysPantry:     180,
		ShelfDaysFreezer:    0,
		AfterOpenHours:      0,
		IconKey:             "oil",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_PANTRY,
	},
	{
		ID:                  "cat-fresh-vegetables",
		Slug:                "fresh_vegetables",
		TitleRu:             "Свежие овощи",
		RequiresChestnyZnak: false,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_AUTO_BY_CATEGORY,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_FORBIDDEN,
		FreezeNoteRu:        "Свежие водянистые овощи потеряют текстуру и превратятся в кашу",
		ShelfDaysFridge:     7,
		ShelfDaysPantry:     3,
		ShelfDaysFreezer:    0,
		AfterOpenHours:      0,
		IconKey:             "vegetable",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_FRIDGE,
	},
	{
		ID:                  "cat-root-vegetables",
		Slug:                "root_vegetables",
		TitleRu:             "Корнеплоды",
		RequiresChestnyZnak: false,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_AUTO_BY_CATEGORY,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_FORBIDDEN,
		FreezeNoteRu:        "Сырой картофель и корнеплоды темнеют и становятся сладкими/водянистыми при заморозке",
		ShelfDaysFridge:     14,
		ShelfDaysPantry:     21,
		ShelfDaysFreezer:    0,
		AfterOpenHours:      0,
		IconKey:             "potato",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_PANTRY,
	},
	{
		ID:                  "cat-fresh-herbs",
		Slug:                "fresh_herbs",
		TitleRu:             "Свежая зелень",
		RequiresChestnyZnak: false,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_AUTO_BY_CATEGORY,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_ALLOWED,
		FreezeNoteRu:        "Зелень можно мелко нарезать и заморозить на 90 дней",
		ShelfDaysFridge:     5,
		ShelfDaysPantry:     0,
		ShelfDaysFreezer:    90,
		AfterOpenHours:      0,
		IconKey:             "herb",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_FRIDGE,
	},
	{
		ID:                  "cat-fruits-citrus",
		Slug:                "fruits_citrus",
		TitleRu:             "Фрукты и цитрусовые",
		RequiresChestnyZnak: false,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_AUTO_BY_CATEGORY,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_WARN_QUALITY,
		FreezeNoteRu:        "После разморозки фрукты станут мягкими — лучше использовать для смузи, компотов и выпечки",
		ShelfDaysFridge:     10,
		ShelfDaysPantry:     5,
		ShelfDaysFreezer:    90,
		AfterOpenHours:      0,
		IconKey:             "fruit",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_FRIDGE,
	},
	{
		ID:                  "cat-berries",
		Slug:                "berries",
		TitleRu:             "Ягоды",
		RequiresChestnyZnak: false,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_AUTO_BY_CATEGORY,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_ALLOWED,
		FreezeNoteRu:        "Ягоды отлично сохраняют вкус и витамины при заморозке до 180 дней",
		ShelfDaysFridge:     3,
		ShelfDaysPantry:     0,
		ShelfDaysFreezer:    180,
		AfterOpenHours:      0,
		IconKey:             "berry",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_FRIDGE,
	},
	{
		ID:                  "cat-meat-poultry",
		Slug:                "meat_poultry",
		TitleRu:             "Птица и мясо охлаждённое",
		RequiresChestnyZnak: false,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_PACKAGE_DATE,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_ALLOWED,
		FreezeNoteRu:        "Охлаждённое мясо и птицу можно заморозить до 120 дней в герметичном пакете",
		ShelfDaysFridge:     3,
		ShelfDaysPantry:     0,
		ShelfDaysFreezer:    120,
		AfterOpenHours:      24,
		IconKey:             "meat",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_FRIDGE,
	},
	{
		ID:                  "cat-fish-seafood",
		Slug:                "fish_seafood",
		TitleRu:             "Рыба и морепродукты",
		RequiresChestnyZnak: false,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_PACKAGE_DATE,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_ALLOWED,
		FreezeNoteRu:        "Рыбу и морепродукты можно заморозить до 90 дней в герметичной упаковке",
		ShelfDaysFridge:     3,
		ShelfDaysPantry:     0,
		ShelfDaysFreezer:    90,
		AfterOpenHours:      48,
		IconKey:             "fish",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_FRIDGE,
	},
	{
		ID:                  "cat-eggs",
		Slug:                "eggs",
		TitleRu:             "Яйца",
		RequiresChestnyZnak: false,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_PACKAGE_DATE,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_FORBIDDEN,
		FreezeNoteRu:        "Яйца в скорлупе лопнут при заморозке",
		ShelfDaysFridge:     25,
		ShelfDaysPantry:     0,
		ShelfDaysFreezer:    0,
		AfterOpenHours:      0,
		IconKey:             "egg",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_FRIDGE,
	},
	{
		ID:                  "cat-bread-bakery",
		Slug:                "bread_bakery",
		TitleRu:             "Хлеб и выпечка",
		RequiresChestnyZnak: false,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_AUTO_BY_CATEGORY,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_ALLOWED,
		FreezeNoteRu:        "Хлеб и выпечку удобно заморозить ломтиками на срок до 90 дней",
		ShelfDaysFridge:     6,
		ShelfDaysPantry:     4,
		ShelfDaysFreezer:    90,
		AfterOpenHours:      0,
		IconKey:             "bread",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_PANTRY,
	},
	{
		ID:                  "cat-semi-finished",
		Slug:                "semi_finished",
		TitleRu:             "Полуфабрикаты",
		RequiresChestnyZnak: false,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_PACKAGE_DATE,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_ALLOWED,
		FreezeNoteRu:        "Полуфабрикаты можно замораживать в герметичной упаковке до 90 дней",
		ShelfDaysFridge:     3,
		ShelfDaysPantry:     0,
		ShelfDaysFreezer:    90,
		AfterOpenHours:      24,
		IconKey:             "semi_finished",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_FREEZER,
	},
	{
		ID:                  "cat-sauces-grocery",
		Slug:                "sauces_grocery",
		TitleRu:             "Соусы и бакалея",
		RequiresChestnyZnak: false,
		ExpiryPolicy:        pb.ExpiryPolicy_EXPIRY_POLICY_PACKAGE_DATE,
		FreezePolicy:        pb.FreezePolicy_FREEZE_POLICY_FORBIDDEN,
		FreezeNoteRu:        "Соусы расслаиваются при заморозке, а стеклянная тара может лопнуть",
		ShelfDaysFridge:     60,
		ShelfDaysPantry:     90,
		ShelfDaysFreezer:    0,
		AfterOpenHours:      120,
		IconKey:             "sauce",
		DefaultZone:         pb.StorageZone_STORAGE_ZONE_PANTRY,
	},
}

var defaultProducts = []seedProduct{
	// Root vegetables
	{ID: "prod-seed-potato-regular", IsWeighted: true, Title: "Картофель", Variety: "Обыкновенный", CategoryID: "cat-root-vegetables", Kcal100g: 77, Proteins100g: 2.0, Fats100g: 0.4, Carbs100g: 16.3, IconKey: "potato"},
	{ID: "prod-seed-potato-red", IsWeighted: true, Title: "Картофель", Variety: "Красный", CategoryID: "cat-root-vegetables", Kcal100g: 74, Proteins100g: 1.9, Fats100g: 0.1, Carbs100g: 16.0, IconKey: "potato"},
	{ID: "prod-seed-potato-young", IsWeighted: true, Title: "Картофель", Variety: "Молодой", CategoryID: "cat-root-vegetables", Kcal100g: 66, Proteins100g: 2.1, Fats100g: 0.2, Carbs100g: 14.5, IconKey: "potato"},
	{ID: "prod-seed-carrot-washed", IsWeighted: true, Title: "Морковь", Variety: "Мытая", CategoryID: "cat-root-vegetables", Kcal100g: 35, Proteins100g: 1.3, Fats100g: 0.1, Carbs100g: 6.9, IconKey: "carrot"},
	{ID: "prod-seed-onion-yellow", IsWeighted: true, Title: "Лук репчатый", Variety: "Жёлтый", CategoryID: "cat-root-vegetables", Kcal100g: 41, Proteins100g: 1.4, Fats100g: 0.2, Carbs100g: 8.2, IconKey: "onion"},
	{ID: "prod-seed-onion-red", IsWeighted: true, Title: "Лук", Variety: "Красный сладкий", CategoryID: "cat-root-vegetables", Kcal100g: 42, Proteins100g: 1.4, Fats100g: 0.1, Carbs100g: 9.1, IconKey: "onion"},
	{ID: "prod-seed-onion-green", IsWeighted: true, Title: "Лук зелёный", Variety: "Свежий пучок", CategoryID: "cat-fresh-herbs", Kcal100g: 20, Proteins100g: 1.3, Fats100g: 0.1, Carbs100g: 4.3, IconKey: "herb"},
	{ID: "prod-seed-garlic", IsWeighted: true, Title: "Чеснок", Variety: "Свежий", CategoryID: "cat-root-vegetables", Kcal100g: 149, Proteins100g: 6.5, Fats100g: 0.5, Carbs100g: 29.9, IconKey: "garlic"},

	// Fresh vegetables
	{ID: "prod-seed-tomato-cherry", IsWeighted: true, Title: "Томаты", Variety: "Черри", CategoryID: "cat-fresh-vegetables", Kcal100g: 18, Proteins100g: 0.9, Fats100g: 0.2, Carbs100g: 3.9, IconKey: "tomato"},
	{ID: "prod-seed-tomato-pink", IsWeighted: true, Title: "Томаты", Variety: "Розовые", CategoryID: "cat-fresh-vegetables", Kcal100g: 20, Proteins100g: 1.1, Fats100g: 0.2, Carbs100g: 3.8, IconKey: "tomato"},
	{ID: "prod-seed-tomato-plum", IsWeighted: true, Title: "Томаты", Variety: "Сливовидные", CategoryID: "cat-fresh-vegetables", Kcal100g: 19, Proteins100g: 1.0, Fats100g: 0.2, Carbs100g: 3.7, IconKey: "tomato"},
	{ID: "prod-seed-cucumber-short", IsWeighted: true, Title: "Огурцы", Variety: "Короткоплодные", CategoryID: "cat-fresh-vegetables", Kcal100g: 15, Proteins100g: 0.8, Fats100g: 0.1, Carbs100g: 2.8, IconKey: "cucumber"},
	{ID: "prod-seed-cucumber-long", IsWeighted: true, Title: "Огурцы", Variety: "Длинноплодные", CategoryID: "cat-fresh-vegetables", Kcal100g: 14, Proteins100g: 0.7, Fats100g: 0.1, Carbs100g: 2.5, IconKey: "cucumber"},
	{ID: "prod-seed-bell-pepper", IsWeighted: true, Title: "Перец сладкий", Variety: "Болгарский", CategoryID: "cat-fresh-vegetables", Kcal100g: 27, Proteins100g: 1.3, Fats100g: 0.1, Carbs100g: 5.3, IconKey: "pepper"},
	{ID: "prod-seed-cabbage-white", IsWeighted: true, Title: "Капуста", Variety: "Белокочанная", CategoryID: "cat-fresh-vegetables", Kcal100g: 28, Proteins100g: 1.8, Fats100g: 0.1, Carbs100g: 4.7, IconKey: "cabbage"},
	{ID: "prod-seed-broccoli", IsWeighted: true, Title: "Брокколи", Variety: "Свежая", CategoryID: "cat-fresh-vegetables", Kcal100g: 34, Proteins100g: 2.8, Fats100g: 0.4, Carbs100g: 6.6, IconKey: "broccoli"},
	{ID: "prod-seed-zucchini", IsWeighted: true, Title: "Кабачки", Variety: "Молодые", CategoryID: "cat-fresh-vegetables", Kcal100g: 24, Proteins100g: 0.6, Fats100g: 0.3, Carbs100g: 4.6, IconKey: "zucchini"},
	{ID: "prod-seed-eggplant", IsWeighted: true, Title: "Баклажаны", Variety: "Свежие", CategoryID: "cat-fresh-vegetables", Kcal100g: 25, Proteins100g: 1.2, Fats100g: 0.1, Carbs100g: 4.5, IconKey: "eggplant"},

	// Herbs & salad
	{ID: "prod-seed-dill", IsWeighted: true, Title: "Укроп", Variety: "Свежий", CategoryID: "cat-fresh-herbs", Kcal100g: 40, Proteins100g: 2.5, Fats100g: 0.5, Carbs100g: 6.3, IconKey: "herb"},
	{ID: "prod-seed-parsley", IsWeighted: true, Title: "Петрушка", Variety: "Свежая", CategoryID: "cat-fresh-herbs", Kcal100g: 49, Proteins100g: 3.7, Fats100g: 0.4, Carbs100g: 7.6, IconKey: "herb"},
	{ID: "prod-seed-cilantro", IsWeighted: true, Title: "Кинза", Variety: "Свежая", CategoryID: "cat-fresh-herbs", Kcal100g: 23, Proteins100g: 2.1, Fats100g: 0.5, Carbs100g: 3.7, IconKey: "herb"},
	{ID: "prod-seed-iceberg", IsWeighted: true, Title: "Салат", Variety: "Айсберг", CategoryID: "cat-fresh-vegetables", Kcal100g: 14, Proteins100g: 0.9, Fats100g: 0.1, Carbs100g: 3.0, IconKey: "salad"},

	// Fruits & citrus
	{ID: "prod-seed-apple-granny", IsWeighted: true, Title: "Яблоки", Variety: "Гренни Смит", CategoryID: "cat-fruits-citrus", Kcal100g: 52, Proteins100g: 0.4, Fats100g: 0.2, Carbs100g: 13.6, IconKey: "apple"},
	{ID: "prod-seed-apple-gala", IsWeighted: true, Title: "Яблоки", Variety: "Гала", CategoryID: "cat-fruits-citrus", Kcal100g: 57, Proteins100g: 0.3, Fats100g: 0.2, Carbs100g: 14.0, IconKey: "apple"},
	{ID: "prod-seed-banana", IsWeighted: true, Title: "Бананы", Variety: "Свежие", CategoryID: "cat-fruits-citrus", Kcal100g: 89, Proteins100g: 1.1, Fats100g: 0.3, Carbs100g: 22.8, IconKey: "banana"},
	{ID: "prod-seed-pear-conference", IsWeighted: true, Title: "Груши", Variety: "Конференц", CategoryID: "cat-fruits-citrus", Kcal100g: 57, Proteins100g: 0.4, Fats100g: 0.3, Carbs100g: 15.2, IconKey: "pear"},
	{ID: "prod-seed-orange", IsWeighted: true, Title: "Апельсины", Variety: "Сладкие", CategoryID: "cat-fruits-citrus", Kcal100g: 47, Proteins100g: 0.9, Fats100g: 0.2, Carbs100g: 11.8, IconKey: "orange"},
	{ID: "prod-seed-tangerine", IsWeighted: true, Title: "Мандарины", Variety: "Свежие", CategoryID: "cat-fruits-citrus", Kcal100g: 53, Proteins100g: 0.8, Fats100g: 0.3, Carbs100g: 13.3, IconKey: "orange"},
	{ID: "prod-seed-lemon", IsWeighted: true, Title: "Лимоны", Variety: "Свежие", CategoryID: "cat-fruits-citrus", Kcal100g: 29, Proteins100g: 1.1, Fats100g: 0.3, Carbs100g: 9.3, IconKey: "lemon"},
	{ID: "prod-seed-avocado", IsWeighted: true, Title: "Авокадо", Variety: "Хасс", CategoryID: "cat-fruits-citrus", Kcal100g: 160, Proteins100g: 2.0, Fats100g: 14.7, Carbs100g: 8.5, IconKey: "avocado"},
	{ID: "prod-seed-grapes", IsWeighted: true, Title: "Виноград", Variety: "Кишмиш", CategoryID: "cat-fruits-citrus", Kcal100g: 69, Proteins100g: 0.7, Fats100g: 0.2, Carbs100g: 18.1, IconKey: "grape"},

	// Berries
	{ID: "prod-seed-strawberry", IsWeighted: true, Title: "Клубника", Variety: "Свежая", CategoryID: "cat-berries", Kcal100g: 32, Proteins100g: 0.7, Fats100g: 0.3, Carbs100g: 7.7, IconKey: "berry"},
	{ID: "prod-seed-blueberry", IsWeighted: true, Title: "Голубика", Variety: "Свежая", CategoryID: "cat-berries", Kcal100g: 57, Proteins100g: 0.7, Fats100g: 0.3, Carbs100g: 14.5, IconKey: "berry"},

	// Meat & poultry
	{ID: "prod-seed-chicken-fillet", IsWeighted: true, Title: "Куриное филе", Variety: "Охлаждённое", CategoryID: "cat-meat-poultry", Kcal100g: 113, Proteins100g: 23.6, Fats100g: 1.9, Carbs100g: 0.4, IconKey: "meat"},
	{ID: "prod-seed-turkey-fillet", IsWeighted: true, Title: "Индейка филе", Variety: "Охлаждённое", CategoryID: "cat-meat-poultry", Kcal100g: 104, Proteins100g: 21.6, Fats100g: 1.5, Carbs100g: 0.0, IconKey: "meat"},
	{ID: "prod-seed-minced-homemade", IsWeighted: true, Title: "Фарш домашний", Variety: "Говядина/свинина", CategoryID: "cat-meat-poultry", Kcal100g: 254, Proteins100g: 17.2, Fats100g: 20.4, Carbs100g: 0.0, IconKey: "meat"},
	{ID: "prod-seed-beef-tenderloin", IsWeighted: true, Title: "Говядина", Variety: "Вырезка охлаждённая", CategoryID: "cat-meat-poultry", Kcal100g: 158, Proteins100g: 22.2, Fats100g: 7.1, Carbs100g: 0.0, IconKey: "meat"},
	{ID: "prod-seed-pork-neck", IsWeighted: true, Title: "Свинина", Variety: "Шея охлаждённая", CategoryID: "cat-meat-poultry", Kcal100g: 267, Proteins100g: 16.0, Fats100g: 22.5, Carbs100g: 0.0, IconKey: "meat"},

	// Fish & seafood
	{ID: "prod-seed-salmon-fillet", IsWeighted: true, Title: "Лосось/форель филе", Variety: "Охлаждённое", CategoryID: "cat-fish-seafood", Kcal100g: 208, Proteins100g: 20.4, Fats100g: 13.4, Carbs100g: 0.0, IconKey: "fish"},

	// Bread & bakery
	{ID: "prod-seed-bread-borodinsky", IsWeighted: false, Title: "Хлеб бородинский", Variety: "Ржано-пшеничный", CategoryID: "cat-bread-bakery", Kcal100g: 207, Proteins100g: 6.9, Fats100g: 1.3, Carbs100g: 40.7, IconKey: "bread"},
	{ID: "prod-seed-bread-baton", IsWeighted: false, Title: "Батон нарезной", Variety: "Пшеничный", CategoryID: "cat-bread-bakery", Kcal100g: 265, Proteins100g: 7.5, Fats100g: 2.9, Carbs100g: 51.4, IconKey: "bread"},

	// Cheese & eggs
	{ID: "prod-seed-cheese-bulk", IsWeighted: true, Title: "Сыр полутвёрдый", Variety: "Развесной", CategoryID: "cat-hard-cheese", Kcal100g: 352, Proteins100g: 25.0, Fats100g: 27.5, Carbs100g: 0.0, IconKey: "cheese"},
	{ID: "prod-seed-eggs-c1", IsWeighted: false, Title: "Яйца куриные", Variety: "С1", CategoryID: "cat-eggs", Kcal100g: 157, Proteins100g: 12.7, Fats100g: 11.5, Carbs100g: 0.7, IconKey: "egg"},
}

// Seed idempotently upserts default categories, popular Russian products, and
// creates the initial default shopping list if no shopping lists exist yet.
func (s *Store) Seed(ctx context.Context) error {
	tx, err := s.db.BeginTx(ctx, nil)
	if err != nil {
		return fmt.Errorf("begin seed tx: %w", err)
	}
	defer func() { _ = tx.Rollback() }()

	for _, c := range defaultCategories {
		_, err := tx.ExecContext(ctx, `
			INSERT INTO categories (
				id, slug, title_ru, requires_chestny_znak, expiry_policy, freeze_policy,
				freeze_note_ru, shelf_days_fridge, shelf_days_pantry, shelf_days_freezer,
				after_open_hours, icon_key, default_zone
			) VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13)
			ON CONFLICT (id) DO UPDATE SET
				slug = EXCLUDED.slug,
				title_ru = EXCLUDED.title_ru,
				requires_chestny_znak = EXCLUDED.requires_chestny_znak,
				expiry_policy = EXCLUDED.expiry_policy,
				freeze_policy = EXCLUDED.freeze_policy,
				freeze_note_ru = EXCLUDED.freeze_note_ru,
				shelf_days_fridge = EXCLUDED.shelf_days_fridge,
				shelf_days_pantry = EXCLUDED.shelf_days_pantry,
				shelf_days_freezer = EXCLUDED.shelf_days_freezer,
				after_open_hours = EXCLUDED.after_open_hours,
				icon_key = EXCLUDED.icon_key,
				default_zone = EXCLUDED.default_zone
		`,
			c.ID, c.Slug, c.TitleRu, c.RequiresChestnyZnak, int32(c.ExpiryPolicy), int32(c.FreezePolicy),
			c.FreezeNoteRu, c.ShelfDaysFridge, c.ShelfDaysPantry, c.ShelfDaysFreezer,
			c.AfterOpenHours, c.IconKey, int32(c.DefaultZone),
		)
		if err != nil {
			return fmt.Errorf("seed category %s: %w", c.Slug, err)
		}
	}

	now := time.Now().Unix()
	for _, p := range defaultProducts {
		_, err := tx.ExecContext(ctx, `
			INSERT INTO products_catalog (
				id, gtin, is_weighted, title, variety, brand, category_id,
				kcal_100g, proteins_100g, fats_100g, carbs_100g, icon_key, source, updated_at_unix
			) VALUES ($1, NULL, $2, $3, $4, '', $5, $6, $7, $8, $9, $10, 'seed', $11)
			ON CONFLICT (id) DO UPDATE SET
				is_weighted = EXCLUDED.is_weighted,
				title = EXCLUDED.title,
				variety = EXCLUDED.variety,
				category_id = EXCLUDED.category_id,
				kcal_100g = EXCLUDED.kcal_100g,
				proteins_100g = EXCLUDED.proteins_100g,
				fats_100g = EXCLUDED.fats_100g,
				carbs_100g = EXCLUDED.carbs_100g,
				icon_key = EXCLUDED.icon_key,
				source = EXCLUDED.source
		`,
			p.ID, p.IsWeighted, p.Title, p.Variety, p.CategoryID,
			p.Kcal100g, p.Proteins100g, p.Fats100g, p.Carbs100g, p.IconKey, now,
		)
		if err != nil {
			return fmt.Errorf("seed product %s: %w", p.ID, err)
		}
	}

	// Shopping lists are user/family data and are never seeded globally.

	if err := tx.Commit(); err != nil {
		return fmt.Errorf("commit seed tx: %w", err)
	}
	return nil
}
