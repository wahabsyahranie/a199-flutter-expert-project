import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/pages/tv_detail_page.dart';
import 'package:ditonton/presentation/provider/tv_detail_notifier.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../../dummy_data/dummy_objects.dart';
import 'tv_detail_page_test.mocks.dart';

@GenerateMocks([TvDetailNotifier])
void main() {
  late MockTvDetailNotifier mockNotifier;
  const tId = 1;
  setUp(() {
    mockNotifier = MockTvDetailNotifier();
  });

  Widget makeTestableWidget(Widget body) {
    return ChangeNotifierProvider<TvDetailNotifier>.value(
      value: mockNotifier,
      child: MaterialApp(home: body),
    );
  }

  testWidgets('Page should display tv detail when data is loading', (
    WidgetTester tester,
  ) async {
    when(mockNotifier.tvDetailState).thenReturn(RequestState.Loading);

    await tester.pumpWidget(makeTestableWidget(TvDetailPage(id: tId)));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Page should display tv detail when data is loaded', (
    WidgetTester tester,
  ) async {
    when(mockNotifier.tvDetailState).thenReturn(RequestState.Loaded);
    when(mockNotifier.isAddedToWatchlist).thenReturn(false);
    when(mockNotifier.tvDetail).thenReturn(testTvDetail);
    when(mockNotifier.recommendationState).thenReturn(RequestState.Loaded);
    when(mockNotifier.tvRecommendations).thenReturn(<Tv>[]);

    await tester.pumpWidget(makeTestableWidget(TvDetailPage(id: tId)));

    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Action'), findsOneWidget);
    expect(find.text('Recommendations'), findsOneWidget);
  });

  testWidgets('Page should display error message when detail is error', (
    WidgetTester tester,
  ) async {
    when(mockNotifier.tvDetailState).thenReturn(RequestState.Error);
    when(mockNotifier.message).thenReturn('Error message');

    await tester.pumpWidget(makeTestableWidget(TvDetailPage(id: tId)));

    expect(find.text('Error message'), findsOneWidget);
  });

  testWidgets(
    'Page should display error message when recommendation is error',
    (WidgetTester tester) async {
      when(mockNotifier.tvDetailState).thenReturn(RequestState.Loaded);
      when(mockNotifier.isAddedToWatchlist).thenReturn(false);
      when(mockNotifier.tvDetail).thenReturn(testTvDetail);
      when(mockNotifier.recommendationState).thenReturn(RequestState.Error);
      when(mockNotifier.tvRecommendations).thenReturn(<Tv>[]);
      ;
      when(mockNotifier.message).thenReturn('Error message');

      await tester.pumpWidget(makeTestableWidget(TvDetailPage(id: tId)));

      expect(find.text('Name'), findsOneWidget);
      expect(find.text('Error message'), findsOneWidget);
    },
  );
}
