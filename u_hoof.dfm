object frm_hoof: Tfrm_hoof
  Left = 0
  Top = 0
  Caption = 'frm_hoof'
  ClientHeight = 711
  ClientWidth = 1084
  Color = clBlack
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnClose = FormClose
  OnCreate = FormCreate
  TextHeight = 15
  object pnl_transaksies: TPanel
    Left = 40
    Top = 376
    Width = 361
    Height = 284
    Color = clCrimson
    ParentBackground = False
    TabOrder = 0
    object lbl_logtransaksie: TLabel
      Left = 24
      Top = 24
      Width = 206
      Height = 45
      Caption = 'Log Transaksie'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -32
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object btn_transaksie: TButton
      Left = 16
      Top = 216
      Width = 89
      Height = 25
      Caption = 'Log Transaksie'
      TabOrder = 0
      OnClick = btn_transaksieClick
    end
    object ledt_positief: TLabeledEdit
      Left = 16
      Top = 107
      Width = 121
      Height = 23
      EditLabel.Width = 39
      EditLabel.Height = 15
      EditLabel.Caption = 'Positief'
      TabOrder = 1
      Text = ''
    end
    object ledt_negatief: TLabeledEdit
      Left = 16
      Top = 160
      Width = 121
      Height = 23
      EditLabel.Width = 48
      EditLabel.Height = 15
      EditLabel.Caption = 'Negatief '
      TabOrder = 2
      Text = ''
    end
    object ledt_datum: TLabeledEdit
      Left = 200
      Top = 104
      Width = 121
      Height = 23
      EditLabel.Width = 123
      EditLabel.Height = 15
      EditLabel.Caption = 'Datum (YYYY/MM/DD)'
      TabOrder = 3
      Text = ''
    end
  end
  object cbx_koverte_2: TComboBox
    Left = 240
    Top = 536
    Width = 121
    Height = 23
    TabOrder = 1
    Text = 'Select kovert'
  end
  object btn_admin: TButton
    Left = 832
    Top = 591
    Width = 89
    Height = 25
    Caption = 'Admin panel'
    TabOrder = 2
    OnClick = btn_adminClick
  end
  object cbx_koverte_1: TComboBox
    Left = 632
    Top = 376
    Width = 145
    Height = 23
    TabOrder = 3
    Text = 'Select kovert'
    OnChange = cbx_koverte_1Change
  end
  object pnl_balance: TPanel
    Left = 456
    Top = 375
    Width = 161
    Height = 23
    Caption = 'Balance:'
    ParentBackground = False
    TabOrder = 4
  end
  object redTransaksies: TRichEdit
    Left = 456
    Top = 432
    Width = 321
    Height = 228
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    ScrollBars = ssBoth
    TabOrder = 5
  end
  object btn_credits: TButton
    Left = 832
    Top = 543
    Width = 89
    Height = 25
    Caption = 'Credits'
    TabOrder = 6
    OnClick = btn_creditsClick
  end
  object pnl_transfer: TPanel
    Left = 40
    Top = 56
    Width = 361
    Height = 154
    Color = clAquamarine
    ParentBackground = False
    TabOrder = 7
    object btn_transfer: TButton
      Left = 160
      Top = 85
      Width = 57
      Height = 25
      Caption = 'Transfer'
      TabOrder = 0
      OnClick = btn_transferClick
    end
    object cbx_kovert2: TComboBox
      Left = 160
      Top = 40
      Width = 121
      Height = 23
      TabOrder = 1
      Text = 'Kies kovert'
    end
    object cbx_kovert1: TComboBox
      Left = 16
      Top = 40
      Width = 121
      Height = 23
      TabOrder = 2
      Text = 'Kies kovert'
    end
    object ledt_transfer: TLabeledEdit
      Left = 16
      Top = 88
      Width = 121
      Height = 23
      EditLabel.Width = 37
      EditLabel.Height = 15
      EditLabel.Caption = 'Bedrag'
      TabOrder = 3
      Text = ''
    end
  end
  object btn_settings: TButton
    Left = 832
    Top = 498
    Width = 89
    Height = 25
    Caption = 'Settings'
    TabOrder = 8
    OnClick = btn_settingsClick
  end
  object DBGrid1: TDBGrid
    Left = 456
    Top = 56
    Width = 585
    Height = 225
    DataSource = dmLibre.dsr_transaksies
    TabOrder = 9
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
  object DBNavigator1: TDBNavigator
    Left = 632
    Top = 304
    Width = 240
    Height = 25
    DataSource = dmLibre.dsr_transaksies
    TabOrder = 10
  end
  object btn_refresh: TButton
    Left = 832
    Top = 635
    Width = 89
    Height = 25
    Caption = 'Refresh'
    TabOrder = 11
    OnClick = btn_refreshClick
  end
end
