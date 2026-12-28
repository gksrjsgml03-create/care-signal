import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'session.dart';

const green = Color(0xff087963),
    mint = Color(0xffdef6eb),
    ink = Color(0xff183930);
const labels = ['홈', '지원 찾기', 'AI 번역기', '상담'];
const icons = [
  Icons.home_outlined,
  Icons.search,
  Icons.auto_awesome_outlined,
  Icons.chat_bubble_outline,
];
const serviceIcons = [
  Icons.eco_outlined,
  Icons.wallet_outlined,
  Icons.forum_outlined,
  Icons.menu_book,
];
void main() => runApp(const SignalApp());

class SignalApp extends StatelessWidget {
  const SignalApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: '돌봄 시그널',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: green).copyWith(
        primary: green,
        onSurface: ink,
        surface: const Color(0xfff8faf7),
      ),
      scaffoldBackgroundColor: const Color(0xfff8faf7),
    ),
    home: const Dashboard(),
  );
}

enum Screen { home, support, ai, consult, question, result, detail, done }

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});
  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final s = CareSession();
  final history = [(Screen.home, 0)];
  Screen get page => history.last.$1;
  int get n => history.last.$2;
  void go(Screen next, [int index = 0]) => setState(() {
    if (next == Screen.home) {
      history.removeRange(1, history.length);
      return;
    }
    if (history.last != (next, index)) history.add((next, index));
  });
  void back() => setState(() => history.removeLast());
  void demo() {
    if (page == Screen.home) s.clear();
    s.sample();
    go(page == Screen.home ? Screen.result : page);
  }

  Widget heading(String text) => Text(
    text,
    style: const TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w800,
      height: 1.35,
      letterSpacing: -.7,
    ),
  );
  Widget note(String text) => Text(
    text,
    style: const TextStyle(
      fontSize: 15,
      height: 1.55,
      color: Color(0xff526961),
    ),
  );
  Widget bold(String text) => Text(
    text,
    style: const TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.bold,
      height: 1.45,
    ),
  );
  Widget primary(String label, VoidCallback? action) => FilledButton(
    style: FilledButton.styleFrom(
      minimumSize: const Size(0, 56),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
      textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
    ),
    onPressed: action,
    child: Text(label),
  );
  Widget link(String label, VoidCallback action) =>
      TextButton(onPressed: action, child: Text(label));
  Widget box(List<Widget> items, {Color color = Colors.white}) => Container(
    padding: const EdgeInsets.all(19),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(22),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: items,
    ),
  );
  Widget tile(
    IconData icon,
    String title,
    String sub,
    VoidCallback tap,
    int i,
  ) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    clipBehavior: Clip.antiAlias,
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
      leading: CircleAvatar(
        backgroundColor: const [
          mint,
          Color(0xffffedda),
          Color(0xffeee8fc),
          Color(0xffe3efff),
        ][i],
        child: Icon(
          icon,
          color: const [
            green,
            Color(0xffaf621b),
            Color(0xff7857ad),
            Color(0xff3768ae),
          ][i],
        ),
      ),
      title: bold(title),
      subtitle: note(sub),
      trailing: const Icon(Icons.chevron_right),
      onTap: tap,
    ),
  );
  Widget summary() => box([
    for (int i = 0; i < 4; i++)
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 93,
            child: note(const ['하는 일', '돌봄 빈도', '어려움', '원하는 도움'][i]),
          ),
          Expanded(
            child: Text(
              s.answer(i),
              style: const TextStyle(fontSize: 16, height: 1.45),
            ),
          ),
        ],
      ),
  ]);
  List<Widget> home() => [
    Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          colors: [Color(0xffe7f8ee), Color(0xffbbecd8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: LayoutBuilder(
        builder: (context, c) => Stack(
          children: [
            Positioned(
              right: 0,
              bottom: 0,
              child: SvgPicture.asset(
                'assets/bunny.svg',
                width: c.maxWidth * .46,
                excludeFromSemantics: true,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '가족돌봄 청소년·청년',
                    style: TextStyle(color: green, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  heading('가족을 돌보는 나,\n어떤 도움을\n받을 수 있을까?'),
                  SizedBox(height: c.maxWidth * .25),
                  note('4가지 질문 · 약 1분'),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
    primary('내 돌봄 상황 알아보기  →', () => go(Screen.question)),
    link(
      s.ready ? '내 결과 다시 보기' : '가상 사례로 체험하기',
      s.ready ? () => go(Screen.result) : demo,
    ),
    bold('바로가기'),
    tile(icons[1], '지원 찾기', '필요한 도움과 문의처 알아보기', () => go(Screen.support), 0),
    tile(icons[2], 'AI 돌봄 번역기', '내 상황을 상담 문장으로 바꾸기', () => go(Screen.ai), 1),
    tile(icons[3], '상담 단계', '상담용 요약과 진행 과정 보기', () => go(Screen.consult), 2),
    note('시연용 · 답변은 기기에 저장하거나 전송하지 않아요.'),
    if (s.answers.any((a) => a.isNotEmpty)) link('답변 지우기', reset),
  ];
  void reset() {
    s.clear();
    go(Screen.home);
  }

  List<Widget> question() => [
    bold('질문 ${n + 1} / 4'),
    LinearProgressIndicator(
      value: (n + 1) / 4,
      minHeight: 7,
      borderRadius: BorderRadius.circular(8),
    ),
    heading(questions[n]),
    note(n == 0 ? '해당하는 일을 모두 골라 주세요.' : '한 가지를 골라 주세요.'),
    for (int i = 0; i < choices[n].length; i++) option(i),
    primary(
      n == 3 ? '내 결과 보기' : '다음',
      s.answers[n].isEmpty
          ? null
          : () {
              if (n == 3) {
                go(Screen.result);
              } else {
                go(Screen.question, n + 1);
              }
            },
    ),
    link('답변 없이 지원 찾기', () => go(Screen.support)),
  ];
  Widget option(int i) {
    final checked = s.answers[n].contains(i);
    return Material(
      color: checked ? mint : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: checked ? green : const Color(0xffdce8df)),
      ),
      child: ListTile(
        selected: checked,
        title: Text(choices[n][i]),
        trailing: Icon(
          checked ? Icons.check_circle : Icons.circle_outlined,
          color: checked ? green : Colors.grey,
        ),
        onTap: () => setState(() => s.pick(n, i)),
      ),
    );
  }

  List<Widget> result() {
    final rec = services[s.recommended!];
    return [
      heading('내 돌봄 상황'),
      note('내가 고른 답을 모았어요. 지원 자격을 판단하는 결과는 아니에요.'),
      summary(),
      box([
        note('먼저 살펴볼 지원'),
        bold(rec.name),
        note(rec.description),
      ], color: mint),
      primary('지원 찾기', () => go(Screen.support)),
      link('답변 수정하기', () => go(Screen.question)),
    ];
  }

  List<Widget> support() => [
    heading('지원 찾기'),
    note('시연용 지원 예시예요. 항목을 눌러 문의 방법을 확인하세요.'),
    for (final i in <int>{?s.recommended, 0, 1, 2, 3})
      tile(
        serviceIcons[i],
        services[i].name + (i == s.recommended ? ' · 추천' : ''),
        services[i].description,
        () => go(Screen.detail, i),
        i,
      ),
    box([
      bold('사업 조건이 맞지 않나요?'),
      link('마음 상담 보기', () => go(Screen.detail, 2)),
      link('다른 복지 정보 보기', () => go(Screen.detail, 3)),
    ], color: mint),
    primary(
      s.ready ? 'AI 돌봄 번역기 열기' : '내 돌봄 상황 알아보기',
      () => go(s.ready ? Screen.ai : Screen.question),
    ),
  ];
  List<Widget> detail() {
    final item = services[n];
    return [
      heading(item.name),
      note(item.description),
      box([
        bold('이런 경우에 알아보세요'),
        note(item.who),
        bold('가상 문의처'),
        note('${item.office} · 방문 상담'),
        bold('이렇게 물어보세요'),
        note('“${item.ask}”'),
      ]),
      primary('이 지원으로 상담 준비하기', () {
        s.selected = n;
        go(Screen.ai);
      }),
      link(
        n == 2 ? '다른 복지 정보 보기' : '조건이 안 맞으면 마음 상담 보기',
        () => go(Screen.detail, n == 2 ? 3 : 2),
      ),
      link('전체 지원 보기', () => go(Screen.support)),
    ];
  }

  List<Widget> prepare() => [
    heading(page == Screen.ai ? 'AI 돌봄 번역기' : '상담 단계'),
    note('상담 문장을 만들려면 돌봄 상황이 필요해요. 직접 고르거나 가상 사례로 시작하세요.'),
    box([
      bold('가상 사례 · 고등학생'),
      note('거의 매일 집안일을 하고 가족과 병원에 가느라 공부할 시간이 부족해요. 돌봄을 나눌 사람이 필요해요.'),
    ], color: mint),
    primary('가상 사례로 체험하기', demo),
    link('직접 선택하기', () => go(Screen.question)),
  ];
  List<Widget> body() => switch (page) {
    Screen.home => home(),
    Screen.question => question(),
    Screen.result => s.ready ? result() : prepare(),
    Screen.support => support(),
    Screen.detail => detail(),
    Screen.ai =>
      !s.ready
          ? prepare()
          : [
              heading('AI 돌봄 번역기'),
              note('고른 답변으로 상담 첫마디를 만들었어요. 실제 AI를 호출하지 않는 시연용 기능이에요.'),
              box([
                bold('내가 고른 상황'),
                note('${s.answer(0)} · ${s.answer(1)}\n${s.answer(2)}'),
              ]),
              box([
                bold('이렇게 말해 보세요'),
                SelectableText(
                  '“${s.speech}”',
                  style: const TextStyle(fontSize: 18, height: 1.6),
                ),
              ], color: mint),
              primary('상담용 요약 보기', () => go(Screen.consult)),
              link('지원 다시 고르기', () => go(Screen.support)),
            ],
    Screen.consult =>
      !s.ready
          ? prepare()
          : [
              heading('상담용 요약'),
              note('1. 요약 확인 → 2. 모의 접수 → 3. 연계 확인'),
              summary(),
              box([
                bold('가상 문의처 · ${s.target.office}'),
                note(s.speech),
              ], color: mint),
              primary('담당자 연계 시연하기', () => go(Screen.done)),
              note('실제 기관에 접수되거나 전송되지 않아요.'),
              link('상담 문장 보기', () => go(Screen.ai)),
            ],
    Screen.done =>
      !s.ready
          ? prepare()
          : [
              heading('모의 연계가 끝났어요'),
              box([
                bold('✓  상담 요약 확인'),
                bold('✓  모의 접수 완료'),
                bold('✓  ${s.target.office} 담당자 배정 예시'),
              ], color: mint),
              note('실제 신청이나 담당자 배정은 이루어지지 않았어요.'),
              primary('답변 지우고 처음으로', reset),
              link('요약 다시 보기', () => go(Screen.consult)),
            ],
  };
  @override
  Widget build(BuildContext context) {
    final active = const [0, 1, 2, 3, 0, 0, 1, 3][page.index];
    return PopScope(
      canPop: history.length == 1,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && history.length > 1) back();
      },
      child: Scaffold(
        appBar: AppBar(
          centerTitle: false,
          leadingWidth: 48,
          leading: page == Screen.home
              ? const Icon(Icons.favorite, color: green)
              : BackButton(onPressed: back),
          titleSpacing: 0,
          title: Text(
            const [
              '돌봄 시그널',
              '지원 찾기',
              'AI 돌봄 번역기',
              '상담 단계',
              '내 돌봄 상황 알아보기',
              '내 결과',
              '지원 상세',
              '연계 시연',
            ][page.index],
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 18),
              child: note('시연용'),
            ),
          ],
        ),
        body: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: SingleChildScrollView(
                key: ValueKey(history.last),
                primary: false,
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 13,
                  children: body(),
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: page == Screen.question
            ? null
            : NavigationBar(
                backgroundColor: Colors.white,
                indicatorColor: mint,
                selectedIndex: active,
                onDestinationSelected: (i) => go(Screen.values[i]),
                destinations: [
                  for (int i = 0; i < 4; i++)
                    NavigationDestination(
                      icon: Icon(icons[i]),
                      label: labels[i],
                    ),
                ],
              ),
      ),
    );
  }
}
