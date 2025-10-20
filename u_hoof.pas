unit u_hoof;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.NetEncoding, Vcl.StdCtrls,
  u_helpers, dm_databasis, u_credits, Vcl.ExtCtrls, Vcl.Mask, u_admin,
  Vcl.ComCtrls, Data.DB, Vcl.Buttons, Vcl.DBCtrls, Vcl.Grids, Vcl.DBGrids,
  ShellAPI, u_settings;

type
  Tfrm_hoof = class(TForm)
    btn_transaksie: TButton;
    pnl_transaksies: TPanel;
    lbl_logtransaksie: TLabel;
    ledt_positief: TLabeledEdit;
    ledt_negatief: TLabeledEdit;
    ledt_datum: TLabeledEdit;
    cbx_koverte_2: TComboBox;
    btn_admin: TButton;
    cbx_koverte_1: TComboBox;
    pnl_balance: TPanel;
    redTransaksies: TRichEdit;
    btn_credits: TButton;
    pnl_transfer: TPanel;
    btn_transfer: TButton;
    cbx_kovert2: TComboBox;
    cbx_kovert1: TComboBox;
    ledt_transfer: TLabeledEdit;
    btn_settings: TButton;
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
    btn_refresh: TButton;
    procedure btn_loguitClick(Sender: TObject);
    procedure btn_transaksieClick(Sender: TObject);
    procedure btn_adminClick(Sender: TObject);
    procedure cbx_koverte_1Change(Sender: TObject);
    procedure btn_creditsClick(Sender: TObject);
    procedure btn_transferClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btn_settingsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btn_refreshClick(Sender: TObject);
  private
    { Private declarations }
    tSettings: Textfile;
    arrSettings: Array of Array of string;
    arrVariables: Array of Array of string;
    arrKoverte: Array [1 .. 100] of string;
    gs_Username: string;
  public
    { Public declarations }
  end;

var
  frm_hoof: Tfrm_hoof;

implementation

{$R *.dfm}

procedure Tfrm_hoof.btn_adminClick(Sender: TObject);
begin

  u_admin.frm_admin.Show;

end;

procedure Tfrm_hoof.btn_creditsClick(Sender: TObject);
begin

  u_credits.frm_credits.Show;

end;

procedure Tfrm_hoof.btn_loguitClick(Sender: TObject);
begin

  // Die kode gaan terug na die hoof form en herstel die veranderlikes

  Application.MainForm.Show;
  Hide;

end;

procedure Tfrm_hoof.btn_refreshClick(Sender: TObject);
begin

  // Reset budgets of all koverte
  // and then rabase all the transaktions.

  // Die is die button met daai error wat ons nie kon uitfigure

  with dm_databasis.dmLibre do
  begin

    tbl_transaksies.Open;
    tbl_koverte.Open;

    tbl_transaksies.First;
    tbl_koverte.First;

    tbl_koverte.Edit;

    while not tbl_koverte.Eof do
    begin
      tbl_koverte.FieldByName('Budget').Asinteger := 0;
      tbl_koverte.Next;
      tbl_koverte.Post;
    end;

    while not tbl_transaksies.Eof do
    begin
      tbl_koverte.Edit;
      // tbl_koverte['Budget'] := 0;

      // rebase transaksies

      // KOJ bedrae
      if tbl_transaksies.FieldByName('Positief').AsFloat <> 0 then
      begin

        tbl_koverte.Locate('Kovert', (tbl_transaksies['Kovert']), []);
        tbl_koverte['Budget'] := tbl_koverte['Budget'] +
          tbl_transaksies.FieldByName('Positief').AsFloat;
        tbl_koverte.Post;

      end;

      // KBJ bedrae
      if tbl_transaksies.FieldByName('Negatief').AsFloat <> 0 then
      begin

        tbl_koverte.Locate('Kovert', (tbl_transaksies['Kovert']), []);
        tbl_koverte['Budget'] := tbl_koverte['Budget'] -
          tbl_transaksies.FieldByName('Positief').AsFloat;
        tbl_koverte.Post;

      end;

      tbl_transaksies.Next;

    end;

  end;

end;

procedure Tfrm_hoof.btn_settingsClick(Sender: TObject);
begin

  u_settings.frm_settings.Show;

end;

procedure Tfrm_hoof.btn_transaksieClick(Sender: TObject);
var
  TransaksieDatum: TDate;
  AL, ID: integer;
begin

  if cbx_koverte_2.ItemIndex = -1 then
  begin
    Messagedlg('Kies `n kovert!', MtError, [mbok], 0);
  end;

  // ShowMessage(Datetostr(Date))

  try
    TransaksieDatum := Strtodate(ledt_datum.Text);
  except
    Messagedlg('Invalid date!', MtError, [mbok], 0);
  end;

  with dm_databasis.dmLibre do
  begin

    // log transaskie

    tbl_transaksies.Open;
    tbl_transaksies.Last;
    tbl_transaksies.Insert;

    tbl_koverte.Open;

    tbl_transaksies['TransactionDate'] := TransaksieDatum;
    tbl_transaksies['Positief'] := strtofloat(ledt_positief.Text);
    tbl_transaksies['Negatief'] := strtofloat(ledt_negatief.Text);
    tbl_transaksies['Kovert'] := cbx_koverte_2.Text;

    // Log die log in die logs tabel

    tbl_logs.Open;
    tbl_logs.Last;
    tbl_logs.Insert;

    tbl_logs['DateOfLog'] := Date;
    tbl_logs['Action'] := 'Logged Transaction';
    tbl_logs['Performed-By'] := gs_Username;

    while not tbl_users.Eof do
    begin

      if gs_Username = tbl_users.FieldByName('Username').AsString then
      begin

        ID := tbl_users.FieldByName('ID').Asinteger

      end;

      tbl_users.Next;

    end;

    tbl_logs['Performed-By-ID'] := ID;

     tbl_logs.Post;

  end;

  Messagedlg('Transaksie suksevol gelog!', MtInformation, [mbok], 0)

end;

procedure Tfrm_hoof.btn_transferClick(Sender: TObject);
var
  ID: integer;
begin
  // transfer tussen 2 koverte

  with dm_databasis.dmLibre do
  begin

    tbl_transaksies.Open;
    tbl_transaksies.Last;
    tbl_transaksies.Insert;

    tbl_koverte.Open;

    tbl_transaksies['TransactionDate'] := Date;
    tbl_transaksies['Positief'] := 0;
    tbl_transaksies['Negatief'] := strtofloat(ledt_transfer.Text);
    tbl_transaksies['Kovert'] := cbx_kovert1.Text;

    tbl_transaksies.Post;

    tbl_transaksies.Open;
    tbl_transaksies.Last;
    tbl_transaksies.Insert;

    tbl_transaksies['TransactionDate'] := Date;
    tbl_transaksies['Positief'] := strtofloat(ledt_transfer.Text);
    tbl_transaksies['Negatief'] := 0;
    tbl_transaksies['Kovert'] := cbx_kovert2.Text;

    tbl_transaksies.Post;



    // Log die log in die logs tabel

    tbl_logs.Open;
    tbl_logs.Last;
    tbl_logs.Insert;

    tbl_logs['DateOfLog'] := Date;
    tbl_logs['Action'] := 'Logged Transaction';
    tbl_logs['Performed-By'] := gs_Username;

    while not tbl_users.Eof do
    begin

      if gs_Username = tbl_users.FieldByName('Username').AsString then
      begin

        ID := tbl_users.FieldByName('ID').Asinteger;

      end;

      tbl_users.Next;

    end;

    tbl_logs['Performed-By-ID'] := ID ;

    tbl_logs.Post;

  end;

  Messagedlg('Transaksie suksevol gelog!', MtInformation, [mbok], 0)

end;

procedure Tfrm_hoof.cbx_koverte_1Change(Sender: TObject);
var
  skKovert: string;
begin

  // hier kom die code vir die kovert change

  if cbx_koverte_1.ItemIndex = -1 then
  begin
    Messagedlg('Kies `n kovert!', MtError, [mbok], 0);
  end;

  skKovert := cbx_koverte_1.Text;

  with dm_databasis.dmLibre do
  begin
    tbl_koverte.Locate('Kovert', skKovert, []);
    pnl_balance.Caption := 'Balance: ' + floattostr(tbl_koverte['Budget']);

    // gaan en kry all die transakies vir kovert

    tbl_transaksies.Open;
    tbl_transaksies.First;

    redTransaksies.Clear;
    redTransaksies.Lines.Add('ID' + #9 + 'Date' + #9 + '+' + #9 + '-');
    while not tbl_transaksies.Eof do
    begin

      if tbl_transaksies['Kovert'] = skKovert then
      begin
        redTransaksies.Lines.Add(tbl_transaksies.FieldByName('ID').AsString + #9
          + tbl_transaksies.FieldByName('TransactionDate').AsString + #9 +
          floattostr(tbl_transaksies['Positief']) + #9 +
          floattostr(tbl_transaksies['Negatief']));
      end;

      tbl_transaksies.Next;
    end;

  end;

end;

procedure Tfrm_hoof.FormClose(Sender: TObject; var Action: TCloseAction);
var
  sCommand: string;
begin

  sCommand := 'taskkill /IM LibreBudget.exe';

  ShellExecute(0, 'open', 'cmd.exe', PChar('/C ' + sCommand), nil, SW_HIDE);

end;

procedure Tfrm_hoof.FormCreate(Sender: TObject);
var
  tvar: Textfile;
  k, AL: integer;
  I, susername: string;
begin

  // defualt edits

  ledt_positief.Text := '0';
  ledt_negatief.Text := '0';

  // vars
  Assignfile(tSettings, 'Settings.txt');
  Assignfile(tvar, 'vars.txt');

  try
    reset(tSettings);
    reset(tvar);
  except
    Messagedlg('Error with files!!!', MtError, [mbok], 0);
  end;

  Readln(tvar, susername);

  susername := u_helpers.TBase64Encoding.Base64.decode(susername);

  // listboxes fill

  with dm_databasis.dmLibre do
  begin
    tbl_koverte.Open;
    tbl_koverte.First;

    k := 1;

    while not tbl_koverte.Eof do
    begin

      arrKoverte[k] := tbl_koverte.FieldByName('Kovert').AsString;

      inc(k, 1);

      tbl_koverte.Next;

    end;

  end;

  FOR I IN arrKoverte DO
  BEGIN
    cbx_koverte_1.Items.Add(I);
    cbx_koverte_2.Items.Add(I);

    cbx_kovert1.Items.Add(I);
    cbx_kovert2.Items.Add(I);

  END;

  // admin checks

  with dm_databasis.dmLibre do
  begin

    tbl_users.Open;
    tbl_users.First;

    AL := 0;

    while not tbl_users.Eof do
    begin

      if susername = tbl_users.FieldByName('Username').AsString then
      begin

        AL := tbl_users.FieldByName('AccessLevel').Asinteger;

      end;

      tbl_users.Next;

    end;

  end;

  if AL < 4 then
  begin

    btn_admin.Hide;
    DBGrid1.Hide;
    DBNavigator1.Hide;

  end;

  gs_Username := susername;

  dm_databasis.dmLibre.tbl_transaksies.Open;

  CloseFile(tvar);
  CloseFile(tSettings);

end;

end.
