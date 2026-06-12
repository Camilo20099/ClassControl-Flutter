import '../../../core/constants/api_endpoints.dart';
import '../../shared/data/base_crud_service.dart';
import '../domain/ficha_model.dart';

class FichasService extends BaseCrudService<FichaModel> {
  FichasService()
      : super(
          endpoint: ApiEndpoints.fichas,
          fromJson: FichaModel.fromJson,
        );
}
