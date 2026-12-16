String? validateEmail(String email) {
  if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email.trim())) {
    return 'Enter a valid email address.';
  }
  return null;
}

String? validateRegistration({
  required String name,
  required String email,
  required String password,
  required String confirmation,
  required bool acceptedTerms,
}) {
  if (name.trim().isEmpty || name.trim().length > 100) {
    return 'Enter a name between 1 and 100 characters.';
  }
  final emailError = validateEmail(email);
  if (emailError != null) return emailError;
  if (password.length < 6) return 'Use a password with at least 6 characters.';
  if (password != confirmation) return 'Passwords do not match.';
  if (!acceptedTerms) return 'Accept the terms to create an account.';
  return null;
}
