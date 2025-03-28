import 'package:flutter/material.dart';
import 'package:word_range_client/res/TestWordBookList.dart';

import '../../widgets/bookList/BookListItem.dart';

class BookListView extends StatelessWidget {
  const BookListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("词书管理"),
      ),
      body: const _BookListBody(),
    );
  }
}

class _BookListBody extends StatelessWidget {
  const _BookListBody({super.key});
  List<Widget> _initItems(){
    List<Widget> tempList = [];
    tempList.add(const SelectedBookCardItem());
    for(var i = 0; i < testWordBookList.length; i++ ){
      tempList.add(
          BookListItem(
            title: testWordBookList[i].name!,
            subTitle: testWordBookList[i].description
          )
      );
    }

    return tempList;
  }

  @override
  Widget build(BuildContext context) {
    return GridView.extent(
      maxCrossAxisExtent: 600,
      childAspectRatio: 1/0.3,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      padding: const EdgeInsets.all(15),
      children: _initItems(),
    );
  }
}

