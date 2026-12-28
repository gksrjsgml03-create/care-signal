# Codex와 함께 첫 수정하기

[설치 안내](START.md)에서 내려받은 최상위 폴더를 Codex에서 엽니다. 아래 인용문은 그대로 복사해서 쓰세요. 처음에는 한 사람만 코드를 바꾸고 다른 한 사람은 이용자 역할로 화면을 확인해 보세요.

## 1. 처음 만난 Codex에게

> 나는 개발 도구를 처음 쓰는 사회복지학부 학생이야. 이 폴더의 AGENTS.md, README.md, docs/HANDOVER.md, docs/START.md를 읽고 실제 코드와 비교해 줘. 지금 열어 둔 곳이 저장소 루트인지, Git과 Flutter, Android Studio, Android SDK와 실행 기기가 준비됐는지 확인해 줘. 변경은 아직 하지 말고 필요한 설치만 한 단계씩 한국어로 알려 줘. 내가 직접 눌러야 하는 버튼과 성공했을 때 보이는 화면도 설명해 줘. 준비되면 Flutter 앱의 테스트와 실행을 도와줘. 개인정보가 보이는 출력은 가려 줘.

## 2. 수정 전 내 작업 공간 만들기

PowerShell에서 한 줄씩 실행합니다. `git status`에서 변경 파일이 보이면 거기서 멈추고 Codex에 보존 방법을 물어보세요. `main`은 팀 공통본, 브랜치는 따로 고치는 사본입니다.

```powershell
cd C:\work\care-signal
git status
git switch main
git pull --ff-only
git switch -c text/home-guide
```

매 작업마다 마지막 이름을 새로 정합니다. 이미 만든 작업으로 돌아가려면 `git switch text/home-guide`만 실행합니다.

## 3. 예시 과제 한 가지 맡기기

> Flutter 홈의 ‘시연용 · 답변은 기기에 저장하거나 전송하지 않아요.’를 ‘연습용이에요. 답변은 저장하거나 보내지 않아요.’로 바꿔 줘. 먼저 수정 위치와 예상 영향을 설명해 줘. 나머지 화면과 추천 규칙은 유지하고 관련 검사도 실행해 줘. 바뀐 파일과 내가 눌러서 확인할 순서를 알려 줘. 커밋과 업로드는 보류해 줘.

앱을 다시 열어 글자가 잘리지 않는지 보고 [시연 순서](START.md)를 따라갑니다. 예상과 다르면 다음처럼 요청합니다.

> 내가 누른 순서는 [버튼 순서], 기대한 내용은 [기대 결과], 실제로는 [증상]이야. 가상 사례로 재현하고 원인부터 설명해 줘. 이번에 바꾼 부분만 최소한으로 고쳐 줘. 다른 사람의 수정은 보존해 줘.

## 4. 팀과 공유하기

1. GitHub 계정 Settings → Emails에서 이메일 비공개 설정과 GitHub가 표시하는 noreply 주소를 확인합니다. 첫 커밋 전 아래 두 줄의 따옴표 안을 **자신의 공개용 별칭과 해당 주소**로 교체해 실행합니다. 이 저장소에만 적용됩니다.
2. 아래 예시는 홈 문구만 수정했을 때입니다. diff는 바뀐 줄, add는 올릴 파일 선택, commit은 내 PC에 기록, push는 GitHub로 전송입니다. 긴 화면에서 빠져나오려면 q를 누르세요.

```powershell
git config --local user.name "공개용 별칭"
git config --local user.email "GitHub에서 복사한 noreply 주소"
git status --short
git diff
git add care-signal/mobile/lib/main.dart
git diff --cached
```

3. 본인이 의도한 줄만 있는지 확인합니다. 키, 실명, 학번, 연락처, 상담 화면 캡처, 실제 가족 사연이 보이면 올리지 마세요. 선택만 취소할 때는 `git restore --staged 파일경로`를 사용합니다. 파일 내용은 유지됩니다.
4. 확인이 끝났으면 아래를 실행합니다. 쓰기 권한 오류가 나면 팀 관리자에게 본인 GitHub 계정 초대를 요청하세요.

```powershell
git commit -m "홈 안내 문구를 쉽게 수정"
git push -u origin text/home-guide
```

5. GitHub 저장소 → Compare & pull request 또는 Pull requests → New pull request → base를 main, compare를 작업 브랜치로 선택합니다. 변경 이유, 눌러 본 화면, 테스트 결과를 적고 Create pull request를 누릅니다. 이것은 팀에 변경 검토를 부탁하는 요청입니다. 동료가 검토한 뒤 권한 있는 사람이 Merge pull request로 합칩니다. 다음 작업은 다시 2단계부터 시작합니다.
6. 충돌이 나면 강제 푸시나 폴더 삭제를 피하세요. 두 사람의 수정 목적을 확인하고 Codex에게 차이와 보존 방법을 설명해 달라고 하세요.

**마무리 요청문**

> 이번 변경과 테스트 결과, 아직 못 해 본 것, 다음 작업을 docs/HANDOVER.md에 짧게 반영해 줘. Git에 올라갈 파일과 작성자 이메일에 개인정보나 키가 없는지 값은 출력하지 말고 점검해 줘. 내가 확인할 수 있게 변경 요약을 보여 줘.

[인수인계서](HANDOVER.md) · [처음으로](../README.md)
