import 'package:dartz/dartz.dart';
import 'package:ditonton/domain/usecases/search_tv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../helpers/test_helper.mocks.dart';

void main() {
  late SearchTv usecase;
  late MockTvRepository mockTvRepository;

  setUp(() {
    mockTvRepository = MockTvRepository();
    usecase = SearchTv(mockTvRepository);
  });

  final tQuery = 'Spiderman';

  test('should get list of tv series from the repository', () async {
    when(mockTvRepository.searchTv(tQuery))
        .thenAnswer((_) async => Right(testTvList));

    final result = await usecase.execute(tQuery);

    expect(result, Right(testTvList));
  });
}
