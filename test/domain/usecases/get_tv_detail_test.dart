import 'package:dartz/dartz.dart';
import 'package:ditonton/domain/usecases/get_tv_detail.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../helpers/test_helper.mocks.dart';

void main() {
  late GetTvDetail usecase;
  late MockTvRepository mockTvRepository;

  setUp(() {
    mockTvRepository = MockTvRepository();
    usecase = GetTvDetail(mockTvRepository);
  });

  const tId = 1;

  group('GetTvDetail Tests', () {
    group('execute', () {
      test('should get tv detail from the repository when execute function is called', () async {
        when(mockTvRepository.getTvDetail(tId))
            .thenAnswer((_) async => Right(testTvDetail));

        final result = await usecase.execute(tId);

        expect(result, Right(testTvDetail));
      });
    });
  });
}
