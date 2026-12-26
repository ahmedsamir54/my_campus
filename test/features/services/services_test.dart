import 'package:flutter_test/flutter_test.dart';
import 'package:my_campus/features/services/data/datasources/services_remote_data_source.dart';
import 'package:my_campus/features/services/data/models/campus_service_model.dart';
import 'package:my_campus/features/services/data/repositories/services_repository_impl.dart';
import 'package:my_campus/features/services/domain/usecases/get_services_usecase.dart';
import 'package:my_campus/features/services/presentation/cubit/services_cubit.dart';
import 'package:my_campus/features/services/presentation/cubit/services_state.dart';

class _FakeServicesRemoteDataSource implements ServicesRemoteDataSource {
  final List<CampusServiceModel> services;
  _FakeServicesRemoteDataSource(this.services);

  @override
  Future<List<CampusServiceModel>> getServices() async => services;
}

void main() {
  test('ServicesCubit loads and filters campus services by category', () async {
    const items = [
      CampusServiceModel(
        id: 'srv_1',
        name: 'Central Library',
        category: 'Academic',
        location: 'Building A',
        hours: '8 AM - 11 PM',
        status: 'Open',
        contact: 'library@softtaqwa.edu',
        description: 'Library',
        iconCode: 'library',
      ),
      CampusServiceModel(
        id: 'srv_2',
        name: 'Health Clinic',
        category: 'Wellness',
        location: 'Gate 2',
        hours: '24/7',
        status: 'Open',
        contact: 'clinic@softtaqwa.edu',
        description: 'Clinic',
        iconCode: 'health',
      ),
    ];

    final repo = ServicesRepositoryImpl(
      remoteDataSource: _FakeServicesRemoteDataSource(items),
    );
    final cubit = ServicesCubit(
      getServicesUseCase: GetServicesUseCase(repository: repo),
    );

    await cubit.loadServices();
    expect(cubit.state, isA<ServicesLoaded>());

    var loaded = cubit.state as ServicesLoaded;
    expect(loaded.categories, ['All', 'Academic', 'Wellness']);

    cubit.selectCategory('Wellness');
    loaded = cubit.state as ServicesLoaded;
    expect(loaded.filteredServices.length, 1);
    expect(loaded.filteredServices.first.id, 'srv_2');

    await cubit.close();
  });
}
