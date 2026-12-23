import 'package:material_ui/material_ui.dart';

import '../models/contact.dart';

const String profileName = 'Іван Митрофанюк';
const String profileInitials = 'ІМ';
const String profileSpecialty = '121 «Інженерія програмного забезпечення»';
const String profileGroup = 'Група АЛК-44';

const List<Contact> profileContacts = [
  Contact(
    icon: Icons.code,
    label: 'GitHub',
    value: 'github.com/imutrofanyk-ai',
  ),
  Contact(
    icon: Icons.email_outlined,
    label: 'Email',
    value: 'your.email@example.com',
  ),
  Contact(
    icon: Icons.send_outlined,
    label: 'Telegram',
    value: '@your_username',
  ),
];