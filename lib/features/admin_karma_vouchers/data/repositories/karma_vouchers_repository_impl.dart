import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_exception.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/core/network/tolerant_parse.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/data/datasources/karma_vouchers_remote_datasource.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/data/dtos/karma_voucher_dto.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/karma_voucher.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/karma_voucher_draft.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/entities/voucher_field.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/domain/repositories/karma_vouchers_repository.dart';

class KarmaVouchersRepositoryImpl implements KarmaVouchersRepository {
  const KarmaVouchersRepositoryImpl(this._remote);

  final KarmaVouchersRemoteDataSource _remote;

  /// `VoucherLogCreateSerializer`'s fields. The backend rejects any other
  /// key ("Unknown field.", `mulearnbackend/__init__.py`).
  static const _createKeys = {
    VoucherField.member: 'user',
    VoucherField.hashtag: 'task',
    VoucherField.karma: 'karma',
    VoucherField.month: 'month',
    VoucherField.week: 'week',
  };

  /// `VoucherLogUpdateSerializer`'s fields.
  static const _updateKeys = {
    VoucherField.member: 'new_user',
    VoucherField.hashtag: 'hashtag',
    VoucherField.karma: 'new_karma',
    VoucherField.month: 'new_month',
    VoucherField.week: 'new_week',
  };

  @override
  Future<KarmaVoucherPage> vouchers({
    required int pageIndex,
    String search = '',
  }) => _guard(() async {
    final body = await _remote.fetchVouchers(
      pageIndex: pageIndex,
      search: search,
    );
    final items = parseEachOrReport(
      body['data'] as List<dynamic>? ?? const [],
      (json) => KarmaVoucherDto.fromJson(json).toDomain(),
      what: 'KarmaVoucherDto',
    );
    final info = PageIndexPaging.parse(
      body['pagination'] as Map<String, dynamic>?,
    );
    return (items: items, hasNext: info.hasNext, count: info.count);
  });

  @override
  Future<KarmaVoucher> issue(KarmaVoucherDraft draft) => _guard(
    () async => KarmaVoucherDto.fromJson(
      await _remote.create(_body(draft, _createKeys, VoucherField.values)),
    ).toDomain(),
    keys: _createKeys,
  );

  @override
  Future<KarmaVoucher> edit(
    String id,
    KarmaVoucherDraft draft,
    Set<VoucherField> fields,
  ) => _guard(
    () async => KarmaVoucherDto.fromJson(
      await _remote.update(id, _body(draft, _updateKeys, fields)),
    ).toDomain(),
    keys: _updateKeys,
  );

  @override
  Future<void> delete(String id) => _guard(() => _remote.delete(id));

  static Map<String, Object?> _body(
    KarmaVoucherDraft draft,
    Map<VoucherField, String> keys,
    Iterable<VoucherField> fields,
  ) => {
    for (final field in fields)
      keys[field]!: switch (field) {
        VoucherField.member => draft.member.trim(),
        VoucherField.hashtag => draft.hashtag.trim(),
        VoucherField.karma => draft.karma,
        VoucherField.month => draft.month,
        VoucherField.week => draft.week,
      },
  };

  /// Runs [body], turning Dio failures into [ApiException]s whose field
  /// errors are keyed by [VoucherField] names instead of the backend's
  /// [keys].
  static Future<T> _guard<T>(
    Future<T> Function() body, {
    Map<VoucherField, String> keys = const {},
  }) async {
    try {
      return await body();
    } on DioException catch (e) {
      throw _rekey(ApiException.fromDioException(e), keys);
    } on ApiException catch (e) {
      throw _rekey(e, keys);
    }
  }

  static ApiException _rekey(ApiException e, Map<VoucherField, String> keys) {
    if (e.fieldErrors.isEmpty || keys.isEmpty) return e;
    final fieldFor = {for (final k in keys.entries) k.value: k.key.name};
    return ApiException(
      message: e.message,
      statusCode: e.statusCode,
      isNetworkError: e.isNetworkError,
      kind: e.kind,
      fieldErrors: {
        for (final error in e.fieldErrors.entries)
          fieldFor[error.key] ?? error.key: error.value,
      },
    );
  }
}
