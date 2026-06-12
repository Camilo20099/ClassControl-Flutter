import '../../../core/constants/api_endpoints.dart';
import '../../shared/data/base_crud_service.dart';
import '../domain/ambiente_model.dart';

class AmbientesService extends BaseCrudService<AmbienteModel> {
  AmbientesService()
      : super(
          endpoint: ApiEndpoints.ambientes,
          fromJson: AmbienteModel.fromJson,
        );
}
