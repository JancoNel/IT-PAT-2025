object frm_login: Tfrm_login
  Left = 0
  Top = 0
  Caption = 'Login'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBlack
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clLime
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object ledt_username: TLabeledEdit
    Left = 250
    Top = 192
    Width = 121
    Height = 23
    EditLabel.Width = 53
    EditLabel.Height = 15
    EditLabel.Caption = 'Username'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    Text = ''
  end
  object ledt_password: TLabeledEdit
    Left = 250
    Top = 240
    Width = 121
    Height = 23
    EditLabel.Width = 50
    EditLabel.Height = 15
    EditLabel.Caption = 'Password'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    Text = ''
  end
  object pnl_login: TPanel
    Left = 224
    Top = 72
    Width = 185
    Height = 41
    Caption = 'Libre Budget'
    Color = clBackground
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clLime
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 2
  end
  object btn_login: TButton
    Left = 272
    Top = 304
    Width = 75
    Height = 25
    Caption = 'Login'
    TabOrder = 3
    OnClick = btn_loginClick
  end
end
