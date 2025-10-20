unit u_verslae;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Grids,
  dm_Databasis,
  Vcl.DBGrids, Vcl.ExtCtrls, Vcl.Buttons, ActiveX, ADODB, ComObj;

type
  Tfrm_verslae = class(TForm)
    DBGrid1: TDBGrid;
    btn_generate: TButton;
    pnl_KOJ: TPanel;
    pnl_KBJ: TPanel;
    btn_Save: TButton;
    lbl_disclaimer: TLabel;
    btn_clear: TButton;
    DBGrid2: TDBGrid;
    btn_exit: TBitBtn;
    procedure btn_generateClick(Sender: TObject);
    procedure btn_clearClick(Sender: TObject);
    procedure btn_SaveClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }

    procedure Clear_Reports;

  public
    { Public declarations }
  end;

var
  frm_verslae: Tfrm_verslae;

implementation

{$R *.dfm}

procedure Tfrm_verslae.btn_clearClick(Sender: TObject);
begin

  Clear_Reports;

end;

procedure Tfrm_verslae.btn_generateClick(Sender: TObject);
var
  arrKOJ: array of string;
  arrKBJ: array of string;
  iiteration: integer;
begin

  with dm_Databasis.dmLibre do
  begin
    // begin met KOJ tabel te populeer

    // So ek dink dit moet kyk watter transaksies positief is en dit im 'n array stoor

    tbl_transaksies.Open;
    tbl_transaksies.First;

    iiteration := 0;

    while not tbl_transaksies.eof do
    begin

      iiteration := tbl_transaksies.FieldByName('ID').AsInteger;

      // KOJ bedrae
      if tbl_transaksies.FieldByName('Positief').AsFloat <> 0 then
      begin

        tbl_KOJ.Open;
        tbl_KOJ.Last;
        tbl_KOJ.Insert;

        tbl_KOJ['ID'] := iiteration;
        tbl_KOJ['TransactionDate'] := tbl_transaksies['TransactionDate'];
        tbl_KOJ['Amount'] := tbl_transaksies['Positief'];
        tbl_KOJ['Kovert'] := tbl_transaksies['Kovert'];
        tbl_KOJ.Next;
        tbl_KOJ.Post;

      end;

      // KBJ bedrae
      if tbl_transaksies.FieldByName('Negatief').AsFloat <> 0 then
      begin

        tbl_KBJ.Open;
        tbl_KBJ.Last;
        tbl_KBJ.Insert;

        tbl_KBJ['ID'] := iiteration;
        tbl_KBJ['TransactionDate'] := tbl_transaksies['TransactionDate'];
        tbl_KBJ['Amount'] := tbl_transaksies['Negatief'];
        tbl_KBJ['Kovert'] := tbl_transaksies['Kovert'];
        tbl_KBJ.Next;

        tbl_KBJ.Post;

      end;

      tbl_transaksies.Next;

    end;

  end;



  // begin met KBJ tabel te populeer

end;

procedure Tfrm_verslae.btn_SaveClick(Sender: TObject);
var
  sFile_KOJ, sFile_KBJ: string;
  iRow, iCol: integer;
  ExcelApp, Workbook, Worksheet: OleVariant; // Excel file se variables.
  {

    " OleVariant in Delphi is a specialized type of the Variant data type,
    designed to be compatible with OLE Automation (Object Linking and Embedding).
    It is used to interact with COM (Component Object Model) objects and OLE Automation servers,
    such as Microsoft Office applications or other external libraries that support automation. " - Google

    So basies dit is die variant datatype wat meestel gebruik word om objects te stoor maar kan tegnies enige datatype behou
    Maar die is 'n OLE variant wat nodig is vir Microsoft office COM objecte

    Die is nodig want ons beplan om met Excel te werk wat deel is van Microsoft office.



  }

begin

  {

    So die basies gebruik die ingeboude export to excel funksie
    in access om die inligting na excel toe te export maar plaas van
    manually in access in te gaan, kan die gebruiker net die knoppie druk
    en dan save hy dit in 'n excel spreadsheet.

    Dit word gedoen met 'n ADOQuery, naam ADOQuery_Main van die
    data module.

    ADOQuery in delphi is component wat jou SQL kode kan laat
    hardloop op 'n databasis want MsAccess is tegnies Jet SQL maar
    met ekstra stappe. Jet SQL is baie simular aan SQLite so die
    queeries is eenvoudig.

    Nadat jy soos inligting in jy ADOQuery het werk hy baie soos
    'n ADOTabel so ek het net een wat ek her gebruik heeltyd.

    Ek dink daar is 'n manier om die te doen sonder 'n query maar
    die tutorial wat ek volg om die te doen wys net hoe om dit
    te doen met 'n query.

  }

  // File names van die spreadsheets
  sFile_KOJ := datetostr(date) + '__KOJ';
  sFile_KBJ := datetostr(date) + '__KBJ';

  // Initialiseer die COM library (wat ek bo by uses ingesit het)
  CoInitialize(nil);

  with dm_Databasis.dmLibre do
  begin

    {
      SELECT * FROM (TABLENAME) is hoe jy in sql all die inglitging van
      'n tabel kry, die * se vir die program om all die inligting van die
      tabel te kry.
    }

    // Eers die KOJ
    ADOQuery_MAIN.SQL.Text := Format('SELECT * FROM [%s]', ['tbl_KOJ']);
    ADOQuery_MAIN.Open;

    // Maak 'n instance van excel oop sonder 'n window om die file te maak
    ExcelApp := CreateOleObject('Excel.Application');
    // die word amper soos 'n classes in python gebruik.
    ExcelApp.Visible := False; // False maak dat daar nie 'n window op pop

    Workbook := ExcelApp.Workbooks.Add; // Maak 'n workbook
    Worksheet := Workbook.Worksheets[1]; // Eerste bladsy van die workbook.

    // Write die column headers van die tabel
    for iCol := 0 to ADOQuery_MAIN.FieldCount - 1 do
      Worksheet.Cells[1, iCol + 1] := ADOQuery_MAIN.Fields[iCol].FieldName;

    // Write die data rows
    iRow := 2;
    while not ADOQuery_MAIN.eof do
    begin
      for iCol := 0 to ADOQuery_MAIN.FieldCount - 1 do
        Worksheet.Cells[iRow, iCol + 1] := ADOQuery_MAIN.Fields[iCol].Value;
      Inc(iRow);
      ADOQuery_MAIN.Next;
    end;

    Workbook.SaveAs(ExtractFilePath(ParamStr(0)) + sFile_KOJ);
    ExcelApp.Quit;
    // Ek is nie seker of die nodig is maar doen dit maar 2 keer want dit kan nie seer maak

    // Die 2de deel

    ADOQuery_MAIN.SQL.Text := Format('SELECT * FROM [%s]', ['tbl_KBJ']);
    // die keer vul ons dit met die ander tabel se inligting
    ADOQuery_MAIN.Open;

    // Maak die instance weer oop
    ExcelApp := CreateOleObject('Excel.Application');
    ExcelApp.Visible := False;

    Workbook := ExcelApp.Workbooks.Add;
    Worksheet := Workbook.Worksheets[1];

    for iCol := 0 to ADOQuery_MAIN.FieldCount - 1 do
      Worksheet.Cells[1, iCol + 1] := ADOQuery_MAIN.Fields[iCol].FieldName;

    iRow := 2;
    while not ADOQuery_MAIN.eof do
    begin
      for iCol := 0 to ADOQuery_MAIN.FieldCount - 1 do
        Worksheet.Cells[iRow, iCol + 1] := ADOQuery_MAIN.Fields[iCol].Value;
      Inc(iRow);
      ADOQuery_MAIN.Next;
    end;

    Workbook.SaveAs(ExtractFilePath(ParamStr(0)) + sFile_KBJ);
    // NB! Partykeet werk die, en partykeer nie, weet nie hoekom.
    ExcelApp.Quit;

    CoUninitialize;

  end;

  Messagedlg('Export completed successfully!' + #13 + 'File names: ',
    Mtinformation, [mbok], 0);

  {

    ADOQuery_MAIN.SQL.Text := Format('SELECT * FROM [%s]', [TableName]);
    ADOQuery.Open;
  }

end;

procedure Tfrm_verslae.Clear_Reports;
begin

  with dm_Databasis.dmLibre do
  begin
    // Begin by begin
    tbl_KOJ.Open;
    tbl_KBJ.Open;

    tbl_KOJ.First;
    tbl_KBJ.First;

    // Verwyder alle rekords in die Joernale

    while not tbl_KOJ.eof do
    begin
      tbl_KOJ.delete;
    end;

    while not tbl_KBJ.eof do
    begin
      tbl_KBJ.delete;
    end;

  end;

end;

procedure Tfrm_verslae.FormCreate(Sender: TObject);
begin
  Clear_Reports;
end;

end.
