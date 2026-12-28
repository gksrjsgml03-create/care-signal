# 돌봄 시그널 • Flutter 앱

[처음 설치하기](../../docs/START.md) · [인수인계서](../../docs/HANDOVER.md) · [Codex 요청문](../../docs/TEAM.md)

Android Studio에서 이 폴더를 엽니다. 아래 명령은 pubspec.yaml이 이 폴더에 보이는 상태에서 PowerShell로 한 줄씩 실행합니다. Flutter와 Dart는 Path에 등록되어 있어야 합니다.

## 수정한 뒤 검사하기

```powershell
flutter pub get
flutter analyze
dart --enable-asserts test/session_check.dart
flutter test
flutter devices
flutter run
```

위에서부터 필요한 패키지 받기, 코드 오류 확인, 설문 규칙 검사, 가상 사례 화면 이동 검사, 기기 확인, 실제 실행 순서입니다. 현재 기준 성공 표시는 `No issues found`, `Passed 2480 combinations`, `All tests passed`입니다. 설치 환경에 문제가 있으면 `flutter doctor -v`로 확인하세요.

## Android 시연용 설치 파일

Windows에서 build-apk.cmd를 더블클릭하면 패키지 받기, 설문과 화면 검사, APK 생성 후 탐색기가 열립니다. 직접 만들려면 위 검사 후 `flutter build apk --debug`를 실행하세요. 결과는 `build/app/outputs/flutter-apk/app-debug.apk`입니다. 새로 내려받은 소스에서 이 명령으로 빌드 성공을 확인했습니다. 설치나 실기기 동작은 별도 확인하세요.

Android ID는 `kr.caresignal.care_signal`입니다. 현재 release 설정에도 디버그 키를 씁니다. 정식 출시 전에 식별자 소유권과 서명 구성을 검토하세요. 서명 파일과 암호는 Git 밖에서 관리합니다.

## 아이폰 또는 브라우저에서 시연하기

Windows에서도 웹 앱(PWA)을 만들 수 있습니다. [Node.js](https://nodejs.org/) 22 환경에서 아래를 실행합니다. Android만 개발할 때는 필요 없습니다.

```powershell
flutter build web --release --no-web-resources-cdn
node tool/package-pwa.cjs
cd build/care-signal-pwa
node ../../tool/check-pwa.cjs
cd ../..
```

`Offline simulation passed`는 모의 검사 결과입니다. 실제 기기에서도 확인하세요. build-pwa.cmd는 빌드와 패키징 후 share-pwa.cmd를 통해 Netlify 업로드 페이지와 탐색기를 엽니다. 자동 업로드는 하지 않습니다.

- 같은 사설 Wi-Fi에서만 시연하려면 [Python 3](https://www.python.org/downloads/windows/)를 설치하고 `python --version`을 확인한 뒤 iphone-preview.cmd를 실행합니다. 표시된 주소를 아이폰 Safari에 입력하고 끝나면 Ctrl+C로 종료합니다. 같은 네트워크의 다른 사람도 열 수 있습니다.
- 공개가 승인되면 `build/care-signal-pwa` 내용만 확인해 HTTPS 사이트의 최상위 경로에 올립니다. 하위 경로 호스팅은 기본 경로와 캐시 구성을 수정해야 합니다. 소스를 바꾸면 다시 빌드합니다.
- Safari에서 공유 → 홈 화면에 추가를 선택하고 첫 실행은 인터넷에 연결합니다. 사설 IP의 HTTP 미리보기에서는 오프라인 저장이 작동하지 않습니다. 저장 공간에 따라 캐시가 지워질 수 있습니다.

## iPhone 설치용 앱

별도로 macOS와 Xcode, Flutter가 필요합니다. 이 폴더에서 `flutter pub get` 후 ios/Runner.xcworkspace를 Xcode로 엽니다. Runner → Signing & Capabilities에서 팀과 고유 Bundle Identifier를 지정하고 연결한 iPhone을 선택합니다. TestFlight 배포는 Apple Developer Program과 App Store Connect 설정이 필요합니다. [Flutter iOS 안내](https://docs.flutter.dev/platform-integration/ios/setup)
