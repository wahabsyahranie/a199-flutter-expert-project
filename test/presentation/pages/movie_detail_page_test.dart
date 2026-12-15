import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/presentation/bloc/movie_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/movie_recommendation_bloc.dart';
import 'package:ditonton/presentation/bloc/movie_watchlist_status_bloc.dart';
import 'package:ditonton/presentation/pages/movie_detail_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../dummy_data/dummy_objects.dart';

class MockMovieDetailBloc extends MockBloc<MovieDetailEvent, MovieDetailState>
    implements MovieDetailBloc {}

class MockMovieRecommendationBloc
    extends MockBloc<MovieRecommendationEvent, MovieRecommendationState>
    implements MovieRecommendationBloc {}

class MockMovieWatchlistStatusBloc
    extends MockBloc<MovieWatchlistStatusEvent, MovieWatchlistStatusState>
    implements MovieWatchlistStatusBloc {}

void main() {
  late MockMovieDetailBloc mockDetailBloc;
  late MockMovieRecommendationBloc mockRecommendationBloc;
  late MockMovieWatchlistStatusBloc mockWatchlistBloc;

  setUp(() {
    mockDetailBloc = MockMovieDetailBloc();
    mockRecommendationBloc = MockMovieRecommendationBloc();
    mockWatchlistBloc = MockMovieWatchlistStatusBloc();
  });

  void arrangeBlocs({
    bool isAdded = false,
    List<MovieWatchlistStatusState> emissions = const [],
  }) {
    whenListen(
      mockDetailBloc,
      Stream<MovieDetailState>.empty(),
      initialState: MovieDetailHasData(testMovieDetail),
    );
    whenListen(
      mockRecommendationBloc,
      Stream<MovieRecommendationState>.empty(),
      initialState: MovieRecommendationHasData(<Movie>[]),
    );
    whenListen(
      mockWatchlistBloc,
      Stream<MovieWatchlistStatusState>.fromIterable(emissions),
      initialState: MovieWatchlistStatusState(isAddedToWatchlist: isAdded),
    );
  }

  Widget _makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<MovieDetailBloc>.value(value: mockDetailBloc),
        BlocProvider<MovieRecommendationBloc>.value(
          value: mockRecommendationBloc,
        ),
        BlocProvider<MovieWatchlistStatusBloc>.value(value: mockWatchlistBloc),
      ],
      child: MaterialApp(home: body),
    );
  }

  testWidgets(
    'Watchlist button should display add icon when movie not added to watchlist',
    (WidgetTester tester) async {
      arrangeBlocs(isAdded: false);

      await tester.pumpWidget(_makeTestableWidget(MovieDetailPage(id: 1)));

      expect(find.byIcon(Icons.add), findsOneWidget);
    },
  );

  testWidgets(
    'Watchlist button should display check icon when movie is added to watchlist',
    (WidgetTester tester) async {
      arrangeBlocs(isAdded: true);

      await tester.pumpWidget(_makeTestableWidget(MovieDetailPage(id: 1)));

      expect(find.byIcon(Icons.check), findsOneWidget);
    },
  );

  testWidgets(
    'Should display Snackbar when state has add to watchlist success message',
    (WidgetTester tester) async {
      arrangeBlocs(
        emissions: [
          MovieWatchlistStatusState(
            isAddedToWatchlist: false,
            message: 'Added to Watchlist',
          ),
        ],
      );

      await tester.pumpWidget(_makeTestableWidget(MovieDetailPage(id: 1)));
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
        MovieWatchlistStatusState(isAddedToWatchlist: false, message: 'Failed'),
      ],
    );

    await tester.pumpWidget(_makeTestableWidget(MovieDetailPage(id: 1)));
    await tester.pump();
    await tester.pump();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Failed'), findsOneWidget);
  });
}
