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
  Vcl.DBGrids,
  Data.DB,
  Datasnap.DBClient,
  MidasLib,
  FluiDBGrid4D;

type
  TFormDemo = class(TForm)
    pnlHeader: TPanel;
    lblTitle: TLabel;
    lblSubtitle: TLabel;
    pnlToolbar: TPanel;
    lblSearch: TLabel;
    edtSearch: TEdit;
    btnClearSearch: TButton;
    btnToggleTheme: TButton;
    chkZebra: TCheckBox;
    chkVertLines: TCheckBox;
    chkHover: TCheckBox;
    chkActiveBar: TCheckBox;
    pnlGridHost: TPanel;
    pnlFooter: TPanel;
    lblStatus: TLabel;
    lblSortInfo: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure edtSearchChange(Sender: TObject);
    procedure btnClearSearchClick(Sender: TObject);
    procedure btnToggleThemeClick(Sender: TObject);
    procedure chkZebraClick(Sender: TObject);
    procedure chkVertLinesClick(Sender: TObject);
    procedure chkHoverClick(Sender: TObject);
    procedure chkActiveBarClick(Sender: TObject);
  private
    FGrid: TFluiDBGrid;
    FDataSet: TClientDataSet;
    FDataSource: TDataSource;
    FSearchTerm: string;

    procedure CreateSampleDataSet;
    procedure PopulateRecords;
    procedure ConfigureGridColumns;
    procedure ApplyFormTheme(ADark: Boolean);
    procedure UpdateFooterStatus;
    procedure ApplySort(const AFieldName: string; AAscending: Boolean);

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
  // Form Light / Dark surfaces (BGR $00BBGGRR)
  cFormLightBg        = $00FAFAFA; // Zinc-50
  cFormLightCard      = clWhite;
  cFormLightText      = $001B1818; // Zinc-900
  cFormLightMuted     = $007A7171; // Zinc-500

  cFormDarkBg         = $00121010; // Zinc-950
  cFormDarkCard       = $001B1818; // Zinc-900
  cFormDarkText       = $00F5F4F4; // Zinc-100
  cFormDarkMuted      = $00AAA1A1; // Zinc-400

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

procedure TFormDemo.FormCreate(Sender: TObject);
begin
  DoubleBuffered := True;
  pnlHeader.DoubleBuffered := True;
  pnlToolbar.DoubleBuffered := True;
  pnlGridHost.DoubleBuffered := True;
  pnlFooter.DoubleBuffered := True;

  CreateSampleDataSet;
  PopulateRecords;

  FDataSource := TDataSource.Create(Self);
  FDataSource.DataSet := FDataSet;

  FGrid := TFluiDBGrid.Create(Self);
  FGrid.Parent := pnlGridHost;
  FGrid.Align := alClient;
  FGrid.Theme := gtLight;
  FGrid.Rounding := 10;
  FGrid.HeaderHeight := 44;
  FGrid.RowHeight := 42;
  FGrid.CellPaddingX := 14;
  FGrid.ShowHorizontalLines := True;
  FGrid.ShowVerticalLines := False;
  FGrid.ZebraStriping := False;
  FGrid.HoverRowEnabled := True;
  FGrid.ShowActiveBar := True;
  FGrid.DrawBooleanAsCheckBox := True;
  FGrid.EmptyText := 'Nenhum registro encontrado para o filtro informado';
  FGrid.OnColumnSort := GridColumnSort;
  FGrid.OnGetCellBadge := GridGetCellBadge;
  FGrid.DataSource := FDataSource;

  ConfigureGridColumns;

  FGrid.SortField := 'Codigo';
  FGrid.SortAscending := True;
  ApplySort('Codigo', True);

  ApplyFormTheme(False);
  UpdateFooterStatus;
end;

procedure TFormDemo.FormDestroy(Sender: TObject);
begin
  if Assigned(FDataSet) then
    FDataSet.AfterScroll := nil;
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
    AddRow(1001, 'Ana Beatriz Costa',      'ana.costa@acmesoft.com.br',     'Enterprise', 'Pago',      1890.00,  12, True);
    AddRow(1002, 'Bruno Henrique Silva',   'bruno@nordestetech.io',         'Pro',        'Pendente',   490.00,   3, True);
    AddRow(1003, 'Camila Ferreira Rocha',  'camila.rocha@vanguard.com.br',  'Enterprise', 'Pago',      2450.00,  18, True);
    AddRow(1004, 'Diego Almeida Santos',   'diego@solucoeserp.com.br',      'Starter',    'Atrasado',   149.90,  -5, False);
    AddRow(1005, 'Eduarda Lima Mendes',    'eduarda@nuvemdigital.com',      'Pro',        'Pago',       590.00,  22, True);
    AddRow(1006, 'Felipe Oliveira Nunes',  'felipe@atlaslog.com.br',        'Enterprise', 'Pago',      3120.00,  27, True);
    AddRow(1007, 'Gabriela Souza Martins', 'gabriela@atelierweb.com.br',    'Starter',    'Cancelado',  129.00, -14, False);
    AddRow(1008, 'Henrique Duarte Pinto',  'henrique@fintechbr.com.br',     'Enterprise', 'Pendente',  2150.00,   1, True);
    AddRow(1009, 'Isabela Carvalho Dias',  'isabela@pulsecloud.io',         'Pro',        'Pago',       640.00,  15, True);
    AddRow(1010, 'Joao Pedro Ribeiro',     'joao.pedro@delphihub.dev',      'Enterprise', 'Pago',      2980.00,  25, True);
    AddRow(1011, 'Karina Teixeira Gomes',  'karina@medicareplus.com.br',    'Pro',        'Atrasado',   520.00,  -9, False);
    AddRow(1012, 'Lucas Nogueira Barros',  'lucas@agrosystem.com.br',       'Starter',    'Pago',       189.90,  11, True);
    AddRow(1013, 'Mariana Castro Vieira',  'mariana@studioforma.com.br',    'Pro',        'Pendente',   490.00,   4, True);
    AddRow(1014, 'Nicolas Azevedo Freitas','nicolas@quantumpay.com.br',     'Enterprise', 'Pago',      3490.00,  30, True);
    AddRow(1015, 'Olivia Moura Cardoso',   'olivia@horizontebank.com.br',   'Starter',    'Cancelado',  149.90, -21, False);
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
    AddCol('Codigo',     '#',          70,  taCenter);
    AddCol('Cliente',    'Cliente',    200, taLeftJustify);
    AddCol('Email',      'E-mail',     220, taLeftJustify);
    AddCol('Plano',      'Plano',      115, taCenter);
    AddCol('Status',     'Status',     125, taCenter);
    AddCol('Valor',      'Valor',      120, taRightJustify);
    AddCol('Vencimento', 'Vencimento', 110, taCenter);
    AddCol('Ativo',      'Ativo',       75, taCenter);
  finally
    FGrid.Columns.EndUpdate;
  end;
end;

procedure TFormDemo.ApplyFormTheme(ADark: Boolean);
begin
  if ADark then
  begin
    Color := cFormDarkBg;
    pnlHeader.Color := cFormDarkCard;
    pnlToolbar.Color := cFormDarkBg;
    pnlGridHost.Color := cFormDarkBg;
    pnlFooter.Color := cFormDarkCard;

    lblTitle.Font.Color := cFormDarkText;
    lblSubtitle.Font.Color := cFormDarkMuted;
    lblSearch.Font.Color := cFormDarkText;
    lblStatus.Font.Color := cFormDarkMuted;
    lblSortInfo.Font.Color := cFormDarkMuted;

    chkZebra.Font.Color := cFormDarkText;
    chkVertLines.Font.Color := cFormDarkText;
    chkHover.Font.Color := cFormDarkText;
    chkActiveBar.Font.Color := cFormDarkText;

    edtSearch.Color := cFormDarkCard;
    edtSearch.Font.Color := cFormDarkText;

    btnToggleTheme.Caption := 'Tema Claro';
    FGrid.Theme := gtDark;
  end
  else
  begin
    Color := cFormLightBg;
    pnlHeader.Color := cFormLightCard;
    pnlToolbar.Color := cFormLightBg;
    pnlGridHost.Color := cFormLightBg;
    pnlFooter.Color := cFormLightCard;

    lblTitle.Font.Color := cFormLightText;
    lblSubtitle.Font.Color := cFormLightMuted;
    lblSearch.Font.Color := cFormLightText;
    lblStatus.Font.Color := cFormLightMuted;
    lblSortInfo.Font.Color := cFormLightMuted;

    chkZebra.Font.Color := cFormLightText;
    chkVertLines.Font.Color := cFormLightText;
    chkHover.Font.Color := cFormLightText;
    chkActiveBar.Font.Color := cFormLightText;

    edtSearch.Color := cFormLightCard;
    edtSearch.Font.Color := cFormLightText;

    btnToggleTheme.Caption := 'Tema Escuro';
    FGrid.Theme := gtLight;
  end;

  FGrid.Invalidate;
end;

procedure TFormDemo.UpdateFooterStatus;
var
  DirText: string;
begin
  if FDataSet.IsEmpty then
    lblStatus.Caption := '0 registros exibidos (Empty State ativo)'
  else
    lblStatus.Caption := Format('Exibindo %d registros  |  Selecionado: #%d - %s',
      [FDataSet.RecordCount,
       FDataSet.FieldByName('Codigo').AsInteger,
       FDataSet.FieldByName('Cliente').AsString]);

  if FGrid.SortField <> '' then
  begin
    if FGrid.SortAscending then
      DirText := 'Crescente'
    else
      DirText := 'Decrescente';
    lblSortInfo.Caption := Format('Ordenacao: %s (%s)', [FGrid.SortField, DirText]);
  end
  else
    lblSortInfo.Caption := 'Ordenacao: Padrao';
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

procedure TFormDemo.edtSearchChange(Sender: TObject);
begin
  FSearchTerm := AnsiLowerCase(Trim(edtSearch.Text));
  FDataSet.Filtered := False;
  FDataSet.Filtered := FSearchTerm <> '';
  UpdateFooterStatus;
  FGrid.Invalidate;
end;

procedure TFormDemo.btnClearSearchClick(Sender: TObject);
begin
  edtSearch.Text := '';
  edtSearch.SetFocus;
end;

procedure TFormDemo.btnToggleThemeClick(Sender: TObject);
begin
  ApplyFormTheme(FGrid.Theme <> gtDark);
end;

procedure TFormDemo.chkZebraClick(Sender: TObject);
begin
  FGrid.ZebraStriping := chkZebra.Checked;
end;

procedure TFormDemo.chkVertLinesClick(Sender: TObject);
begin
  FGrid.ShowVerticalLines := chkVertLines.Checked;
end;

procedure TFormDemo.chkHoverClick(Sender: TObject);
begin
  FGrid.HoverRowEnabled := chkHover.Checked;
end;

procedure TFormDemo.chkActiveBarClick(Sender: TObject);
begin
  FGrid.ShowActiveBar := chkActiveBar.Checked;
end;

end.
