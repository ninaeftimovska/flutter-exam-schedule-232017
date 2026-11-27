
import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final difference = exam.dateTime.difference(now);

    final isPast = difference.isNegative;

    final days = difference.inDays.abs();
    final hours = difference.inHours.abs() % 24;

    final formattedDate =
        '${exam.dateTime.day.toString().padLeft(2, '0')}.'
        '${exam.dateTime.month.toString().padLeft(2, '0')}.'
        '${exam.dateTime.year}';

    final formattedTime =
        '${exam.dateTime.hour.toString().padLeft(2, '0')}:'
        '${exam.dateTime.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Icon(
                Icons.school,
                size: 75,
                color: Colors.indigo,
              ),
            ),

            const SizedBox(height: 25),

            Text(
              exam.subject,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.calendar_month,
                  color: Colors.indigo,
                ),
                title: const Text('Датум на испит'),
                subtitle: Text(formattedDate),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.access_time,
                  color: Colors.indigo,
                ),
                title: const Text('Време на испит'),
                subtitle: Text(formattedTime),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.meeting_room,
                  color: Colors.indigo,
                ),
                title: const Text('Простории'),
                subtitle: Text(exam.rooms.join(', ')),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              color: isPast
                  ? Colors.red.shade100
                  : Colors.green.shade100,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Icon(
                      isPast
                          ? Icons.event_busy
                          : Icons.hourglass_bottom,
                      size: 35,
                      color: isPast
                          ? Colors.red
                          : Colors.green,
                    ),

                    const SizedBox(height: 10),

                    Text(
                      isPast
                          ? 'Испитот е поминат'
                          : 'Преостанато време до испитот',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      isPast
                          ? 'Пред $days дена, $hours часа'
                          : '$days дена, $hours часа',
                      style: const TextStyle(
                        fontSize: 20,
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
    );
  }
}
