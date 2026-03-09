// stream-based number processor
// generates random numbers, filters evens, doubles them, tracks running total

import 'dart:async';
import 'dart:math';

void main() {
  StreamController<int> controller = StreamController<int>();
  int total = 0;
  // late because we assign it after setting up the listener
  late Timer timer;

  // the stream pipeline: filter -> transform -> accumulate
  controller.stream
      .where((n) {
        print("generated: $n");
        // only let even numbers through
        return n % 2 == 0;
      })
      .map((n) => n * 2) // double the even numbers
      .listen((n) {
        total += n;
        print("doubled: $n | running total: $total");

        // stop when total goes over 100
        if (total > 100) {
          print("total exceeded 100, stopping");
          timer.cancel();
          controller.close();
        }
      });

  // generate a random number every 500ms and push it into the stream
  timer = Timer.periodic(Duration(milliseconds: 500), (t) {
    int number = Random().nextInt(20);
    controller.sink.add(number);
  });
}
