unit u_admin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, u_logs, u_verslae,
  u_koverte, Data.DB,
  Vcl.ExtCtrls, Vcl.Buttons, Vcl.DBCtrls, Vcl.Grids, Vcl.DBGrids, dm_databasis;

type
  Tfrm_admin = class(TForm)
    btn_logs: TButton;
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
    btn_verslae: TButton;
    btn_kovert: TButton;
    procedure btn_logsClick(Sender: TObject);
    procedure btn_verslaeClick(Sender: TObject);
    procedure btn_kovertClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frm_admin: Tfrm_admin;

implementation

{$R *.dfm}

procedure Tfrm_admin.btn_kovertClick(Sender: TObject);
begin
  // Koverte
  u_koverte.Koverte.Show;

end;

procedure Tfrm_admin.btn_logsClick(Sender: TObject);
begin

  // logs
  u_logs.frm_logs.Show;

end;

procedure Tfrm_admin.btn_verslaeClick(Sender: TObject);
begin
  // Joernale

  u_verslae.frm_verslae.Show;

end;

end.
