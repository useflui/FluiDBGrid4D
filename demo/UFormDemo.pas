unit UFormDemo;

interface

uses
  System.SysUtils,
  System.Classes,
  System.UITypes,
  System.DateUtils,
  Winapi.Windows,
  Winapi.Messages,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Vcl.DBGrids,
  Vcl.Imaging.pngimage,
  Data.DB,
  Datasnap.DBClient,
  MidasLib,
  FluiDBGrid4D;

type
  TFormDemo = class(TForm)
    imgFlui: TImage;
    lbTitleSettings: TLabel;
    ScrollBox1: TScrollBox;
    gbThemeFrame: TGroupBox;
    lblTheme: TLabel;
    lbRounding: TLabel;
    lbBorderWidth: TLabel;
    cbbTheme: TComboBox;
    tbarRounding: TTrackBar;
    tbarBorderWidth: TTrackBar;
    gbMetrics: TGroupBox;
    lbHeaderHeight: TLabel;
    lbRowHeight: TLabel;
    lbCellPaddingX: TLabel;
    tbarHeaderHeight: TTrackBar;
    tbarRowHeight: TTrackBar;
    tbarCellPaddingX: TTrackBar;
    gbColors: TGroupBox;
    lblBorderColor: TLabel;
    lblHeaderColor: TLabel;
    lblSelectedColor: TLabel;
    lblActiveBarColor: TLabel;
    cbBorderColor: TColorBox;
    cbHeaderColor: TColorBox;
    cbSelectedColor: TColorBox;
    cbActiveBarColor: TColorBox;
    gbFeatures: TGroupBox;
    chkZebra: TCheckBox;
    chkHorzLines: TCheckBox;
    chkVertLines: TCheckBox;
    chkHover: TCheckBox;
    chkActiveBar: TCheckBox;
    chkSortable: TCheckBox;
    chkBoolCheck: TCheckBox;
    gbFilterEmpty: TGroupBox;
    lblSearch: TLabel;
    lblEmptyText: TLabel;
    edtSearch: TEdit;
    btnClearSearch: TButton;
    btnTestEmpty: TButton;
    edtEmptyText: TEdit;
    pnlPreviewContainer: TPanel;
    pnlPreviewTop: TPanel;
    lblPreviewTitle: TLabel;
    lblPreviewSubtitle: TLabel;
    btnQuickTheme: TButton;
    pnlGridHost: TPanel;
    pnlFooter: TPanel;
    lblStatus: TLabel;
    lblSortInfo: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure cbbThemeChange(Sender: TObject);
    procedure tbarRoundingChange(Sender: TObject);
    procedure tbarBorderWidthChange(Sender: TObject);
    procedure tbarHeaderHeightChange(Sender: TObject);
    procedure tbarRowHeightChange(Sender: TObject);
    procedure tbarCellPaddingXChange(Sender: TObject);
    procedure ColorConfigChange(Sender: TObject);
    procedure chkZebraClick(Sender: TObject);
    procedure chkHorzLinesClick(Sender: TObject);
    procedure chkVertLinesClick(Sender: TObject);
    procedure chkHoverClick(Sender: TObject);
    procedure chkActiveBarClick(Sender: TObject);
    procedure chkSortableClick(Sender: TObject);
    procedure chkBoolCheckClick(Sender: TObject);
    procedure edtSearchChange(Sender: TObject);
    procedure btnClearSearchClick(Sender: TObject);
    procedure btnTestEmptyClick(Sender: TObject);
    procedure edtEmptyTextChange(Sender: TObject);
    procedure btnQuickThemeClick(Sender: TObject);
  private
    FGrid: TFluiDBGrid;
    FDataSet: TClientDataSet;
    FDataSource: TDataSource;
    FSearchTerm: string;
    FFontRegisteredPath: string;
    FSyncingUI: Boolean;

    procedure RegisterPrivateGoogleSans;
    procedure UnregisterPrivateGoogleSans;
    procedure LoadFluiLogo;
    procedure CreateSampleDataSet;
    procedure PopulateRecords;
    procedure ConfigureGridColumns;
    procedure SyncColorBoxesFromGrid;
    procedure ApplyPreviewTheme(ADark: Boolean);
    procedure UpdateFooterStatus;
    procedure ApplySort(const AFieldName: string; AAscending: Boolean);
    function GetSortDisplayLabel(const AFieldName: string): string;

    procedure DataSetFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure DataSetAfterScroll(DataSet: TDataSet);
    procedure GridColumnSort(Sender: TObject; Column: TColumn;
      const FieldName: string; Ascending: Boolean);
    procedure GridGetCellBadge(Sender: TObject; Column: TColumn; Field: TField;
      var ShowBadge: Boolean; var BadgeText: string;
      var BgColor: TColor; var TextColor: TColor);
  public
  end;

var
  FormDemo: TFormDemo;

implementation

{$R *.dfm}

const
  cGoogleSansFileName = 'GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  cFluiLogoFileName   = 'FLUI-logo.png';

  // Preview surfaces (BGR $00BBGGRR)
  cPreviewLightBg     = $00F8F8F8; // Official FLUI preview background (#F8F8F8)
  cPreviewLightText   = $001B1818; // Zinc-900 (#18181B)
  cPreviewLightMuted  = $007A7171; // Zinc-500 (#71717A)

  cPreviewDarkBg      = $00141212; // Zinc-950 (#121214)
  cPreviewDarkText    = $00F5F4F4; // Zinc-100 (#F4F4F5)
  cPreviewDarkMuted   = $00AAA1A1; // Zinc-400 (#A1A1AA)

  // Status Badge Palettes (BGR $00BBGGRR)
  cBadgePagoLightBg   = $00E5FAD1; // Emerald-100 (#D1FAE5)
  cBadgePagoLightFg   = $00465F06; // Emerald-800 (#065F46)
  cBadgePagoDarkBg    = $002E4E06; // Emerald-900 (#064E2E)
  cBadgePagoDarkFg    = $00B7F36E; // Emerald-300 (#6EF3B7)

  cBadgePendLightBg   = $00C7F3FE; // Amber-100   (#FEF3C7)
  cBadgePendLightFg   = $000E4092; // Amber-800   (#92400E)
  cBadgePendDarkBg    = $000F3578; // Amber-900   (#78350F)
  cBadgePendDarkFg    = $004DD3FC; // Amber-300   (#FCD34D)

  cBadgeAtrasLightBg  = $00E2E2FE; // Red-100     (#FEE2E2)
  cBadgeAtrasLightFg  = $001B1B99; // Red-800     (#991B1B)
  cBadgeAtrasDarkBg   = $001D1D7F; // Red-900     (#7F1D1D)
  cBadgeAtrasDarkFg   = $00A5A5FC; // Red-300     (#FCA5A5)

  cBadgeCancLightBg   = $00F5F4F4; // Zinc-100    (#F4F4F5)
  cBadgeCancLightFg   = $005B5252; // Zinc-600    (#52525B)
  cBadgeCancDarkBg    = $00463F3F; // Zinc-700    (#3F3F46)
  cBadgeCancDarkFg    = $00D8D4D4; // Zinc-300    (#D4D4D8)

  // Plan Badge Palettes (BGR $00BBGGRR)
  cPlanEntLightBg     = $00FFF6EF; // Blue-50     (#EFF6FF)
  cPlanEntLightFg     = $00D84E1D; // Blue-700    (#1D4ED8)
  cPlanEntDarkBg      = $006E2E1E; // Blue-900    (#1E2E6E)
  cPlanEntDarkFg      = $00FDC593; // Blue-300    (#93C5FD)

procedure TFormDemo.RegisterPrivateGoogleSans;
var
  BaseDir: string;
  Candidates: array[0..3] of string;
  I: Integer;
  FullPath: string;
begin
  FFontRegisteredPath := '';
  BaseDir := ExtractFilePath(ParamStr(0));
  Candidates[0] := ExpandFileName(BaseDir + '..\..\..\fonts-style\' + cGoogleSansFileName);
  Candidates[1] := ExpandFileName(BaseDir + '..\..\fonts-style\' + cGoogleSansFileName);
  Candidates[2] := ExpandFileName(BaseDir + '..\fonts-style\' + cGoogleSansFileName);
  Candidates[3] := ExpandFileName(BaseDir + 'fonts-style\' + cGoogleSansFileName);

  for I := Low(Candidates) to High(Candidates) do
  begin
    FullPath := Candidates[I];
    if FileExists(FullPath) then
    begin
      if AddFontResourceEx(PChar(FullPath), FR_PRIVATE, nil) > 0 then
        FFontRegisteredPath := FullPath;
      Exit;
    end;
  end;
end;

procedure TFormDemo.UnregisterPrivateGoogleSans;
begin
  if FFontRegisteredPath <> '' then
  begin
    RemoveFontResourceEx(PChar(FFontRegisteredPath), FR_PRIVATE, nil);
    FFontRegisteredPath := '';
  end;
end;

procedure TFormDemo.LoadFluiLogo;
var
  ResStream: TResourceStream;
  Png: TPngImage;
  BaseDir: string;
  Candidates: array[0..3] of string;
  I: Integer;
  FullPath: string;
begin
  if FindResource(HInstance, 'FLUI_LOGO', RT_RCDATA) <> 0 then
  begin
    ResStream := TResourceStream.Create(HInstance, 'FLUI_LOGO', RT_RCDATA);
    try
      Png := TPngImage.Create;
      try
        Png.LoadFromStream(ResStream);
        imgFlui.Picture.Assign(Png);
        Exit;
      finally
        Png.Free;
      end;
    finally
      ResStream.Free;
    end;
  end;

  BaseDir := ExtractFilePath(ParamStr(0));
  Candidates[0] := ExpandFileName(BaseDir + '..\..\..\assets\' + cFluiLogoFileName);
  Candidates[1] := ExpandFileName(BaseDir + '..\..\assets\' + cFluiLogoFileName);
  Candidates[2] := ExpandFileName(BaseDir + '..\assets\' + cFluiLogoFileName);
  Candidates[3] := ExpandFileName(BaseDir + 'assets\' + cFluiLogoFileName);

  for I := Low(Candidates) to High(Candidates) do
  begin
    FullPath := Candidates[I];
    if FileExists(FullPath) then
    begin
      imgFlui.Picture.LoadFromFile(FullPath);
      Exit;
    end;
  end;
end;

procedure TFormDemo.FormCreate(Sender: TObject);
begin
  RegisterPrivateGoogleSans;
  LoadFluiLogo;

  DoubleBuffered := True;
  ScrollBox1.DoubleBuffered := True;
  pnlPreviewContainer.DoubleBuffered := True;
  pnlPreviewTop.DoubleBuffered := True;
  pnlGridHost.DoubleBuffered := True;
  pnlFooter.DoubleBuffered := True;

  Font.Name := 'Google Sans';
  lbTitleSettings.Font.Name := 'Google Sans';
  lblPreviewTitle.Font.Name := 'Google Sans';
  lblPreviewSubtitle.Font.Name := 'Google Sans';

  CreateSampleDataSet;
  PopulateRecords;

  FDataSource := TDataSource.Create(Self);
  FDataSource.DataSet := FDataSet;

  FGrid := TFluiDBGrid.Create(Self);
  FGrid.Parent := pnlGridHost;
  FGrid.Align := alClient;
  FGrid.Font.Name := 'Google Sans';
  FGrid.HeaderFont.Name := 'Google Sans';
  FGrid.Theme := gtLight;
  FGrid.Rounding := 10;
  FGrid.BorderWidth := 1;
  FGrid.HeaderHeight := 44;
  FGrid.RowHeight := 42;
  FGrid.CellPaddingX := 10;
  FGrid.ShowHorizontalLines := True;
  FGrid.ShowVerticalLines := False;
  FGrid.ZebraStriping := False;
  FGrid.HoverRowEnabled := True;
  FGrid.ShowActiveBar := True;
  FGrid.Sortable := True;
  FGrid.DrawBooleanAsCheckBox := True;
  FGrid.EmptyText := edtEmptyText.Text;
  FGrid.OnColumnSort := GridColumnSort;
  FGrid.OnGetCellBadge := GridGetCellBadge;
  FGrid.DataSource := FDataSource;

  ConfigureGridColumns;

  FGrid.SortField := 'Codigo';
  FGrid.SortAscending := True;
  ApplySort('Codigo', True);

  ApplyPreviewTheme(False);
  SyncColorBoxesFromGrid;
  UpdateFooterStatus;
  ActiveControl := FGrid;
end;

procedure TFormDemo.FormDestroy(Sender: TObject);
begin
  if Assigned(FDataSet) then
    FDataSet.AfterScroll := nil;
  UnregisterPrivateGoogleSans;
end;

procedure TFormDemo.CreateSampleDataSet;
var
  CurrField: TCurrencyField;
  DateField: TDateField;
begin
  FDataSet := TClientDataSet.Create(Self);
  FDataSet.FieldDefs.Add('Codigo', ftInteger);
  FDataSet.FieldDefs.Add('Cliente', ftString, 80);
  FDataSet.FieldDefs.Add('Email', ftString, 100);
  FDataSet.FieldDefs.Add('Plano', ftString, 30);
  FDataSet.FieldDefs.Add('Status', ftString, 20);
  FDataSet.FieldDefs.Add('Valor', ftCurrency);
  FDataSet.FieldDefs.Add('Vencimento', ftDate);
  FDataSet.FieldDefs.Add('Ativo', ftBoolean);
  FDataSet.CreateDataSet;

  CurrField := FDataSet.FieldByName('Valor') as TCurrencyField;
  CurrField.DisplayFormat := 'R$ #,##0.00';

  DateField := FDataSet.FieldByName('Vencimento') as TDateField;
  DateField.DisplayFormat := 'dd/mm/yyyy';

  FDataSet.OnFilterRecord := DataSetFilterRecord;
  FDataSet.AfterScroll := DataSetAfterScroll;
end;

procedure TFormDemo.PopulateRecords;

  procedure AddRow(ACodigo: Integer; const ACliente, AEmail, APlano, AStatus: string;
    AValor: Currency; ADaysOffset: Integer; AAtivo: Boolean);
  begin
    FDataSet.Append;
    FDataSet.FieldByName('Codigo').AsInteger := ACodigo;
    FDataSet.FieldByName('Cliente').AsString := ACliente;
    FDataSet.FieldByName('Email').AsString := AEmail;
    FDataSet.FieldByName('Plano').AsString := APlano;
    FDataSet.FieldByName('Status').AsString := AStatus;
    FDataSet.FieldByName('Valor').AsCurrency := AValor;
    FDataSet.FieldByName('Vencimento').AsDateTime := IncDay(Date, ADaysOffset);
    FDataSet.FieldByName('Ativo').AsBoolean := AAtivo;
    FDataSet.Post;
  end;

begin
  FDataSet.DisableControls;
  try
    AddRow(1001, 'Ana Beatriz Costa',       'ana.costa@acmesoft.com.br',     'Enterprise', 'Pago',      1890.00,  12, True);
    AddRow(1002, 'Bruno Henrique Silva',    'bruno@nordestetech.io',         'Pro',        'Pendente',   490.00,   3, True);
    AddRow(1003, 'Camila Ferreira Rocha',   'camila.rocha@vanguard.com.br',  'Enterprise', 'Pago',      2450.00,  18, True);
    AddRow(1004, 'Diego Almeida Santos',    'diego@solucoeserp.com.br',      'Starter',    'Atrasado',   149.90,  -5, False);
    AddRow(1005, 'Eduarda Lima Mendes',     'eduarda@nuvemdigital.com',      'Pro',        'Pago',       590.00,  22, True);
    AddRow(1006, 'Felipe Oliveira Nunes',   'felipe@atlaslog.com.br',        'Enterprise', 'Pago',      3120.00,  27, True);
    AddRow(1007, 'Gabriela Souza Martins',  'gabriela@atelierweb.com.br',    'Starter',    'Cancelado',  129.00, -14, False);
    AddRow(1008, 'Henrique Duarte Pinto',   'henrique@fintechbr.com.br',     'Enterprise', 'Pendente',  2150.00,   1, True);
    AddRow(1009, 'Isabela Carvalho Dias',   'isabela@pulsecloud.io',         'Pro',        'Pago',       640.00,  15, True);
    AddRow(1010, 'João Pedro Ribeiro',      'joao.pedro@delphihub.dev',      'Enterprise', 'Pago',      2980.00,  25, True);
    AddRow(1011, 'Karina Teixeira Gomes',   'karina@medicareplus.com.br',    'Pro',        'Atrasado',   520.00,  -9, False);
    AddRow(1012, 'Lucas Nogueira Barros',   'lucas@agrosystem.com.br',       'Starter',    'Pago',       189.90,  11, True);
    AddRow(1013, 'Mariana Castro Vieira',   'mariana@studioforma.com.br',    'Pro',        'Pendente',   490.00,   4, True);
    AddRow(1014, 'Nícolas Azevedo Freitas', 'nicolas@quantumpay.com.br',     'Enterprise', 'Pago',      3490.00,  30, True);
    AddRow(1015, 'Olívia Moura Cardoso',    'olivia@horizontebank.com.br',   'Starter',    'Cancelado',  149.90, -21, False);
    FDataSet.First;
  finally
    FDataSet.EnableControls;
  end;
end;

procedure TFormDemo.ConfigureGridColumns;

  procedure AddCol(const AFieldName, ACaption: string; AWidth: Integer;
    AAlign: TAlignment);
  var
    Col: TColumn;
  begin
    Col := FGrid.Columns.Add;
    Col.FieldName := AFieldName;
    Col.Title.Caption := ACaption;
    Col.Title.Alignment := AAlign;
    Col.Alignment := AAlign;
    Col.Width := AWidth;
  end;

begin
  FGrid.Columns.BeginUpdate;
  try
    FGrid.Columns.Clear;
    AddCol('Codigo',     'Código',     86,  taCenter);
    AddCol('Cliente',    'Cliente',    156, taLeftJustify);
    AddCol('Email',      'E-mail',     172, taLeftJustify);
    AddCol('Plano',      'Plano',      96,  taCenter);
    AddCol('Status',     'Status',     102, taCenter);
    AddCol('Valor',      'Valor',      96,  taRightJustify);
    AddCol('Vencimento', 'Vencimento', 90,  taCenter);
    AddCol('Ativo',      'Ativo',      60,  taCenter);
  finally
    FGrid.Columns.EndUpdate;
  end;
end;

procedure TFormDemo.SyncColorBoxesFromGrid;
begin
  if not Assigned(FGrid) then
    Exit;

  FSyncingUI := True;
  try
    cbbTheme.ItemIndex := Ord(FGrid.Theme);
    cbBorderColor.Selected := FGrid.BorderColor;
    cbHeaderColor.Selected := FGrid.HeaderColor;
    cbSelectedColor.Selected := FGrid.SelectedRowColor;
    cbActiveBarColor.Selected := FGrid.ActiveBarColor;
  finally
    FSyncingUI := False;
  end;
end;

procedure TFormDemo.ApplyPreviewTheme(ADark: Boolean);
begin
  if ADark then
  begin
    pnlPreviewContainer.Color := cPreviewDarkBg;
    pnlPreviewTop.Color := cPreviewDarkBg;
    pnlGridHost.Color := cPreviewDarkBg;
    pnlFooter.Color := cPreviewDarkBg;
    lblPreviewTitle.Font.Color := cPreviewDarkText;
    lblPreviewSubtitle.Font.Color := cPreviewDarkMuted;
    lblStatus.Font.Color := cPreviewDarkMuted;
    lblSortInfo.Font.Color := cPreviewDarkMuted;
    btnQuickTheme.Caption := 'Tema Claro';
  end
  else
  begin
    pnlPreviewContainer.Color := cPreviewLightBg;
    pnlPreviewTop.Color := cPreviewLightBg;
    pnlGridHost.Color := cPreviewLightBg;
    pnlFooter.Color := cPreviewLightBg;
    lblPreviewTitle.Font.Color := cPreviewLightText;
    lblPreviewSubtitle.Font.Color := cPreviewLightMuted;
    lblStatus.Font.Color := cPreviewLightMuted;
    lblSortInfo.Font.Color := cPreviewLightMuted;
    btnQuickTheme.Caption := 'Tema Escuro';
  end;

  if Assigned(FGrid) then
    FGrid.Invalidate;
end;

function TFormDemo.GetSortDisplayLabel(const AFieldName: string): string;
begin
  if SameText(AFieldName, 'Codigo') then
    Result := 'Código'
  else if SameText(AFieldName, 'Email') then
    Result := 'E-mail'
  else
    Result := AFieldName;
end;

procedure TFormDemo.UpdateFooterStatus;
var
  DirText: string;
begin
  if FDataSet.IsEmpty then
    lblStatus.Caption := '0 registros exibidos (Estado Vazio ativo)'
  else
    lblStatus.Caption := Format('Exibindo %d registros  |  Ativo: #%d - %s',
      [FDataSet.RecordCount,
       FDataSet.FieldByName('Codigo').AsInteger,
       FDataSet.FieldByName('Cliente').AsString]);

  if FGrid.SortField <> '' then
  begin
    if FGrid.SortAscending then
      DirText := 'Crescente'
    else
      DirText := 'Decrescente';
    lblSortInfo.Caption := Format('Ordenação: %s (%s)',
      [GetSortDisplayLabel(FGrid.SortField), DirText]);
  end
  else
    lblSortInfo.Caption := 'Ordenação: Padrão';
end;

procedure TFormDemo.ApplySort(const AFieldName: string; AAscending: Boolean);
var
  IdxName: string;
  Opts: TIndexOptions;
  FieldObj: TField;
begin
  if (AFieldName = '') or (not FDataSet.Active) then
    Exit;

  FieldObj := FDataSet.FindField(AFieldName);
  if FieldObj = nil then
    Exit;

  Opts := [];
  if not AAscending then
    Include(Opts, ixDescending);
  if FieldObj.DataType in [ftString, ftWideString] then
    Include(Opts, ixCaseInsensitive);

  if AAscending then
    IdxName := 'idx_' + AFieldName + '_ASC'
  else
    IdxName := 'idx_' + AFieldName + '_DESC';

  if FDataSet.IndexDefs.IndexOf(IdxName) < 0 then
    FDataSet.AddIndex(IdxName, AFieldName, Opts);

  FDataSet.IndexName := IdxName;
  FDataSet.First;
end;

procedure TFormDemo.DataSetFilterRecord(DataSet: TDataSet; var Accept: Boolean);
var
  Term: string;
begin
  Term := FSearchTerm;
  if Term = '' then
  begin
    Accept := True;
    Exit;
  end;

  Accept := (Pos(Term, AnsiLowerCase(DataSet.FieldByName('Cliente').AsString)) > 0) or
            (Pos(Term, AnsiLowerCase(DataSet.FieldByName('Email').AsString)) > 0) or
            (Pos(Term, AnsiLowerCase(DataSet.FieldByName('Plano').AsString)) > 0) or
            (Pos(Term, AnsiLowerCase(DataSet.FieldByName('Status').AsString)) > 0) or
            (Pos(Term, DataSet.FieldByName('Codigo').AsString) > 0);
end;

procedure TFormDemo.DataSetAfterScroll(DataSet: TDataSet);
begin
  if Assigned(FGrid) then
    UpdateFooterStatus;
end;

procedure TFormDemo.GridColumnSort(Sender: TObject; Column: TColumn;
  const FieldName: string; Ascending: Boolean);
begin
  ApplySort(FieldName, Ascending);
  UpdateFooterStatus;
end;

procedure TFormDemo.GridGetCellBadge(Sender: TObject; Column: TColumn;
  Field: TField; var ShowBadge: Boolean; var BadgeText: string;
  var BgColor: TColor; var TextColor: TColor);
var
  IsDark: Boolean;
  Val: string;
begin
  if (Field = nil) or (Column = nil) then
    Exit;

  IsDark := FGrid.Theme = gtDark;
  Val := Field.AsString;

  if SameText(Column.FieldName, 'Status') then
  begin
    ShowBadge := True;
    BadgeText := Val;
    if SameText(Val, 'Pago') then
    begin
      if IsDark then
      begin
        BgColor := cBadgePagoDarkBg;
        TextColor := cBadgePagoDarkFg;
      end
      else
      begin
        BgColor := cBadgePagoLightBg;
        TextColor := cBadgePagoLightFg;
      end;
    end
    else if SameText(Val, 'Pendente') then
    begin
      if IsDark then
      begin
        BgColor := cBadgePendDarkBg;
        TextColor := cBadgePendDarkFg;
      end
      else
      begin
        BgColor := cBadgePendLightBg;
        TextColor := cBadgePendLightFg;
      end;
    end
    else if SameText(Val, 'Atrasado') then
    begin
      if IsDark then
      begin
        BgColor := cBadgeAtrasDarkBg;
        TextColor := cBadgeAtrasDarkFg;
      end
      else
      begin
        BgColor := cBadgeAtrasLightBg;
        TextColor := cBadgeAtrasLightFg;
      end;
    end
    else
    begin
      if IsDark then
      begin
        BgColor := cBadgeCancDarkBg;
        TextColor := cBadgeCancDarkFg;
      end
      else
      begin
        BgColor := cBadgeCancLightBg;
        TextColor := cBadgeCancLightFg;
      end;
    end;
  end
  else if SameText(Column.FieldName, 'Plano') and SameText(Val, 'Enterprise') then
  begin
    ShowBadge := True;
    BadgeText := Val;
    if IsDark then
    begin
      BgColor := cPlanEntDarkBg;
      TextColor := cPlanEntDarkFg;
    end
    else
    begin
      BgColor := cPlanEntLightBg;
      TextColor := cPlanEntLightFg;
    end;
  end;
end;

{ Sidebar & Toolbar Event Handlers }

procedure TFormDemo.cbbThemeChange(Sender: TObject);
var
  SelectedTheme: TFluiGridTheme;
begin
  if FSyncingUI or (not Assigned(FGrid)) or (cbbTheme.ItemIndex < 0) then
    Exit;

  SelectedTheme := TFluiGridTheme(cbbTheme.ItemIndex);
  FGrid.Theme := SelectedTheme;
  if SelectedTheme <> gtCustom then
  begin
    ApplyPreviewTheme(SelectedTheme = gtDark);
    SyncColorBoxesFromGrid;
  end;
end;

procedure TFormDemo.btnQuickThemeClick(Sender: TObject);
begin
  if not Assigned(FGrid) then
    Exit;

  if FGrid.Theme = gtDark then
  begin
    FGrid.Theme := gtLight;
    ApplyPreviewTheme(False);
  end
  else
  begin
    FGrid.Theme := gtDark;
    ApplyPreviewTheme(True);
  end;
  SyncColorBoxesFromGrid;
end;

procedure TFormDemo.tbarRoundingChange(Sender: TObject);
begin
  lbRounding.Caption := Format('Arredondamento: %dpx', [tbarRounding.Position]);
  if Assigned(FGrid) then
    FGrid.Rounding := tbarRounding.Position;
end;

procedure TFormDemo.tbarBorderWidthChange(Sender: TObject);
begin
  lbBorderWidth.Caption := Format('Espessura borda: %dpx', [tbarBorderWidth.Position]);
  if Assigned(FGrid) then
    FGrid.BorderWidth := tbarBorderWidth.Position;
end;

procedure TFormDemo.tbarHeaderHeightChange(Sender: TObject);
begin
  lbHeaderHeight.Caption := Format('Cabeçalho: %dpx', [tbarHeaderHeight.Position]);
  if Assigned(FGrid) then
    FGrid.HeaderHeight := tbarHeaderHeight.Position;
end;

procedure TFormDemo.tbarRowHeightChange(Sender: TObject);
begin
  lbRowHeight.Caption := Format('Altura linha: %dpx', [tbarRowHeight.Position]);
  if Assigned(FGrid) then
    FGrid.RowHeight := tbarRowHeight.Position;
end;

procedure TFormDemo.tbarCellPaddingXChange(Sender: TObject);
begin
  lbCellPaddingX.Caption := Format('Margem X: %dpx', [tbarCellPaddingX.Position]);
  if Assigned(FGrid) then
    FGrid.CellPaddingX := tbarCellPaddingX.Position;
end;

procedure TFormDemo.ColorConfigChange(Sender: TObject);
begin
  if FSyncingUI or (not Assigned(FGrid)) then
    Exit;

  FGrid.BorderColor := cbBorderColor.Selected;
  FGrid.HeaderColor := cbHeaderColor.Selected;
  FGrid.SelectedRowColor := cbSelectedColor.Selected;
  FGrid.ActiveBarColor := cbActiveBarColor.Selected;

  FSyncingUI := True;
  try
    cbbTheme.ItemIndex := Ord(FGrid.Theme);
  finally
    FSyncingUI := False;
  end;
end;

procedure TFormDemo.chkZebraClick(Sender: TObject);
begin
  if Assigned(FGrid) then
    FGrid.ZebraStriping := chkZebra.Checked;
end;

procedure TFormDemo.chkHorzLinesClick(Sender: TObject);
begin
  if Assigned(FGrid) then
    FGrid.ShowHorizontalLines := chkHorzLines.Checked;
end;

procedure TFormDemo.chkVertLinesClick(Sender: TObject);
begin
  if Assigned(FGrid) then
    FGrid.ShowVerticalLines := chkVertLines.Checked;
end;

procedure TFormDemo.chkHoverClick(Sender: TObject);
begin
  if Assigned(FGrid) then
    FGrid.HoverRowEnabled := chkHover.Checked;
end;

procedure TFormDemo.chkActiveBarClick(Sender: TObject);
begin
  if Assigned(FGrid) then
    FGrid.ShowActiveBar := chkActiveBar.Checked;
end;

procedure TFormDemo.chkSortableClick(Sender: TObject);
begin
  if Assigned(FGrid) then
    FGrid.Sortable := chkSortable.Checked;
end;

procedure TFormDemo.chkBoolCheckClick(Sender: TObject);
begin
  if Assigned(FGrid) then
    FGrid.DrawBooleanAsCheckBox := chkBoolCheck.Checked;
end;

procedure TFormDemo.edtSearchChange(Sender: TObject);
begin
  FSearchTerm := AnsiLowerCase(Trim(edtSearch.Text));
  FDataSet.Filtered := False;
  FDataSet.Filtered := FSearchTerm <> '';
  UpdateFooterStatus;
  if Assigned(FGrid) then
    FGrid.Invalidate;
end;

procedure TFormDemo.btnClearSearchClick(Sender: TObject);
begin
  edtSearch.Text := '';
  edtSearch.SetFocus;
end;

procedure TFormDemo.btnTestEmptyClick(Sender: TObject);
begin
  edtSearch.Text := 'zz-sem-resultados';
end;

procedure TFormDemo.edtEmptyTextChange(Sender: TObject);
begin
  if Assigned(FGrid) then
    FGrid.EmptyText := edtEmptyText.Text;
end;

end.
