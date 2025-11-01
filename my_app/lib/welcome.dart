import 'package:flutter/material.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  // Контроллер для получения текста из поля ввода
  final TextEditingController _nameController = TextEditingController();

  // Переменная для хранения текста приветствия
  String _greetingMessage = 'Кош келиңиз!'; // Начальное сообщение "Добро пожаловать!"

  // Функция, которая вызывается при нажатии кнопки
  void _greetUser() {
    // Получаем введенное имя, убирая лишние пробелы в начале и конце
    final String userName = _nameController.text.trim();

    // Обновляем состояние виджета
    setState(() {
      if (userName.isNotEmpty) {
        // Формируем сообщение: "Привет, [Имя]!"
        _greetingMessage = 'Салам, $userName!';
      } else {
        // Если поле пустое, возвращаем исходное сообщение или просим ввести имя
        _greetingMessage = 'Сураныч, атыңызды жазыңыз!'; // "Пожалуйста, введите ваше имя!"
      }
    });
  }

  // Обязательно очищаем контроллер, когда виджет удаляется
  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar с заголовком, как на изображении
      appBar: AppBar(
        title: const Text('Менин Мобилдик Интерфейсим'), // "Мой Мобильный Интерфейс"
        backgroundColor: Colors.teal, // Используем цвет, похожий на изображении
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          // Располагаем элементы по центру
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Логотип Flutter (имитация)
            const SizedBox(
              width: 100,
              height: 100,
              child: FlutterLogo(size: 80),
            ),
            const SizedBox(height: 40),

            // Текст приветствия, который будет меняться
            Text(
              _greetingMessage,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Поле для ввода имени
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Атыңызды жазыңыз', // "Напишите ваше имя"
                border: const OutlineInputBorder(),
                // Убираем внутренний отступ, чтобы выглядело похоже на изображение
                contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              ),
              // Устанавливаем начальное значение "Асан" (имитация)
              initialValue: null, // InitialValue лучше не использовать с контроллером, но для примера...
              onTap: () {
                // Очистить поле при тапе, если там "Асан"
                if (_nameController.text == 'Асан') {
                  _nameController.clear();
                }
              },
            ),
            const SizedBox(height: 20),

            // Кнопка "Көрсөтүү" (Показать)
            SizedBox(
              width: double.infinity, // Кнопка на всю ширину
              child: ElevatedButton(
                onPressed: _greetUser, // Вызываем функцию приветствия
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade300, // Цвет кнопки
                  foregroundColor: Colors.black, // Цвет текста
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                child: const Text(
                  'Көрсөтүү', // "Показать"
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}