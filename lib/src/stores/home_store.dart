import 'package:mobx/mobx.dart';
part 'home_store.g.dart';

class HomeStore = _HomeStore with _$HomeStore;

class Address {
  final Map<String, dynamic> data;
  Address(this.data);
  String get title => '${data['logradouro'] ?? ''}, ${data['bairro'] ?? ''}';
  String get subtitle => '${data['localidade']}/${data['uf']} • CEP: ${data['cep']}';
}

abstract class _HomeStore with Store {
  // observables
  @observable String? error;
  @observable bool loadingCep = false;
  @observable bool loadingAddr = false;
  @observable Address? byCep;
  @observable ObservableList<Address> byAddr = ObservableList<Address>();

  // actions
  @action
  void setError(String? e) => error = e;

  @action
  void setLoadingCep(bool v) => loadingCep = v;

  @action
  void setLoadingAddr(bool v) => loadingAddr = v;

  @action
  void setByCep(Map<String, dynamic> m) => byCep = Address(m);

  @action
  void setByAddr(List<Map<String, dynamic>> list) {
    byAddr
      ..clear()
      ..addAll(list.map(Address.new));
  }

  @action
  void clearResults() {
    byCep = null;
    byAddr.clear();
    error = null;
  }
  
  @action
  void clearByCep() => byCep = null;

}
