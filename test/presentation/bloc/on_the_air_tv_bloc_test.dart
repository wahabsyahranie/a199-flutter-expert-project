import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/usecases/get_on_the_air_tv.dart';
import 'package:ditonton/presentation/bloc/on_the_air_tv_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import 'on_the_air_tv_bloc_test.mocks.dart';

@GenerateMocks([GetOnTheAirTv])
void main() {
  late OnTheAirTvBloc onTheAirTvBloc;
  late MockGetOnTheAirTv mockGetOnTheAirTv;

  setUp(() {
    mockGetOnTheAirTv = MockGetOnTheAirTv();
    onTheAirTvBloc = OnTheAirTvBloc(mockGetOnTheAirTv);
  });

  test('initial state should be empty', () {
    expect(onTheAirTvBloc.state, OnTheAirTvEmpty());
  });

  blocTest<OnTheAirTvBloc, OnTheAirTvState>(
    'Should emit [Loading, hasdata] when data is gotten successfully',
    build: () {
      when(mockGetOnTheAirTv.execute())
          .thenAnswer((_) async => Right(testTvList));
      return onTheAirTvBloc;
    },
    act: (bloc) => bloc.add(FetchOnTheAirTv()),
    expect: () => [OnTheAirTvLoading(), OnTheAirTvHasData(testTvList)],
    verify: (bloc) {
      verify(mockGetOnTheAirTv.execute());
    },
  );

  blocTest<OnTheAirTvBloc, OnTheAirTvState>(
    'Should emit [Loading, Error] when get on the air tv is unsuccessfully',
    build: () {
      when(mockGetOnTheAirTv.execute())
          .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
      return onTheAirTvBloc;
    },
    act: (bloc) => bloc.add(FetchOnTheAirTv()),
    expect: () => [OnTheAirTvLoading(), OnTheAirTvError('Server Failure')],
    verify: (bloc) {
      verify(mockGetOnTheAirTv.execute());
    },
  );
}
