import 'dart:developer';

import 'package:cavair_descktop/core/extensions/context.dart';
import 'package:cavair_descktop/core/extensions/widget.dart';
import 'package:cavair_descktop/core/fake/article.dart';
import 'package:cavair_descktop/core/fake/category.dart';
import 'package:cavair_descktop/domain/entities/article/article.dart';
import 'package:cavair_descktop/features/tabs/home_tab/widgets/category_item_view.dart';
import 'package:cavair_descktop/features/tabs/manual_order_tab/cubit/cubit.dart';
import 'package:cavair_descktop/features/tabs/manual_order_tab/widgets/article_item_order_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class ManualOrderTabBody extends HookWidget {
  const ManualOrderTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    void onArticleClick(Article article) {
      context.read<ManualOrderTabCubit>().addArticleToOrder(article);
    }

    return BlocBuilder<ManualOrderTabCubit, ManualOrderTabState>(
      builder: (context, state) {
        log('[ManualOrderTabBody] state: $state');
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Menu Label',
                style: context.textTheme.titleLarge,
              ).hPadding(15),
              Text(
                'Tuesday, 2 Feb 2021',
                style: context.textTheme.bodySmall,
              ).hPadding(15),
              const Gutter(),
              SizedBox(
                height: 88,
                width: double.infinity,
                child: ListView.builder(
                  padding: const EdgeInsets.only(left: 15),
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    final category = fakeCategory;
                    return Padding(
                      padding: const EdgeInsets.only(right: 15),
                      child: CategoryItemView(
                        category: category,
                      ),
                    );
                  },
                ),
              ),
              const Gutter(),
              const Gutter(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Articles',
                    style: context.textTheme.titleSmall,
                  ),
                  Text(
                    '12 items',
                    style: context.textTheme.titleSmall,
                  ),
                ],
              ).hPadding(15),
              const Gutter(),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: .8,
                    crossAxisSpacing: 30,
                    mainAxisSpacing: 15,
                  ),
                  itemBuilder: (context, index) {
                    final article = fakeArticle;
                    final articleIsSelected =
                        state.selectedOrder?.orderArticles.any(
                              (element) => element.article == article,
                            ) ??
                            false;
                    return ArticleItemOrderView(
                      article: article,
                      onTap: articleIsSelected
                          ? null
                          : () => onArticleClick(article),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
