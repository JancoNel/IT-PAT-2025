unit u_credits;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.OleCtrls, SHDocVw, Vcl.StdCtrls,
  Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.Buttons, ShellAPI;

type
  Tfrm_credits = class(TForm)
    red_credits: TRichEdit;
    btn_github: TButton;
    pnl_socials: TPanel;
    lbl_info: TLabel;
    Panel1: TPanel;
    Label1: TLabel;
    Button1: TButton;
    btn_mywebsite: TButton;
    btn_pw: TButton;
    BitBtn1: TBitBtn;
    procedure Button1Click(Sender: TObject);
    procedure btn_githubClick(Sender: TObject);
    procedure btn_mywebsiteClick(Sender: TObject);
    procedure btn_pwClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frm_credits: Tfrm_credits;

implementation

{$R *.dfm}



procedure Tfrm_credits.btn_githubClick(Sender: TObject);
begin
  // my github

  ShellExecute(0, 'open', 'https://github.com/JancoNel/', nil, nil, SW_SHOWNORMAL);

end;

procedure Tfrm_credits.btn_mywebsiteClick(Sender: TObject);
begin
  // My website

  ShellExecute(0, 'open', 'https://janco.is-a.dev', nil, nil, SW_SHOWNORMAL);

end;

procedure Tfrm_credits.btn_pwClick(Sender: TObject);
begin

  // project website
  Messagedlg('Comming soon! This is on the after-PAT agenda', mtInformation,
    [mbOk], 0);

end;

procedure Tfrm_credits.Button1Click(Sender: TObject);
begin
  Messagedlg('Comming soon! This is on the after-PAT agenda', mtInformation,
    [mbOk], 0);
end;


end.
