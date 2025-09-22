// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$HomeStore on _HomeStore, Store {
  late final _$errorAtom = Atom(name: '_HomeStore.error', context: context);

  @override
  String? get error {
    _$errorAtom.reportRead();
    return super.error;
  }

  @override
  set error(String? value) {
    _$errorAtom.reportWrite(value, super.error, () {
      super.error = value;
    });
  }

  late final _$loadingCepAtom =
      Atom(name: '_HomeStore.loadingCep', context: context);

  @override
  bool get loadingCep {
    _$loadingCepAtom.reportRead();
    return super.loadingCep;
  }

  @override
  set loadingCep(bool value) {
    _$loadingCepAtom.reportWrite(value, super.loadingCep, () {
      super.loadingCep = value;
    });
  }

  late final _$loadingAddrAtom =
      Atom(name: '_HomeStore.loadingAddr', context: context);

  @override
  bool get loadingAddr {
    _$loadingAddrAtom.reportRead();
    return super.loadingAddr;
  }

  @override
  set loadingAddr(bool value) {
    _$loadingAddrAtom.reportWrite(value, super.loadingAddr, () {
      super.loadingAddr = value;
    });
  }

  late final _$byCepAtom = Atom(name: '_HomeStore.byCep', context: context);

  @override
  Address? get byCep {
    _$byCepAtom.reportRead();
    return super.byCep;
  }

  @override
  set byCep(Address? value) {
    _$byCepAtom.reportWrite(value, super.byCep, () {
      super.byCep = value;
    });
  }

  late final _$byAddrAtom = Atom(name: '_HomeStore.byAddr', context: context);

  @override
  ObservableList<Address> get byAddr {
    _$byAddrAtom.reportRead();
    return super.byAddr;
  }

  @override
  set byAddr(ObservableList<Address> value) {
    _$byAddrAtom.reportWrite(value, super.byAddr, () {
      super.byAddr = value;
    });
  }

  late final _$_HomeStoreActionController =
      ActionController(name: '_HomeStore', context: context);

  @override
  void setError(String? e) {
    final _$actionInfo =
        _$_HomeStoreActionController.startAction(name: '_HomeStore.setError');
    try {
      return super.setError(e);
    } finally {
      _$_HomeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setLoadingCep(bool v) {
    final _$actionInfo = _$_HomeStoreActionController.startAction(
        name: '_HomeStore.setLoadingCep');
    try {
      return super.setLoadingCep(v);
    } finally {
      _$_HomeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setLoadingAddr(bool v) {
    final _$actionInfo = _$_HomeStoreActionController.startAction(
        name: '_HomeStore.setLoadingAddr');
    try {
      return super.setLoadingAddr(v);
    } finally {
      _$_HomeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setByCep(Map<String, dynamic> m) {
    final _$actionInfo =
        _$_HomeStoreActionController.startAction(name: '_HomeStore.setByCep');
    try {
      return super.setByCep(m);
    } finally {
      _$_HomeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setByAddr(List<Map<String, dynamic>> list) {
    final _$actionInfo =
        _$_HomeStoreActionController.startAction(name: '_HomeStore.setByAddr');
    try {
      return super.setByAddr(list);
    } finally {
      _$_HomeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearResults() {
    final _$actionInfo = _$_HomeStoreActionController.startAction(
        name: '_HomeStore.clearResults');
    try {
      return super.clearResults();
    } finally {
      _$_HomeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
error: ${error},
loadingCep: ${loadingCep},
loadingAddr: ${loadingAddr},
byCep: ${byCep},
byAddr: ${byAddr}
    ''';
  }
}
