import 'dart:html' as html;

Future<void> downloadResumeImpl() async {
  const url = 'assets/assets/Mohd_Usama_Flutter_Developer_Resume.pdf';

  html.AnchorElement(href: url)
    ..setAttribute("download", "Mohd_Usama_Flutter_Developer_Resume.pdf")
    ..click();
}
