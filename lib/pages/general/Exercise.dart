import "package:flutter/material.dart";

import "../../res/TestWordListData.dart";

class Exercise extends StatefulWidget {
  const Exercise({super.key});

  @override
  State<Exercise> createState() => _ExerciseState();
}

class _ExerciseState extends State<Exercise> {
  // 目标单词列表, TODO：这个将来时候从接口中读取
  final List<Map<String, String>> _words = testWordListData();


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
    _targetTranslation = _words[_learnedWordsCount]["tran"]!;
    _example = _words[_learnedWordsCount]["example"]!;
    _exampleTranslation = _words[_learnedWordsCount]["exampleTran"]!;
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
      _targetTranslation = _words[_learnedWordsCount]["tran"]!;
      _example = _words[_learnedWordsCount]["example"]!;
      _exampleTranslation = _words[_learnedWordsCount]["exampleTran"]!;
    });
    _clearInput();
  }

  void _clearInput(){
    setState(() {
      _textEditingController.clear();
      _wordColors = List.generate(_targetWord.length, (index) => Colors.grey);
    });
  }

  Widget _buildPhoneBody(){
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          _ProgressIndicator(learnedWordsCount: _learnedWordsCount,allCount: _words.length,),
          const SizedBox(height: 20,),
          _Word(targetWord: _targetWord, wordColors: _wordColors,),
          _Translation(targetTranslation: _targetTranslation,),
          const SizedBox(height: 20,),
          _Example(example: _example,),
          _ExampleTranslation(exampleTranslation: _exampleTranslation,),
          // 用户输入框
          _Input(
            textEditingController: _textEditingController,
            updateTypedWord: _updateTypedWord,
            targetWord: _targetWord,
          ),
        ],
      ),
    );
  }

  Widget _buildPadBody(){
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          _ProgressIndicator(learnedWordsCount: _learnedWordsCount,allCount: _words.length,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(width: 20,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Word(targetWord: _targetWord, wordColors: _wordColors,fontSize: 65.0,),
                  _Translation(targetTranslation: _targetTranslation,),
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
                  _Example(example: _example,fontSize: 23,),
                  _ExampleTranslation(exampleTranslation: _exampleTranslation,fontSize: 20,),
                ],
              ),
              const SizedBox(width: 20,),
            ],
          ),
          // 用户输入框
          SizedBox(
            width: 700,
            child: _Input(
              textEditingController: _textEditingController,
              updateTypedWord: _updateTypedWord,
              targetWord: _targetWord,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(){
    final bool isMobileLayout = MediaQuery.of(context).size.width < 600;
    if (isMobileLayout){
      return _buildPhoneBody();
    }else{
      return _buildPadBody();
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("单词学习"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          _clearInput();
        },
        foregroundColor: Theme.of(context).colorScheme.background,
        child: const Icon(Icons.delete_forever),
      ),
      body: _buildBody(),
    );
  }
}


class _ProgressIndicator extends StatefulWidget {
  const _ProgressIndicator({super.key, required this.learnedWordsCount, required this.allCount,});

  final int learnedWordsCount;
  final int allCount;

  @override
  State<_ProgressIndicator> createState() => _ProgressIndicatorState();
}

class _ProgressIndicatorState extends State<_ProgressIndicator> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: ClipRRect(
        // 边界半径（`borderRadius`）属性，圆角的边界半径。
        borderRadius: const BorderRadius.all(Radius.circular(10.0)),
        child: LinearProgressIndicator(
          value: (widget.learnedWordsCount + 1) / widget.allCount,
        ),
      ),
    );
  }
}


class _Word extends StatefulWidget {
  const _Word({super.key, this.targetWord = "Error", required this.wordColors, this.fontSize = 48.0,});

  final String targetWord;
  final List<Color> wordColors;
  final double fontSize;

  @override
  State<_Word> createState() => _WordState();
}

class _WordState extends State<_Word> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.targetWord.length, (index){
        return Text(
          widget.targetWord[index],
          style: TextStyle(
              color: widget.wordColors[index],
              fontSize: widget.fontSize,
              fontWeight: FontWeight.w600
          ),
        );
      },),
    );
  }
}

class _Translation extends StatefulWidget {
  const _Translation({super.key, this.targetTranslation = "错误"});

  final String targetTranslation;

  @override
  State<_Translation> createState() => _TranslationState();
}

class _TranslationState extends State<_Translation> {
  @override
  Widget build(BuildContext context) {
    return Text(
        widget.targetTranslation,
        style: const TextStyle(
            fontSize: 25.0,
            fontWeight: FontWeight.w500
        )
    );
  }
}

class _Example extends StatefulWidget {
  const _Example({super.key, this.example = "an error has occurred", this.fontSize = 17.0});

  final String example;
  final double fontSize;

  @override
  State<_Example> createState() => _ExampleState();
}

class _ExampleState extends State<_Example> {
  @override
  Widget build(BuildContext context) {
    return Text(
        widget.example,
        textAlign: TextAlign.center,
        style: TextStyle(
            fontSize: widget.fontSize,
            fontWeight: FontWeight.w400
        )
    );
  }
}

class _ExampleTranslation extends StatefulWidget {
  const _ExampleTranslation({super.key, this.exampleTranslation = "错误示例翻译", this.fontSize = 17.0,});

  final String exampleTranslation;
  final double fontSize;

  @override
  State<_ExampleTranslation> createState() => _ExampleTranslationState();
}

class _ExampleTranslationState extends State<_ExampleTranslation> {
  @override
  Widget build(BuildContext context) {
    return Text(
        widget.exampleTranslation,
        textAlign: TextAlign.center,
        style: TextStyle(
            fontSize: widget.fontSize,
            fontWeight: FontWeight.w400
        )
    );
  }
}

class _Input extends StatefulWidget {
  const _Input({super.key, required this.textEditingController, required this.updateTypedWord, required this.targetWord});

  final TextEditingController textEditingController;
  final Function(String) updateTypedWord;
  final String targetWord;


  @override
  State<_Input> createState() => _InputState();
}

class _InputState extends State<_Input> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(50, 20, 50, 0),
      child: TextField(
        controller: widget.textEditingController,
        textAlign: TextAlign.center,
        onChanged: widget.updateTypedWord,
        maxLength: widget.targetWord.length,
        decoration: const InputDecoration(
          enabledBorder: OutlineInputBorder(),
          border: OutlineInputBorder(),
          hintText: '请在这里输入',
        ),
      ),
    );
  }
}







