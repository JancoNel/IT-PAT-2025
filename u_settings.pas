unit u_settings;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  Tfrm_settings = class(TForm)
    btn_back: TButton;
    pnl_settings: TPanel;
    rgp_lang: TRadioGroup;
    rgp_mode: TRadioGroup;
    btn_save: TButton;
    pnl_rgp: TPanel;
    pnl_disc: TPanel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frm_settings: Tfrm_settings;

implementation

{$R *.dfm}

end.
