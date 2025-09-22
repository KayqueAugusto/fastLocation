# 🚀 FastLocation

Aplicativo desenvolvido em **Flutter** como parte do desafio da disciplina **Desenvolvimento de Sistemas Móveis e Distribuídos**.  
O objetivo é construir um app simples de consulta de endereços usando a API pública do **ViaCEP**, com recursos de histórico, splash screen e integração com o Google Maps.

---

## 📱 Funcionalidades

- **Splash animada** → Tela inicial com transição antes de carregar a Home.
- **Busca por CEP** → Digite um CEP válido e visualize logradouro, bairro, cidade e UF.
- **Busca por Endereço** → Informe UF, cidade e logradouro para obter uma lista de endereços.
- **Abrir no Google Maps** → Clique no ícone de mapa ao lado de um resultado para abrir no Maps (mobile ou web).
- **Histórico de buscas** → Todos os resultados são salvos localmente com **Hive**.
  - Possibilidade de limpar todo o histórico.
  - Exibe somente resultados válidos (ignora buscas não encontradas).
- **Gerenciamento de estado com MobX** → Controle de loading, erro e resultados sem usar `setState`.

---

## 🛠️ Tecnologias utilizadas

- **Flutter** (SDK 3.x)
- **Dart**
- **Dio** → requisições HTTP
- **Hive / hive_flutter** → armazenamento local
- **MobX / flutter_mobx** → gerenciamento de estado
- **url_launcher** → integração com Google Maps
- **build_runner & mobx_codegen** → geração de código da store

---

## 📂 Estrutura do Projeto

lib/
└─ src/
├─ app.dart # MaterialApp + rotas
├─ routes.dart # nomes de rotas
├─ storage/
│ └─ hive_boxes.dart # definição das boxes Hive
├─ http/
│ └─ http_mixin.dart # mixin para requisições HTTP
├─ stores/
│ └─ home_store.dart # store MobX (estado da Home)
└─ modules/
├─ splash_page.dart # tela inicial animada
├─ home_page.dart # busca CEP/endereço + integração Maps
├─ history_page.dart # histórico de buscas
└─ cep/
└─ viacep_repository.dart # integração com API ViaCEP


---

## ▶️ Como rodar o projeto

### 1. Clonar o repositório
```bash
git clone https://github.com/seu-usuario/fast_location.git
cd fast_location

2. Instalar dependências
flutter pub get

3. Habilitar Developer Mode no Windows (necessário para Hive)

Vá em Configurações > Atualização e Segurança > Para desenvolvedores

Ative Modo de desenvolvedor

4. Gerar código do MobX
flutter pub run build_runner build --delete-conflicting-outputs

5. Executar o app
flutter run

📝 Exemplos de uso
Busca por CEP

CEP: 01001000

Resultado: Praça da Sé, Sé – São Paulo/SP

Busca por Endereço

UF: SC

Cidade: Joinville

Logradouro: Iririiu

Resultado: lista de ruas correspondentes

Histórico

Todos os resultados válidos são salvos.

Use o botão de lixeira na tela Histórico para limpar tudo.

⚠️ Tratamento de Erros

CEP ou endereço não encontrado → mostra mensagem “Busca não encontrada” e não salva nada no histórico.

Problemas de conexão → mensagem “Falha de rede. Verifique sua conexão.”

✅ Checklist do desafio

 Página de abertura (Splash)

 Tela principal (Home)

 Busca por CEP (API ViaCEP)

 Busca por endereço (UF/Cidade/Logradouro)

 Histórico de consultas com Hive

 Botão para abrir localização no Google Maps

 Gerenciamento de estado com MobX

 Tratamento de erros e mensagens amigáveis
 

👨‍💻 Autor
Kayque Augusto Cassiano Milhome
Disciplina: Desenvolvimento de Sistemas Móveis e Distribuídos