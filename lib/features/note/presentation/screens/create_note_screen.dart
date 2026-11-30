import 'package:material_ui/material_ui.dart';
import 'package:note_app/core/constants/colors.dart';
import 'package:note_app/core/widgets/custom_app_bar.dart';
import 'package:note_app/features/note/presentation/widgets/custom_create_note_body.dart';

class CreateNoteScreen extends StatelessWidget {
  const CreateNoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: const Scaffold(
        backgroundColor: AppColors.bgSecondary,
        appBar: CustomAppBar(title: "Create Note"),
        body: CustomCreateNoteBody(),
      ),
    );
  }
}
