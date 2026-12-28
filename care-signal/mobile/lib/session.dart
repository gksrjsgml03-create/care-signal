const questions = [
  '가족을 위해 어떤 일을 하나요?',
  '얼마나 자주 돕고 있나요?',
  '요즘 어떤 점이 힘든가요?',
  '어떤 도움을 먼저 받고 싶나요?',
];
const choices = [
  ['식사 준비와 집안일', '병원에 함께 가기', '동생 돌보기', '몸이 불편한 가족 돕기', '이야기 들어주기'],
  ['가끔', '주 1~2일', '주 3~4일', '거의 매일'],
  ['공부할 시간이 부족해요', '쉴 시간이 부족해요', '비용이 걱정돼요', '혼자 감당하기 벅차요', '아직 잘 모르겠어요'],
  ['돌봄을 나눌 사람', '생활비 지원 정보', '마음 편히 이야기할 곳', '나에게 맞는 복지 정보'],
];
typedef Service = ({
  String name,
  String description,
  String who,
  String office,
  String ask,
});
const services = <Service>[
  (
    name: '일상 돌봄 지원',
    description: '집안일과 돌봄을 나눌 방법',
    who: '식사 준비나 병원 동행을 도와줄 사람이 필요한 경우',
    office: '동네 돌봄 창구',
    ask: '제가 하는 돌봄을 나눌 방법이 있을까요?',
  ),
  (
    name: '생활비 지원 안내',
    description: '생활비와 의료비 부담 덜기',
    who: '생활비나 가족의 병원비로 어려움을 겪는 경우',
    office: '지역 생활지원 창구',
    ask: '신청할 수 있는 생활비 지원과 필요한 서류가 궁금해요.',
  ),
  (
    name: '마음 상담',
    description: '돌봄 고민을 이야기할 곳',
    who: '혼자 고민을 안고 있거나 어디서 시작할지 모르는 누구나',
    office: '청소년·청년 상담실',
    ask: '가족을 돌보면서 느끼는 부담을 이야기하고 싶어요.',
  ),
  (
    name: '복지 정보 안내',
    description: '다른 지원 제도 알아보기',
    who: '사업 조건이 맞지 않거나 여러 지원을 함께 알아보고 싶은 누구나',
    office: '지역 복지 안내 창구',
    ask: '제 상황에서 이용할 수 있는 다른 지원도 알아봐 주세요.',
  ),
];

class CareSession {
  final answers = List.generate(questions.length, (_) => <int>{});
  int? selected;
  int? get recommended => answers.last.firstOrNull;
  Service get target => services[selected ?? recommended ?? 2];
  bool get ready => answers.every((a) => a.isNotEmpty);
  String answer(int i) => answers[i].map((n) => choices[i][n]).join(', ');
  void pick(int i, int n) {
    final a = answers[i];
    if (i == 0) {
      if (!a.add(n)) a.remove(n);
      return;
    }
    if (i == 3 && recommended != null && recommended != n) selected = null;
    a
      ..clear()
      ..add(n);
  }

  void clear() {
    for (final a in answers) {
      a.clear();
    }
    selected = null;
  }

  void sample() {
    final keep = selected;
    clear();
    selected = keep;
    pick(0, 0);
    pick(0, 1);
    pick(1, 3);
    pick(2, 0);
    pick(3, 0);
  }

  String get speech {
    final difficulty = answers[2].contains(4)
        ? '어떤 점이 가장 힘든지는 아직 잘 모르겠어요'
        : answer(2);
    return '안녕하세요. 저는 ${answer(1)} 가족을 위해 ${answer(0)} 같은 일을 하고 있어요. $difficulty. ${target.ask}';
  }
}
