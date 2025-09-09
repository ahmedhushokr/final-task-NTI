import 'package:tag_app/cubit/glamora_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tag_app/data/models/api_service.dart';

class GlamoraCubit extends Cubit<GlamoraState> {
  GlamoraCubit() : super(GlamoraInitial());
  GlamoraService glamora = GlamoraService();
  getDatCubit() async {
    emit(GlamoraLoading());
    try {
      emit(GlamoraSuccess(glamora: await glamora.getData()));
    } catch (e) {
      print(e);
      emit(GlamoraFailure(message: e.toString()));
    }
  }
}
