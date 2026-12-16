import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/bloc/tv_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/tv_recommendation_bloc.dart';
import 'package:ditonton/presentation/bloc/tv_watchlist_status_bloc.dart';
import 'package:ditonton/presentation/pages/tv_detail_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dummy_data/dummy_objects.dart';

class MockTvDetailBloc extends MockBloc<TvDetailEvent, TvDetailState>
    implements TvDetailBloc {}

class MockTvRecommendationBloc
    extends MockBloc<TvRecommendationEvent, TvRecommendationState>
    implements TvRecommendationBloc {}

class MockTvWatchlistStatusBloc
    extends MockBloc<TvWatchlistStatusEvent, TvWatchlistStatusState>
    implements TvWatchlistStatusBloc {}

void main() {
  late MockTvDetailBloc mockDetailBloc;
  late MockTvRecommendationBloc mockRecommendationBloc;
  late MockTvWatchlistStatusBloc mockWatchlistBloc;

  setUp(() {
    mockDetailBloc = MockTvDetailBloc();
    mockRecommendationBloc = MockTvRecommendationBloc();
    mockWatchlistBloc = MockTvWatchlistStatusBloc();
  });

  void arrangeBlocs({
    bool isAdded = false,
    List<TvWatchlistStatusState> emissions = const [],
  }) {
    whenListen(
      mockDetailBloc,
      Stream<TvDetailState>.empty(),
      initialState: TvDetailHasData(testTvDetail),
    );
    whenListen(
      mockRecommendationBloc,
      Stream<TvRecommendationState>.empty(),
      initialState: TvRecommendationHasData(<Tv>[]),
    );
    whenListen(
      mockWatchlistBloc,
      Stream<TvWatchlistStatusState>.fromIterable(emissions),
      initialState: TvWatchlistStatusState(isAddedToWatchlist: isAdded),
    );
  }

  Widget _makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TvDetailBloc>.value(value: mockDetailBloc),
        BlocProvider<TvRecommendationBloc>.value(value: mockRecommendationBloc),
        BlocProvider<TvWatchlistStatusBloc>.value(value: mockWatchlistBloc),
      ],
      child: MaterialApp(home: body),
    );
  }

  testWidgets(
    'Watchlist button should display add icon when tv not added to watchlist',
    (WidgetTester tester) async {
      arrangeBlocs(isAdded: false);

      await tester.pumpWidget(_makeTestableWidget(TvDetailPage(id: 1)));

      expect(find.byIcon(Icons.add), findsOneWidget);
    },
  );

  testWidgets(
    'Watchlist button should display check icon when tv is added to watchlist',
    (WidgetTester tester) async {
      arrangeBlocs(isAdded: true);

      await tester.pumpWidget(_makeTestableWidget(TvDetailPage(id: 1)));

      expect(find.byIcon(Icons.check), findsOneWidget);
    },
  );

  testWidgets(
    'Should display Snackbar when state has add to watchlist success message',
    (WidgetTester tester) async {
      arrangeBlocs(
        emissions: [
          TvWatchlistStatusState(
            isAddedToWatchlist: false,
            message: 'Added to Watchlist',
          ),
        ],
      );

      await tester.pumpWidget(_makeTestableWidget(TvDetailPage(id: 1)));
      await tester.pump();
      await tester.pump();

      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text('Added to Watchlist'), findsOneWidget);
    },
  );

  testWidgets('Should display AlertDialog when state has failure message', (
    WidgetTester tester,
  ) async {
    arrangeBlocs(
      emissions: [
        TvWatchlistStatusState(isAddedToWatchlist: false, message: 'Failed'),
      ],
    );

    await tester.pumpWidget(_makeTestableWidget(TvDetailPage(id: 1)));
    await tester.pump();
    await tester.pump();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Failed'), findsOneWidget);
  });
}
