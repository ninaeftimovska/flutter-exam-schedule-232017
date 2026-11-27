
import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Exam> exams = [
    Exam(
      subject: 'Структурно програмирање',
      dateTime: DateTime(2026, 6, 15, 10, 0),
      rooms: ['Лабораторија 1', 'Лабораторија 2'],
    ),
    Exam(
      subject: 'Објектно-ориентирано програмирање',
      dateTime: DateTime(2026, 12, 2, 9, 0),
      rooms: ['Амфитеатар 1'],
    ),
    Exam(
      subject: 'Дискретна математика',
      dateTime: DateTime(2026, 12, 5, 11, 0),
      rooms: ['Сала 2'],
    ),
    Exam(
      subject: 'Алгоритми и податочни структури',
      dateTime: DateTime(2026, 12, 8, 10, 0),
      rooms: ['Лабораторија 3'],
    ),
    Exam(
      subject: 'Компјутерски мрежи',
      dateTime: DateTime(2026, 12, 11, 12, 0),
      rooms: ['Амфитеатар 2', 'Сала 4'],
    ),
    Exam(
      subject: 'Бази на податоци',
      dateTime: DateTime(2026, 12, 14, 9, 0),
      rooms: ['Лабораторија 1'],
    ),
    Exam(
      subject: 'Оперативни системи',
      dateTime: DateTime(2026, 12, 17, 10, 0),
      rooms: ['Сала 3'],
    ),
    Exam(
      subject: 'Веб програмирање',
      dateTime: DateTime(2026, 12, 20, 11, 0),
      rooms: ['Лабораторија 2'],
    ),
    Exam(
      subject: 'Софтверско инженерство',
      dateTime: DateTime(2026, 12, 23, 9, 0),
      rooms: ['Амфитеатар 1'],
    ),
    Exam(
      subject: 'Математика 2',
      dateTime: DateTime(2027, 1, 10, 10, 0),
      rooms: ['Сала 5'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final sortedExams = [...exams]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text(
          'Распоред за испити - 232017',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Мои испити',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: sortedExams.length,
              itemBuilder: (context, index) {
                final exam = sortedExams[index];

                return ExamCard(
                  exam: exam,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ExamDetailScreen(exam: exam),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.indigo,
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Badge(
                backgroundColor: Colors.green,
                label: Text(
                  '${exams.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                child: const Padding(
                  padding: EdgeInsets.only(right: 16),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.assignment,
                        color: Colors.white,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'Вкупно испити',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
