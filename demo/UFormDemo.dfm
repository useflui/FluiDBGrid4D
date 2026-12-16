object FormDemo: TFormDemo
  Left = 0
  Top = 0
  Caption = 'FluiDBGrid4D - Demonstra'#231#227'o'
  ClientHeight = 760
  ClientWidth = 1260
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 1775640
  Font.Height = -12
  Font.Name = 'Google Sans'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 16
  object imgFlui: TImage
    Left = 18
    Top = 8
    Width = 170
    Height = 82
    Center = True
    Proportional = True
  end
  object lbTitleSettings: TLabel
    Left = 198
    Top = 32
    Width = 212
    Height = 28
    Caption = 'Configura'#231#245'es | Props'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 1775640
    Font.Height = -20
    Font.Name = 'Google Sans'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 96
    Width = 430
    Height = 664
    Anchors = [akLeft, akTop, akBottom]
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = bsNone
    Color = clWhite
    ParentColor = False
    TabOrder = 0
    object gbThemeFrame: TGroupBox
      Left = 14
      Top = 6
      Width = 386
      Height = 142
      Caption = ' Tema e Moldura '
      TabOrder = 0
      object lblTheme: TLabel
        Left = 14
        Top = 26
        Width = 34
        Height = 16
        Caption = 'Tema:'
      end
      object lbRounding: TLabel
        Left = 14
        Top = 66
        Width = 132
        Height = 16
        Caption = 'Arredondamento: 10px'
      end
      object lbBorderWidth: TLabel
        Left = 14
        Top = 104
        Width = 112
        Height = 16
        Caption = 'Espessura borda: 1px'
      end
      object cbbTheme: TComboBox
        Left = 64
        Top = 22
        Width = 304
        Height = 24
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 0
        Text = 'gtLight (Claro)'
        OnChange = cbbThemeChange
        Items.Strings = (
          'gtLight (Claro)'
          'gtDark (Escuro)'
          'gtCustom (Personalizado)')
      end
      object tbarRounding: TTrackBar
        Left = 160
        Top = 60
        Width = 212
        Height = 30
        Max = 24
        Position = 10
        TabOrder = 1
        ThumbLength = 16
        TickStyle = tsNone
        OnChange = tbarRoundingChange
      end
      object tbarBorderWidth: TTrackBar
        Left = 160
        Top = 98
        Width = 212
        Height = 30
        Max = 4
        Position = 1
        TabOrder = 2
        ThumbLength = 16
        TickStyle = tsNone
        OnChange = tbarBorderWidthChange
      end
    end
    object gbMetrics: TGroupBox
      Left = 14
      Top = 156
      Width = 386
      Height = 140
      Caption = ' Dimens'#245'es e Espa'#231'amento '
      TabOrder = 1
      object lbHeaderHeight: TLabel
        Left = 14
        Top = 28
        Width = 106
        Height = 16
        Caption = 'Cabe'#231'alho: 44px'
      end
      object lbRowHeight: TLabel
        Left = 14
        Top = 66
        Width = 96
        Height = 16
        Caption = 'Altura linha: 42px'
      end
      object lbCellPaddingX: TLabel
        Left = 14
        Top = 104
        Width = 110
        Height = 16
        Caption = 'Margem X: 14px'
      end
      object tbarHeaderHeight: TTrackBar
        Left = 160
        Top = 22
        Width = 212
        Height = 30
        Max = 64
        Min = 28
        Position = 44
        TabOrder = 0
        ThumbLength = 16
        TickStyle = tsNone
        OnChange = tbarHeaderHeightChange
      end
      object tbarRowHeight: TTrackBar
        Left = 160
        Top = 60
        Width = 212
        Height = 30
        Max = 64
        Min = 28
        Position = 42
        TabOrder = 1
        ThumbLength = 16
        TickStyle = tsNone
        OnChange = tbarRowHeightChange
      end
      object tbarCellPaddingX: TTrackBar
        Left = 160
        Top = 98
        Width = 212
        Height = 30
        Max = 28
        Min = 4
        Position = 14
        TabOrder = 2
        ThumbLength = 16
        TickStyle = tsNone
        OnChange = tbarCellPaddingXChange
      end
    end
    object gbColors: TGroupBox
      Left = 14
      Top = 304
      Width = 386
      Height = 138
      Caption = ' Cores Principais '
      TabOrder = 2
      object lblBorderColor: TLabel
        Left = 14
        Top = 24
        Width = 76
        Height = 16
        Caption = 'Cor da Borda'
      end
      object lblHeaderColor: TLabel
        Left = 200
        Top = 24
        Width = 104
        Height = 16
        Caption = 'Cor do Cabe'#231'alho'
      end
      object lblSelectedColor: TLabel
        Left = 14
        Top = 78
        Width = 104
        Height = 16
        Caption = 'Linha Selecionada'
      end
      object lblActiveBarColor: TLabel
        Left = 200
        Top = 78
        Width = 104
        Height = 16
        Caption = 'Cor da Barra Ativa'
      end
      object cbBorderColor: TColorBox
        Left = 14
        Top = 44
        Width = 170
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 0
        OnChange = ColorConfigChange
      end
      object cbHeaderColor: TColorBox
        Left = 200
        Top = 44
        Width = 170
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 1
        OnChange = ColorConfigChange
      end
      object cbSelectedColor: TColorBox
        Left = 14
        Top = 98
        Width = 170
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 2
        OnChange = ColorConfigChange
      end
      object cbActiveBarColor: TColorBox
        Left = 200
        Top = 98
        Width = 170
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 3
        OnChange = ColorConfigChange
      end
    end
    object gbFeatures: TGroupBox
      Left = 14
      Top = 450
      Width = 386
      Height = 198
      Caption = ' Recursos e Visualiza'#231#227'o '
      TabOrder = 3
      object chkZebra: TCheckBox
        Left = 14
        Top = 24
        Width = 350
        Height = 20
        Caption = 'Listras zebradas (ZebraStriping)'
        TabOrder = 0
        OnClick = chkZebraClick
      end
      object chkHorzLines: TCheckBox
        Left = 14
        Top = 48
        Width = 350
        Height = 20
        Caption = 'Exibir linhas horizontais (ShowHorizontalLines)'
        Checked = True
        State = cbChecked
        TabOrder = 1
        OnClick = chkHorzLinesClick
      end
      object chkVertLines: TCheckBox
        Left = 14
        Top = 72
        Width = 350
        Height = 20
        Caption = 'Exibir linhas verticais (ShowVerticalLines)'
        TabOrder = 2
        OnClick = chkVertLinesClick
      end
      object chkHover: TCheckBox
        Left = 14
        Top = 96
        Width = 350
        Height = 20
        Caption = 'Destaque ao passar o mouse (HoverRowEnabled)'
        Checked = True
        State = cbChecked
        TabOrder = 3
        OnClick = chkHoverClick
      end
      object chkActiveBar: TCheckBox
        Left = 14
        Top = 120
        Width = 350
        Height = 20
        Caption = 'Barra ativa lateral de 3px (ShowActiveBar)'
        Checked = True
        State = cbChecked
        TabOrder = 4
        OnClick = chkActiveBarClick
      end
      object chkSortable: TCheckBox
        Left = 14
        Top = 144
        Width = 350
        Height = 20
        Caption = 'Ordena'#231#227'o clic'#225'vel no cabe'#231'alho (Sortable)'
        Checked = True
        State = cbChecked
        TabOrder = 5
        OnClick = chkSortableClick
      end
      object chkBoolCheck: TCheckBox
        Left = 14
        Top = 168
        Width = 350
        Height = 20
        Caption = 'Campos booleanos como Checkbox GDI+'
        Checked = True
        State = cbChecked
        TabOrder = 6
        OnClick = chkBoolCheckClick
      end
    end
    object gbFilterEmpty: TGroupBox
      Left = 14
      Top = 656
      Width = 386
      Height = 142
      Caption = ' Filtro em Tempo Real e Estado Vazio '
      TabOrder = 4
      object lblSearch: TLabel
        Left = 14
        Top = 24
        Width = 178
        Height = 16
        Caption = 'Buscar (cliente, e-mail, plano, status):'
      end
      object lblEmptyText: TLabel
        Left = 14
        Top = 82
        Width = 148
        Height = 16
        Caption = 'Texto de estado vazio (EmptyText):'
      end
      object edtSearch: TEdit
        Left = 14
        Top = 44
        Width = 206
        Height = 24
        TabOrder = 0
        TextHint = 'Digite para filtrar...'
        OnChange = edtSearchChange
      end
      object btnClearSearch: TButton
        Left = 226
        Top = 43
        Width = 64
        Height = 26
        Caption = 'Limpar'
        TabOrder = 1
        OnClick = btnClearSearchClick
      end
      object btnTestEmpty: TButton
        Left = 294
        Top = 43
        Width = 78
        Height = 26
        Caption = 'Testar Vazio'
        TabOrder = 2
        OnClick = btnTestEmptyClick
      end
      object edtEmptyText: TEdit
        Left = 14
        Top = 102
        Width = 358
        Height = 24
        TabOrder = 3
        Text = 'Nenhum registro encontrado para o filtro informado'
        OnChange = edtEmptyTextChange
      end
    end
  end
  object pnlPreviewContainer: TPanel
    Left = 430
    Top = 0
    Width = 830
    Height = 760
    Anchors = [akLeft, akTop, akRight, akBottom]
    BevelOuter = bvNone
    Color = 16316664
    ParentBackground = False
    TabOrder = 1
    object pnlPreviewTop: TPanel
      Left = 0
      Top = 0
      Width = 830
      Height = 74
      Align = alTop
      BevelOuter = bvNone
      Color = 16316664
      ParentBackground = False
      TabOrder = 0
      object lblPreviewTitle: TLabel
        Left = 24
        Top = 14
        Width = 280
        Height = 24
        Caption = 'Pr'#233'-visualiza'#231#227'o ao Vivo - TFluiDBGrid'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -18
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblPreviewSubtitle: TLabel
        Left = 24
        Top = 42
        Width = 540
        Height = 16
        Caption = 
          'Clique nos cabe'#231'alhos para ordenar, ou clique/pressione Espa'#231'o n' +
          'a coluna Ativo para alternar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -12
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
      object btnQuickTheme: TButton
        Left = 690
        Top = 20
        Width = 116
        Height = 32
        Anchors = [akTop, akRight]
        Caption = 'Tema Escuro'
        TabOrder = 0
        OnClick = btnQuickThemeClick
      end
    end
    object pnlGridHost: TPanel
      Left = 0
      Top = 74
      Width = 830
      Height = 646
      Align = alClient
      BevelOuter = bvNone
      Color = 16316664
      Padding.Left = 24
      Padding.Top = 6
      Padding.Right = 24
      Padding.Bottom = 14
      ParentBackground = False
      TabOrder = 1
    end
    object pnlFooter: TPanel
      Left = 0
      Top = 720
      Width = 830
      Height = 40
      Align = alBottom
      BevelOuter = bvNone
      Color = 16316664
      ParentBackground = False
      TabOrder = 2
      object lblStatus: TLabel
        Left = 24
        Top = 10
        Width = 140
        Height = 16
        Caption = 'Exibindo 15 registros'
      end
      object lblSortInfo: TLabel
        Left = 560
        Top = 10
        Width = 246
        Height = 16
        Alignment = taRightJustify
        Anchors = [akTop, akRight]
        AutoSize = False
        Caption = 'Ordena'#231#227'o: C'#243'digo (Crescente)'
      end
    end
  end
end
