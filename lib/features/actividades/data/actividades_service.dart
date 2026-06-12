import '../../../core/constants/api_endpoints.dart';
import '../../shared/data/base_crud_service.dart';
import '../domain/actividad_model.dart';

class ActividadesService extends BaseCrudService<ActividadModel> {
  ActividadesService()
      : super(
          endpoint: ApiEndpoints.actividades,
          fromJson: ActividadModel.fromJson,
        );
}
