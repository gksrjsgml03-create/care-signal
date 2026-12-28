# 처음 설치하는 날 • Windows 11 기준

오늘의 목표는 내 PC 화면에 가상 휴대폰을 띄워 ‘돌봄 시그널’을 한 번 실행하는 것입니다. 인터넷과 프로그램 설치 권한이 필요합니다. 학교 PC에서 설치가 막히면 전산 담당자에게 요청하세요. 가상 휴대폰을 쓰기 어렵다면 5단계에서 Chrome을 선택하세요.

**명령어 입력법** — 시작 메뉴에서 PowerShell을 검색해 엽니다. 회색 상자의 내용을 한 줄씩 붙여 넣고 Enter를 누르세요. 다음 줄 입력 표시가 돌아올 때까지 기다립니다. 오류가 나면 맨 아래 표를 확인하세요. 아래 경로는 예시이며 본인이 쓸 수 있는 영문 폴더를 사용하세요.

## 1. 앱 원본 내려받기

1. [GitHub](https://github.com/)에 본인 계정으로 로그인합니다. 팀 초대가 있으면 수락합니다. Git은 수정 기록을 남기는 프로그램이고 GitHub는 그 기록을 팀과 공유하는 곳입니다.
2. [Git for Windows](https://git-scm.com/install/windows)에서 PC에 맞는 설치 파일을 받아 기본 설정으로 설치합니다. PowerShell을 새로 엽니다.
3. 이 안내서가 있는 GitHub 저장소 첫 화면에서 초록색 Code → HTTPS → 복사 아이콘을 누릅니다. 아래 명령을 **처음 한 번만** 실행합니다. 두 번째 줄에서 주소를 물으면 복사한 주소를 붙여 넣고 Enter를 누릅니다. 로그인 창이 뜨면 본인 브라우저에서 인증합니다. ZIP으로 체험한 폴더와 구분하세요.

```powershell
git --version
$repo = Read-Host "복사한 GitHub HTTPS 주소를 붙여 넣으세요"
git clone $repo C:\work\care-signal
cd C:\work\care-signal
git status
```

`main`과 `working tree clean`이 보이면 성공입니다. 주소에 비밀번호나 인증 토큰을 넣지 마세요. 이미 받은 폴더가 있다면 삭제하거나 덮어쓰지 말고 [팀 작업법](TEAM.md)을 보세요.

## 2. Codex로 도움받기

[OpenAI Windows 앱 안내](https://developers.openai.com/codex/app/windows)에서 공식 앱을 설치하고 본인 계정으로 로그인합니다. Codex에서 로컬 프로젝트 열기 또는 폴더 추가를 선택해 `C:\work\care-signal`을 지정합니다. AGENTS.md가 보여야 합니다. [첫 요청문](TEAM.md)을 붙여 넣으면 남은 설치를 함께 점검할 수 있습니다. 앱 시연 자체에는 Codex 계정이나 API 키가 필요 없습니다.

## 3. Flutter 설치

Flutter는 같은 코드로 휴대폰과 웹 앱을 만드는 도구입니다. Dart 언어 도구가 함께 들어 있습니다.

1. [Flutter 설치 안내](https://docs.flutter.dev/install/manual)에서 Windows용 stable ZIP을 받습니다. 버전 차이로 막히면 [SDK 보관소](https://docs.flutter.dev/install/archive)에서 이 프로젝트를 검사한 **3.47.5**를 선택합니다.
2. 탐색기에서 ZIP을 우클릭 → 모두 추출 → `C:\src`를 선택합니다. `C:\src\flutter\bin\flutter.bat`이 있는지 확인합니다. 폴더가 두 겹이면 실제 bin 위치를 사용합니다.
3. 시작 메뉴에서 ‘환경 변수’ 검색 → 사용자 계정의 환경 변수 편집 → 위쪽 사용자 변수의 Path → 편집 → 새로 만들기 → `C:\src\flutter\bin` 추가 → 모두 확인. 기존 항목은 지우지 않습니다.
4. PowerShell과 Codex를 완전히 닫고 다시 엽니다. 아래 두 줄에서 버전이 보이면 성공입니다.

```powershell
flutter --version
dart --version
```

## 4. Android Studio와 가상 휴대폰 준비

1. [Android Studio](https://developer.android.com/studio) Windows 설치 파일을 실행합니다. Android Virtual Device 항목이 보이면 체크하고 설치합니다. 첫 실행에서 Standard를 선택하고 안내에 따라 구성 요소 다운로드를 마칩니다.
2. 첫 화면 More Actions → SDK Manager 또는 열린 프로젝트의 Tools → SDK Manager로 갑니다. SDK는 앱을 만들 때 필요한 도구 모음입니다.
3. SDK Platforms에서 Android API 36과 빌드가 추가로 요구하는 버전을 선택합니다. SDK Tools에서 Android SDK Build-Tools, Command-line Tools (latest), Platform-Tools, Android Emulator, CMake, NDK (Side by side)를 확인하고 Apply → OK → Finish를 누릅니다. [Flutter 공식 점검 목록](https://docs.flutter.dev/platform-integration/android/setup)
4. 첫 화면 Plugins 또는 File → Settings → Plugins → Marketplace에서 Flutter를 찾아 Install합니다. Dart 플러그인 설치도 수락하고 재시작합니다. 이 플러그인을 설치해도 3단계가 필요합니다.
5. PowerShell에서 아래 순서로 실행합니다. 약관을 읽고 동의하는 항목에 y와 Enter를 입력합니다. Android toolchain에 체크 표시가 있는지 확인합니다. Windows 데스크톱용 Visual Studio 경고만 있다면 Android 실습은 계속할 수 있습니다.

```powershell
flutter doctor --android-licenses
flutter doctor -v
```

6. More Actions → Virtual Device Manager 또는 Tools → Device Manager → + → Create Virtual Device → Phone → Pixel 중 하나 → PC에 맞는 권장 시스템 이미지 다운로드 → Finish. 목록의 ▶를 눌러 휴대폰 홈 화면이 뜰 때까지 기다립니다.

## 5. 앱 실행

Android Studio에서 Open → `C:\work\care-signal\care-signal\mobile`을 선택합니다. **pubspec.yaml이 있는 폴더**입니다. SDK 경로를 물으면 `C:\src\flutter`를 선택합니다. PowerShell에서 아래를 실행합니다.

```powershell
cd C:\work\care-signal\care-signal\mobile
flutter pub get
flutter devices
flutter run
```

첫 줄은 폴더 이동, 두 번째는 필요한 부품 받기, 세 번째는 실행할 기기 확인, 마지막은 앱 실행입니다. 목록이 뜨면 Android 기기의 번호를 입력하세요. 첫 실행은 다운로드 때문에 오래 걸릴 수 있습니다. 실행 창에서 소문자 r은 변경 적용, 대문자 R은 앱 재시작, q는 종료입니다.

**가상 휴대폰 없이 먼저 보기** — Git과 Flutter, Chrome이 있으면 위 mobile 폴더에서 `flutter pub get` 후 `flutter run -d chrome`으로 같은 Flutter 앱을 열 수 있습니다. Android 빌드 검증은 별도입니다.

## 6. 성공 확인

‘가상 사례로 체험하기’ → ‘내 돌봄 상황’ → ‘AI 번역기’ → ‘상담용 요약 보기’ → ‘담당자 연계 시연하기’ → ‘답변 지우고 처음으로’를 누릅니다. 다시 가상 사례 버튼이 보이면 성공입니다. [첫 수정으로 이동](TEAM.md)

| 막힌 지점 | 먼저 할 일 |
|---|---|
| git 또는 flutter를 찾을 수 없음 | 새 PowerShell에서 `where.exe git` 또는 `where.exe flutter`를 입력해 설치 위치와 Path 확인 |
| repository not found / 403 | 저장소 주소와 본인 계정, 초대 수락 여부 확인. 담당자에게 권한 요청 |
| pubspec.yaml 없음 | 5단계 첫 줄을 다시 실행하고 `dir pubspec.yaml`로 확인 |
| cmdline-tools missing / licenses | 4단계 SDK Tools 탭에서 Command-line Tools를 설치하고 약관 확인 재실행 |
| 기기가 안 보임 | Device Manager에서 ▶로 켠 뒤 `flutter devices` 재실행. 가상화 제한이 있으면 Chrome으로 먼저 확인 |
| Gradle 다운로드 실패 | 인터넷과 남은 디스크 공간 확인. 학교망 차단은 전산 담당자에게 문의 |
| 분석 중 FormatException 또는 경로 오류 | 영문·공백 없는 새 위치에 복제해 비교. 미저장 변경이 있는 기존 폴더는 유지 |

오류를 공유할 때 사용자 폴더명, 계정, 기기 번호, 실제 상담 정보는 가리세요. [처음으로](../README.md)
