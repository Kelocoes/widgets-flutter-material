import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Helper shared provider function to register BLoCs for the catalog.
Widget Function(Bloc, Widget) provider<B extends Bloc>(B Function(Bloc) cast) =>
    (bloc, child) => BlocProvider<B>.value(
          value: cast(bloc),
          child: child,
        );
