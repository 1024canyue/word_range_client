import 'package:flutter/material.dart';
import 'package:word_range_client/widgets/general/PartingLine.dart';

class SetRevisionPlanView extends StatelessWidget {
  const SetRevisionPlanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("设置学习计划"),
      ),
      body: const _SetRevisionPlanBody(),
    );
  }
}

class _SetRevisionPlanBody extends StatefulWidget {
  const _SetRevisionPlanBody({super.key});


  @override
  State<_SetRevisionPlanBody> createState() => _SetRevisionPlanBodyState();
}

class _SetRevisionPlanBodyState extends State<_SetRevisionPlanBody> {

  late final TextEditingController _newWordTextEditingController;
  late final TextEditingController _oldWordTextEditingController;

  @override
  void initState() {
    super.initState();
    _newWordTextEditingController = TextEditingController();
    _oldWordTextEditingController = TextEditingController();
    _newWordTextEditingController.text = "10";
    _oldWordTextEditingController.text = "20";
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(),
           Column(
            children: [
              SizedBox(
                width: double.infinity,
                height: 150,
                child: Card(
                  color: Theme.of(context).colorScheme.primary,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              "每日学习新词数量:",
                              style: TextStyle(
                                fontSize: 17,
                                color: Theme.of(context).colorScheme.onSecondary,
                              ),
                            ),
                            SizedBox(
                              width: 100, // 设置输入框的宽度
                              child: _Input(
                                textEditingController: _newWordTextEditingController,
                                onChanged: (s) {},
                              ),
                            ),
                          ],
                        ),
                        const PartingLine(),
                        Text(
                          "本项影响学习计划的每日学习新词数量，系统会根据用户指定的学习计划调整每日学习新词数量，请根据自身情况选择。",
                          style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context).colorScheme.onSecondary
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 5,),
              SizedBox(
                width: double.infinity,
                height: 150,
                child: Card(
                  color: Theme.of(context).colorScheme.primary,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              "每日学习新词数量:",
                              style: TextStyle(
                                fontSize: 17,
                                color: Theme.of(context).colorScheme.onSecondary,
                              ),
                            ),
                            SizedBox(
                              width: 100, // 设置输入框的宽度
                              child: _Input(
                                textEditingController: _oldWordTextEditingController,
                                onChanged: (s) {},
                              ),
                            ),
                          ],
                        ),
                        const PartingLine(),
                        Text(
                          "本项影响学习计划的每日复习数量，请根据自身情况填写。建议选择每日新词数量的2倍。",
                          style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context).colorScheme.onSecondary
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(Theme.of(context).colorScheme.primary),
                ),
                onPressed: (){},
                child: Text(
                    "保存并退出",
                  style: TextStyle(
                    fontSize: 17,
                    color: Theme.of(context).colorScheme.secondary
                  ),
                )
            ),
          )
        ],
      ),
    );
  }
}


class _Input extends StatefulWidget {
  const _Input({super.key, required this.textEditingController, required this.onChanged});

  final TextEditingController textEditingController;
  final Function(String) onChanged;

  @override
  State<_Input> createState() => _InputState();
}

class _InputState extends State<_Input> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(3),
      child: SizedBox(
        height: 35,
        child: TextField(
          controller: widget.textEditingController,
          textAlign: TextAlign.center,
          cursorColor: Theme.of(context).colorScheme.secondary,
          style: TextStyle(
            fontSize: 17,
            color: Theme.of(context).colorScheme.secondary,
          ),
          keyboardType: TextInputType.number,
          onChanged: widget.onChanged,
          decoration:  InputDecoration(
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.onSecondary,
              ),
            ),
            hintText: '请在这里输入',
          ),
        ),
      )
    );
  }
}

