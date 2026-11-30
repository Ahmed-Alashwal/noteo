import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/core/constants/colors.dart';
import 'package:note_app/core/utils/functions/show_alert_dialog.dart';
import 'package:note_app/core/widgets/custom_date_time_widget.dart';
import 'package:note_app/features/note/domain/entities/note_entity.dart';
import 'package:note_app/features/note/presentation/manager/delete_note_cubit/delete_note_cubit.dart';
import 'package:note_app/features/note/presentation/screens/update_note_screen.dart';
import 'package:note_app/features/note/presentation/widgets/custom_icon_button.dart';

class NoteCardBodyRightSide extends StatelessWidget {
  final NoteEntity noteEntity;

  const NoteCardBodyRightSide({super.key, required this.noteEntity});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomIconButton(
              icon: const Icon(Icons.edit),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        UpdateNoteScreen(noteEntity: noteEntity),
                  ),
                );
              },
            ),
            CustomIconButton(
              backgroundColor: AppColors.bgLightRed,
              icon: const Icon(Icons.delete),
              onPressed: () {
                showAlertDeleteNoteDialog(context);
              },
            ),
          ],
        ),
        CustomDateTimeWidget(updatedtime: noteEntity.updatedAt),
      ],
    );
  }

  Future<dynamic> showAlertDeleteNoteDialog(BuildContext context) {
    return showAlertDialog(
      context,
      title: "Deletion",
      icon: Icons.delete,
      description:
          "Are you sure you want to delete this note? This action cannot be undone.",
      confirmText: "Deletion",
      onConfirm: () {
        Feedback.forTap(context); // Triggers sound/vibration
        context.read<DeleteNoteCubit>().deleteNote(noteId: noteEntity.id);
        Navigator.pop(context);
      },
    );
  }
}
