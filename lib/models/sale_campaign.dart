// 年末年始 期間限定セール設定 (第2弾アプリ: 衛生管理者 1日9問)
//
// 対象: 買い切り (非消耗型) 商品 kUnlockAllProductId の iOS限定セール。
// App Store Connect 側の「価格表 (Price Schedule)」設定と対になるもの。
// Android 側は対象外のため、価格は常に通常価格のまま変更しない。
//
// ⚠️ 日付を変更する場合は、App Store Connect 側の価格スケジュールの
//    日付と必ず一致させること (UTC基準で記述している点に注意)。
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;

/// 年末年始セールのスケジュール・価格・告知文言を保持するモデル。
class SaleCampaign {
  SaleCampaign._();

  /// セール開始日時 (UTC) = JST 2026/12/10 0:00
  static final DateTime startAtUtc = DateTime.utc(2026, 12, 9, 15, 0);

  /// セール終了日時 (UTC) = JST 2027/1/2 24:00 (= 1/3 0:00)
  static final DateTime endAtUtc = DateTime.utc(2027, 1, 2, 15, 0);

  /// 通常価格 (円)。表示用フォールバックとしても使用。
  static const int regularPriceYen = 780;

  /// セール価格 (円)。
  static const int salePriceYen = 500;

  /// 事前告知の見出しコピー。
  static const String upcomingHeadline = '《年末応援企画!!》12/10より期間限定';

  /// 価格訴求コピー (実額表示: 割引率より分かりやすいため)。
  static String get priceComparisonLabel =>
      '¥$regularPriceYen → ¥$salePriceYen';

  /// セール開催中バナーの見出しコピー。
  static const String activeHeadline = '《年末年始応援！セール実施中》';

  /// セール開催中バナーの期間補足コピー。
  static const String activePeriodNote = '※12/10〜1/2まで';

  /// このセールの対象プラットフォームかどうか (iOSのみ)。
  /// Web / Android では常に false。
  static bool get isTargetPlatform {
    if (kIsWeb) return false;
    try {
      return Platform.isIOS;
    } catch (_) {
      // Platform が利用できない環境 (テスト等) では対象外として扱う。
      return false;
    }
  }

  /// 現在時刻がセール期間中かどうか (iOS以外は常に false)。
  static bool get isActive {
    if (!isTargetPlatform) return false;
    final now = DateTime.now().toUtc();
    return !now.isBefore(startAtUtc) && now.isBefore(endAtUtc);
  }

  /// 現在時刻がセール開始前 (事前告知期間) かどうか (iOS以外は常に false)。
  static bool get isUpcoming {
    if (!isTargetPlatform) return false;
    final now = DateTime.now().toUtc();
    return now.isBefore(startAtUtc);
  }

  /// セール終了後 (通常価格に復帰済み) かどうか。
  static bool get isEnded {
    if (!isTargetPlatform) return false;
    final now = DateTime.now().toUtc();
    return !now.isBefore(endAtUtc);
  }
}
