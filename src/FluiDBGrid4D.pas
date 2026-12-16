unit FluiDBGrid4D;

interface

uses
  System.SysUtils,
  System.Classes,
  System.Types,
  System.UITypes,
  System.Math,
  Winapi.Windows,
  Winapi.Messages,
  Winapi.GDIPAPI,
  Winapi.GDIPOBJ,
  Vcl.Controls,
  Vcl.Graphics,
  Vcl.Forms,
  Vcl.Grids,
  Vcl.DBGrids,
  Data.DB;

type
  TFluiGridTheme = (gtLight, gtDark, gtCustom);

  TFluiColumnSortEvent = procedure(Sender: TObject; Column: TColumn;
    const FieldName: string; Ascending: Boolean) of object;

  TFluiGetCellBadgeEvent = procedure(Sender: TObject; Column: TColumn;
    Field: TField; var ShowBadge: Boolean; var BadgeText: string;
    var BgColor: TColor; var TextColor: TColor) of object;

  TFluiDBGrid = class(TCustomDBGrid)
  private
    FTheme: TFluiGridTheme;
    FApplyingTheme: Boolean;
    FRounding: Integer;
    FBorderColor: TColor;
    FBorderWidth: Integer;

    FHeaderHeight: Integer;
    FHeaderColor: TColor;
    FHeaderHoverColor: TColor;
    FHeaderFont: TFont;
    FHeaderBottomBorderColor: TColor;

    FSortable: Boolean;
    FSortField: string;
    FSortAscending: Boolean;
    FOnColumnSort: TFluiColumnSortEvent;

    FRowHeight: Integer;
    FCellPaddingX: Integer;
    FShowHorizontalLines: Boolean;
    FShowVerticalLines: Boolean;
    FGridLineColor: TColor;
    FZebraStriping: Boolean;
    FOddRowColor: TColor;
    FEvenRowColor: TColor;

    FHoverRowEnabled: Boolean;
    FHoverRowColor: TColor;
    FHoverRow: Integer;
    FHoverCol: Integer;

    FSelectedRowColor: TColor;
    FSelectedFontColor: TColor;
    FShowActiveBar: Boolean;
    FActiveBarColor: TColor;

    FOnGetCellBadge: TFluiGetCellBadgeEvent;
    FDrawBooleanAsCheckBox: Boolean;
    FEmptyText: string;

    FInCustomPaint: Boolean;
    FSavedDefaultDrawing: Boolean;

    procedure SetTheme(const Value: TFluiGridTheme);
    procedure SetRounding(const Value: Integer);
    procedure SetBorderColor(const Value: TColor);
    procedure SetBorderWidth(const Value: Integer);
    procedure SetHeaderHeight(const Value: Integer);
    procedure SetHeaderColor(const Value: TColor);
    procedure SetHeaderHoverColor(const Value: TColor);
    procedure SetHeaderFont(const Value: TFont);
    procedure SetHeaderBottomBorderColor(const Value: TColor);
    procedure SetSortable(const Value: Boolean);
    procedure SetSortField(const Value: string);
    procedure SetSortAscending(const Value: Boolean);
    procedure SetRowHeight(const Value: Integer);
    procedure SetCellPaddingX(const Value: Integer);
    procedure SetShowHorizontalLines(const Value: Boolean);
    procedure SetShowVerticalLines(const Value: Boolean);
    procedure SetGridLineColor(const Value: TColor);
    procedure SetZebraStriping(const Value: Boolean);
    procedure SetOddRowColor(const Value: TColor);
    procedure SetEvenRowColor(const Value: TColor);
    procedure SetHoverRowEnabled(const Value: Boolean);
    procedure SetHoverRowColor(const Value: TColor);
    procedure SetSelectedRowColor(const Value: TColor);
    procedure SetSelectedFontColor(const Value: TColor);
    procedure SetShowActiveBar(const Value: Boolean);
    procedure SetActiveBarColor(const Value: TColor);
    procedure SetDrawBooleanAsCheckBox(const Value: Boolean);
    procedure SetEmptyText(const Value: string);

    procedure HeaderFontChanged(Sender: TObject);
    procedure MarkCustomTheme;
    procedure ApplyThemeColors(ATheme: TFluiGridTheme);
    procedure ApplyRowMetrics;
    function IsDataEmpty: Boolean;
    function GetParentBackgroundColor: TColor;
    function GetRowBackgroundColor(ADataRow: Integer; AIsActive, AIsMultiSelected,
      AIsHovered: Boolean): TColor;
    function GetCheckBoxRect(const ACellRect: TRect; AAlignment: TAlignment): TRect;
    function CanToggleBooleanColumn(AColumn: TColumn): Boolean;
    procedure ToggleBooleanField(AField: TField);

    procedure DrawHeaderCell(ACol, ARow: Integer; const ARect: TRect;
      AColumn: TColumn; AState: TGridDrawState);
    procedure DrawIndicatorCell(ARow: Integer; const ARect: TRect);
    procedure DrawSortChevron(const ARect: TRect; AAscending: Boolean);
    procedure DrawBadgePill(const ACellRect: TRect; const ABadgeText: string;
      ABgColor, ATextColor: TColor; AAlignment: TAlignment);
    procedure DrawBooleanCheckBox(const ACellRect: TRect; AField: TField;
      AAlignment: TAlignment);
    procedure DrawEmptyState(const ABodyRect: TRect);
    procedure DrawOuterRoundedBorder;

    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure WMSetCursor(var Msg: TWMSetCursor); message WM_SETCURSOR;
    procedure WMSize(var Message: TWMSize); message WM_SIZE;
  protected
    procedure CreateWnd; override;
    procedure Loaded; override;
    procedure LayoutChanged; override;
    procedure LinkActive(Value: Boolean); override;
    procedure Scroll(Distance: Integer); override;
    procedure TopLeftChanged; override;
    procedure Paint; override;
    procedure DrawCell(ACol, ARow: Longint; ARect: TRect;
      AState: TGridDrawState); override;
    procedure DrawCellBackground(const ARect: TRect; AColor: TColor;
      AState: TGridDrawState; ACol, ARow: Integer); override;
    procedure DrawCellHighlight(const ARect: TRect;
      AState: TGridDrawState; ACol, ARow: Integer); override;
    function CanEditShow: Boolean; override;
    procedure TitleClick(Column: TColumn); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Canvas;
    property SelectedRows;
  published
    // FLUI Theme & Outer Frame
    property Theme: TFluiGridTheme read FTheme write SetTheme default gtLight;
    property Rounding: Integer read FRounding write SetRounding default 8;
    property BorderColor: TColor read FBorderColor write SetBorderColor default $00E7E4E4;
    property BorderWidth: Integer read FBorderWidth write SetBorderWidth default 1;

    // FLUI Modern Header
    property HeaderHeight: Integer read FHeaderHeight write SetHeaderHeight default 42;
    property HeaderColor: TColor read FHeaderColor write SetHeaderColor default $00FAFAFA;
    property HeaderHoverColor: TColor read FHeaderHoverColor write SetHeaderHoverColor default $00F5F4F4;
    property HeaderFont: TFont read FHeaderFont write SetHeaderFont;
    property HeaderBottomBorderColor: TColor read FHeaderBottomBorderColor
      write SetHeaderBottomBorderColor default $00E7E4E4;

    // FLUI Sorting
    property Sortable: Boolean read FSortable write SetSortable default True;
    property SortField: string read FSortField write SetSortField;
    property SortAscending: Boolean read FSortAscending write SetSortAscending default True;
    property OnColumnSort: TFluiColumnSortEvent read FOnColumnSort write FOnColumnSort;

    // FLUI Modern Rows & Lines
    property RowHeight: Integer read FRowHeight write SetRowHeight default 40;
    property CellPaddingX: Integer read FCellPaddingX write SetCellPaddingX default 12;
    property ShowHorizontalLines: Boolean read FShowHorizontalLines
      write SetShowHorizontalLines default True;
    property ShowVerticalLines: Boolean read FShowVerticalLines
      write SetShowVerticalLines default False;
    property GridLineColor: TColor read FGridLineColor write SetGridLineColor default $00E7E4E4;
    property ZebraStriping: Boolean read FZebraStriping write SetZebraStriping default False;
    property OddRowColor: TColor read FOddRowColor write SetOddRowColor default $00FAFAFA;
    property EvenRowColor: TColor read FEvenRowColor write SetEvenRowColor default clWhite;

    // FLUI Hover & Selection
    property HoverRowEnabled: Boolean read FHoverRowEnabled write SetHoverRowEnabled default True;
    property HoverRowColor: TColor read FHoverRowColor write SetHoverRowColor default $00F5F4F4;
    property SelectedRowColor: TColor read FSelectedRowColor write SetSelectedRowColor default $00FFF6EF;
    property SelectedFontColor: TColor read FSelectedFontColor write SetSelectedFontColor default $001B1818;
    property ShowActiveBar: Boolean read FShowActiveBar write SetShowActiveBar default True;
    property ActiveBarColor: TColor read FActiveBarColor write SetActiveBarColor default $00EB6325;

    // FLUI Badges, Checkboxes & Empty State
    property OnGetCellBadge: TFluiGetCellBadgeEvent read FOnGetCellBadge write FOnGetCellBadge;
    property DrawBooleanAsCheckBox: Boolean read FDrawBooleanAsCheckBox
      write SetDrawBooleanAsCheckBox default True;
    property EmptyText: string read FEmptyText write SetEmptyText;

    // Standard TDBGrid published properties
    property Align;
    property Anchors;
    property BiDiMode;
    property BorderStyle default bsNone;
    property Color default clWhite;
    property Columns stored False;
    property Constraints;
    property Ctl3D default False;
    property DataSource;
    property DefaultDrawing;
    property DragCursor;
    property DragKind;
    property DragMode;
    property DrawingStyle;
    property Enabled;
    property FixedColor;
    property Font;
    property ImeMode;
    property ImeName;
    property Options;
    property ParentBiDiMode;
    property ParentColor default False;
    property ParentCtl3D default False;
    property ParentFont default False;
    property ParentShowHint;
    property PopupMenu;
    property ReadOnly;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property TitleFont;
    property Touch;
    property Visible;
    property StyleElements;

    // Standard TDBGrid published events
    property OnCellClick;
    property OnColEnter;
    property OnColExit;
    property OnColumnMoved;
    property OnDrawDataCell;
    property OnDrawColumnCell;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEditButtonClick;
    property OnEndDock;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnGesture;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseActivate;
    property OnMouseDown;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnMouseMove;
    property OnMouseUp;
    property OnMouseWheel;
    property OnMouseWheelDown;
    property OnMouseWheelUp;
    property OnStartDock;
    property OnStartDrag;
    property OnTitleClick;
  end;

procedure Register;

implementation

const
  // Light Theme (Zinc + Blue, BGR format $00BBGGRR)
  cLightSurface       = clWhite;     // #FFFFFF
  cLightText          = $001B1818;   // Zinc-900 (#18181B)
  cLightBorder        = $00E7E4E4;   // Zinc-200 (#E4E4E7)
  cLightHeaderBg      = $00FAFAFA;   // Zinc-50  (#FAFAFA)
  cLightHeaderHover   = $00F5F4F4;   // Zinc-100 (#F4F4F5)
  cLightHeaderText    = $007A7171;   // Zinc-500 (#71717A)
  cLightGridLine      = $00E7E4E4;   // Zinc-200 (#E4E4E7)
  cLightOddRow        = $00FAFAFA;   // Zinc-50  (#FAFAFA)
  cLightEvenRow       = clWhite;     // #FFFFFF
  cLightHoverRow      = $00F5F4F4;   // Zinc-100 (#F4F4F5)
  cLightSelectedRow   = $00FFF6EF;   // Blue-50  (#EFF6FF)
  cLightSelectedText  = $001B1818;   // Zinc-900 (#18181B)
  cLightActiveBar     = $00EB6325;   // Blue-600 (#2563EB)
  cLightCheckBorder   = $00D8D4D4;   // Zinc-300 (#D4D4D8)

  // Dark Theme (Zinc Dark + Blue-500, BGR format $00BBGGRR)
  cDarkSurface        = $001B1818;   // Zinc-900 (#18181B)
  cDarkText           = $00F5F4F4;   // Zinc-100 (#F4F4F5)
  cDarkBorder         = $00463F3F;   // Zinc-700 (#3F3F46)
  cDarkHeaderBg       = $002A2727;   // Zinc-800 (#27272A)
  cDarkHeaderHover    = $00383434;   // Zinc-750 (#343438)
  cDarkHeaderText     = $00AAA1A1;   // Zinc-400 (#A1A1AA)
  cDarkGridLine       = $002A2727;   // Zinc-800 (#27272A)
  cDarkOddRow         = $00221E1E;   // #1E1E22
  cDarkEvenRow        = $001B1818;   // Zinc-900 (#18181B)
  cDarkHoverRow       = $002A2727;   // Zinc-800 (#27272A)
  cDarkSelectedRow    = $003B291E;   // Slate-800 (#1E293B)
  cDarkSelectedText   = clWhite;     // #FFFFFF
  cDarkActiveBar      = $00F6823B;   // Blue-500 (#3B82F6)
  cDarkCheckBorder    = $005A5252;   // Zinc-600 (#52525B)

  cDefaultEmptyText   = 'Nenhum registro encontrado';
  cActiveBarWidth     = 3;
  cCheckBoxSize       = 18;

type
  TWinControlAccess = class(TWinControl);

procedure Register;
begin
  RegisterComponents('FLUI', [TFluiDBGrid]);
end;

function ColorToGPColor(AColor: TColor; AAlpha: Byte = 255): TGPColor;
var
  RGBVal: LongInt;
begin
  RGBVal := ColorToRGB(AColor);
  Result := MakeColor(AAlpha, GetRValue(RGBVal), GetGValue(RGBVal), GetBValue(RGBVal));
end;

function CreateRoundedRectPath(X, Y, W, H, Radius: Single): TGPGraphicsPath;
var
  D: Single;
  R: Single;
begin
  Result := TGPGraphicsPath.Create;
  if (W <= 0) or (H <= 0) then
    Exit;

  R := Radius;
  if R < 0 then
    R := 0;
  if R > W / 2 then
    R := W / 2;
  if R > H / 2 then
    R := H / 2;

  if R < 0.5 then
  begin
    Result.AddRectangle(MakeRect(X, Y, W, H));
    Exit;
  end;

  D := R * 2;
  Result.AddArc(X, Y, D, D, 180, 90);
  Result.AddArc(X + W - D, Y, D, D, 270, 90);
  Result.AddArc(X + W - D, Y + H - D, D, D, 0, 90);
  Result.AddArc(X, Y + H - D, D, D, 90, 90);
  Result.CloseFigure;
end;

function AlignmentToDrawTextFlag(AAlignment: TAlignment): UINT;
begin
  case AAlignment of
    taRightJustify: Result := DT_RIGHT;
    taCenter:       Result := DT_CENTER;
  else
    Result := DT_LEFT;
  end;
end;

{ TFluiDBGrid }

constructor TFluiDBGrid.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);

  FHoverRow := -1;
  FHoverCol := -1;
  FInCustomPaint := False;
  FSavedDefaultDrawing := True;
  FApplyingTheme := False;

  // Modern flat borderless base
  BorderStyle := bsNone;
  Ctl3D := False;
  ParentCtl3D := False;
  ParentColor := False;
  ParentFont := False;
  DoubleBuffered := True;
  DrawingStyle := gdsGradient;

  // Clean modern options (no Win95 indicator or default system gray lines)
  Options := [dgEditing, dgTitles, dgColumnResize, dgTabs,
    dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack];

  // Typography
  Font.Name := 'Google Sans';
  Font.Size := 9;
  Font.Style := [];

  FHeaderFont := TFont.Create;
  FHeaderFont.Name := 'Google Sans';
  FHeaderFont.Size := 9;
  FHeaderFont.Style := [fsBold];
  FHeaderFont.OnChange := HeaderFontChanged;

  // Structural defaults
  FRounding := 8;
  FBorderWidth := 1;
  FHeaderHeight := 42;
  FSortable := True;
  FSortField := '';
  FSortAscending := True;
  FRowHeight := 40;
  FCellPaddingX := 12;
  FShowHorizontalLines := True;
  FShowVerticalLines := False;
  FZebraStriping := False;
  FHoverRowEnabled := True;
  FShowActiveBar := True;
  FDrawBooleanAsCheckBox := True;
  FEmptyText := cDefaultEmptyText;

  // Apply Light theme palette
  FTheme := gtLight;
  ApplyThemeColors(gtLight);

  ApplyRowMetrics;
end;

destructor TFluiDBGrid.Destroy;
begin
  FHeaderFont.Free;
  inherited Destroy;
end;

procedure TFluiDBGrid.ApplyThemeColors(ATheme: TFluiGridTheme);
begin
  if ATheme = gtCustom then
    Exit;

  FApplyingTheme := True;
  try
    if ATheme = gtDark then
    begin
      Color := cDarkSurface;
      FixedColor := cDarkHeaderBg;
      Font.Color := cDarkText;
      FBorderColor := cDarkBorder;
      FHeaderColor := cDarkHeaderBg;
      FHeaderHoverColor := cDarkHeaderHover;
      FHeaderFont.Color := cDarkHeaderText;
      FHeaderBottomBorderColor := cDarkBorder;
      FGridLineColor := cDarkGridLine;
      FOddRowColor := cDarkOddRow;
      FEvenRowColor := cDarkEvenRow;
      FHoverRowColor := cDarkHoverRow;
      FSelectedRowColor := cDarkSelectedRow;
      FSelectedFontColor := cDarkSelectedText;
      FActiveBarColor := cDarkActiveBar;
    end
    else
    begin
      Color := cLightSurface;
      FixedColor := cLightHeaderBg;
      Font.Color := cLightText;
      FBorderColor := cLightBorder;
      FHeaderColor := cLightHeaderBg;
      FHeaderHoverColor := cLightHeaderHover;
      FHeaderFont.Color := cLightHeaderText;
      FHeaderBottomBorderColor := cLightBorder;
      FGridLineColor := cLightGridLine;
      FOddRowColor := cLightOddRow;
      FEvenRowColor := cLightEvenRow;
      FHoverRowColor := cLightHoverRow;
      FSelectedRowColor := cLightSelectedRow;
      FSelectedFontColor := cLightSelectedText;
      FActiveBarColor := cLightActiveBar;
    end;
    TitleFont.Assign(FHeaderFont);
  finally
    FApplyingTheme := False;
  end;
  Invalidate;
end;

procedure TFluiDBGrid.MarkCustomTheme;
begin
  if (not FApplyingTheme) and (not (csLoading in ComponentState)) then
    FTheme := gtCustom;
end;

procedure TFluiDBGrid.ApplyRowMetrics;
var
  VisRows: Integer;
begin
  if csDestroying in ComponentState then
    Exit;

  DoubleBuffered := True;

  if DefaultRowHeight <> FRowHeight then
    DefaultRowHeight := FRowHeight;

  if (dgTitles in Options) and (RowCount > 0) then
  begin
    if RowHeights[0] <> FHeaderHeight then
      RowHeights[0] := FHeaderHeight;
  end;

  if HandleAllocated and Assigned(DataLink) and DataLink.Active and
     Assigned(DataLink.DataSet) and (not DataLink.DataSet.IsEmpty) then
  begin
    VisRows := VisibleRowCount;
    if VisRows < 1 then
      VisRows := 1;
    if DataLink.BufferCount <> VisRows then
      DataLink.BufferCount := VisRows;
    UpdateScrollBar;
  end;
end;

procedure TFluiDBGrid.CreateWnd;
begin
  inherited CreateWnd;
  ApplyRowMetrics;
end;

procedure TFluiDBGrid.Loaded;
begin
  inherited Loaded;
  if FTheme <> gtCustom then
    ApplyThemeColors(FTheme);
  ApplyRowMetrics;
end;

procedure TFluiDBGrid.LayoutChanged;
begin
  inherited LayoutChanged;
  ApplyRowMetrics;
end;

procedure TFluiDBGrid.LinkActive(Value: Boolean);
begin
  FHoverRow := -1;
  FHoverCol := -1;
  inherited LinkActive(Value);
  ApplyRowMetrics;
  Invalidate;
end;

procedure TFluiDBGrid.Scroll(Distance: Integer);
var
  OldRow: Integer;
begin
  OldRow := Row;
  if Distance <> 0 then
    FHoverRow := -1;
  inherited Scroll(Distance);
  if HandleAllocated then
  begin
    if Distance <> 0 then
      Invalidate
    else if Row <> OldRow then
    begin
      InvalidateRow(OldRow);
      InvalidateRow(Row);
    end;
  end;
end;

procedure TFluiDBGrid.TopLeftChanged;
begin
  inherited TopLeftChanged;
  if HandleAllocated then
    Invalidate;
end;

procedure TFluiDBGrid.HeaderFontChanged(Sender: TObject);
begin
  if not FApplyingTheme then
    MarkCustomTheme;
  TitleFont.Assign(FHeaderFont);
  InvalidateTitles;
end;

function TFluiDBGrid.IsDataEmpty: Boolean;
begin
  Result := (DataSource = nil) or
            (DataSource.DataSet = nil) or
            (not DataSource.DataSet.Active) or
            DataSource.DataSet.IsEmpty;
end;

function TFluiDBGrid.GetParentBackgroundColor: TColor;
begin
  if Assigned(Parent) then
    Result := TWinControlAccess(Parent).Color
  else
    Result := clBtnFace;
end;

function TFluiDBGrid.GetRowBackgroundColor(ADataRow: Integer;
  AIsActive, AIsMultiSelected, AIsHovered: Boolean): TColor;
var
  LogicalIndex: Integer;
begin
  if AIsActive or AIsMultiSelected then
  begin
    Result := FSelectedRowColor;
    Exit;
  end;

  if AIsHovered then
  begin
    Result := FHoverRowColor;
    Exit;
  end;

  if FZebraStriping then
  begin
    LogicalIndex := ADataRow;
    if Assigned(DataLink) and DataLink.Active and Assigned(DataLink.DataSet) and
       DataLink.DataSet.IsSequenced and (DataLink.DataSet.RecNo > 0) then
      LogicalIndex := Abs(DataLink.DataSet.RecNo - 1 - DataLink.ActiveRecord + ADataRow);

    if (LogicalIndex mod 2) = 1 then
      Result := FOddRowColor
    else
      Result := FEvenRowColor;
  end
  else
    Result := FEvenRowColor;
end;

function TFluiDBGrid.GetCheckBoxRect(const ACellRect: TRect;
  AAlignment: TAlignment): TRect;
var
  BoxX, BoxY: Integer;
begin
  BoxY := ACellRect.Top + (ACellRect.Height - cCheckBoxSize) div 2;
  case AAlignment of
    taRightJustify:
      BoxX := ACellRect.Right - FCellPaddingX - cCheckBoxSize;
    taCenter:
      BoxX := ACellRect.Left + (ACellRect.Width - cCheckBoxSize) div 2;
  else
    BoxX := ACellRect.Left + FCellPaddingX;
  end;

  if BoxX < ACellRect.Left + 2 then
    BoxX := ACellRect.Left + 2;

  Result := Rect(BoxX, BoxY, BoxX + cCheckBoxSize, BoxY + cCheckBoxSize);
end;

function TFluiDBGrid.CanToggleBooleanColumn(AColumn: TColumn): Boolean;
begin
  Result := FDrawBooleanAsCheckBox and
            (not ReadOnly) and
            Assigned(AColumn) and
            (not AColumn.ReadOnly) and
            Assigned(AColumn.Field) and
            (AColumn.Field.DataType = ftBoolean) and
            (not AColumn.Field.ReadOnly) and
            AColumn.Field.CanModify and
            Assigned(DataLink) and
            DataLink.Active and
            Assigned(DataLink.DataSet) and
            DataLink.DataSet.CanModify and
            (not DataLink.DataSet.IsEmpty);
end;

procedure TFluiDBGrid.ToggleBooleanField(AField: TField);
var
  DS: TDataSet;
  WasBrowse: Boolean;
begin
  if (AField = nil) or (AField.DataSet = nil) then
    Exit;

  DS := AField.DataSet;
  if (not DS.Active) or (not DS.CanModify) or AField.ReadOnly then
    Exit;

  WasBrowse := DS.State = dsBrowse;
  if WasBrowse then
    DS.Edit;

  if DS.State in [dsEdit, dsInsert] then
  begin
    if AField.IsNull then
      AField.AsBoolean := True
    else
      AField.AsBoolean := not AField.AsBoolean;

    if WasBrowse then
      DS.Post;
  end;
  InvalidateRow(Row);
end;

function TFluiDBGrid.CanEditShow: Boolean;
begin
  if FDrawBooleanAsCheckBox and Assigned(SelectedField) and
     (SelectedField.DataType = ftBoolean) then
  begin
    Result := False;
    Exit;
  end;
  Result := inherited CanEditShow;
end;

procedure TFluiDBGrid.DrawCellBackground(const ARect: TRect; AColor: TColor;
  AState: TGridDrawState; ACol, ARow: Integer);
begin
  // Intentionally suppressed: DrawCell performs complete modern flat painting
  if not FInCustomPaint then
  begin
    Canvas.Brush.Style := bsSolid;
    Canvas.Brush.Color := Color;
    Canvas.FillRect(ARect);
  end;
end;

procedure TFluiDBGrid.DrawCellHighlight(const ARect: TRect;
  AState: TGridDrawState; ACol, ARow: Integer);
begin
  // Intentionally suppressed: DrawCell handles modern selection & active bar
end;

procedure TFluiDBGrid.DrawSortChevron(const ARect: TRect; AAscending: Boolean);
var
  Graphics: TGPGraphics;
  Pen: TGPPen;
  CX, CY: Single;
  Pts: array[0..2] of TGPPointF;
begin
  Graphics := TGPGraphics.Create(Canvas.Handle);
  try
    Graphics.SetSmoothingMode(SmoothingModeAntiAlias);
    Pen := TGPPen.Create(ColorToGPColor(FActiveBarColor), 1.6);
    try
      Pen.SetStartCap(LineCapRound);
      Pen.SetEndCap(LineCapRound);
      Pen.SetLineJoin(LineJoinRound);

      CX := ARect.Right - FCellPaddingX - 5.0;
      CY := ARect.Top + ARect.Height / 2.0;

      if AAscending then
      begin
        Pts[0].X := CX - 4.0;
        Pts[0].Y := CY + 2.0;
        Pts[1].X := CX;
        Pts[1].Y := CY - 2.0;
        Pts[2].X := CX + 4.0;
        Pts[2].Y := CY + 2.0;
      end
      else
      begin
        Pts[0].X := CX - 4.0;
        Pts[0].Y := CY - 2.0;
        Pts[1].X := CX;
        Pts[1].Y := CY + 2.0;
        Pts[2].X := CX + 4.0;
        Pts[2].Y := CY - 2.0;
      end;

      Graphics.DrawLines(Pen, PGPPointF(@Pts[0]), 3);
    finally
      Pen.Free;
    end;
  finally
    Graphics.Free;
  end;
end;

procedure TFluiDBGrid.DrawHeaderCell(ACol, ARow: Integer; const ARect: TRect;
  AColumn: TColumn; AState: TGridDrawState);
var
  LRect: TRect;
  TextRect: TRect;
  BgColor: TColor;
  IsHovered: Boolean;
  IsSorted: Boolean;
  CaptionText: string;
  Flags: UINT;
  AlignVal: TAlignment;
begin
  LRect := ARect;
  if gdPressed in AState then
    OffsetRect(LRect, -1, -1);

  IsHovered := (not (csDesigning in ComponentState)) and
               FSortable and
               (FHoverRow = 0) and
               (FHoverCol = ACol) and
               Assigned(AColumn) and
               (AColumn.FieldName <> '');

  if IsHovered then
    BgColor := FHeaderHoverColor
  else
    BgColor := FHeaderColor;

  Canvas.Brush.Style := bsSolid;
  Canvas.Brush.Color := BgColor;
  Canvas.FillRect(LRect);

  // Bottom border line of header
  Canvas.Pen.Style := psSolid;
  Canvas.Pen.Width := 1;
  Canvas.Pen.Color := FHeaderBottomBorderColor;
  Canvas.MoveTo(LRect.Left, LRect.Bottom - 1);
  Canvas.LineTo(LRect.Right, LRect.Bottom - 1);

  if FShowVerticalLines then
  begin
    Canvas.Pen.Color := FGridLineColor;
    Canvas.MoveTo(LRect.Right - 1, LRect.Top);
    Canvas.LineTo(LRect.Right - 1, LRect.Bottom - 1);
  end;

  if AColumn = nil then
    Exit;

  IsSorted := FSortable and (FSortField <> '') and
              SameText(FSortField, AColumn.FieldName);

  TextRect := LRect;
  Inc(TextRect.Left, FCellPaddingX);
  Dec(TextRect.Right, FCellPaddingX);
  if IsSorted then
    Dec(TextRect.Right, 18);

  if TextRect.Right > TextRect.Left then
  begin
    CaptionText := AColumn.Title.Caption;
    AlignVal := AColumn.Title.Alignment;
    Canvas.Font.Assign(FHeaderFont);
    Canvas.Brush.Style := bsClear;
    Flags := AlignmentToDrawTextFlag(AlignVal) or DT_SINGLELINE or DT_VCENTER or
             DT_END_ELLIPSIS or DT_NOPREFIX;
    DrawText(Canvas.Handle, PChar(CaptionText), Length(CaptionText), TextRect, Flags);
  end;

  if IsSorted and (LRect.Width > 24) then
    DrawSortChevron(LRect, FSortAscending);
end;

procedure TFluiDBGrid.DrawIndicatorCell(ARow: Integer; const ARect: TRect);
var
  DataRow: Integer;
  IsActive: Boolean;
  IsHovered: Boolean;
  BgColor: TColor;
  BarRect: TRect;
begin
  if ARow < FixedRows then
  begin
    Canvas.Brush.Style := bsSolid;
    Canvas.Brush.Color := FHeaderColor;
    Canvas.FillRect(ARect);
    Canvas.Pen.Style := psSolid;
    Canvas.Pen.Width := 1;
    Canvas.Pen.Color := FHeaderBottomBorderColor;
    Canvas.MoveTo(ARect.Left, ARect.Bottom - 1);
    Canvas.LineTo(ARect.Right, ARect.Bottom - 1);
    Exit;
  end;

  DataRow := ARow - FixedRows;
  IsActive := Assigned(DataLink) and DataLink.Active and
              (not IsDataEmpty) and (DataRow = DataLink.ActiveRecord);
  IsHovered := FHoverRowEnabled and (not (csDesigning in ComponentState)) and
               (ARow = FHoverRow) and (not IsActive);
  BgColor := GetRowBackgroundColor(DataRow, IsActive, False, IsHovered);

  Canvas.Brush.Style := bsSolid;
  Canvas.Brush.Color := BgColor;
  Canvas.FillRect(ARect);

  if IsActive and FShowActiveBar then
  begin
    BarRect := Rect(ARect.Left, ARect.Top, ARect.Left + cActiveBarWidth, ARect.Bottom);
    Canvas.Brush.Color := FActiveBarColor;
    Canvas.FillRect(BarRect);
  end;

  if FShowHorizontalLines then
  begin
    Canvas.Pen.Style := psSolid;
    Canvas.Pen.Width := 1;
    Canvas.Pen.Color := FGridLineColor;
    Canvas.MoveTo(ARect.Left, ARect.Bottom - 1);
    Canvas.LineTo(ARect.Right, ARect.Bottom - 1);
  end;
end;

procedure TFluiDBGrid.DrawBadgePill(const ACellRect: TRect;
  const ABadgeText: string; ABgColor, ATextColor: TColor;
  AAlignment: TAlignment);
var
  Graphics: TGPGraphics;
  Path: TGPGraphicsPath;
  Brush: TGPSolidBrush;
  TextSize: TSize;
  PillW, PillH: Integer;
  PillX, PillY: Integer;
  MaxW: Integer;
  PillRect: TRect;
  TextRect: TRect;
  Flags: UINT;
begin
  Canvas.Font.Assign(Self.Font);
  Canvas.Font.Size := Max(7, Self.Font.Size - 1);
  Canvas.Font.Style := [fsBold];
  Canvas.Font.Color := ATextColor;

  TextSize := Canvas.TextExtent(ABadgeText);
  PillH := Min(Max(22, TextSize.cy + 8), Max(16, ACellRect.Height - 8));
  MaxW := Max(24, ACellRect.Width - (FCellPaddingX * 2));
  PillW := Min(TextSize.cx + 20, MaxW);

  PillY := ACellRect.Top + (ACellRect.Height - PillH) div 2;
  case AAlignment of
    taRightJustify:
      PillX := ACellRect.Right - FCellPaddingX - PillW;
    taCenter:
      PillX := ACellRect.Left + (ACellRect.Width - PillW) div 2;
  else
    PillX := ACellRect.Left + FCellPaddingX;
  end;

  if PillX < ACellRect.Left + 4 then
    PillX := ACellRect.Left + 4;

  PillRect := Rect(PillX, PillY, PillX + PillW, PillY + PillH);

  Graphics := TGPGraphics.Create(Canvas.Handle);
  try
    Graphics.SetSmoothingMode(SmoothingModeAntiAlias);
    Path := CreateRoundedRectPath(PillRect.Left, PillRect.Top,
      PillRect.Width - 1, PillRect.Height - 1, PillH / 2.0);
    try
      Brush := TGPSolidBrush.Create(ColorToGPColor(ABgColor));
      try
        Graphics.FillPath(Brush, Path);
      finally
        Brush.Free;
      end;
    finally
      Path.Free;
    end;
  finally
    Graphics.Free;
  end;

  TextRect := PillRect;
  InflateRect(TextRect, -6, 0);
  Canvas.Brush.Style := bsClear;
  Flags := DT_CENTER or DT_SINGLELINE or DT_VCENTER or DT_END_ELLIPSIS or DT_NOPREFIX;
  DrawText(Canvas.Handle, PChar(ABadgeText), Length(ABadgeText), TextRect, Flags);
end;

procedure TFluiDBGrid.DrawBooleanCheckBox(const ACellRect: TRect;
  AField: TField; AAlignment: TAlignment);
var
  BoxRect: TRect;
  Graphics: TGPGraphics;
  Path: TGPGraphicsPath;
  Brush: TGPSolidBrush;
  Pen: TGPPen;
  IsChecked: Boolean;
  IsNullVal: Boolean;
  UncheckedBg: TColor;
  UncheckedBorder: TColor;
  Pts: array[0..2] of TGPPointF;
begin
  BoxRect := GetCheckBoxRect(ACellRect, AAlignment);
  IsNullVal := (AField = nil) or AField.IsNull;
  IsChecked := (not IsNullVal) and AField.AsBoolean;

  if FTheme = gtDark then
  begin
    UncheckedBg := cDarkSurface;
    UncheckedBorder := cDarkCheckBorder;
  end
  else
  begin
    UncheckedBg := clWhite;
    UncheckedBorder := cLightCheckBorder;
  end;

  Graphics := TGPGraphics.Create(Canvas.Handle);
  try
    Graphics.SetSmoothingMode(SmoothingModeAntiAlias);
    Path := CreateRoundedRectPath(BoxRect.Left + 0.5, BoxRect.Top + 0.5,
      BoxRect.Width - 1.0, BoxRect.Height - 1.0, 4.5);
    try
      if IsChecked then
      begin
        Brush := TGPSolidBrush.Create(ColorToGPColor(FActiveBarColor));
        try
          Graphics.FillPath(Brush, Path);
        finally
          Brush.Free;
        end;

        Pen := TGPPen.Create(ColorToGPColor(clWhite), 2.0);
        try
          Pen.SetStartCap(LineCapRound);
          Pen.SetEndCap(LineCapRound);
          Pen.SetLineJoin(LineJoinRound);

          Pts[0].X := BoxRect.Left + 4.5;
          Pts[0].Y := BoxRect.Top + 9.2;
          Pts[1].X := BoxRect.Left + 7.6;
          Pts[1].Y := BoxRect.Top + 12.4;
          Pts[2].X := BoxRect.Left + 13.5;
          Pts[2].Y := BoxRect.Top + 5.8;
          Graphics.DrawLines(Pen, PGPPointF(@Pts[0]), 3);
        finally
          Pen.Free;
        end;
      end
      else
      begin
        Brush := TGPSolidBrush.Create(ColorToGPColor(UncheckedBg));
        try
          Graphics.FillPath(Brush, Path);
        finally
          Brush.Free;
        end;

        Pen := TGPPen.Create(ColorToGPColor(UncheckedBorder), 1.4);
        try
          Graphics.DrawPath(Pen, Path);
        finally
          Pen.Free;
        end;

        if IsNullVal then
        begin
          Pen := TGPPen.Create(ColorToGPColor(UncheckedBorder), 1.8);
          try
            Pen.SetStartCap(LineCapRound);
            Pen.SetEndCap(LineCapRound);
            Graphics.DrawLine(Pen,
              BoxRect.Left + 5.0, BoxRect.Top + BoxRect.Height / 2.0,
              BoxRect.Right - 5.0, BoxRect.Top + BoxRect.Height / 2.0);
          finally
            Pen.Free;
          end;
        end;
      end;
    finally
      Path.Free;
    end;
  finally
    Graphics.Free;
  end;
end;

procedure TFluiDBGrid.DrawEmptyState(const ABodyRect: TRect);
var
  Graphics: TGPGraphics;
  Pen: TGPPen;
  Path: TGPGraphicsPath;
  MutedColor: TColor;
  IconCX, IconCY: Single;
  TextRect: TRect;
  Flags: UINT;
begin
  if (ABodyRect.Width <= 0) or (ABodyRect.Height <= 0) then
    Exit;

  Canvas.Brush.Style := bsSolid;
  Canvas.Brush.Color := Color;
  Canvas.FillRect(ABodyRect);

  if FTheme = gtDark then
    MutedColor := cDarkHeaderText
  else
    MutedColor := cLightHeaderText;

  // Subtle vector table icon above empty message when height permits
  if ABodyRect.Height >= 96 then
  begin
    IconCX := ABodyRect.Left + ABodyRect.Width / 2.0;
    IconCY := ABodyRect.Top + ABodyRect.Height / 2.0 - 18.0;

    Graphics := TGPGraphics.Create(Canvas.Handle);
    try
      Graphics.SetSmoothingMode(SmoothingModeAntiAlias);
      Pen := TGPPen.Create(ColorToGPColor(MutedColor, 150), 1.5);
      try
        Path := CreateRoundedRectPath(IconCX - 18.0, IconCY - 13.0, 36.0, 26.0, 4.0);
        try
          Graphics.DrawPath(Pen, Path);
        finally
          Path.Free;
        end;
        Graphics.DrawLine(Pen, IconCX - 18.0, IconCY - 4.0, IconCX + 18.0, IconCY - 4.0);
        Graphics.DrawLine(Pen, IconCX - 6.0, IconCY - 4.0, IconCX - 6.0, IconCY + 13.0);
        Graphics.DrawLine(Pen, IconCX + 6.0, IconCY - 4.0, IconCX + 6.0, IconCY + 13.0);
      finally
        Pen.Free;
      end;
    finally
      Graphics.Free;
    end;

    TextRect := Rect(ABodyRect.Left + 16, Round(IconCY) + 20,
      ABodyRect.Right - 16, Round(IconCY) + 46);
  end
  else
    TextRect := ABodyRect;

  if FEmptyText <> '' then
  begin
    Canvas.Font.Assign(Self.Font);
    Canvas.Font.Color := MutedColor;
    Canvas.Brush.Style := bsClear;
    Flags := DT_CENTER or DT_SINGLELINE or DT_VCENTER or DT_END_ELLIPSIS or DT_NOPREFIX;
    DrawText(Canvas.Handle, PChar(FEmptyText), Length(FEmptyText), TextRect, Flags);
  end;
end;

procedure TFluiDBGrid.DrawOuterRoundedBorder;
var
  Graphics: TGPGraphics;
  InnerPath: TGPGraphicsPath;
  BorderPath: TGPGraphicsPath;
  OuterRegion: TGPRegion;
  CornerBrush: TGPSolidBrush;
  BorderPen: TGPPen;
  Inset: Single;
  W, H: Single;
begin
  if (ClientWidth <= 2) or (ClientHeight <= 2) then
    Exit;

  W := ClientWidth;
  H := ClientHeight;

  Graphics := TGPGraphics.Create(Canvas.Handle);
  try
    Graphics.SetSmoothingMode(SmoothingModeAntiAlias);

    // Mask outer corner pixels with parent background color for genuine rounded corners
    if FRounding > 0 then
    begin
      InnerPath := CreateRoundedRectPath(0, 0, W - 1.0, H - 1.0, FRounding);
      try
        OuterRegion := TGPRegion.Create(MakeRect(0.0, 0.0, W, H));
        try
          OuterRegion.Exclude(InnerPath);
          CornerBrush := TGPSolidBrush.Create(ColorToGPColor(GetParentBackgroundColor));
          try
            Graphics.FillRegion(CornerBrush, OuterRegion);
          finally
            CornerBrush.Free;
          end;
        finally
          OuterRegion.Free;
        end;
      finally
        InnerPath.Free;
      end;
    end;

    if FBorderWidth > 0 then
    begin
      Inset := FBorderWidth / 2.0;
      BorderPath := CreateRoundedRectPath(Inset, Inset,
        W - FBorderWidth - 0.5, H - FBorderWidth - 0.5, FRounding);
      try
        BorderPen := TGPPen.Create(ColorToGPColor(FBorderColor), FBorderWidth);
        try
          Graphics.DrawPath(BorderPen, BorderPath);
        finally
          BorderPen.Free;
        end;
      finally
        BorderPath.Free;
      end;
    end;
  finally
    Graphics.Free;
  end;
end;

procedure TFluiDBGrid.DrawCell(ACol, ARow: Longint; ARect: TRect;
  AState: TGridDrawState);
var
  DataCol: Integer;
  DataRow: Integer;
  DrawColumn: TColumn;
  OldActive: Integer;
  IsActiveRow: Boolean;
  IsMultiSelected: Boolean;
  IsHovered: Boolean;
  BgColor: TColor;
  FieldObj: TField;
  ValueText: string;
  ShowBadge: Boolean;
  BadgeText: string;
  BadgeBg: TColor;
  BadgeFg: TColor;
  TextRect: TRect;
  BarRect: TRect;
  Flags: UINT;
  HasActiveBarInCell: Boolean;
  IndexBookmark: Integer;
begin
  if csLoading in ComponentState then
  begin
    Canvas.Brush.Style := bsSolid;
    Canvas.Brush.Color := Color;
    Canvas.FillRect(ARect);
    Exit;
  end;

  // Indicator column (if dgIndicator enabled)
  if ACol < IndicatorOffset then
  begin
    DrawIndicatorCell(ARow, ARect);
    Exit;
  end;

  DataCol := ACol - IndicatorOffset;
  if (DataCol < 0) or (DataCol >= Columns.Count) then
  begin
    Canvas.Brush.Style := bsSolid;
    if ARow < FixedRows then
      Canvas.Brush.Color := FHeaderColor
    else
      Canvas.Brush.Color := Color;
    Canvas.FillRect(ARect);
    Exit;
  end;

  DrawColumn := Columns[DataCol];
  if not DrawColumn.Showing then
    Exit;

  // Header cell
  if ARow < FixedRows then
  begin
    DrawHeaderCell(ACol, ARow, ARect, DrawColumn, AState);
    Exit;
  end;

  // Empty data: Paint handles EmptyState cleanly below header
  if IsDataEmpty then
  begin
    Canvas.Brush.Style := bsSolid;
    Canvas.Brush.Color := Color;
    Canvas.FillRect(ARect);
    Exit;
  end;

  DataRow := ARow - FixedRows;
  IsActiveRow := Assigned(DataLink) and DataLink.Active and
                 (DataRow = DataLink.ActiveRecord);

  IsMultiSelected := False;
  if (dgMultiSelect in Options) and Assigned(DataLink) and DataLink.Active and
     Assigned(DataLink.DataSet) then
  begin
    OldActive := DataLink.ActiveRecord;
    try
      DataLink.ActiveRecord := DataRow;
      IsMultiSelected := SelectedRows.Find(DataLink.DataSet.Bookmark, IndexBookmark);
    finally
      DataLink.ActiveRecord := OldActive;
    end;
  end;

  IsHovered := FHoverRowEnabled and (not (csDesigning in ComponentState)) and
               (ARow = FHoverRow) and (not IsActiveRow);

  BgColor := GetRowBackgroundColor(DataRow, IsActiveRow, IsMultiSelected, IsHovered);

  // Fill row cell background
  Canvas.Brush.Style := bsSolid;
  Canvas.Brush.Color := BgColor;
  Canvas.FillRect(ARect);

  // Active left accent bar on leftmost visible column (when no indicator column)
  HasActiveBarInCell := IsActiveRow and FShowActiveBar and
                        (not (dgIndicator in Options)) and (ACol = LeftCol);
  if HasActiveBarInCell then
  begin
    BarRect := Rect(ARect.Left, ARect.Top, ARect.Left + cActiveBarWidth, ARect.Bottom);
    Canvas.Brush.Color := FActiveBarColor;
    Canvas.FillRect(BarRect);
  end;

  // Modern flat grid lines
  if FShowHorizontalLines or FShowVerticalLines then
  begin
    Canvas.Pen.Style := psSolid;
    Canvas.Pen.Width := 1;
    Canvas.Pen.Color := FGridLineColor;
    if FShowHorizontalLines then
    begin
      Canvas.MoveTo(ARect.Left, ARect.Bottom - 1);
      Canvas.LineTo(ARect.Right, ARect.Bottom - 1);
    end;
    if FShowVerticalLines then
    begin
      Canvas.MoveTo(ARect.Right - 1, ARect.Top);
      Canvas.LineTo(ARect.Right - 1, ARect.Bottom);
    end;
  end;

  // Bind DataLink buffer to DataRow to read field values
  OldActive := DataLink.ActiveRecord;
  try
    DataLink.ActiveRecord := DataRow;
    FieldObj := DrawColumn.Field;
    if Assigned(FieldObj) then
      ValueText := FieldObj.DisplayText
    else
      ValueText := '';

    if FSavedDefaultDrawing then
    begin
      ShowBadge := False;
      BadgeText := ValueText;
      BadgeBg := FHeaderColor;
      BadgeFg := Font.Color;

      if Assigned(FOnGetCellBadge) then
        FOnGetCellBadge(Self, DrawColumn, FieldObj, ShowBadge, BadgeText, BadgeBg, BadgeFg);

      if ShowBadge then
      begin
        DrawBadgePill(ARect, BadgeText, BadgeBg, BadgeFg, DrawColumn.Alignment);
      end
      else if FDrawBooleanAsCheckBox and Assigned(FieldObj) and
              (FieldObj.DataType = ftBoolean) then
      begin
        DrawBooleanCheckBox(ARect, FieldObj, DrawColumn.Alignment);
      end
      else
      begin
        Canvas.Font.Assign(Self.Font);
        if not Enabled then
          Canvas.Font.Color := clGrayText
        else if IsActiveRow or IsMultiSelected then
          Canvas.Font.Color := FSelectedFontColor
        else
          Canvas.Font.Color := Self.Font.Color;

        TextRect := ARect;
        Inc(TextRect.Left, FCellPaddingX);
        if HasActiveBarInCell then
          Inc(TextRect.Left, cActiveBarWidth);
        Dec(TextRect.Right, FCellPaddingX);

        if TextRect.Right > TextRect.Left then
        begin
          Canvas.Brush.Style := bsClear;
          Flags := AlignmentToDrawTextFlag(DrawColumn.Alignment) or
                   DT_SINGLELINE or DT_VCENTER or DT_END_ELLIPSIS or DT_NOPREFIX;
          DrawText(Canvas.Handle, PChar(ValueText), Length(ValueText), TextRect, Flags);
        end;
      end;
    end;

    // Invoke user custom draw hook
    DrawColumnCell(ARect, DataCol, DrawColumn, AState);
  finally
    DataLink.ActiveRecord := OldActive;
  end;
end;

procedure TFluiDBGrid.Paint;
var
  HeaderH: Integer;
  LastColRect: TRect;
  RightFillRect: TRect;
  BodyRect: TRect;
  LastRowRect: TRect;
  BottomFillRect: TRect;
begin
  FSavedDefaultDrawing := DefaultDrawing;
  FInCustomPaint := True;
  DefaultDrawing := False;
  try
    inherited Paint;
  finally
    DefaultDrawing := FSavedDefaultDrawing;
    FInCustomPaint := False;
  end;

  if (dgTitles in Options) and (RowCount > 0) then
    HeaderH := RowHeights[0]
  else
    HeaderH := 0;

  // Extend header background & bottom divider to full client width
  if HeaderH > 0 then
  begin
    LastColRect := CellRect(ColCount - 1, 0);
    if (LastColRect.Right > 0) and (LastColRect.Right < ClientWidth) then
    begin
      RightFillRect := Rect(LastColRect.Right, 0, ClientWidth, HeaderH);
      Canvas.Brush.Style := bsSolid;
      Canvas.Brush.Color := FHeaderColor;
      Canvas.FillRect(RightFillRect);
    end
    else if LastColRect.Right = 0 then
    begin
      // Column count empty or scrolled; ensure top strip has header background if empty
      if Columns.Count = 0 then
      begin
        RightFillRect := Rect(0, 0, ClientWidth, HeaderH);
        Canvas.Brush.Style := bsSolid;
        Canvas.Brush.Color := FHeaderColor;
        Canvas.FillRect(RightFillRect);
      end;
    end;

    Canvas.Pen.Style := psSolid;
    Canvas.Pen.Width := 1;
    Canvas.Pen.Color := FHeaderBottomBorderColor;
    Canvas.MoveTo(0, HeaderH - 1);
    Canvas.LineTo(ClientWidth, HeaderH - 1);
  end;

  if IsDataEmpty then
  begin
    BodyRect := Rect(0, HeaderH, ClientWidth, ClientHeight);
    DrawEmptyState(BodyRect);
  end
  else
  begin
    // Fill any empty area to the right of last column in body
    LastColRect := CellRect(ColCount - 1, FixedRows);
    if (LastColRect.Right > 0) and (LastColRect.Right < ClientWidth) then
    begin
      RightFillRect := Rect(LastColRect.Right, HeaderH, ClientWidth, ClientHeight);
      Canvas.Brush.Style := bsSolid;
      Canvas.Brush.Color := Color;
      Canvas.FillRect(RightFillRect);
    end;

    // Fill any empty area below last visible row
    LastRowRect := CellRect(LeftCol, RowCount - 1);
    if (LastRowRect.Bottom > HeaderH) and (LastRowRect.Bottom < ClientHeight) then
    begin
      BottomFillRect := Rect(0, LastRowRect.Bottom, ClientWidth, ClientHeight);
      Canvas.Brush.Style := bsSolid;
      Canvas.Brush.Color := Color;
      Canvas.FillRect(BottomFillRect);
    end;
  end;

  DrawOuterRoundedBorder;
end;

procedure TFluiDBGrid.TitleClick(Column: TColumn);
begin
  if FSortable and Assigned(Column) and (Column.FieldName <> '') then
  begin
    if SameText(FSortField, Column.FieldName) then
      FSortAscending := not FSortAscending
    else
    begin
      FSortField := Column.FieldName;
      FSortAscending := True;
    end;
    InvalidateTitles;
    if Assigned(FOnColumnSort) then
      FOnColumnSort(Self, Column, FSortField, FSortAscending);
  end;
  inherited TitleClick(Column);
end;

procedure TFluiDBGrid.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  Cell: TGridCoord;
  NewHoverRow: Integer;
  NewHoverCol: Integer;
  OldRow: Integer;
  OldCol: Integer;
begin
  inherited MouseMove(Shift, X, Y);

  if csDesigning in ComponentState then
    Exit;

  Cell := MouseCoord(X, Y);

  if (Cell.Y = 0) and (dgTitles in Options) and (Cell.X >= IndicatorOffset) and
     (Cell.X < ColCount) then
  begin
    NewHoverRow := 0;
    NewHoverCol := Cell.X;
  end
  else if (not IsDataEmpty) and (Cell.Y >= FixedRows) and (Cell.Y < RowCount) and
          (Cell.X >= 0) and (Cell.X < ColCount) then
  begin
    NewHoverRow := Cell.Y;
    NewHoverCol := -1;
  end
  else
  begin
    NewHoverRow := -1;
    NewHoverCol := -1;
  end;

  if (NewHoverRow <> FHoverRow) or (NewHoverCol <> FHoverCol) then
  begin
    OldRow := FHoverRow;
    OldCol := FHoverCol;
    FHoverRow := NewHoverRow;
    FHoverCol := NewHoverCol;

    if (OldRow = 0) and (OldCol >= 0) then
      InvalidateCell(OldCol, 0)
    else if (OldRow >= FixedRows) and FHoverRowEnabled then
      InvalidateRow(OldRow);

    if (FHoverRow = 0) and (FHoverCol >= 0) then
      InvalidateCell(FHoverCol, 0)
    else if (FHoverRow >= FixedRows) and FHoverRowEnabled then
      InvalidateRow(FHoverRow);
  end;
end;

procedure TFluiDBGrid.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
var
  OldRow: Integer;
  Cell: TGridCoord;
  DataCol: Integer;
  ColObj: TColumn;
begin
  OldRow := Row;
  inherited MouseDown(Button, Shift, X, Y);

  if (Row <> OldRow) and HandleAllocated then
  begin
    InvalidateRow(OldRow);
    InvalidateRow(Row);
  end;

  if (Button = mbLeft) and (not (csDesigning in ComponentState)) and
     FDrawBooleanAsCheckBox and (not IsDataEmpty) then
  begin
    Cell := MouseCoord(X, Y);
    if (Cell.Y >= FixedRows) and (Cell.X >= IndicatorOffset) and
       (Cell.X < ColCount) then
    begin
      DataCol := RawToDataColumn(Cell.X);
      if (DataCol >= 0) and (DataCol < Columns.Count) then
      begin
        ColObj := Columns[DataCol];
        if CanToggleBooleanColumn(ColObj) then
          ToggleBooleanField(ColObj.Field);
      end;
    end;
  end;
end;

procedure TFluiDBGrid.KeyDown(var Key: Word; Shift: TShiftState);
var
  ColObj: TColumn;
begin
  if (Key = VK_SPACE) and (Shift = []) and (not (csDesigning in ComponentState)) and
     FDrawBooleanAsCheckBox and (not IsDataEmpty) and
     (SelectedIndex >= 0) and (SelectedIndex < Columns.Count) then
  begin
    ColObj := Columns[SelectedIndex];
    if CanToggleBooleanColumn(ColObj) then
    begin
      ToggleBooleanField(ColObj.Field);
      Key := 0;
      Exit;
    end;
  end;

  inherited KeyDown(Key, Shift);
end;

procedure TFluiDBGrid.CMMouseLeave(var Message: TMessage);
var
  OldRow: Integer;
  OldCol: Integer;
begin
  inherited;
  if (FHoverRow <> -1) or (FHoverCol <> -1) then
  begin
    OldRow := FHoverRow;
    OldCol := FHoverCol;
    FHoverRow := -1;
    FHoverCol := -1;

    if (OldRow = 0) and (OldCol >= 0) then
      InvalidateCell(OldCol, 0)
    else if (OldRow >= FixedRows) and FHoverRowEnabled then
      InvalidateRow(OldRow);
  end;
end;

procedure TFluiDBGrid.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiDBGrid.WMSetCursor(var Msg: TWMSetCursor);
var
  Pt: TPoint;
  State: TGridState;
  Index: Longint;
  SizingPos, SizingOfs: Integer;
  FixedInfo: TGridDrawInfo;
  Cell: TGridCoord;
  DataCol: Integer;
  UseHand: Boolean;
begin
  if (not (csDesigning in ComponentState)) and (Msg.HitTest = HTCLIENT) then
  begin
    Pt := ScreenToClient(Mouse.CursorPos);
    State := gsNormal;
    CalcSizingState(Pt.X, Pt.Y, State, Index, SizingPos, SizingOfs, FixedInfo);
    if State = gsNormal then
    begin
      UseHand := False;
      Cell := MouseCoord(Pt.X, Pt.Y);
      if (Cell.Y = 0) and (dgTitles in Options) and FSortable and
         (Cell.X >= IndicatorOffset) and (Cell.X < ColCount) then
      begin
        DataCol := RawToDataColumn(Cell.X);
        if (DataCol >= 0) and (DataCol < Columns.Count) and
           (Columns[DataCol].FieldName <> '') then
          UseHand := True;
      end
      else if FDrawBooleanAsCheckBox and (not IsDataEmpty) and
              (Cell.Y >= FixedRows) and (Cell.Y < RowCount) and
              (Cell.X >= IndicatorOffset) and (Cell.X < ColCount) then
      begin
        DataCol := RawToDataColumn(Cell.X);
        if (DataCol >= 0) and (DataCol < Columns.Count) and
           CanToggleBooleanColumn(Columns[DataCol]) then
          UseHand := True;
      end;

      if UseHand then
      begin
        Winapi.Windows.SetCursor(Screen.Cursors[crHandPoint]);
        Msg.Result := 1;
        Exit;
      end;
    end;
  end;

  inherited;
end;

procedure TFluiDBGrid.WMSize(var Message: TWMSize);
begin
  inherited;
  ApplyRowMetrics;
  Invalidate;
end;

{ Property Setters }

procedure TFluiDBGrid.SetTheme(const Value: TFluiGridTheme);
begin
  if FTheme <> Value then
  begin
    FTheme := Value;
    if FTheme <> gtCustom then
      ApplyThemeColors(FTheme);
  end;
end;

procedure TFluiDBGrid.SetRounding(const Value: Integer);
var
  Clamped: Integer;
begin
  Clamped := Max(0, Value);
  if FRounding <> Clamped then
  begin
    FRounding := Clamped;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetBorderColor(const Value: TColor);
begin
  if FBorderColor <> Value then
  begin
    FBorderColor := Value;
    MarkCustomTheme;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetBorderWidth(const Value: Integer);
var
  Clamped: Integer;
begin
  Clamped := Max(0, Value);
  if FBorderWidth <> Clamped then
  begin
    FBorderWidth := Clamped;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetHeaderHeight(const Value: Integer);
var
  Clamped: Integer;
begin
  Clamped := Max(20, Value);
  if FHeaderHeight <> Clamped then
  begin
    FHeaderHeight := Clamped;
    ApplyRowMetrics;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetHeaderColor(const Value: TColor);
begin
  if FHeaderColor <> Value then
  begin
    FHeaderColor := Value;
    FixedColor := Value;
    MarkCustomTheme;
    InvalidateTitles;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetHeaderHoverColor(const Value: TColor);
begin
  if FHeaderHoverColor <> Value then
  begin
    FHeaderHoverColor := Value;
    MarkCustomTheme;
    InvalidateTitles;
  end;
end;

procedure TFluiDBGrid.SetHeaderFont(const Value: TFont);
begin
  FHeaderFont.Assign(Value);
end;

procedure TFluiDBGrid.SetHeaderBottomBorderColor(const Value: TColor);
begin
  if FHeaderBottomBorderColor <> Value then
  begin
    FHeaderBottomBorderColor := Value;
    MarkCustomTheme;
    InvalidateTitles;
  end;
end;

procedure TFluiDBGrid.SetSortable(const Value: Boolean);
begin
  if FSortable <> Value then
  begin
    FSortable := Value;
    InvalidateTitles;
  end;
end;

procedure TFluiDBGrid.SetSortField(const Value: string);
begin
  if FSortField <> Value then
  begin
    FSortField := Value;
    InvalidateTitles;
  end;
end;

procedure TFluiDBGrid.SetSortAscending(const Value: Boolean);
begin
  if FSortAscending <> Value then
  begin
    FSortAscending := Value;
    InvalidateTitles;
  end;
end;

procedure TFluiDBGrid.SetRowHeight(const Value: Integer);
var
  Clamped: Integer;
begin
  Clamped := Max(20, Value);
  if FRowHeight <> Clamped then
  begin
    FRowHeight := Clamped;
    ApplyRowMetrics;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetCellPaddingX(const Value: Integer);
var
  Clamped: Integer;
begin
  Clamped := Max(0, Value);
  if FCellPaddingX <> Clamped then
  begin
    FCellPaddingX := Clamped;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetShowHorizontalLines(const Value: Boolean);
begin
  if FShowHorizontalLines <> Value then
  begin
    FShowHorizontalLines := Value;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetShowVerticalLines(const Value: Boolean);
begin
  if FShowVerticalLines <> Value then
  begin
    FShowVerticalLines := Value;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetGridLineColor(const Value: TColor);
begin
  if FGridLineColor <> Value then
  begin
    FGridLineColor := Value;
    MarkCustomTheme;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetZebraStriping(const Value: Boolean);
begin
  if FZebraStriping <> Value then
  begin
    FZebraStriping := Value;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetOddRowColor(const Value: TColor);
begin
  if FOddRowColor <> Value then
  begin
    FOddRowColor := Value;
    MarkCustomTheme;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetEvenRowColor(const Value: TColor);
begin
  if FEvenRowColor <> Value then
  begin
    FEvenRowColor := Value;
    MarkCustomTheme;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetHoverRowEnabled(const Value: Boolean);
begin
  if FHoverRowEnabled <> Value then
  begin
    FHoverRowEnabled := Value;
    if not FHoverRowEnabled then
      FHoverRow := -1;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetHoverRowColor(const Value: TColor);
begin
  if FHoverRowColor <> Value then
  begin
    FHoverRowColor := Value;
    MarkCustomTheme;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetSelectedRowColor(const Value: TColor);
begin
  if FSelectedRowColor <> Value then
  begin
    FSelectedRowColor := Value;
    MarkCustomTheme;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetSelectedFontColor(const Value: TColor);
begin
  if FSelectedFontColor <> Value then
  begin
    FSelectedFontColor := Value;
    MarkCustomTheme;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetShowActiveBar(const Value: Boolean);
begin
  if FShowActiveBar <> Value then
  begin
    FShowActiveBar := Value;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetActiveBarColor(const Value: TColor);
begin
  if FActiveBarColor <> Value then
  begin
    FActiveBarColor := Value;
    MarkCustomTheme;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetDrawBooleanAsCheckBox(const Value: Boolean);
begin
  if FDrawBooleanAsCheckBox <> Value then
  begin
    FDrawBooleanAsCheckBox := Value;
    Invalidate;
  end;
end;

procedure TFluiDBGrid.SetEmptyText(const Value: string);
begin
  if FEmptyText <> Value then
  begin
    FEmptyText := Value;
    if IsDataEmpty then
      Invalidate;
  end;
end;

end.
