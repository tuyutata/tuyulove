// 通过CitizenSDK取得当前账户并完成途遇业务载荷签名。 / Obtain the current account through CitizenSDK and sign Tuyu business payloads.

import 'dart:typed_data';

import 'package:citizen_sdk/citizen_sdk.dart';

abstract interface class TuyuSigner {
  Future<Uint8List> sign({
    required String accountId,
    required Uint8List message,
  });
}

/// TuyuLove只构造业务载荷；账户秘密、设备认证与sr25519签名全部归CitizenSDK。 / TuyuLove constructs only business payloads; CitizenSDK owns account secrets, device authentication, and all sr25519 signing.
final class CitizenSdkTuyuSigner implements TuyuSigner {
  const CitizenSdkTuyuSigner(this._sdk);

  final CitizenSdk _sdk;

  @override
  Future<Uint8List> sign({
    required String accountId,
    required Uint8List message,
  }) async =>
      (await _sdk.sign(accountId: accountId, payload: message).result)
          .bytes;
}
