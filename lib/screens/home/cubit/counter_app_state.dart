part of 'counter_app_cubit.dart';

@immutable
sealed class CounterAppState {  // parent
 final  int count ;
  CounterAppState(this.count);
}

final class CounterAppInitial extends CounterAppState {
  CounterAppInitial() : super(0);

}

final class CounterAppUpdate extends CounterAppState {
  CounterAppUpdate(super.count);
}
