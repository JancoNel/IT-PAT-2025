program LibreBudget;

uses
  Vcl.Forms,
  u_login in 'u_login.pas' {frm_login},
  dm_Databasis in 'dm_Databasis.pas' {dmLibre: TDataModule},
  u_hoof in 'u_hoof.pas' {frm_hoof},
  u_helpers in 'u_helpers.pas',
  u_admin in 'u_admin.pas' {frm_admin},
  u_logs in 'u_logs.pas' {frm_logs},
  u_verslae in 'u_verslae.pas' {frm_verslae},
  u_credits in 'u_credits.pas' {frm_credits},
  u_settings in 'u_settings.pas' {frm_settings},
  u_koverte in 'u_koverte.pas' {Koverte};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(Tfrm_login, frm_login);
  Application.CreateForm(TdmLibre, dmLibre);
  Application.CreateForm(Tfrm_hoof, frm_hoof);
  Application.CreateForm(Tfrm_admin, frm_admin);
  Application.CreateForm(Tfrm_logs, frm_logs);
  Application.CreateForm(Tfrm_verslae, frm_verslae);
  Application.CreateForm(Tfrm_credits, frm_credits);
  Application.CreateForm(Tfrm_settings, frm_settings);
  Application.CreateForm(TKoverte, Koverte);
  Application.Run;
end.
