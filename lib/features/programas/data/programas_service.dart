import '../../../core/constants/api_endpoints.dart';
import '../../shared/data/base_crud_service.dart';
import '../domain/programa_model.dart';

class ProgramasService extends BaseCrudService<ProgramaModel> {
  ProgramasService()
      : super(
          endpoint: ApiEndpoints.programas,
          fromJson: ProgramaModel.fromJson,
        );
}
