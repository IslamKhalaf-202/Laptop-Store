
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:session12/features/home/view/widgets/loading_widget.dart';
import 'package:session12/features/home/view/widgets/success_widget.dart';

import 'cubit/lap_cubit.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Laptop Store")),
      body: BlocBuilder<LapCubit, LapState>(
        builder: (context, state) {
          if (state is LapSuccess) {
            return SuccessWidget(list: state.lap);
          }
          return LoadingWidget();
        },
      ),
    );
  }
}
