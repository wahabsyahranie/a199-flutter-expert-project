import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/bloc/on_the_air_tv_bloc.dart';
import 'package:ditonton/presentation/bloc/popular_tv_bloc.dart';
import 'package:ditonton/presentation/bloc/top_rated_tv_bloc.dart';
import 'package:ditonton/presentation/pages/home_tv_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class MockOnTheAirTvBloc extends MockBloc<OnTheAirTvEvent, OnTheAirTvState>
    implements OnTheAirTvBloc {}

class MockPopularTvBloc extends MockBloc<PopularTvEvent, PopularTvState>
    implements PopularTvBloc {}

class MockTopRatedTvBloc extends MockBloc<TopRatedTvEvent, TopRatedTvState>
    implements TopRatedTvBloc {}

void main() {
  late MockOnTheAirTvBloc mockOnTheAirBloc;
  late MockPopularTvBloc mockPopularBloc;
  late MockTopRatedTvBloc mockTopRatedBloc;

  setUp(() {
    mockOnTheAirBloc = MockOnTheAirTvBloc();
    mockPopularBloc = MockPopularTvBloc();
    mockTopRatedBloc = MockTopRatedTvBloc();
  });

  void setStates({
    required OnTheAirTvState onTheAir,
    required PopularTvState popular,
    required TopRatedTvState topRated,
  }) {
    whenListen(
      mockOnTheAirBloc,
      Stream<OnTheAirTvState>.empty(),
      initialState: onTheAir,
    );
    whenListen(
      mockPopularBloc,
      Stream<PopularTvState>.empty(),
      initialState: popular,
    );
    whenListen(
      mockTopRatedBloc,
      Stream<TopRatedTvState>.empty(),
      initialState: topRated,
    );
  }

  Widget _makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<OnTheAirTvBloc>.value(value: mockOnTheAirBloc),
        BlocProvider<PopularTvBloc>.value(value: mockPopularBloc),
        BlocProvider<TopRatedTvBloc>.value(value: mockTopRatedBloc),
      ],
      child: MaterialApp(home: body),
    );
  }

  testWidgets('Page should display progress bars when all lists are loading', (
    WidgetTester tester,
  ) async {
    setStates(
      onTheAir: OnTheAirTvLoading(),
      popular: PopularTvLoading(),
      topRated: TopRatedTvLoading(),
    );

    await tester.pumpWidget(_makeTestableWidget(HomeTvPage()));

    expect(find.byType(CircularProgressIndicator), findsNWidgets(3));
  });

  testWidgets('Page should display lists when all data is loaded', (
    WidgetTester tester,
  ) async {
    setStates(
      onTheAir: OnTheAirTvHasData(<Tv>[]),
      popular: PopularTvHasData(<Tv>[]),
      topRated: TopRatedTvHasData(<Tv>[]),
    );

    await tester.pumpWidget(_makeTestableWidget(HomeTvPage()));

    expect(find.byType(TvList), findsNWidgets(3));
  });

  testWidgets('Page should display Failed text when all lists are error', (
    WidgetTester tester,
  ) async {
    setStates(
      onTheAir: OnTheAirTvError('Error message'),
      popular: PopularTvError('Error message'),
      topRated: TopRatedTvError('Error message'),
    );

    await tester.pumpWidget(_makeTestableWidget(HomeTvPage()));

    expect(find.text('Failed'), findsNWidgets(3));
  });
}
