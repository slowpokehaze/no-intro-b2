# no-intro-b2

Убираем стартовые заставки (логотипы 2K, Gearbox, NVidia, GamesVoice) в **Borderlands 2** на PC.

Удаляем стартовые заставки (2K, Gearbox, NVidia, GamesVoice logo videos) в **Borderlands 2** на ПК.

---

## Почему не работает `StartupMovies.txt`

Классический совет — положить `StartupMovies.txt` в `Documents\My Games\Borderlands 2\WillowGame\Config`.
В актуальной версии игры (включая ремастер 4K-роликов) этот файл **игнорируется**.
Список роликов игра берёт из секции `[FullScreenMovie]` в `WillowEngine.ini`.

The classic `StartupMovies.txt` trick does **not** work in current builds.
The game reads the movie list from the `[FullScreenMovie]` section of `WillowEngine.ini`.

---

## Как убрать вручную

1. **Закройте игру** (иначе при выходе она перезапишет конфиг обратно).
2. Откройте файл:

   ```
   %USERPROFILE%\Documents\My Games\Borderlands 2\WillowGame\Config\WillowEngine.ini
   ```

3. Найдите секцию `[FullScreenMovie]` (~строка 1384) и **удалите все строки**, начинающиеся с `StartupMovies=`:

   ```ini
   [FullScreenMovie]
   bForceNoMovies=FALSE
   ; УДАЛИТЬ эти строки:
   StartupMovies=GamesVoice_Logo
   StartupMovies=2K_logo
   StartupMovies=Gearbox_logo
   StartupMovies=Loading
   ```

4. Сохраните файл и запустите игру — она стартует сразу в главное меню.

> Строки не вернутся сами: игра читает конфиг при запуске, а сохраняет уже
> без них. Они появятся снова только если вы удалите папку
> `Documents\My Games\Borderlands 2` целиком — тогда просто повторите фикс.
>
> Строка `StartupMovies=Loading` отвечает за экран загрузки, а не за рекламу —
> её можно оставить, если хотите видеть прогресс загрузки.

---

## Автоматический фикс (PowerShell)

Один скрипт делает всё: бэкап + удаление строк. Тот же скрипт с ключом `-Restore` возвращает всё как было.

```powershell
# убрать заставки
.\no-intro-b2.ps1

# вернуть заставки обратно
.\no-intro-b2.ps1 -Restore
```

Скрипт:

- проверяет, что игра не запущена;
- делает бэкап `WillowEngine.ini` → `WillowEngine.ini.no-intro-bak`;
- убирает / восстанавливает строки `StartupMovies=`.

---

## English (short version)

1. Close the game.
2. Edit `%USERPROFILE%\Documents\My Games\Borderlands 2\WillowGame\Config\WillowEngine.ini`.
3. In the `[FullScreenMovie]` section, delete every line starting with `StartupMovies=`.
4. Save and launch — the game boots straight to the main menu.

`StartupMovies=Loading` is the loading screen, not an ad — you may keep it.

---

## Совместимость / Compatibility

- Borderlands 2 (Steam / Epic)
- Borderlands: The Pre-Sequel — то же самое, файл `WillowEngine.ini` в
  `Documents\My Games\Borderlands The Pre-Sequel\WillowGame\Config`.

Лицензия: MIT
