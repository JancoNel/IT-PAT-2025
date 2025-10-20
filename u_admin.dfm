object frm_admin: Tfrm_admin
  Left = 0
  Top = 0
  Caption = 'Admin Panel'
  ClientHeight = 441
  ClientWidth = 624
  Color = clWindowText
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object btn_logs: TButton
    Left = 373
    Top = 353
    Width = 83
    Height = 25
    Caption = 'Logs'
    TabOrder = 0
    OnClick = btn_logsClick
  end
  object DBGrid1: TDBGrid
    Left = 8
    Top = 8
    Width = 601
    Height = 321
    DataSource = dmLibre.dsr_users
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
  object DBNavigator1: TDBNavigator
    Left = 79
    Top = 352
    Width = 240
    Height = 25
    DataSource = dmLibre.dsr_users
    TabOrder = 2
  end
  object btn_verslae: TButton
    Left = 462
    Top = 353
    Width = 83
    Height = 25
    Caption = 'Joernale'
    TabOrder = 3
    OnClick = btn_verslaeClick
  end
  object btn_kovert: TButton
    Left = 373
    Top = 393
    Width = 83
    Height = 25
    Caption = 'Koverte'
    TabOrder = 4
    OnClick = btn_kovertClick
  end
end
