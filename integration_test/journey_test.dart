import 'package:flutter_test/flutter_test.dart';
import 'package:now_movie/dashboard/dashboard_screen.dart';
import 'package:now_movie/main.dart' as app;
import 'package:now_movie/movie/movie_screen.dart';


void main() {
  testWidgets('User journey test', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    /// Dashboard screen
    expect(find.byType(DashboardScreen), findsOneWidget);
    await tester.tap(find.byType(MovieItem).first);
    await tester.pumpAndSettle();

    /// Movie screen
    expect(find.byType(MovieScreen), findsOneWidget);
  });
}
