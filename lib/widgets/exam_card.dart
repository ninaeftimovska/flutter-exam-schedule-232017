
import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isPast = exam.dateTime.isBefore(DateTime.now());
    final cardColor = isPast ? Colors.grey.shade200 : Colors.white;
    final statusColor = isPast ? Colors.grey : Colors.green;

    return Card(
      color: cardColor,
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      exam.subject,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Icon(
                    isPast ? Icons.check_circle : Icons.event_available,
                    color: statusColor,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.calendar_month,
                      color: Colors.indigo, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    '${exam.dateTime.day}.'
                    '${exam.dateTime.month}.'
                    '${exam.dateTime.year}',
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.access_time,
                      color: Colors.indigo, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    '${exam.dateTime.hour.toString().padLeft(2, '0')}:'
                    '${exam.dateTime.minute.toString().padLeft(2, '0')}',
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.location_on,
                      color: Colors.indigo, size: 20),
                  const SizedBox(width: 8),
                  Expanded(child: Text(exam.rooms.join(', '))),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                isPast ? 'Поминат испит' : 'Претстоен испит',
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
