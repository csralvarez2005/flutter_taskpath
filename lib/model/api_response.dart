class ApiResponse {
  final bool success; // Indica si la solicitud fue exitosa
  final String message; // Contiene el mensaje (éxito o error)

  ApiResponse({
    required this.success,
    required this.message,
  });

  // Constructor para crear un ApiResponse desde un JSON
  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      success: json['success'] ?? false, // Si no existe, por defecto es false
      message: json['message'] ?? 'Error desconocido', // Si no existe, mensaje por defecto
    );
  }

  // Método para convertir ApiResponse a un JSON
  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
    };
  }
}