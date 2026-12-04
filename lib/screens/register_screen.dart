//
// Future<void> registerUser() async {
//   if (emailController.text.trim().isEmpty ||
//       passwordController.text.isEmpty) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Email aur password required hai')),
//     );
//     return;
//   }
//
//   if (passwordController.text.length < 8) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text('Password minimum 8 characters hona chahiye'),
//       ),
//     );
//     return;
//   }
//
//   if (passwordController.text != confirmController.text) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Password match nahi hua')),
//     );
//     return;
//   }
//
//   setState(() => loading = true);
//
//   try {
//     await AuthService().register(
//       emailController.text,
//       passwordController.text,
//     );
//
//     await AuthService().login(
//       emailController.text,
//       passwordController.text,
//     );
//
//     if (!mounted) return;
//
//     Navigator.pushAndRemoveUntil(
//       context,
//       MaterialPageRoute(
//         builder: (context) => const HomeScreen(),
//       ),
//           (route) => false,
//     );
//   } catch (e) {
//     if (!mounted) return;
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(e.toString())),
//     );
//   } finally {
//     if (mounted) {
//       setState(() => loading = false);
//     }
//   }
// }
// a