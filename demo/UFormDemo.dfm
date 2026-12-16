object FormDemo: TFormDemo
  Left = 0
  Top = 0
  Caption = 'FluiDBGrid4D - Demonstracao Interativa (UIAble Table)'
  ClientHeight = 680
  ClientWidth = 1090
  Color = 16448250
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 1775640
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 15
  object pnlHeader: TPanel
    Left = 0
    Top = 0
    Width = 1090
    Height = 76
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 0
    object lblTitle: TLabel
      Left = 24
      Top = 14
      Width = 145
      Height = 28
      Caption = 'FluiDBGrid4D'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 1775640
      Font.Height = -21
      Font.Name = 'Segoe UI Semibold'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblSubtitle: TLabel
      Left = 24
      Top = 44
      Width = 576
      Height = 17
      Caption = 
        'Data-Aware VCL Grid com GDI+, ordenacao nas colunas, status badg' +
        'es, checkboxes clicaveis e tema claro/escuro'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 8024433
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object btnToggleTheme: TButton
      Left = 946
      Top = 22
      Width = 120
      Height = 34
      Anchors = [akTop, akRight]
      Caption = 'Tema Escuro'
      TabOrder = 0
      OnClick = btnToggleThemeClick
    end
  end
  object pnlToolbar: TPanel
    Left = 0
    Top = 76
    Width = 1090
    Height = 52
    Align = alTop
    BevelOuter = bvNone
    Color = 16448250
    ParentBackground = False
    TabOrder = 1
    object lblSearch: TLabel
      Left = 24
      Top = 17
      Width = 37
      Height = 15
      Caption = 'Filtrar:'
    end
    object edtSearch: TEdit
      Left = 68
      Top = 14
      Width = 280
      Height = 23
      TabOrder = 0
      TextHint = 'Buscar cliente, e-mail, plano ou status...'
      OnChange = edtSearchChange
    end
    object btnClearSearch: TButton
      Left = 356
      Top = 12
      Width = 74
      Height = 27
      Caption = 'Limpar'
      TabOrder = 1
      OnClick = btnClearSearchClick
    end
    object chkZebra: TCheckBox
      Left = 460
      Top = 17
      Width = 115
      Height = 17
      Caption = 'Zebra Striping'
      TabOrder = 2
      OnClick = chkZebraClick
    end
    object chkVertLines: TCheckBox
      Left = 584
      Top = 17
      Width = 125
      Height = 17
      Caption = 'Linhas Verticais'
      TabOrder = 3
      OnClick = chkVertLinesClick
    end
    object chkHover: TCheckBox
      Left = 718
      Top = 17
      Width = 115
      Height = 17
      Caption = 'Hover na Linha'
      Checked = True
      State = cbChecked
      TabOrder = 4
      OnClick = chkHoverClick
    end
    object chkActiveBar: TCheckBox
      Left = 842
      Top = 17
      Width = 125
      Height = 17
      Caption = 'Barra Ativa (3px)'
      Checked = True
      State = cbChecked
      TabOrder = 5
      OnClick = chkActiveBarClick
    end
  end
  object pnlGridHost: TPanel
    Left = 0
    Top = 128
    Width = 1090
    Height = 516
    Align = alClient
    BevelOuter = bvNone
    Color = 16448250
    Padding.Left = 24
    Padding.Top = 6
    Padding.Right = 24
    Padding.Bottom = 16
    ParentBackground = False
    TabOrder = 2
  end
  object pnlFooter: TPanel
    Left = 0
    Top = 644
    Width = 1090
    Height = 36
    Align = alBottom
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 3
    object lblStatus: TLabel
      Left = 24
      Top = 10
      Width = 132
      Height = 15
      Caption = 'Exibindo 15 registros'
    end
    object lblSortInfo: TLabel
      Left = 830
      Top = 10
      Width = 236
      Height = 15
      Alignment = taRightJustify
      Anchors = [akTop, akRight]
      AutoSize = False
      Caption = 'Ordenacao: Codigo (Crescente)'
    end
  end
end
