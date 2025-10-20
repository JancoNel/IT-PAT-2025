unit u_logs;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ComCtrls, dm_databasis;

type
  Tfrm_logs = class(TForm)
    btn_exit: TBitBtn;
    mem_logs: TRichEdit;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frm_logs: Tfrm_logs;

implementation

{$R *.dfm}

procedure Tfrm_logs.FormCreate(Sender: TObject);
begin

mem_logs.Lines.Clear;
//mem_logs.l

mem_logs.Paragraph.TabCount := 4;

mem_logs.Paragraph.Tab[0] := 50;
mem_logs.Paragraph.Tab[1] := 150;
mem_logs.Paragraph.Tab[2] := 300;
mem_logs.Paragraph.Tab[3] := 400;
mem_logs.Paragraph.Tab[4] := 450;

mem_logs.Lines.Add('ID' + #9 + 'Date' + #9 + 'Action' + #9 + 'Performed-by' + #9 + 'Performed-ID') ;


with dm_databasis.dmLibre do
begin

  tbl_logs.Open;
  tbl_logs.First;

  while not tbl_logs.eof do
  begin

  mem_logs.Lines.Add(tbl_logs.FieldByName('ID').AsString + #9 + tbl_logs.FieldByName('DateOfLog').AsString + #9 + tbl_logs.FieldByName('Action').AsString + #9 + tbl_logs.FieldByName('Performed-By').AsString + #9 + tbl_logs.FieldByName('Performed-By-ID').AsString + #9);

  tbl_logs.Next
  end;


end;

// Die velde van logs:

// ID
// Date Of log
// Action
// Performed-By
// Performed-By-ID

end;

end.
