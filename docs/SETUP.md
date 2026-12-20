# SETUP — поднимаем проект «Облачная почта» с нуля

Эта инструкция для новичка, который никогда не ставил Roblox Studio и Rojo.
Выполняй пункты строго по порядку. После каждого пункта пиши, что получилось, и присылай скриншот или текст из Output/окна, если что-то пошло не так.

---

## 0. Что будет в итоге
У тебя будет проект «Облачная почта» с кодом в папке `cloud-post`. Rojo будет synchronizировать код из папки на компьютере в Roblox Studio в реальном времени (`rojo serve`). Ты нажимаешь Play в Studio — и игра запускается.

---

## 1. Установи Roblox Studio
1. Зайди на [create.roblox.com](https://create.roblox.com) и войди в аккаунт Roblox.
2. Нажми **«Start Creating»** → **«Download Studio»**.
3. Установи Roblox Studio (стандартный установщик Windows/macOS).
4. Открой Studio и войди в аккаунт.

---

## 2. Установи инструменты командной строки (macOS)

Убедись, что у тебя установлен [Homebrew](https://brew.sh). Если нет — установи:
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Теперь установи Rojo, Wally, Selene и Stylua через [Rokit](https://github.com/JohnnyMorganz/rokit) (менеджер версий инструментов Roblox):

```bash
# Добавляем tap rokit (если ещё не добавлен)
brew tap JohnnyMorganz/rokit

# Устанавливаем rokit
brew install rokit

# Устанавливаем инструменты по версии из rokit.toml
rokit install rojo@0.7.0
rokit install wally@1.1.0
rokit install selene@1.0.0
rokit install stylua@1.0.0

# Проверяем, что всё установилось
rojo --version
wally --version
selene --version
stylua --version
```

Все команды ниже выполняй в терминале, находясь в папке проекта:
```bash
cd /Users/kuzminyo/Projects/cloud-post
```

---

## 3. Установи зависимости Wally (пакеты Roblox)
В проекте пока нет внешних библиотек, но команда нужна на будущее:
```bash
wally install
```

---

## 4. Подключи плагин Rojo в Roblox Studio
1. Открой Roblox Studio.
2. В меню сверху нажми **«View»** → **«Plugin Manager»** → **«Find Plugins»**.
3. Найди плагин **Rojo** (автор: rojo-rbx) и нажми «Install».
4. Перезапусти Studio.
5. В Studio появится панель Rojo (обычно справа или в плагинах).

---

## 5. Создай новую игру (Place) в Studio
1. File → New → Baseplate (или пустой шаблон).
2. File → Save As → сохрани как `Облачная почта.rbxl` в любую удобную папку.
   - Это **place-файл**. Всё, что не в коде (карта, модели, звуки), можно хранить тут как `.rbxm`/`.rbxmx` или оставлять внутри place-файла (см. раздел «Где хранятся карта и модели» ниже).

---

## 6. Подключи Rojo к Studio (rojo serve)
1. В терминале в папке проекта выполни:
   ```bash
   rojo serve
   ```
   Ты должен увидеть что-то вроде:
   ```
   Serving on http://127.0.0.1:41667
   ```
   Оставь терминал открытым. Rojo будет отслеживать изменения в файлах и отправлять их в Studio.

2. В Studio нажми на иконку Rojo в панели плагинов → «Connect» (или «Connect to server»).
   - Адрес: `http://127.0.0.1:41667`
   - Нажми Connect.

3. После подключения в дереве Objects (Explorer) Studio должны появиться папки:
   - `ServerScriptService` → файлы из `src/server`
   - `StarterPlayer.StarterPlayerScripts` → файлы из `src/client`
   - `ReplicatedStorage.Shared` → файлы из `src/shared`

   Если не появились — подожди 5–10 секунд и проверь Output в Studio (View → Output).

---

## 7. Включи API Services (DataStore, OrderedDataStore)
Без этого игра не сможет сохранять данные и лидерборды.

1. В Studio: **Home** → **Game Settings** (значок шестерёнки в ленте сверху).
2. Вкладка **Security**:
   - Включи **«Allow Third-Party Sales»** (нужно для Game Passes и Developer Products).
   - Включи **«Studio Access to API Services»**.
3. Вкладка **Permissions** (или то же окно Game Settings):
   - Включи **«API Services»**.
   - Включи **«DataStoreService»** и **«OrderedDataStoreService»**.
4. Нажми **Save**.

> ⚠️ DataStore работает только в опубликованной игре или при тестировании через «Start Server» в Studio с включённым API Services. При обычном «Play Solo» DataStore может не работать (это нормально).

---

## 8. Проверь линтер и форматирование (опционально, но рекомендуется)
В терминале в папке проекта:
```bash
selene src
stylua src
```
Должно пройти без ошибок. Если есть ошибки — исправь и запусти снова.

---

## 9. Где хранятся карта, модели, звуки, UI
Всё логическое создание мира (острова, платформы, потоки ветра, чекпоинты, точки доставки) делается **кодом** из `src/shared/Config/Islands/*.luau` через серверный `WorldBuilder`. В Studio ничего не строим вручную.

Если понадобятся 3D-модели, звуки или готовый UI из Studio:
- Сохраняй их как `.rbxm` или `.rbxmx` в папку проекта (например, `assets/`).
- Или оставляй прямо в place-файле `.rbxl` — они не перезаписываются Rojo (Rojo трогает только папки из `default.project.json`).
- **Важно:** не меняй вручную то, что Rojo синхронизирует (код из `src/`), иначе при следующем `rojo serve` изменения затрутся.

---

## 10. Стоп-точка №1 — что ты должен сделать и прислать мне

Выполни пункты 1–8 выше. Затем:

1. В Studio нажми **Play** (или **Start Server**).
2. Открой **Output** (View → Output).
3. Сообщи мне:
   - Установились ли rojo, wally, selene, stylua (пришли `rojo --version` и т.п. если хочешь).
   - Подключился ли Rojo к Studio (появились ли папки в Explorer).
   - Что написано в Output при нажатии Play (ошибки или всё чисто).
   - Включены ли API Services / DataStore в Game Settings.

Когда пришлёшь результат — я перейду к Этапу 4 (первый вертикальный срез: WorldBuilder, хаб, остров, спавн, чекпоинт).

---

## Полезные команды (запомни)

| Команда | Зачем |
|---------|-------|
| `rojo serve` | Запускает синхронизацию кода в Studio |
| `selene src` | Проверяет код на ошибки (линтер) |
| `stylua src` | Форматирует код по стандарту |
| `wally install` | Устанавливает зависимости Wally |
