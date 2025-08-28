class Validators {
static String? requiredText(String? v, {String field = 'This field'}) {
if (v == null || v.trim().isEmpty) return '$field is required';
return null;
}
}