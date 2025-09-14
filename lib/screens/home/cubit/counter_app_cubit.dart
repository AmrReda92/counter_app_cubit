import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'counter_app_state.dart';

class CounterAppCubit extends Cubit<CounterAppState> {
  CounterAppCubit() : super(CounterAppInitial());

  void increment(){
    emit(CounterAppUpdate(state.count +1));

  }
  void decrement(){
    emit(CounterAppUpdate(state.count -1));

  }

}


