object frm_verslae: Tfrm_verslae
  Left = 0
  Top = 0
  Caption = 'Verslae'
  ClientHeight = 630
  ClientWidth = 1108
  Color = clBackground
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object lbl_disclaimer: TLabel
    Left = 512
    Top = 452
    Width = 346
    Height = 15
    Caption = 'Waarskuwing: Joernale is vereenvouding vir verbuikers doeleindes'
    Color = clHotLight
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clHighlight
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentColor = False
    ParentFont = False
  end
  object DBGrid1: TDBGrid
    Left = 72
    Top = 120
    Width = 363
    Height = 265
    DataSource = dmLibre.dsr_KOJ
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
  object btn_generate: TButton
    Left = 168
    Top = 448
    Width = 75
    Height = 25
    Caption = 'Generate'
    TabOrder = 1
    OnClick = btn_generateClick
  end
  object pnl_KOJ: TPanel
    Left = 72
    Top = 56
    Width = 185
    Height = 41
    Caption = 'Kontant ontvangste journaal'
    Color = clLime
    ParentBackground = False
    TabOrder = 2
  end
  object pnl_KBJ: TPanel
    Left = 512
    Top = 56
    Width = 185
    Height = 41
    Caption = 'Kontant betalings journaal'
    Color = clRed
    ParentBackground = False
    TabOrder = 3
  end
  object btn_Save: TButton
    Left = 264
    Top = 448
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 4
    OnClick = btn_SaveClick
  end
  object btn_clear: TButton
    Left = 360
    Top = 448
    Width = 75
    Height = 25
    Caption = 'Clear'
    TabOrder = 5
    OnClick = btn_clearClick
  end
  object DBGrid2: TDBGrid
    Left = 512
    Top = 120
    Width = 363
    Height = 265
    DataSource = dmLibre.dsr_KBJ
    TabOrder = 6
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
  object btn_exit: TBitBtn
    Left = 72
    Top = 448
    Width = 75
    Height = 25
    Caption = '&Exit'
    Kind = bkClose
    NumGlyphs = 2
    TabOrder = 7
  end
end
