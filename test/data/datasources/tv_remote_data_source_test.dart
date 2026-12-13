import 'dart:convert';

import 'package:ditonton/common/exception.dart';
import 'package:ditonton/data/datasources/tv_remote_data_source.dart';
import 'package:ditonton/data/models/tv_detail_model.dart';
import 'package:ditonton/data/models/tv_response.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';

import '../../helpers/test_helper.mocks.dart';
import '../../json_reader.dart';

void main() {
  const API_KEY = 'api_key=2174d146bb9c0eab47529b2e77d6b526';
  const BASE_URL = 'https://api.themoviedb.org/3';

  late TvRemoteDataSourceImpl dataSource;
  late MockHttpClient mockHttpClient;

  setUp(() {
    mockHttpClient = MockHttpClient();
    dataSource = TvRemoteDataSourceImpl(client: mockHttpClient);
  });

  group('get pupular tv', () {
    final tTvList = TvResponse.fromJson(
      json.decode(readJson('dummy_data/tv_popular.json')),
    ).tvList;

    test(
      'should return list of tv model when the response code is 200',
      () async {
        when(mockHttpClient.get(Uri.parse('$BASE_URL/tv/popular?$API_KEY')))
            .thenAnswer(
              (_) async =>
                  http.Response(readJson('dummy_data/tv_popular.json'), 200),
            );

        final result = await dataSource.getPopularTv();

        expect(result, tTvList);
      },
    );

    test(
      'should throw a ServerException when the response code is 404 or other',
      () async {
        when(mockHttpClient.get(Uri.parse('$BASE_URL/tv/popular?$API_KEY')))
            .thenAnswer((_) async => http.Response('Not Found', 404));

        final call = dataSource.getPopularTv();

        expect(() => call, throwsA(isA<ServerException>()));
      },
    );
  });

  group('get top rated tv', () {
    final tTvList = TvResponse.fromJson(
      json.decode(readJson('dummy_data/tv_popular.json')),
    ).tvList;

    test(
      'should return list of tv model when the response code is 200',
      () async {
        when(mockHttpClient.get(Uri.parse('$BASE_URL/tv/top_rated?$API_KEY')))
            .thenAnswer(
              (_) async =>
                  http.Response(readJson('dummy_data/tv_popular.json'), 200),
            );

        final result = await dataSource.getTopRatedTv();

        expect(result, tTvList);
      },
    );

    test(
      'should throw a ServerException when the response code is 404 or other',
      () async {
        when(mockHttpClient.get(Uri.parse('$BASE_URL/tv/top_rated?$API_KEY')))
            .thenAnswer((_) async => http.Response('Not Found', 404));

        final call = dataSource.getTopRatedTv();

        expect(() => call, throwsA(isA<ServerException>()));
      },
    );
  });

  group('get on the air tv', () {
    final tTvList = TvResponse.fromJson(
      json.decode(readJson('dummy_data/tv_popular.json')),
    ).tvList;

    test(
      'should return list of tv model when the response code is 200',
      () async {
        when(mockHttpClient.get(Uri.parse('$BASE_URL/tv/on_the_air?$API_KEY')))
            .thenAnswer(
              (_) async =>
                  http.Response(readJson('dummy_data/tv_popular.json'), 200),
            );

        final result = await dataSource.getOnTheAirTv();

        expect(result, tTvList);
      },
    );

    test(
      'should throw a ServerException when the response code is 404 or other',
      () async {
        when(mockHttpClient.get(Uri.parse('$BASE_URL/tv/on_the_air?$API_KEY')))
            .thenAnswer((_) async => http.Response('Not Found', 404));

        final call = dataSource.getOnTheAirTv();

        expect(() => call, throwsA(isA<ServerException>()));
      },
    );
  });

  group('get tv detail', () {
    final tId = 1;
    final tTvDetail = TvDetailResponse.fromJson(
      json.decode(readJson('dummy_data/tv_detail.json')),
    );

    test('should return tv detail when the response code is 200', () async {
      when(mockHttpClient.get(Uri.parse('$BASE_URL/tv/$tId?$API_KEY')))
          .thenAnswer(
            (_) async =>
                http.Response(readJson('dummy_data/tv_detail.json'), 200),
          );

      final result = await dataSource.getTvDetail(tId);

      expect(result, equals(tTvDetail));
    });

    test(
      'should throw Server Exception when the response code is 404 or other',
      () async {
        when(mockHttpClient.get(Uri.parse('$BASE_URL/tv/$tId?$API_KEY')))
            .thenAnswer((_) async => http.Response('Not Found', 404));

        final call = dataSource.getTvDetail(tId);

        expect(() => call, throwsA(isA<ServerException>()));
      },
    );
  });

  group('get tv recommendations', () {
    final tId = 1;
    final tTvList = TvResponse.fromJson(
      json.decode(readJson('dummy_data/tv_popular.json')),
    ).tvList;

    test(
      'should return tv recommendations when the response code is 200',
      () async {
        when(
          mockHttpClient.get(
            Uri.parse('$BASE_URL/tv/$tId/recommendations?$API_KEY'),
          ),
        ).thenAnswer(
          (_) async =>
              http.Response(readJson('dummy_data/tv_popular.json'), 200),
        );

        final result = await dataSource.getTvRecommendations(tId);

        expect(result, equals(tTvList));
      },
    );

    test(
      'should throw Server Exception when the response code is 404 or other',
      () async {
        when(
          mockHttpClient.get(
            Uri.parse('$BASE_URL/tv/$tId/recommendations?$API_KEY'),
          ),
        ).thenAnswer((_) async => http.Response('Not Found', 404));

        final call = dataSource.getTvRecommendations(tId);

        expect(() => call, throwsA(isA<ServerException>()));
      },
    );
  });

  group('searchTv', () {
    final tQuery = 'Spiderman';
    final tTvList = TvResponse.fromJson(
      json.decode(readJson('dummy_data/tv_popular.json')),
    ).tvList;

    test('should return tv list when the response code is 200', () async {
      when(
        mockHttpClient.get(
          Uri.parse('$BASE_URL/search/tv?$API_KEY&query=$tQuery'),
        ),
      ).thenAnswer(
        (_) async => http.Response(readJson('dummy_data/tv_popular.json'), 200),
      );

      final result = await dataSource.searchTv(tQuery);

      expect(result, equals(tTvList));
    });

    test(
      'should throw Server Exception when the response code is 404 or other',
      () async {
        when(
          mockHttpClient.get(
            Uri.parse('$BASE_URL/search/tv?$API_KEY&query=$tQuery'),
          ),
        ).thenAnswer((_) async => http.Response('Not Found', 404));

        final call = dataSource.searchTv(tQuery);

        expect(call, throwsA(isA<ServerException>()));
      },
    );
  });
}
