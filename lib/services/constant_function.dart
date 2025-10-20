
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

String formatCurrency(dynamic valeur){
final formatFr=  NumberFormat("#,###", "fr_FR");
  return formatFr.format(valeur);
}
Future<void> launchPhoneDialer(String contactNumber) async {
  final Uri phoneUri = Uri(scheme: "tel", path: contactNumber);
  if (await canLaunchUrl(phoneUri)) {
    await launchUrl(phoneUri);
  } else {
    print("Could not launch phone dialer");
  }
}