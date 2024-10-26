import 'package:cavair_descktop/core/extensions/context.dart';
import 'package:cavair_descktop/core/extensions/string.dart';
import 'package:cavair_descktop/core/fake/category.dart';
import 'package:cavair_descktop/core/utils/safe_print.dart';
import 'package:cavair_descktop/domain/entities/article/article.dart';
import 'package:cavair_descktop/features/tabs/articles_tab/cubit/cubit.dart';
import 'package:cavair_descktop/features/tabs/articles_tab/widgets/add_article_form.dart';
import 'package:cavair_descktop/features/tabs/articles_tab/widgets/add_article_management_item.dart';
import 'package:cavair_descktop/features/tabs/articles_tab/widgets/article_management_item_view.dart';
import 'package:cavair_descktop/features/tabs/home_tab/widgets/category_item_view.dart';
import 'package:cavair_descktop/widgets/clickable_animation.dart';
import 'package:cavair_descktop/widgets/default_shadow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:virtual_keyboard_multi_language/virtual_keyboard_multi_language.dart';

class ArticlesTabBody extends HookWidget {
  const ArticlesTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    final width = context.width;

    void addArticleClick() {
      context.read<ArticlesTabCubit>().onRightSideStatusChange(
          ArticlesTabRightSideStatus.openningAddArticle);
    }

    void onArticleClick(Article article) {
      context.read<ArticlesTabCubit>().onArticleSelect(article);
    }

    void keyboardKeyUpdate(VirtualKeyboardKey key) {
      safePrint('article_tab', 'keyboard key update: ${key.text}');
    }

    return BlocBuilder<ArticlesTabCubit, ArticlesTabState>(
      builder: (context, state) {
        if (state is ArticlesTabInitial || state is ArticlesTabLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ArticlesTabError) {
          return Center(child: Text(state.errorMessage));
        }

        final openRightSide =
            state.rightSideStatus != ArticlesTabRightSideStatus.none;

        return Stack(
          children: [
            Row(
              children: [
                Expanded(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: context.colorScheme.surface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Text(
                                'Articles Management'.hardcoded,
                                style: context.textTheme.titleMedium,
                              ),
                            ],
                          ),
                          const Gutter(),
                          SizedBox(
                            height: 88,
                            width: double.infinity,
                            child: ListView.builder(
                              padding: const EdgeInsets.only(left: 15),
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemCount: state.categories.length + 2,
                              itemBuilder: (context, index) {
                                if (index == state.categories.length + 1) {
                                  // add category button
                                  return ClickableAnimation(
                                    onTap: () {
                                      context
                                          .read<ArticlesTabCubit>()
                                          .onRightSideStatusChange(
                                              ArticlesTabRightSideStatus
                                                  .openningAddCategory);
                                    },
                                    borderRadius: BorderRadius.circular(12),
                                    child: FittedBox(
                                      fit: BoxFit.none,
                                      alignment: Alignment.topLeft,
                                      child: DecoratedBox(
                                        decoration: ShapeDecoration(
                                          color: const Color(0xFFFCBD12),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          shadows: defaultShadow(),
                                        ),
                                        child: const Padding(
                                          padding: EdgeInsets.all(15),
                                          child: Icon(
                                            Icons.add_outlined,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }

                                return Padding(
                                  padding: const EdgeInsets.only(right: 15),
                                  child: CategoryItemView(
                                    onTap: () {},
                                    category: index == 0
                                        ? fakeCategory
                                        : state.categories[index - 1],
                                  ),
                                );
                              },
                            ),
                          ),
                          const Gutter(),
                          const Gutter(),
                          Expanded(
                            child: GridView.builder(
                              itemCount: state.articles.length + 1,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount:
                                    state.selectedArticle != null ? 2 : 3,
                                mainAxisSpacing: 15,
                                crossAxisSpacing: 15,
                              ),
                              itemBuilder: (context, index) {
                                if (index == 0) {
                                  return AddArticleManagementItem(
                                    onTap: addArticleClick,
                                  );
                                }

                                final article = state.articles[index - 1];
                                return ArticleManagementItemView(
                                  article: article,
                                  onTap: () => onArticleClick(article),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  width: openRightSide ? width * .3 : 0,
                  margin: const EdgeInsets.only(left: 15),
                  decoration: BoxDecoration(
                    color: context.colorScheme.surface,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(15),
                  child: AddArticleForm(
                    onCloseButtonClick: () {
                      context.read<ArticlesTabCubit>().onRightSideStatusChange(
                          ArticlesTabRightSideStatus.none);
                    },
                  ),
                ),
              ],
            ),
            // if (openRightSide)
            //   Positioned(
            //     bottom: .05.sh,
            //     left: .05.sw,
            //     child: DefaultKeyboard(
            //       onKeyPressed: keyboardKeyUpdate,
            //     ),
            //   ),
          ],
        );
      },
    );
  }
}
