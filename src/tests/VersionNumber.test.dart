import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'VersionNumber.dart';

void main() {
  group('VersionNumber', () {
    it('should render the version number text correctly', () async {
      // Arrange
      final Widget widget = VersionNumber(version: '1.0.0');
      final TestWidgetsFlutterBinding binding = TestWidgetsFlutterBinding();

      // Act
      await binding.pumpWidget(widget);

      // Assert
      expect(find.text('1.0.0'), findsOneWidget);
    });

    it('should position the text at the bottom center of the screen', () async {
      // Arrange
      final Widget widget = VersionNumber(version: '1.0.0');
      final TestWidgetsFlutterBinding binding = TestWidgetsFlutterBinding();

      // Act
      await binding.pumpWidget(widget);

      // Assert
      final RenderBox box = find.byType(VersionNumber).evaluate().single.widget as RenderBox;
      final Offset offset = box.localToGlobal(Offset.zero);
      expect(offset.dy, greaterThanOrEqualTo(binding.renderView.size.height - box.size.height));
      expect(offset.dx, closeTo((binding.renderView.size.width - box.size.width) / 2, 0.1));
    });

    it('should be responsive to different screen sizes', () async {
      // Arrange
      final List<Size> screenSizes = [Size(360, 640), Size(720, 1280)];
      final Widget widget = VersionNumber(version: '1.0.0');

      // Act & Assert
      for (final Size size in screenSizes) {
        await tester.pumpWidget(
          MediaQuery(
            data: MediaQueryData(size: size),
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: widget,
            ),
          ),
        );
        expect(find.text('1.0.0'), findsOneWidget);
      }
    });

    it('should display Version Unknown and log an error if the version number is not available', () async {
      // Arrange
      final Widget widget = VersionNumber(version: null);
      final TestWidgetsFlutterBinding binding = TestWidgetsFlutterBinding();
      final MockLogger mockLogger = MockLogger();
      when(mockLogger.error(any)).thenReturn(null);

      // Act
      await binding.pumpWidget(widget);

      // Assert
      expect(find.text('Version Unknown'), findsOneWidget);
      verify(mockLogger.error('Failed to get version number')).called(1);
    });
  });
}

class MockLogger extends Mock {
  void error(String message);
}