import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/single_child_widget.dart';

abstract class ProviderList {
  static List<SingleChildWidget> providers = [
    // BlocProvider<LoginBloc>(create: (_) => LoginBloc()),
  ];
}