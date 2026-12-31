import 'package:material_ui/material_ui.dart';

void main() => runApp(const PreviewApp());

class PreviewApp extends StatelessWidget {
  const PreviewApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff675189)),
      scaffoldBackgroundColor: const Color(0xfffdf7ff),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        backgroundColor: Color(0xffd0baff),
        titleTextStyle: TextStyle(
          fontFamily: 'Roboto',
          color: Colors.black,
          fontSize: 19,
        ),
      ),
    ),
    home: const Editor(),
  );
}

class Editor extends StatefulWidget {
  const Editor({super.key});
  @override
  State<Editor> createState() => _EditorState();
}

class _EditorState extends State<Editor> {
  final input = TextEditingController();
  double size = 16;

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  Future<void> preview() async {
    FocusScope.of(context).unfocus();
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => Preview(input.text, size)),
    );
    if (!mounted) return;
    // Системна кнопка «Назад» повертає null.
    final message = switch (result) {
      true => 'Cool!',
      false => 'Let’s try something else',
      null => "Don't know what to say",
    };
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: Image.asset('assets/robot.png', width: 48, height: 48),
        title: Text(message, textAlign: TextAlign.center),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Text previewer')),
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: input,
                decoration: const InputDecoration(
                  labelText: 'Text',
                  helperText: 'Enter some text',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text('Font size: ${size.round()}'),
                  Expanded(
                    child: Slider(
                      value: size,
                      min: 4,
                      max: 100,
                      divisions: 96,
                      onChanged: (v) =>
                          setState(() => size = v.roundToDouble()),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              FilledButton(onPressed: preview, child: const Text('Preview')),
            ],
          ),
        ),
      ),
    ),
  );
}

class Preview extends StatelessWidget {
  const Preview(this.text, this.size, {super.key});
  final String text;
  final double size;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Preview')),
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: TextStyle(fontSize: size),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FilledButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Ok'),
                ),
                const SizedBox(width: 16),
                OutlinedButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Cancel'),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
