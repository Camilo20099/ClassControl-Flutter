import '../../../core/constants/api_endpoints.dart';
import '../../shared/data/base_crud_service.dart';
import '../domain/instructor_model.dart';

class InstructoresService extends BaseCrudService<InstructorModel> {
  InstructoresService()
      : super(
          endpoint: ApiEndpoints.instructores,
          fromJson: InstructorModel.fromJson,
        );
}
