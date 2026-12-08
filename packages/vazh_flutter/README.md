# vazh_flutter

پکیج فلاتری برای مصرف متن‌ها و باندل‌های تولیدشده از **واژ** در پروژه‌های اکوسیستم دیتائیست.

## مثال استفاده

```dart
final client = VazhClient(
  token: 'vazh_your_token_here',
  defaultLocale: 'fa',
  bundles: {
    'fa': {'auth.login.welcome_user': 'خوش آمدید، {name}'},
    'en': {'auth.login.welcome_user': 'Welcome, {name}'},
  },
);

final text = client.translate('auth.login.welcome_user', params: {'name': 'علی'});