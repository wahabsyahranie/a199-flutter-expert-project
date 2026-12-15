// import 'package:ditonton/common/state_enum.dart';
// import 'package:ditonton/domain/entities/tv.dart';
// import 'package:ditonton/presentation/pages/home_tv_page.dart';
// import 'package:ditonton/presentation/provider/tv_list_notifier.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:mockito/annotations.dart';
// import 'package:mockito/mockito.dart';
// import 'package:provider/provider.dart';

// import 'home_tv_page_test.mocks.dart';

// @GenerateMocks([TvListNotifier])
// void main() {
//   late MockTvListNotifier mockNotifier;

//   setUp(() {
//     mockNotifier = MockTvListNotifier();
//   });

//   Widget _makeTestableWidget(Widget body) {
//     return ChangeNotifierProvider<TvListNotifier>.value(
//       value: mockNotifier,
//       child: MaterialApp(home: body),
//     );
//   }

//   testWidgets('Page should display progress bars when all lists are loading', (
//     WidgetTester tester,
//   ) async {
//     when(mockNotifier.onTheAirState).thenReturn(RequestState.Loading);
//     when(mockNotifier.popularState).thenReturn(RequestState.Loading);
//     when(mockNotifier.topRatedState).thenReturn(RequestState.Loading);

//     final progressBarFinder = find.byType(CircularProgressIndicator);

//     await tester.pumpWidget(_makeTestableWidget(HomeTvPage()));

//     expect(progressBarFinder, findsNWidgets(3));
//   });

//   testWidgets('Page should display three TvList when data is loaded', (
//     WidgetTester tester,
//   ) async {
//     when(mockNotifier.onTheAirState).thenReturn(RequestState.Loaded);
//     when(mockNotifier.onTheAirTv).thenReturn(<Tv>[]);
//     when(mockNotifier.popularState).thenReturn(RequestState.Loaded);
//     when(mockNotifier.popularTv).thenReturn(<Tv>[]);
//     when(mockNotifier.topRatedState).thenReturn(RequestState.Loaded);
//     when(mockNotifier.topRatedTv).thenReturn(<Tv>[]);

//     final listViewFinder = find.byType(ListView);

//     await tester.pumpWidget(_makeTestableWidget(HomeTvPage()));

//     expect(listViewFinder, findsNWidgets(3));
//   });

//   testWidgets('Page should display Failed text when all lists are error', (
//     WidgetTester tester,
//   ) async {
//     when(mockNotifier.onTheAirState).thenReturn(RequestState.Error);
//     when(mockNotifier.popularState).thenReturn(RequestState.Error);
//     when(mockNotifier.topRatedState).thenReturn(RequestState.Error);
//     when(mockNotifier.message).thenReturn('Error message');

//     final textFinder = find.text('Failed');

//     await tester.pumpWidget(_makeTestableWidget(HomeTvPage()));

//     expect(textFinder, findsNWidgets(3));
//   });
// }
