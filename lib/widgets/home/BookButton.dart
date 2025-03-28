import 'package:flutter/material.dart';

import '../../pages/general/BookListView.dart';

class BookButton extends StatefulWidget {
  const BookButton({super.key, required this.bookName,
    this.width = 170.0, this.height = 28.0
  });

  final String bookName;
  final double width;
  final double height;

  @override
  State<BookButton> createState() => _BookButtonState();
}

class _BookButtonState extends State<BookButton> {

  void toBookListPage(){
    Navigator.of(context).push(
        MaterialPageRoute(
            builder: (context) => const BookListView()
        )
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Hero(
          tag: "SelectedBook",
          child: ElevatedButton(
            onPressed: toBookListPage,
            style: ButtonStyle(
                padding: WidgetStateProperty.all(const EdgeInsets.fromLTRB(10, 0, 10, 0)),
                backgroundColor: WidgetStateProperty.all(Theme.of(context).colorScheme.primary),
                shape: MaterialStateProperty.all(
                    RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)
                    )
                )
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _BookName(bookName: widget.bookName,),
                Icon(
                  Icons.chevron_right,
                  color: Theme.of(context).colorScheme.background,
                )
              ],
            ),
          ),
      )
    );
  }
}

class _BookName extends StatelessWidget {
  const _BookName({super.key, required this.bookName});
  final String bookName;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          Icons.book,
          size: 17,
          color: Theme.of(context).colorScheme.background,
        ),
        SizedBox.fromSize(size: const Size.fromWidth(5.0)),
        Text(
          bookName,
          style: TextStyle(
            fontSize: 11,
            color: Theme.of(context).colorScheme.background,
          ),
        )
      ],
    );
  }
}


