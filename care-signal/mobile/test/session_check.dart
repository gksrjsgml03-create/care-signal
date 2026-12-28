import 'dart:io';
import '../lib/session.dart';

void main() {
  final s = CareSession();
  assert(!s.ready);
  s.sample();
  assert(s.ready && s.target == services[0]);
  assert(s.answer(0) == '식사 준비와 집안일, 병원에 함께 가기');
  s.pick(0, 0);
  assert(s.answer(0) == '병원에 함께 가기');
  s.pick(0, 1);
  assert(!s.ready);
  s.clear();
  s.selected = 3;
  s.sample();
  assert(s.target == services[3]);
  s.pick(3, 1);
  assert(s.target == services[1]);
  s.clear();
  int count = 0;
  for (int mask = 1; mask < 32; mask++) {
    for (int f = 0; f < 4; f++) {
      for (int d = 0; d < 5; d++) {
        for (int r = 0; r < 4; r++) {
          s.clear();
          for (int i = 0; i < 5; i++) {
            if (mask & (1 << i) != 0) s.pick(0, i);
          }
          s.pick(1, f);
          s.pick(2, d);
          s.pick(3, r);
          assert(s.ready && s.target == services[r]);
          assert(
            s.speech.contains(s.answer(0)) && s.speech.contains(s.answer(1)),
          );
          for (int i = 0; i < 4; i++) {
            s.selected = i;
            assert(s.speech.endsWith(services[i].ask));
          }
          count++;
        }
      }
    }
  }
  s.clear();
  assert(!s.ready && s.selected == null && s.recommended == null);
  stdout.writeln('Passed $count combinations');
}
