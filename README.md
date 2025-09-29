📍 FastLocation – Consulta de CEP e Endereços

Aplicativo mobile para consulta de CEP e endereços integrado à API pública ViaCEP, desenvolvido para apoiar a empresa FastDelivery a otimizar seus serviços de entrega.

Com ele, os entregadores podem realizar consultas rápidas diretamente em seus dispositivos móveis, evitando atrasos causados por divergências em endereços e reduzindo a necessidade de contato com a central.

🚀 Funcionalidades

- Consultar endereços a partir de um CEP
- Consultar CEP por endereço completo ou parcial
- Exibir detalhes do endereço consultado
- Reatividade com MobX para atualização em tempo real da UI
- Armazenamento local com Hive para consultas recorrentes
- Tela de loading durante consultas externas
- Exibição de mensagens para resultados não encontrados

🛠️ Tecnologias Utilizadas

- Flutter
    → framework multiplataforma

- Dio
    → requisições HTTP

- MobX
    + flutter_mobx → gerenciamento de estado reativo

- Hive
    + hive_flutter → armazenamento local

- Path Provider
    → acesso a diretórios locais

- Geocoding
    → conversão de endereços em coordenadas

- Map Launcher
    → abrir aplicativos de mapas nativos

📦 Pré-requisitos
Antes de rodar o projeto, você precisa ter instalado:

- Flutter SDK
 (>= 3.x)
- Dart
- Dispositivo físico ou emulador Android/iOS configurado

⚙️ Instalação e Execução
1. Clone este repositório:
    git clone https://github.com/seu-usuario/fastlocation.git

2. Acesse a pasta do projeto:
    cd fastlocation

3. Instale as dependências:
    flutter pub get

4. Rode o app no emulador ou dispositivo:
    flutter run

📂 Estrutura do Projeto

lib/src/
│
├── shared/               # Recursos compartilhados
│   ├── colors/           # Definição de cores
│   ├── components/       # Componentes reutilizáveis
│   ├── metrics/          # Constantes de espaçamento
│   └── storage/          # Configuração de armazenamento local
│
├── routes/               # Definição das rotas
├── http/                 # Configuração do Dio (requisições HTTP)
│
├── modules/
│   ├── initial/          # Tela de abertura (splash)
│   ├── home/             # Página principal de consultas
│   │   ├── components/   # Widgets específicos
│   │   ├── controller/   # Controle com MobX
│   │   ├── model/        # Estruturas de dados
│   │   ├── page/         # Telas
│   │   ├── repositories/ # Integração com API e storage
│   │   └── service/      # Regras de negócio
│   └── history/          # Histórico de consultas