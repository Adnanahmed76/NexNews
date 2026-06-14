import 'package:dartz/dartz.dart';
import 'package:newnewss/core/constant/api_endpoint.dart';
import 'package:newnewss/features/daily_news/data/model/article_model.dart';
import 'package:newnewss/features/daily_news/data/model/failure.dart';
import 'package:newnewss/features/daily_news/domain/entites/article.dart';
import 'package:newnewss/features/daily_news/domain/network/network_service.dart';
import 'package:newnewss/features/daily_news/domain/repositories/article_repo.dart';

class ArticleRepositoryImpl implements ArticleRepository {
  final NetworkService _networkService;
  final ApiEndpoint _apiEndpoint;
  ArticleRepositoryImpl(this._networkService, this._apiEndpoint);
  @override
  Future<Either<Failure, List<ArticleEntity>>> getArticles() async {
    try {
      final response = await _networkService.get(_apiEndpoint.recipes);

      final List<dynamic> recipesJson = response.data['recipes'];

      final List<ArticleEntity> articles = recipesJson
          .map((e) => ArticleModel.fromJson(e as Map<String, dynamic>))
          .toList();

      return Right(articles);
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
