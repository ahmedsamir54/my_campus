import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_services_usecase.dart';
import 'services_state.dart';

class ServicesCubit extends Cubit<ServicesState> {
  final GetServicesUseCase getServicesUseCase;

  ServicesCubit({required this.getServicesUseCase}) : super(ServicesInitial());

  Future<void> loadServices() async {
    emit(ServicesLoading());
    final result = await getServicesUseCase(const NoParams());
    result.fold(
      (failure) => emit(ServicesError(message: failure.message)),
      (services) => emit(ServicesLoaded(allServices: services)),
    );
  }

  void selectCategory(String category) {
    final current = state;
    if (current is! ServicesLoaded) return;
    emit(current.copyWith(selectedCategory: category));
  }
}
