// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../data/remote/rest_client.dart' as _i486;
import '../data/repos/article_repo_impl.dart' as _i664;
import '../data/repos/category_repo_impl.dart' as _i153;
import '../data/repos/translated_text_repo_impl.dart' as _i605;
import '../domain/repos/article/article_repo.dart' as _i442;
import '../domain/repos/article/category_repo.dart' as _i592;
import '../domain/repos/translated_text_repo.dart' as _i819;
import '../features/tabs/articles_tab/cubit/articles_tab_cubit.dart' as _i1000;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i442.ArticleRepo>(
        () => _i664.ArticleRepoImpl(restClient: gh<_i486.RestClient>()));
    gh.factory<_i592.CategoryRepo>(
        () => _i153.CategoryRepoImpl(restClient: gh<_i486.RestClient>()));
    gh.factory<_i819.TranslatedTextRepo>(
        () => _i605.TranslatedTextRepoImpl(restClient: gh<_i486.RestClient>()));
    gh.factory<_i1000.ArticlesTabCubit>(() => _i1000.ArticlesTabCubit(
          gh<_i442.ArticleRepo>(),
          gh<_i592.CategoryRepo>(),
          gh<_i819.TranslatedTextRepo>(),
        ));
    return this;
  }
}
