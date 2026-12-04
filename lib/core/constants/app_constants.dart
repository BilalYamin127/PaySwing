abstract final class AppConstants {
  static const appName = 'PaySwing';
  static const seedColor = 0xFF0F766E;

  static const minTapTarget = 48.0;
  static const defaultBufferPercent = 20;
  static const maxBufferPercent = 100;

  /// Months of income history used for the buffer target.
  static const bufferLookbackMonths = 3;

  /// Days assumed until next income when no source has a date.
  static const fallbackDaysUntilIncome = 30;

  static const exportFormatVersion = 1;
  static const exportFilePrefix = 'payswing-backup';
  static const version = '1.0.0';
}

/// Currencies offered in Settings. Any ISO 4217 code works in the database.
const supportedCurrencies = <String>[
  'USD',
  'EUR',
  'GBP',
  'CAD',
  'AUD',
  'NZD',
  'INR',
  'PKR',
  'BDT',
  'LKR',
  'NPR',
  'NGN',
  'KES',
  'GHS',
  'ZAR',
  'EGP',
  'AED',
  'SAR',
  'TRY',
  'PHP',
  'IDR',
  'MYR',
  'SGD',
  'THB',
  'VND',
  'JPY',
  'KRW',
  'CNY',
  'BRL',
  'MXN',
  'ARS',
  'COP',
  'CLP',
  'PEN',
  'CHF',
  'SEK',
  'NOK',
  'DKK',
  'PLN',
];
