import "package:flutter/material.dart";

class PadPractice extends StatefulWidget {
  const PadPractice({super.key});

  @override
  State<PadPractice> createState() => _PadPracticeState();
}

class _PadPracticeState extends State<PadPractice> {
  // 目标单词列表, TODO：这个将来时候从数据库中读取
  final List<Map<String, String>> _words = [
    {
      "word": "example",
      "translate": "示例、例子",
      "example":"Let me give you an example.",
      "exampleTranslation":"让我来举一个例子吧。"
    },
    {
      "word": "word",
      "translate": "单词",
      "example":"We never doubted her word.",
      "exampleTranslation":"我们从不怀疑她的许诺。"
    },
    {
      "word": "sentence",
      "translate": "句子",
      "example": "That sentence is not grammatical.",
      "exampleTranslation": "那个句子不合语法。",
    },
    {
      "word": "paragraph",
      "translate": "段落",
      "example": "Later, he inserted another paragraph into his will.",
      "exampleTranslation": "后来他在他的遗嘱中又加了一段。",
    }
  ];


  int _learnedWordsCount = 0;   // 已学习单词数量 TODO: 将来改成以熟悉单词数量，通过连续答对的次数决定
  String _targetWord = "error";
  String _targetTranslation = "错误";
  String _example = "";
  String  _exampleTranslation = "";
  String _typedWord = "";   // 用户输入的单词
  List<Color> _wordColors = [];

  late final TextEditingController _textEditingController;

  @override
  void initState() {
    // 初始化
    _targetWord = _words[_learnedWordsCount]["word"]!;
    _targetTranslation = _words[_learnedWordsCount]["translate"]!;
    _example = _words[_learnedWordsCount]["example"]!;
    _exampleTranslation = _words[_learnedWordsCount]["exampleTranslation"]!;
    _wordColors = List.generate(_targetWord.length, (index) => Colors.grey);
    _textEditingController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  // 更新输入并检查
  void _updateTypedWord(String input) {
    setState(() {
      _typedWord = input;
      // 比较并更新颜色
      for (var i = 0; i < _typedWord.length; i++) {
        if (_typedWord[i] == _targetWord[i]) {
          _wordColors[i] = Colors.black; // 正确为黑色
        } else {
          _wordColors[i] = Theme.of(context).colorScheme.error; // 错误为红色
        }
      }
      if (_typedWord == _targetWord) {
        _wordColors = List.generate(
            _targetWord.length, (index) => Theme.of(context).colorScheme.secondary
        );
        if(_learnedWordsCount < _words.length - 1){
          _nextWord();
        }
      }
    });
  }

  // 切换到下一个单词
  void _nextWord() {
    setState(() {
      _learnedWordsCount += 1;
      _targetWord = _words[_learnedWordsCount]["word"]!;
      _targetTranslation = _words[_learnedWordsCount]["translate"]!;
      _example = _words[_learnedWordsCount]["example"]!;
      _exampleTranslation = _words[_learnedWordsCount]["exampleTranslation"]!;
    });
    _clearInput();
  }

  void _clearInput(){
    setState(() {
      _textEditingController.clear();
      _wordColors = List.generate(_targetWord.length, (index) => Colors.grey);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("单词学习"),
      ),
      floatingActionButton: SizedBox(
        height: 65,
        width: 65,
        child: FloatingActionButton(
          onPressed: (){
            _clearInput();
          },
          foregroundColor: Theme.of(context).colorScheme.background,
          child: const Icon(Icons.delete_forever,size: 25,),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            SizedBox(
              width: 850,
              height: 5,
              child: ClipRRect(
                // 边界半径（`borderRadius`）属性，圆角的边界半径。
                borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                child: LinearProgressIndicator(
                  value: (_learnedWordsCount + 1) / _words.length,
                ),
              )
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const SizedBox(width: 20,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_targetWord.length, (index){
                        return Text(
                          _targetWord[index],
                          style: TextStyle(
                              color: _wordColors[index],
                              fontSize: 65.0,
                              fontWeight: FontWeight.w600
                          ),
                        );
                      },),
                    ),
                    Text(
                        _targetTranslation,
                        style: const TextStyle(
                            fontSize: 21.0,
                            fontWeight: FontWeight.w500
                        )
                    )
                  ],
                ),
                const SizedBox(
                  width: 1,
                  height: 100,
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: Colors.grey),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(_example,
                        style: const TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.w400
                        )
                    ),Text(_exampleTranslation,
                        style: const TextStyle(
                            fontSize: 21.0,
                            fontWeight: FontWeight.w400
                        )
                    ),
                  ],
                ),
                const SizedBox(width: 20,),
              ],
            ),
            // 用户输入框
            SizedBox(
              width: 700,
              child: TextField(
                controller: _textEditingController,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13),
                onChanged: _updateTypedWord,
                maxLength: _targetWord.length,
                decoration: const InputDecoration(
                  enabledBorder: OutlineInputBorder(),
                  border: OutlineInputBorder(),
                  hintText: '请在这里输入',
                ),
              ),
            ),
          ],
        ),
      ) ,
    );
  }
}


