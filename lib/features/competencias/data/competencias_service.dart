import '../../../core/constants/api_endpoints.dart';
import '../../shared/data/base_crud_service.dart';
import '../domain/competencia_model.dart';

class CompetenciasService extends BaseCrudService<CompetenciaModel> {
  CompetenciasService()
      : super(
          endpoint: ApiEndpoints.competencias,
          fromJson: CompetenciaModel.fromJson,
        );
}
