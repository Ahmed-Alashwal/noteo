import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:note_app/core/constants/colors.dart';
import 'package:note_app/core/constants/strings.dart';
import 'package:note_app/core/utils/functions/service_locator.dart';
import 'package:note_app/core/utils/functions/simple_bloc_observer.dart';
import 'package:note_app/features/note/data/repository/note_repository_impl.dart';
import 'package:note_app/features/note/domain/entities/note_entity.dart';
import 'package:note_app/features/note/domain/usecases/delete_note_use_case.dart';
import 'package:note_app/features/note/domain/usecases/fetch_all_notes_use_case.dart';
import 'package:note_app/features/note/domain/usecases/update_note_use_case.dart';
import 'package:note_app/features/note/presentation/manager/delete_note_cubit/delete_note_cubit.dart';
import 'package:note_app/features/note/presentation/manager/fetch_all_notes_cubit/fetch_all_notes_cubit.dart';
import 'package:note_app/features/note/presentation/manager/update_note_cubit/update_note_cubit.dart';
import 'package:note_app/features/splash/presentation/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();

  await Hive.initFlutter();
  Hive.registerAdapter(NoteEntityAdapter());
  await Hive.openBox<NoteEntity>(AppString.kNoteBox);

  if (kDebugMode) {
    Bloc.observer = SimpleBlocObserver();
  }

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => FetchAllNotesCubit(
            fetchAllNotesUseCase: FetchAllNotesUseCase(
              noteRepository: di.get<NoteRepositoryImpl>(),
            ),
          ),
        ),
        BlocProvider(
          create: (context) => UpdateNoteCubit(
            updateNoteUseCase: UpdateNoteUseCase(
              noteRepository: di.get<NoteRepositoryImpl>(),
            ),
          ),
        ),
        BlocProvider(
          create: (context) => DeleteNoteCubit(
            deleteNoteUseCase: DeleteNoteUseCase(
              noteRepository: di.get<NoteRepositoryImpl>(),
            ),
          ),
        ),
      ],
      child: const Noteo(),
    ),
  );
}

class Noteo extends StatelessWidget {
  const Noteo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Noteo',
      theme: ThemeData(
        fontFamily: AppString.kFontFamily,
        textSelectionTheme: const TextSelectionThemeData(
          selectionHandleColor: AppColors.bgLightRed,
          selectionColor: AppColors.bgLightRed,
        ),
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          },
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
