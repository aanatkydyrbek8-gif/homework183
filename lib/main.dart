import 'package:flutter/material.dart';

void main() {
  runApp(const Homework183App());
}

class Homework183App extends StatelessWidget {
  const Homework183App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: true,
      title: 'Mark',
      theme: ThemeData(
        useMaterial3: false,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2196F3),
          primary: const Color(0xFF2196F3),
        ),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const MarkEntryPage(),
    );
  }
}

class MarkEntryPage extends StatefulWidget {
  const MarkEntryPage({super.key});

  @override
  State<MarkEntryPage> createState() => _MarkEntryPageState();
}

class _MarkEntryPageState extends State<MarkEntryPage> {
  final _nameController = TextEditingController();
  final _numberController = TextEditingController();
  String _title = '';
  int _result = 0;

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
    super.dispose();
  }

  void _showResult() {
    setState(() {
      _title = _nameController.text.trim();
      _result = int.tryParse(_numberController.text.trim()) ?? 0;
    });
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(_title),
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _nameController,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 16),
              border: UnderlineInputBorder(),
            ),
            onSubmitted: (_) => FocusScope.of(context).nextFocus(),
          ),
          TextField(
            controller: _numberController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 16),
              border: UnderlineInputBorder(),
            ),
            onSubmitted: (_) => _showResult(),
          ),
          SizedBox(
            height: 34,
            child: Center(child: Text('$_result')),
          ),
        ],
      ),
    );
  }
}
