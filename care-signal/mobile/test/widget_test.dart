import 'package:flutter_test/flutter_test.dart';
import 'package:care_signal/main.dart';

void main() {
  testWidgets('가상 사례에서 상담까지 진행하고 초기화한다', (tester) async {
    await tester.pumpWidget(const SignalApp());
    Future<void> select(String label) async {
      final item = find.text(label);
      await tester.ensureVisible(item);
      await tester.pumpAndSettle();
      await tester.tap(item);
      await tester.pumpAndSettle();
    }

    await select('가상 사례로 체험하기');
    expect(find.text('내 돌봄 상황'), findsOneWidget);
    await select('AI 번역기');
    await select('상담용 요약 보기');
    await select('담당자 연계 시연하기');
    await select('답변 지우고 처음으로');
    expect(find.text('가상 사례로 체험하기'), findsOneWidget);
  });
}
