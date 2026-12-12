// https://github.com/huanghui1998hhh/prefer_shorthands/issues/25
// When `omit_local_variable_types` is enabled in `analysis_options.yaml` and
// `convert_implicit_declaration: true`, implicit local variables should not
// report `prefer_shorthands` (to avoid a fix loop), while top-level variables,
// class fields, and explicitly typed local variables still do.

final topUrl = Uri.parse('https://example.com');

class ApiClient {
  final fieldUrl = Uri.parse('https://example.com');

  Future<Map<String, dynamic>?> fetchProductDataFromApi(
    String productId,
    String refererUrl,
  ) async {
    final url = Uri.parse(
      'https://www.migros.com.tr/rest/products/screens/$productId',
    );
    final Uri explicitUrl = Uri.parse(refererUrl);
    print([url, explicitUrl]);
    return null;
  }
}
