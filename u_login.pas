unit u_login;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.ExtCtrls,
  u_helpers, u_hoof, dm_Databasis, ShellAPI;

type
  Tfrm_login = class(TForm)
    ledt_username: TLabeledEdit;
    ledt_password: TLabeledEdit;
    pnl_login: TPanel;
    btn_login: TButton;
    procedure btn_loginClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    procedure SendLogin(sSet: string);
  public
    { Public declarations }
    bLogin: Boolean;
  end;

var
  frm_login: Tfrm_login;

implementation

{$R *.dfm}

procedure Tfrm_login.FormCreate(Sender: TObject);
begin

// niks lol

end;

procedure Tfrm_login.SendLogin(sSet: string);
var
  hFile: THandle; // Thandle is soos 'n pointer maar vir 'n file
  BytesWritten: DWORD;
  Data: AnsiString; // String maar beter vir wat ons will doen
  cValue: Cardinal; // Om die error soos te vang
  TL: Textfile;
begin

  DeleteFile('vars.txt');
  Data := sSet;

  try
    begin
      AssignFile(TL, 'vars.txt');
      Rewrite(TL);

      WriteLn(TL, Data);

      CloseFile(TL); // Die error vir een of ander rede? I/O error 32

    end;
  except // die is 'n meer complicated manier wat ek op youtube gekry het.

    hFile := CreateFile('vars.txt', // File naam
      GENERIC_WRITE, // Desired access (write access)
      0, // Share mode (no sharing)
      nil, // Security attributes (default)
      CREATE_ALWAYS,
      // Creation disposition (overwrite if exists pm seker te maak dit is deleted)
      FILE_ATTRIBUTE_NORMAL, // File attributes , Normal
      0 // Template file (not used) gaan dalk die verander soos ek die program maak
      );

    { if hFile = INVALID_HANDLE_VALUE then // error handling
      begin
      Messagedlg('Failed to create or open the file. Error: ', Mterror,
      [mbok], 0);
      Exit;
      end; }

    try
      // Write data to the file
      if not WriteFile(hFile, Pointer(Data)^, Length(Data), BytesWritten, nil)
      then
      begin
        cValue := GetLastError;
        ShowMessage('Failed to write to the file. Error: ' + UIntToStr(cValue))
      end
      else
        // ShowMessage('Successfully wrote ' + UIntToStr(BytesWritten) +
        // ' bytes to the file.');
        ShowMessage('Success')
    finally
      // Close the file handle
      CloseHandle(hFile);

    end;

  end;

end;

procedure Tfrm_login.btn_loginClick(Sender: TObject);
var
  sSet, sUsername, sPassword: string;
  tVar: Textfile;
begin

  // Neem die invoer van die edits
  sUsername := ledt_username.Text;
  sPassword := ledt_password.Text;

  // if sUsername.IsEmpty or sPassword.IsEmpty then



  // todo:
  // login logic met db

  with dm_Databasis.dmLibre do
  begin
    tbl_users.Open;
    tbl_users.First;

    while not tbl_users.eof do
    begin

      if (Lowercase(tbl_users.FieldByName('Username').AsString)
        = Lowercase(sUsername)) AND
        (Lowercase(tbl_users.FieldByName('Password').AsString)
        = Lowercase(sPassword)) then
      begin
        bLogin := true
      end;

      tbl_users.Next;
    end;

  end;

  // kyk of suksesvol ingelog is
  if bLogin then
  begin
    // Base64 emkodeer die username en stoor dit in text file
    sSet := u_helpers.TBase64Encoding.Base64.Encode(sUsername);
    // vat gebruiker na home skerm
    SendLogin(sSet);
    // CloseFile(tVar);
    u_hoof.frm_hoof.Show;
    Hide;
  end
  else
  begin
    // Username of password is verkeerd!
    Messagedlg('Username or Password is incorrect!', Mterror, [mbok], 0)
  end;

end;

end.
