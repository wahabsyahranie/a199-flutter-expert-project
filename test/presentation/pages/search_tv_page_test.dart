import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/bloc/search_tv_bloc.dart';
import 'package:ditonton/presentation/pages/search_tv_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class MockSearchTvBloc extends MockBloc<SearchTvEvent, SearchTvState>
    implements SearchTvBloc {}

void main() {
  late MockSearchTvBloc mockBloc;

  setUp(() {
    mockBloc = MockSearchTvBloc();
  });

  Widget _makeTestableWidget(Widget body) {
    return BlocProvider<SearchTvBloc>.value(
      value: mockBloc,
      child: MaterialApp(home: body),
    );
  }

  testWidgets('Page should display progress bar when loading', (
    WidgetTester tester,
  ) async {
    whenListen(
      mockBloc,
      Stream<SearchTvState>.empty(),
      initialState: SearchTvLoading(),
    );

    await tester.pumpWidget(_makeTestableWidget(SearchTvPage()));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Page should display ListView when data is loaded', (
    WidgetTester tester,
  ) async {
    whenListen(
      mockBloc,
      Stream<SearchTvState>.empty(),
      initialState: SearchTvHasData(<Tv>[]),
    );

    await tester.pumpWidget(_makeTestableWidget(SearchTvPage()));

    expect(find.byType(ListView), findsOneWidget);
  });

  testWidgets('Page should display message when error', (
    WidgetTester tester,
  ) async {
    whenListen(
      mockBloc,
      Stream<SearchTvState>.empty(),
      initialState: SearchTvError('Error message'),
    );

    await tester.pumpWidget(_makeTestableWidget(SearchTvPage()));

    expect(find.text('Error message'), findsOneWidget);
  });
}
