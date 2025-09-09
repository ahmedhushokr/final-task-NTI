import 'package:tag_app/data/models/product_model.dart';

abstract class GlamoraState {}

class GlamoraInitial extends GlamoraState {}

class GlamoraLoading extends GlamoraState {}

class GlamoraSuccess extends GlamoraState {
  final List<ProductModel> glamora;
  GlamoraSuccess({required this.glamora});
}

class GlamoraFailure extends GlamoraState {
  final String message;
  GlamoraFailure({required this.message});
}
