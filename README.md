<p align="center">
  <img src="assets/FLUI-logo.png" alt="FLUI DBGrid 4D Logo" width="280">
</p>

<h1 align="center">FluiDBGrid4D</h1>

<p align="center">
  <strong>Componente Data-Aware moderno para Delphi VCL (<code>TFluiDBGrid</code> herdando de <code>TCustomDBGrid</code>) com design fluido inspirado no UIAble Table, renderização GDI+, temas Claro/Escuro, ordenação integrada, status badge pills e checkboxes clicáveis.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Delphi-VCL%20Data--Aware-red.svg" alt="Delphi VCL">
  <img src="https://img.shields.io/badge/Render-GDI%2B%20Anti--Aliasing-blue.svg" alt="GDI+">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License">
  <img src="https://img.shields.io/badge/Platform-Windows-lightgrey.svg" alt="Windows">
</p>

---

## 🌟 Destaques e Recursos

- 🔌 **100% Data-Aware Nativo:** Herda diretamente de `TCustomDBGrid` (`Vcl.DBGrids`), preservando suporte completo a `DataSource`, `DataSet`, `Columns`, `Options`, `SelectedRows`, rolagem, edição inline e navegação por teclado.
- ✨ **Estética Moderna UIAble Table com GDI+:** Zero bordas 3D clássicas do Windows 95; borda externa arredondada nítida via GDI+ (`Rounding`, `BorderColor`, `BorderWidth`) com `DoubleBuffered := True` livre de cintilação.
- 🌗 **Temas Integrados (`Theme`):** Paletas harmoniosas prontas para uso nos modos `gtLight`, `gtDark` e `gtCustom` com base na escala Zinc + Blue.
- 📊 **Cabeçalho Flat com Ordenação Integrada:** Altura configurável (`HeaderHeight`), efeito hover nas colunas, cursor `crHandPoint`, evento `OnColumnSort` e indicador vetorial GDI+ (chevron ascendente/descendente).
- 🎯 **Hover Sem Cintilação e Barra de Seleção Ativa:** Rastreamento inteligente de linha sob o cursor (`MouseMove` + `CM_MOUSELEAVE`) invalidando apenas as linhas alteradas, além de destaque da linha ativa com barra vertical de 3px (`ShowActiveBar`, `ActiveBarColor`).
- 🏷️ **Status Badge Pills (`OnGetCellBadge`):** Renderize badges em formato pílula arredondada via GDI+ diretamente dentro das células para status como *Pago*, *Pendente*, *Atrasado*, *Enterprise*, etc.
- ☑️ **Checkboxes GDI+ para Campos Booleanos:** Campos `ftBoolean` são renderizados automaticamente como checkboxes arredondados modernos (`DrawBooleanAsCheckBox`) e podem ser alternados com clique do mouse ou tecla `Espaço` quando o dataset for editável.
- 📭 **Estado Vazio Elegante (`EmptyText`):** Exibe um ícone vetorial minimalista e mensagem centralizada quando o `DataSource`/`DataSet` estiver nulo, fechado ou vazio (seguro também em tempo de design).

---

## 📦 Instalação

1. Abra o Delphi IDE.
2. Abra o pacote `FluiDBGrid4D.dpk` localizado na raiz do projeto.
3. No painel **Project Manager**, clique com o botão direito no pacote `FluiDBGrid4D.bpl`:
   - Selecione **Build** (ou `Shift + F9`).
   - Selecione **Install**.
4. O componente `TFluiDBGrid` será registrado na paleta de componentes sob a categoria **FLUI**.
5. Adicione o caminho da pasta `src` ao **Library Path** do Delphi:
   - Acesse **Tools > Options > Language > Delphi > Library**.
   - Em **Selected Platform** (`32-bit Windows` / `64-bit Windows`), adicione o caminho `...\FluiDBGrid4D\src` ao campo **Library Path**.

---

## 📋 Propriedades do Componente

### 🎨 Tema e Moldura Externa

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `Theme` | `TFluiGridTheme` | `gtLight` | Define a paleta visual pré-configurada (`gtLight`, `gtDark`, `gtCustom`). |
| `Rounding` | `Integer` | `8` | Raio de arredondamento dos cantos externos desenhados em GDI+. |
| `BorderColor` | `TColor` | `$00E7E4E4` | Cor da borda externa do componente. |
| `BorderWidth` | `Integer` | `1` | Espessura em pixels da borda externa GDI+. |

---

### 🧭 Cabeçalho Moderno

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `HeaderHeight` | `Integer` | `42` | Altura em pixels da linha de cabeçalho das colunas. |
| `HeaderColor` | `TColor` | `$00FAFAFA` | Cor de fundo padrão do cabeçalho. |
| `HeaderHoverColor` | `TColor` | `$00F5F4F4` | Cor de fundo aplicada à coluna do cabeçalho ao passar o mouse. |
| `HeaderFont` | `TFont` | `Google Sans, 9, Bold` | Fonte e cor do texto do cabeçalho. |
| `HeaderBottomBorderColor` | `TColor` | `$00E7E4E4` | Cor da linha divisória inferior do cabeçalho. |

---

### ↕️ Ordenação Integrada

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `Sortable` | `Boolean` | `True` | Habilita o clique no cabeçalho para alternar ordenação e exibir o chevron. |
| `SortField` | `string` | `''` | Nome do campo atualmente ordenado (exibe chevron GDI+ na coluna correspondente). |
| `SortAscending` | `Boolean` | `True` | Direção atual da ordenação (`True` = crescente, `False` = decrescente). |

---

### 📐 Linhas, Espaçamento e Grade

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `RowHeight` | `Integer` | `40` | Altura em pixels das linhas de dados. |
| `CellPaddingX` | `Integer` | `12` | Espaçamento interno horizontal (esquerda/direita) do conteúdo das células. |
| `ShowHorizontalLines` | `Boolean` | `True` | Exibe linhas divisórias horizontais sutis entre registros. |
| `ShowVerticalLines` | `Boolean` | `False` | Exibe linhas divisórias verticais entre colunas. |
| `GridLineColor` | `TColor` | `$00E7E4E4` | Cor das linhas divisórias da grade. |
| `ZebraStriping` | `Boolean` | `False` | Alterna cores de fundo entre linhas pares e ímpares. |
| `EvenRowColor` | `TColor` | `clWhite` | Cor de fundo das linhas pares (e padrão quando zebra está desativado). |
| `OddRowColor` | `TColor` | `$00FAFAFA` | Cor de fundo das linhas ímpares quando `ZebraStriping` está ativo. |

---

### ✨ Hover, Seleção e Recursos Avançados

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `HoverRowEnabled` | `Boolean` | `True` | Ativa o destaque suave na linha sob o cursor do mouse. |
| `HoverRowColor` | `TColor` | `$00F5F4F4` | Cor de fundo da linha em estado hover. |
| `SelectedRowColor` | `TColor` | `$00FFF6EF` | Cor de fundo da linha ativa/selecionada. |
| `SelectedFontColor` | `TColor` | `$001B1818` | Cor da fonte aplicada à linha ativa/selecionada. |
| `ShowActiveBar` | `Boolean` | `True` | Exibe indicador vertical de destaque (3px) na borda esquerda da linha ativa. |
| `ActiveBarColor` | `TColor` | `$00EB6325` | Cor da barra vertical ativa, chevron de ordenação e checkbox marcado. |
| `DrawBooleanAsCheckBox` | `Boolean` | `True` | Renderiza campos `ftBoolean` como checkboxes GDI+ clicáveis. |
| `EmptyText` | `string` | `'Nenhum registro encontrado'` | Mensagem centralizada exibida quando não há registros ativos. |

---

## 🧩 Tipos e Eventos

```pascal
type
  TFluiGridTheme = (gtLight, gtDark, gtCustom);

  TFluiColumnSortEvent = procedure(Sender: TObject; Column: TColumn;
    const FieldName: string; Ascending: Boolean) of object;

  TFluiGetCellBadgeEvent = procedure(Sender: TObject; Column: TColumn;
    Field: TField; var ShowBadge: Boolean; var BadgeText: string;
    var BgColor: TColor; var TextColor: TColor) of object;
```

---

## 💻 Exemplo de Uso via Código

```pascal
uses
  FluiDBGrid4D, Data.DB, Vcl.DBGrids, Vcl.Graphics;

procedure TFormPrincipal.ConfigurarFluiDBGrid;
begin
  FluiDBGrid.Theme := gtLight;
  FluiDBGrid.Rounding := 10;
  FluiDBGrid.HeaderHeight := 44;
  FluiDBGrid.RowHeight := 40;
  FluiDBGrid.CellPaddingX := 14;
  FluiDBGrid.ZebraStriping := True;
  FluiDBGrid.HoverRowEnabled := True;
  FluiDBGrid.ShowActiveBar := True;
  FluiDBGrid.DrawBooleanAsCheckBox := True;
  FluiDBGrid.EmptyText := 'Nenhum pedido encontrado';
  FluiDBGrid.OnColumnSort := GridColumnSort;
  FluiDBGrid.OnGetCellBadge := GridGetCellBadge;
  FluiDBGrid.DataSource := DataSourcePedidos;
end;

procedure TFormPrincipal.GridColumnSort(Sender: TObject; Column: TColumn;
  const FieldName: string; Ascending: Boolean);
begin
  // Aplique a ordenação no seu TClientDataSet ou TFDMemTable / TFDQuery
  AplicarOrdenacaoNoDataSet(FieldName, Ascending);
end;

procedure TFormPrincipal.GridGetCellBadge(Sender: TObject; Column: TColumn;
  Field: TField; var ShowBadge: Boolean; var BadgeText: string;
  var BgColor: TColor; var TextColor: TColor);
begin
  if Assigned(Field) and SameText(Column.FieldName, 'Status') then
  begin
    ShowBadge := True;
    BadgeText := Field.AsString;
    if SameText(Field.AsString, 'Pago') then
    begin
      BgColor := $00E5FAD1;   // Emerald-100
      TextColor := $00465F06; // Emerald-800
    end
    else if SameText(Field.AsString, 'Pendente') then
    begin
      BgColor := $00C7F3FE;   // Amber-100
      TextColor := $000E4092; // Amber-800
    end
    else
    begin
      BgColor := $00E2E2FE;   // Red-100
      TextColor := $001B1B99; // Red-800
    end;
  end;
end;
```

---

## 🖥️ Projeto Demo

<p align="center">
  <img src="assets/demo-preview.png" alt="Demonstração interativa do FluiDBGrid4D" width="820">
</p>

O repositório inclui um projeto de demonstração interativo standalone dentro da pasta [`demo/`](demo/) no padrão visual oficial FLUI (barra lateral `Configurações | Props` com logo FLUI e fonte **Google Sans**, painel de pré-visualização ao vivo em `#F8F8F8` e dataset `TClientDataSet` + `MidasLib` sem DLLs externas):

- 15 registros simulados com código, cliente, e-mail, plano, status, valor monetário, vencimento e flag booleana `Ativo`.
- Alternância instantânea entre **Tema Claro (`gtLight`)**, **Tema Escuro (`gtDark`)** e cores personalizadas (`gtCustom`) via `TColorBox`.
- Controles ao vivo de arredondamento, espessura da borda, altura do cabeçalho, altura das linhas e margem interna horizontal.
- **Status Badge Pills** coloridos adaptados automaticamente ao tema atual.
- **Checkboxes GDI+ clicáveis** na coluna `Ativo` (clique com mouse ou pressione `Espaço`).
- **Ordenação funcional** clicando em qualquer cabeçalho de coluna (crescente/decrescente com chevron GDI+).
- **Filtro em tempo real** e botão **Testar Vazio** com texto customizável de **Empty State** (`EmptyText`).
- Controles rápidos para alternar **Zebra Striping**, **Linhas Horizontais/Verticais**, **Hover na Linha**, **Ordenação** e **Barra Ativa (3px)**.

Para compilar via linha de comando (Delphi 10.3 Rio):

```bat
call "C:\Program Files (x86)\Embarcadero\Studio\20.0\bin\rsvars.bat"
brcc32 FluiDBGrid4D.rc
brcc32 demo\DemoDBGrid.rc
dcc32 -B -Q -N0build -LEbuild -LNbuild FluiDBGrid4D.dpk
dcc32 -B -Q -Usrc -Edemo\Win32\Debug -N0demo\Win32\Debug demo\DemoDBGrid.dpr
```

---

## 🛠️ Tecnologias e Requisitos

- **Embarcadero Delphi:** Compatível com Delphi XE até Delphi 12 Athens (verificado em Delphi 10.3 Rio `dcc32`).
- **Framework:** VCL (Visual Component Library) Data-Aware.
- **Pacotes Requeridos:** `rtl`, `vcl`, `vclimg`, `dbrtl`, `vcldb`.
- **Renderização:** GDI+ nativo do Windows (`Winapi.GDIPOBJ`, `Winapi.GDIPAPI`), zero dependências externas.

---

## 📄 Licença

Este projeto é disponibilizado sob a licença **MIT**. Sinta-se livre para usar, estudar, modificar e distribuir em seus projetos pessoais e comerciais.
