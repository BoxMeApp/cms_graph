import 'dart:async';

import 'package:cms_annotation/cms_annotation.dart';
import 'package:cms/cms.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'example.freezed.dart';
part 'example.graph.dart';

@freezed
sealed class S with _$S {
  const factory S.s0() = S0;
  const factory S.s1() = S1;
}

@freezed
sealed class A with _$A {
  const factory A.a0() = A0;
  const factory A.a1() = A1;
}

@CmsGraph()
class M extends Cms<S, A> {
  M() : super(.s0());
  @override
  FutureOr<S?> kernel(S s, A a) {
    // TODO: implement kernel
    throw UnimplementedError();
  }
}
