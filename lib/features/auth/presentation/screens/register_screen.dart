import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/core/constants/colors.dart';
import 'package:note_app/core/utils/functions/service_locator.dart';
import 'package:note_app/features/auth/data/repository/auth_repository_impl.dart';
import 'package:note_app/features/auth/domain/usecases/auth_register_use_case.dart';
import 'package:note_app/features/auth/presentation/manager/register_cubit/register_cubit.dart';
import 'package:note_app/features/auth/presentation/widgets/custom_register_screen_body.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: BlocProvider(
        create: (context) => RegisterCubit(
          registerUseCase: AuthRegisterUseCase(
            authRepository: di.get<AuthRepositoryImpl>(),
          ),
        ),
        child: const Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: AppColors.bgSecondary,
          body: CustomRegisterScreenBody(),
        ),
      ),
    );
  }
}
