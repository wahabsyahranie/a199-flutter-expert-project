// import 'package:ditonton/common/state_enum.dart';
// import 'package:ditonton/domain/entities/tv.dart';
// import 'package:ditonton/presentation/pages/search_tv_page.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:mockito/annotations.dart';
// import 'package:mockito/mockito.dart';
// import 'package:provider/provider.dart';

// import 'search_tv_page_test.mocks.dart';

// @GenerateMocks([TvSearchNotifier])
// void main() {
//   late MockTvSearchNotifier mockNotifier;

//   setUp(() {
//     mockNotifier = MockTvSearchNotifier();
//   });

//   Widget _makeTestableWidget(Widget body) {
//     return ChangeNotifierProvider<TvSearchNotifier>.value(
//       value: mockNotifier,
//       child: MaterialApp(home: body),
//     );
//   }

//   testWidgets('should display progress bar when loading', (
//     WidgetTester tester,
//   ) async {
//     when(mockNotifier.state).thenReturn(RequestState.Loading);
//     // when(mockNotifier.searchResult).thenReturn(<Tv>[]);

//     final progressBarFinder = find.byType(CircularProgressIndicator);

//     await tester.pumpWidget(_makeTestableWidget(SearchTvPage()));

//     expect(progressBarFinder, findsOneWidget);
//   });

//   testWidgets('should display ListView when data is loaded', (
//     WidgetTester tester,
//   ) async {
//     when(mockNotifier.state).thenReturn(RequestState.Loaded);
//     when(mockNotifier.searchResult).thenReturn(<Tv>[]);

//     final listViewFinder = find.byType(ListView);

//     await tester.pumpWidget(_makeTestableWidget(SearchTvPage()));

//     expect(listViewFinder, findsOneWidget);
//   });

//   testWidgets('should display error message when error', (
//     WidgetTester tester,
//   ) async {
//     when(mockNotifier.state).thenReturn(RequestState.Error);
//     when(mockNotifier.message).thenReturn('Error message');

//     final textFinder = find.text('Error message');

//     await tester.pumpWidget(_makeTestableWidget(SearchTvPage()));

//     expect(textFinder, findsOneWidget);
//   });

//   testWidgets('should call fetchSearchTv when user submits query', (
//     WidgetTester tester,
//   ) async {
//     when(mockNotifier.state).thenReturn(RequestState.Loaded);
//     when(mockNotifier.searchResult).thenReturn(<Tv>[]);

//     await tester.pumpWidget(_makeTestableWidget(SearchTvPage()));
//     await tester.enterText(find.byType(TextField), 'ncis');
//     await tester.testTextInput.receiveAction(TextInputAction.search);

//     verify(mockNotifier.fetchSearchTv('ncis'));
//   });
// }
