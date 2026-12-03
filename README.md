# 오답노트 안드로이드 앱 (APK 만들기)

웹 파일을 APK 안에 통째로 넣는 Capacitor 프로젝트입니다. 서비스워커에 기대지 않으니
인터넷이 한 번도 없어도 화면은 뜹니다. (로그인·동기화만 인터넷이 필요합니다.)

## 준비물

- Android Studio — 2025.1(Narwhal) 이상 권장. 이 프로젝트는 AGP 8.13 / Gradle 8.14.3 / compileSdk 36을 씁니다.
- JDK 21 — Android Studio에 들어 있는 것으로 충분합니다. (Settings → Build Tools → Gradle → Gradle JDK)
- 첫 Gradle 동기화 때는 인터넷이 필요합니다. 의존성을 내려받습니다.

## 1. 프로젝트 열기

압축을 풀고 Android Studio에서 **Open** → `wrong-notes-android/android` 폴더를 고릅니다.

> 바깥쪽 `wrong-notes-android` 폴더가 아니라 그 안의 **`android`** 폴더를 열어야 합니다.

Gradle 동기화가 끝날 때까지 기다립니다. 처음에는 5~10분 걸릴 수 있습니다.

## 2. 에뮬레이터에서 실행

1. 오른쪽 위 **Device Manager** → **Create Virtual Device**
2. Pixel 7 정도를 고르고, 시스템 이미지는 API 34 이상
3. 만든 기기를 실행한 뒤, 상단 툴바의 ▶ **Run 'app'**

## 3. APK 파일로 저장

**Build → Build Bundle(s) / APK(s) → Build APK(s)**

끝나면 오른쪽 아래 알림의 **locate**를 누르면 폴더가 열립니다. 경로는

```
android/app/build/outputs/apk/debug/app-debug.apk
```

이 파일을 폰으로 옮겨서 설치하면 됩니다. 폰에서 "알 수 없는 출처 설치"를 한 번 허용해야 합니다.

### 서명된 배포용 APK

**Build → Generate Signed App Bundle / APK → APK** → 키스토어 새로 만들기 → `release`.
결과물은 `android/app/release/app-release.apk` 입니다. 스토어에 올릴 게 아니라면 debug APK로 충분합니다.

## 4. 오프라인 동작 확인

에뮬레이터 옆 **…** (Extended controls) → **Cellular** → *Data status*를 `Denied`로,
또는 에뮬레이터 안에서 비행기 모드를 켭니다. 그 상태로

- 오답 추가·수정·삭제
- 사진 첨부
- 다시 풀기 / 채점

이 전부 되는지 보고, 다시 네트워크를 켜면 상단 표시가 `동기화 대기 N건` → `동기화됨`으로 바뀝니다.

## 4-1. 처음 한 번은 문제를 받아야 합니다

앱을 켜면 **문제풀이** 탭이 먼저 나옵니다. 처음에는 기기에 문제가 없으니
**문제 받기** 버튼을 한 번 눌러주세요. 기출 전체(그림 포함)를 내려받아 기기에 저장합니다.
와이파이에서 받는 걸 권합니다. 이 과정만 인터넷이 필요하고, 그 뒤로는 비행기 모드에서도
회차·단원을 골라 풀 수 있습니다.

문제가 추가되거나 고쳐졌으면 **문제 다시 받기**를 누르면 됩니다.

풀다가 틀린 문제는 채점 직후 **오답노트 탭으로 자동으로 들어갑니다.**
지문·선지·정답·내가 고른 답·해설까지 채워져 있으니, 왜 틀렸는지 메모만 덧붙이면 됩니다.
같은 문제를 또 틀리면 새로 만들지 않고 "또 틀림" 횟수만 올립니다.

## 5. 알아둘 것

- **앱 안에서 한 번은 로그인해야 합니다.** 앱의 저장소(`https://localhost`)는 웹사이트와 분리돼 있어서
  웹에서 로그인한 세션을 물려받지 않습니다. 로그인하는 그 순간에는 인터넷이 필요합니다.
- 로그인 전에도 기록은 전부 기기에 쌓입니다. 나중에 로그인하면 쌓인 것이 한꺼번에 올라갑니다.
- 사진은 기기 안에서 1000px JPEG로 줄여서 기록에 함께 저장합니다. 한 장 100~200KB입니다.

## 6. 내용을 고친 뒤 다시 빌드하기

`www/` 안의 파일을 고친 다음, 프로젝트 루트에서

```bash
npm install          # 처음 한 번만
npx cap sync android
```

npm을 쓰고 싶지 않으면 `www/`의 파일을 `android/app/src/main/assets/public/`에 그대로 덮어써도 됩니다.

## 7. 앱 이름·패키지 바꾸기

- 앱 이름: `android/app/src/main/res/values/strings.xml`의 `app_name`
- 패키지(appId): `capacitor.config.json`, `android/app/build.gradle`의 `applicationId`,
  그리고 `android/app/src/main/java/...` 아래 폴더 구조를 함께 바꿔야 합니다. 바꿀 일이 없다면 그대로 두세요.

---

## 8. 깃허브에 올리고 나서

이 폴더는 그대로 저장소로 올릴 수 있게 정리돼 있습니다. `.gitignore`가
`node_modules/`, 빌드 산출물, `local.properties`, 서명 키를 걸러냅니다.

```bash
cd wrong-notes-android
git init -b main
git add .
git commit -m "오프라인 문제풀이·오답노트 앱"
git remote add origin https://github.com/<계정>/<저장소>.git
git push -u origin main
```

### 저장소를 새 컴퓨터에서 받았을 때

`node_modules/`와 `android/app/src/main/assets/public/`은 커밋되지 않습니다.
받은 뒤 한 번 복원해야 합니다.

```bash
npm install
npx cap sync android
```

그다음 Android Studio에서 `android` 폴더를 열면 됩니다.

### 앞으로 내용을 고칠 때

웹 파일의 원본은 **`www/` 한 곳뿐**입니다. 거기서 고치고

```bash
npx cap sync android
```

를 돌리면 `android/app/src/main/assets/public/`에 알아서 복사됩니다.
두 폴더에 손으로 복사해 넣을 필요가 없습니다.

### 웹으로도 띄우고 싶다면

`www/` 폴더의 내용이 곧 웹 버전입니다. 그대로 정적 호스팅에 올리거나,
기존 Vercel 프로젝트의 `public/offline-notes/` 아래에 넣으면 됩니다.
