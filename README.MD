```markdown
# ModeliZbroia (Capacitor APK Wrapper)

Этот проект упаковывает статический сайт в APK через [Capacitor](https://capacitorjs.com/).

---

## 📂 Структура проекта

```
project-root/
├─ public/
│  ├─ website/
│  │  ├─ modeli/
│  │  │  ├─ index.html     ← стартовая страница
│  │  │  └─ ... (html/js/css/gltf/bin/…)
│  │  └─ ... другие файлы сайта
│  └─ index.html           ← заглушка-редирект или копия index
├─ capacitor.config.json
├─ package.json
└─ android/                ← создаётся автоматически
```

---

## ⚙️ Конфигурация

`capacitor.config.json` (пример):

```json
{
  "appId": "com.example.myapp",
  "appName": "ModeliZbroia",
  "webDir": "public/website",
  "bundledWebRuntime": false,
  "server": {
    "startPath": "/modeli/index.html",
    "cleartext": true
  },
  "android": {
    "backgroundColor": "#ffffff"
  }
}
```

---

## 🚀 Основные команды

### Установка зависимостей (один раз)
```bash
npm install @capacitor/core
npm install -D @capacitor/cli @capacitor/android
```

### Добавить Android-платформу (первый раз)
```bash
npx cap add android
```

> Если нужно пересоздать проект Android:
> ```bash
> rm -rf android
> npx cap add android
> ```

### После каждой правки сайта
```bash
npx cap copy android
```

### Если меняли конфиг или плагины
```bash
npx cap sync android
```

### Открыть Android Studio
```bash
npx cap open android
```

---

## ▶️ Запуск приложения

### Через Android Studio
1. Подключи телефон (с USB Debugging) или запусти эмулятор.
2. В Android Studio выбери устройство.
3. Нажми **Run ▶**.

### Через CLI
```bash
cd android
./gradlew installDebug   # сборка и установка на подключённое устройство
```

---

## 📦 Сборка APK / AAB

### Debug APK
```bash
cd android
./gradlew assembleDebug
```
APK будет в:  
`android/app/build/outputs/apk/debug/app-debug.apk`

### Release APK / AAB
В Android Studio:  
**Build → Generate Signed Bundle / APK…**  
или через CLI:
```bash
cd android
./gradlew assembleRelease    # APK
./gradlew bundleRelease      # AAB
```

---

## 🔧 Полезное

- Проверяй, что все пути внутри сайта **относительные** (`assets/...`, `models/...`).
- В `.gltf` файлах ссылки на `.bin` и текстуры тоже относительные.
- Если на устройстве пустой экран — открой DevTools WebView:
    1. Включи USB Debugging на телефоне.
    2. На ПК открой `chrome://inspect`.
    3. Нажми **inspect** для приложения и смотри Console/Network.

---

## ☕ JDK и Gradle

- Для сборки нужен **JDK ≥ 11** (лучше 17).
- На macOS можно использовать JDK, встроенный в Android Studio:
  ```bash
  export JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home"
  export PATH="$JAVA_HOME/bin:$PATH"
  ```

Проверка:
```bash
java -version     # должно быть 17.x
./gradlew --version
```

---

## 📝 Чек-лист если чёрный экран

- [ ] Убедись, что `startPath` указывает на существующий файл.
- [ ] Пути в HTML/CSS/JS относительные.
- [ ] Все ассеты (включая `.bin` и текстуры) реально лежат рядом.
- [ ] После правок: `npx cap copy android`.
- [ ] Проверить ошибки через `chrome://inspect`.
```
