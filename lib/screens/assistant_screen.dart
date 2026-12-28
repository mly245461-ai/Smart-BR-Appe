import 'package:flutter/material.dart';

class AssistantScreen extends StatefulWidget {
  const AssistantScreen({super.key});

  @override
  State<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends State<AssistantScreen> {
  final controller = TextEditingController();

  final List<Map<String, String>> messages = [
    {
      'type': 'bot',
      'text': 'Hello! I am your Smart-BR health assistant. How can I help you?'
    }
  ];

  void sendMessage() {
    final question = controller.text.trim();
    if (question.isEmpty) return;

    setState(() {
      messages.add({'type': 'user', 'text': question});
      messages.add({
        'type': 'bot',
        'text': 'Thank you for your question. The AI assistant connection is being prepared. For medical concerns, please consult a qualified doctor.'
      });
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Smart-BR AI Assistant',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: messages.length,
            itemBuilder: (context, index) {
              final message = messages[index];
              final isUser = message['type'] == 'user';

              return Align(
                alignment: isUser
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  padding: const EdgeInsets.all(13),
                  constraints: const BoxConstraints(maxWidth: 290),
                  decoration: BoxDecoration(
                    color: isUser
                        ? const Color(0xFFEADCE7)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(message['text']!),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: 'Ask a health question...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              IconButton(
                onPressed: sendMessage,
                icon: const Icon(Icons.send, color: Color(0xFF713B65)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
