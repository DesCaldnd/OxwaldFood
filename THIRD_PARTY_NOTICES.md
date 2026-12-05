# Third-party notices

Сам OxwaldFood распространяется владельцем под Apache License 2.0; полный текст находится в корневом `LICENSE`. Эта лицензия относится только к Food и не изменяет условия сторонних компонентов. Ниже зафиксированы их подтверждённые происхождение и notices.

## Vendored Oxwald protobuf stubs

`mobile/third_party/oxwald_proto/` содержит сгенерированные Dart Protobuf/gRPC stubs из OxwaldApi, включая generated Google protobuf timestamp bindings.

Проверенный upstream: `https://github.com/DesCaldnd/OxwaldApi`, revision `dd3f00324040eda3288f2f1a7b43f4ac9809aaf1`, соответствующий `mobile/pubspec.yaml`.

На этом revision в OxwaldApi отсутствует корневой `LICENSE` или другой однозначный upstream license grant. Никакая лицензия для этих stubs здесь не присваивается; Apache-2.0 Food на них не распространяется. Upstream остаётся неизменным. См. `mobile/third_party/oxwald_proto/NOTICE.md`.

## OxwaldDesign dependency

`mobile/pubspec.yaml` закрепляет OxwaldDesign revision `d7f787b7ac55889a5b7c959cb7e1b1cb976a31fc`.

На этом revision в OxwaldDesign отсутствует корневой `LICENSE`. Зависимость не является vendored в этом репозитории. Отсутствие файла зафиксировано как факт; никакая upstream-лицензия не предполагается и upstream не изменяется.

## Roboto test fonts

`mobile/test/fonts/Roboto-Regular.ttf` и `mobile/test/fonts/Roboto-Medium.ttf` побайтно совпадают с одноимёнными файлами Flutter engine `txt/third_party/fonts` в локально установленном SDK:

- Roboto-Regular.ttf SHA-256: `79e851404657dac2106b3d22ad256d47824a9a5765458edb72c9102a45816d95`.
- Roboto-Medium.ttf SHA-256: `f205cc511821ea56078a105557fcea6253129404d411c997e1866fbd006abb68`.

Фактические embedded font metadata обоих файлов содержат:

- copyright: `Copyright 2011 Google Inc. All Rights Reserved.`;
- license: `Licensed under the Apache License, Version 2.0`;
- license URL: `http://www.apache.org/licenses/LICENSE-2.0`.

Полный текст Apache License 2.0 скопирован из фактического `sky_engine/LICENSE` этого же Flutter engine SDK и находится в `mobile/test/fonts/LICENSE`.
