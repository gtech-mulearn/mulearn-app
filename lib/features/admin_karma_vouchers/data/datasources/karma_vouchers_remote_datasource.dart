import 'package:dio/dio.dart';
import 'package:mulearn_app/core/network/api_envelope.dart';
import 'package:mulearn_app/core/network/paging.dart';
import 'package:mulearn_app/features/admin_karma_vouchers/data/karma_voucher_paths.dart';

/// The karma-voucher endpoints. Returns raw payloads; the repository maps
/// them.
class KarmaVouchersRemoteDataSource {
  const KarmaVouchersRemoteDataSource(this._dio);

  final Dio _dio;

  /// `{data, pagination}`, newest first.
  Future<Map<String, dynamic>> fetchVouchers({
    required int pageIndex,
    String search = '',
  }) async => ApiEnvelope.unwrapObject(
    await _dio.get<dynamic>(
      KarmaVoucherPaths.list,
      queryParameters: {
        ...PageIndexPaging.query(pageIndex),
        // `voucher_log` has no order of its own, so without this the rows
        // come in id order (random).
        'sortBy': '-created_at',
        if (search.isNotEmpty) 'search': search,
      },
    ),
  );

  /// The new voucher.
  Future<Map<String, dynamic>> create(Map<String, Object?> body) async =>
      ApiEnvelope.unwrapObject(
        await _dio.post<dynamic>(KarmaVoucherPaths.create, data: body),
      );

  /// The saved voucher.
  Future<Map<String, dynamic>> update(
    String id,
    Map<String, Object?> body,
  ) async => ApiEnvelope.unwrapObject(
    await _dio.patch<dynamic>(KarmaVoucherPaths.update(id), data: body),
  );

  Future<void> delete(String id) async {
    ApiEnvelope.unwrapMessage(
      await _dio.delete<dynamic>(KarmaVoucherPaths.delete(id)),
    );
  }
}
