# Guia de criação de skins para o RuneDuD

Este guia regista o formato real que o RuneDuD carrega e as decisões visuais aprovadas ao criar **Rune 1**. Numa skin futura, basta descrever o tema e o resultado pretendido; não é necessário conhecer dimensões, cortes de imagem, nomes de assets ou detalhes de Qt. Eu uso estas regras para preparar os recursos, integrar o pacote e validar a janela no programa.

## Como está o suporte hoje

O carregador de pacotes é reutilizável, mas a integração na aplicação ainda não é automática. A janela principal carrega `skins/Rune 1`, o seletor regista Rune 1 com o índice de tema `4` e o código associa nomes de assets específicos aos controlos. Portanto, **copiar uma pasta de skin para o programa não a adiciona, por si só, ao seletor**. Para cada nova skin, também é preciso registar o pacote e ligar os seus assets à interface. A localização principal dessa integração é `qt6/ui/shell/MainWindow.cpp`.

O pacote carregado em `qt6/assets/skins/rune1` também contém crops, referências e experiências de produção. Nem tudo nessa pasta é usado pela aplicação. Para uma skin nova, prepara-se um manifesto limpo com os recursos usados, em vez de tratar todos os ficheiros de Rune 1 como obrigatórios.

## Brief visual

Começa pelo tema e pela sensação que queres: por exemplo, fantasia de gelo, ruínas solares ou metal escuro. Podes dar uma descrição, referências visuais ou uma imagem. Não precisas de indicar dimensões técnicas. Convém apenas definir:

- nome da skin e tema;
- ambiente, cores principais e motivos visuais;
- elementos que queres ver no fundo, molduras, botões e controlos;
- se o fundo deve ser discreto ou muito presente;
- quaisquer símbolos, cores ou elementos a evitar.

Quando não especificares detalhes de interface, usam-se as regras aprovadas abaixo e o layout atual do RuneDuD.

## Regras visuais aprovadas

- **Fundo contínuo:** uma cena de fundo coerente cobre a área de trabalho e continua por trás das zonas laterais e dos painéis sem deixar falhas. O recorte deve continuar correto ao redimensionar e maximizar a janela.
- **Tabela legível:** cabeçalhos e células de dados têm contraste suficiente. O espaço vazio da tabela usa uma camada escura semitransparente para que o fundo não distraia; as cores reais das runas não são escurecidas.
- **Sem linhas fantasma:** depois de um filtro reduzir o número de runas, as linhas removidas desaparecem e a área restante é redesenhada por completo.
- **Molduras sem sobreposição:** controlos e caixas ficam dentro da moldura. As margens internas reservam espaço para a arte ornamental; nenhum botão ou campo tapa os detalhes da moldura nem o conteúdo útil.
- **Texto é desenhado pela aplicação:** não incorporar rótulos, valores de dropdown ou texto variável nas imagens dos botões. Assim os rótulos continuam nítidos e localizados pelo Qt.
- **Alinhamento dos rótulos:** texto de botões de toolbar e de filtros fica centrado. Setas de dropdown ficam dentro do limite do botão; não se desenha uma seta nativa sobre uma seta já incluída na arte.
- **Seletor de skin:** quando a arte do seletor já tiver uma seta, a seta nativa é removida e o nome do tema fica centrado.
- **Estados de interação:** botões que têm arte personalizada recebem estados `normal`, `hover`, `pressed` e `disabled` com as mesmas dimensões, alinhamento e área útil.
- **Redimensionamento:** validar pelo menos no tamanho normal e maximizado. Molduras expansíveis devem usar nove fatias ou outra técnica que não deforme cantos e ornamentos.

## Formato do pacote

Cada pacote tem um `manifest.json` e as imagens referenciadas por ele, em caminhos relativos à pasta do pacote. O formato atual é `schemaVersion: 1`:

```json
{
  "schemaVersion": 1,
  "id": "runedud.skin.nome-unico",
  "name": "Nome apresentado no seletor",
  "assets": [
    {
      "id": "background.main",
      "file": "background/main.png",
      "mode": "cover"
    },
    {
      "id": "derived.toolbar.buttons.open.export.normal",
      "file": "toolbar/open_export_normal.png",
      "mode": "stretch"
    }
  ]
}
```

O exemplo mostra a estrutura, mas os ficheiros indicados têm de existir no pacote final. Os quatro campos de topo são exatos; o carregador rejeita propriedades desconhecidas. `id` tem de ser único e não vazio. Cada asset requer um `id` e um `file` únicos. O carregador aceita estes campos opcionais por asset:

| Campo | Formato | Uso |
|---|---|---|
| `mode` | `stretch`, `nine-slice`, `tile`, `center`, `cover` ou `contain` | Como desenhar o asset; se omitido, usa `stretch`. |
| `sourceRect` | `[x, y, largura, altura]` | Recortar uma região de uma imagem/atlas. |
| `margins` | `[esquerda, topo, direita, fundo]` | Margens da moldura para `nine-slice`; obrigatórias nesse modo. |
| `logicalSize` | `[largura, altura]` | Tamanho lógico quando os pixels da imagem não correspondem a pixels lógicos. |
| `contentMargins` | `[esquerda, topo, direita, fundo]` | Margens internas declaradas para o conteúdo. |
| `opacity` | número entre `0` e `1` | Opacidade do asset. |

As imagens são descodificadas ao carregar o pacote. Usa PNG para transparência. O carregador valida os caminhos, os recortes, os modos e as dimensões; os ficheiros devem ficar dentro da pasta da skin. O código atual limita as imagens a 16 384 pixels por lado e 100 milhões de pixels no total, e o manifesto a 4 MiB.

## Organização sugerida

```text
skins/<pasta-da-skin>/
  manifest.json
  background/
    main.png
  panels/
  toolbar/
  filters/
  controls/
  scrollbars/
  icons/
  previews/
```

Os nomes de ficheiro podem variar. Os `id`s do manifesto têm de corresponder exatamente aos `id`s solicitados pelo código. Antes de criar assets, conferir os usos em `MainWindow.cpp` e `SkinWidgets.cpp`; um pacote válido pode carregar mesmo sem alguns assets usados, mas esses controlos ficam sem a arte personalizada.

## Processo de produção e validação

1. Definir o brief visual e aprovar a direção artística.
2. Criar a imagem de fundo e os elementos gráficos, preservando transparência onde o Qt deve desenhar texto ou valores.
3. Recortar/exportar assets e preparar estados de interação, dimensões lógicas e margens de nove fatias.
4. Criar o `manifest.json` e conferir todos os caminhos e `id`s.
5. Registar o pacote na aplicação e ligar cada asset ao controlo certo; não pressupor descoberta automática de pastas.
6. Compilar o RuneDuD e abrir a skin real no programa.
7. Verificar a janela normal e maximizada, filtros com muitas e poucas linhas, toolbar, seletor de skin, textos, setas, molduras, contraste e fundo.
8. Corrigir os problemas visuais encontrados e repetir a verificação até o resultado estar pronto.

Uma imagem pode precisar de ajustes depois de ser composta na interface. O guia evita repetir as decisões e os erros de alinhamento já resolvidos; a validação final continua a ser feita no RuneDuD, com os assets reais e a janela real.

## Ficheiros de referência

- Pacote de referência: `qt6/assets/skins/rune1/`
- Manifesto e parser: `qt6/assets/skins/rune1/manifest.json`, `qt6/ui/skins/SkinPackage.cpp`
- Desenho de assets: `qt6/ui/skins/SkinPainter.cpp`
- Widgets com arte de skin: `qt6/ui/skins/SkinWidgets.cpp`
- Registo e associação de assets da janela: `qt6/ui/shell/MainWindow.cpp`
- Estados de botões e dropdowns da Rune 1: `qt6/assets/skins/rune1/derived/filter_controls/README_STATES_DROPDOWNS.md`
