class Validators {
  static String? requiredField(String? value, {String campo = 'Campo'}) {
    if (value == null || value.trim().isEmpty) {
      return '$campo es obligatorio';
    }
    return null;
  }

  static String? email(String? value) {
    if (requiredField(value, campo: 'Correo') != null) {
      return 'Correo es obligatorio';
    }
    final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.[a-zA-Z]{2,}$');
    if (!regex.hasMatch(value!.trim())) return 'Correo no válido';
    return null;
  }

  static String? minLength(String? value, int min, {String campo = 'Campo'}) {
    if (requiredField(value, campo: campo) != null) {
      return '$campo es obligatorio';
    }
    if (value!.trim().length < min) {
      return '$campo debe tener al menos $min caracteres';
    }
    return null;
  }

  static String? numeric(String? value, {String campo = 'Campo'}) {
    if (requiredField(value, campo: campo) != null) {
      return '$campo es obligatorio';
    }
    if (int.tryParse(value!.trim()) == null) {
      return '$campo debe ser numérico';
    }
    return null;
  }
}
