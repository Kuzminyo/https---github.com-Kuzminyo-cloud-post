--!strict
-- Центральный конфиг баланса «Облачной почты».
-- Все числа игры здесь. Изменяя этот файл, меняешь экономику и progresсию.
-- Используется сервером (DeliveryService, UpgradeService, ProgressionService)
-- и клиентом (для отображения UI, не для расчёта наград).

export type IslandDifficulty = "Tutorial" | "Easy" | "Medium" | "MediumPlus" | "Hard" | "HardPlus"

export type PackageType = "Normal" | "Fragile" | "Urgent"

export type UpgradeType = "GliderSpeed" | "GliderStamina" | "BagSlot"

local Balance = {}

-- ============================================================
-- ЭКОНОМИКА: награды за доставку
-- ============================================================
Balance.CoinRewardBase = 15 :: number
Balance.CoinRewardMin = 10 :: number
Balance.CoinRewardMax = 30 :: number

Balance.FragileMultiplier = 2 :: number
Balance.UrgentMultiplier = 1.5 :: number

Balance.SpeedBonusMax = 10 :: number -- максимальный бонус за скорость
Balance.StreakBonusPerDelivery = 5 :: number -- за доставку в серии без падений
Balance.FallPenaltyFraction = 0.3 :: number -- доля награды, снимаемая при падении

-- ============================================================
-- УЛУЧШЕНИЯ: стоимость по уровням
-- ============================================================
Balance.GliderSpeedCosts = {50, 150, 300, 500} :: {number}
Balance.GliderStaminaCosts = {40, 120, 250, 400} :: {number}
Balance.BagSlotCosts = {100, 300, 700} :: {number}

-- Максимальный уровень каждого улучшения
Balance.MaxGliderSpeedLevel = 5 :: number
Balance.MaxGliderStaminaLevel = 5 :: number
Balance.MaxBagSlotLevel = 4 :: number

-- ============================================================
-- ОСТРОВА: стоимость и требуемый уровень для открытия
-- Индекс 1 = остров 2, ..., индекс 4 = остров 5
-- ============================================================
Balance.IslandUnlockCost = {200, 500, 1200, 2500} :: {number}
Balance.IslandUnlockLevel = {2, 4, 7, 10} :: {number}
Balance.TotalIslands = 5 :: number

-- ============================================================
-- XP И УРОВЕНЬ ПОЧТАЛЬОНА
-- XP на следующий уровень: 50 * level ^ 1.5
-- ============================================================
Balance.XPBasePerDelivery = 10 :: number
Balance.XPMaxPerDelivery = 25 :: number

function Balance.XPForNextLevel(currentLevel: number): number
	return math.floor(50 * currentLevel ^ 1.5)
end

-- ============================================================
-- ДОСТАВКА: лимиты времени
-- ============================================================
Balance.UrgentTimeLimitSeconds = 90 :: number
Balance.NormalTimeLimitSeconds = nil :: (nil | number) -- нет жёсткого лимита, только бонус за скорость

-- ============================================================
-- ЕЖЕДНЕВНЫЕ ЗАДАНИЯ (MPV: 3 шт.)
-- ============================================================
Balance.DailyQuestCount = 3 :: number

-- ============================================================
-- МНОГОПОЛЬЗОВАТЕЛЬСТВО
-- ============================================================
Balance.MaxPlayersPerServer = 12 :: number

-- ============================================================
-- МОНЕТИЗАЦИЯ (ID продуктов заполняются после создания в Studio)
-- ============================================================
-- Game Passes
Balance.GamePassDoubleCoins = 0 :: number
Balance.GamePassBigBag = 0 :: number
Balance.GamePassGliderSkin = 0 :: number

-- Developer Products
Balance.DevProductCoinPackSmall = 0 :: number
Balance.DevProductCoinPackMedium = 0 :: number
Balance.DevProductCoinPackLarge = 0 :: number

return Balance
