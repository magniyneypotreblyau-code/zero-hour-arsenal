# Установка Zero Hour Arsenal 0.1.6.7

Готовый файл: **zerohourarsenal-0.1.6.7.jar**. Его не нужно распаковывать или компилировать.

Обновление 0.1.6.7 исправляет предупреждение Forge о метаданных набора ресурсов.

1. Закрой Minecraft и сделай резервную копию мира.
2. Используй профиль Minecraft 1.20.1 с Forge 47.4.10 и Java 17.
3. В папке mods этого профиля удали прежний zerohourarsenal-*.jar. Оставь одну версию Zero Hour Arsenal.
4. Скопируй новый JAR сюда:

```text
C:\Users\EGOR\AppData\Roaming\.minecraft\versions\test my mode\mods
```

5. Нужны GeckoLib 4 для Forge/Minecraft 1.20.1 и Architectury 9.2+ для той же версии Minecraft. В сборке использованы GeckoLib 4.4.9 и Architectury 9.2.14. Curios 5.9+ необязателен. Зависимости в JAR не включены.
6. Для сетевой игры поставь 0.1.6.7 и её зависимости и на сервер, и на клиент. После замены JAR полностью перезапусти игру. Проверь номер версии в списке модов.

Параметры уже существующих миров не сбрасываются. Изученные чанки сохраняются прежней системой. Данные, которые старые версии никогда не записывали, автоматически восстановить нельзя — такие места нужно посетить снова.

## Только если нужны изменения исходников

Распакуй ZIP исходников в C:\zero-hour-arsenal. Запусти BUILD-WINDOWS-17.bat либо выполни в CMD:

```bat
cd /d C:\zero-hour-arsenal
set "JAVA_HOME=C:\zero-hour-arsenal\jdk-17.0.20.1+1"
set "PATH=%JAVA_HOME%\bin;%PATH%"
java -version
javac -version
gradlew.bat clean build
```

Java и javac должны показывать 17. При первом запуске сборке нужен доступ к репозиториям Gradle/Forge и зависимостей. Автоматической установки JDK нет.

Результат:

```text
C:\zero-hour-arsenal\build\libs\zerohourarsenal-0.1.6.7.jar
```

Актуальный Windows-скрипт также копирует результат в dist\zerohourarsenal-0.1.6.7.jar. Старые BUILD-0.1.6.x.bat оставлены как история; используй BUILD-WINDOWS-17.bat или BUILD-0.1.6.7.bat.

Не запускай tools/generate_assets.py и старые миграции геометрии при обычной сборке: готовые детализированные ресурсы уже включены.
