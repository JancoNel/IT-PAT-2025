object frm_settings: Tfrm_settings
  Left = 0
  Top = 0
  Caption = 'Settings'
  ClientHeight = 441
  ClientWidth = 543
  Color = clBackground
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clInfoText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object btn_back: TButton
    Left = 139
    Top = 352
    Width = 75
    Height = 25
    Caption = 'Exit'
    TabOrder = 0
  end
  object pnl_settings: TPanel
    Left = 184
    Top = 56
    Width = 185
    Height = 41
    Caption = 'Settings'
    TabOrder = 1
  end
  object btn_save: TButton
    Left = 339
    Top = 352
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 2
  end
  object pnl_rgp: TPanel
    Left = 125
    Top = 174
    Width = 297
    Height = 137
    TabOrder = 3
    object rgp_mode: TRadioGroup
      Left = 11
      Top = 16
      Width = 120
      Height = 105
      Caption = 'Dark or Light mode'
      Color = clLime
      Items.Strings = (
        'Light mode'
        'Dark mode')
      ParentBackground = False
      ParentColor = False
      TabOrder = 0
    end
    object rgp_lang: TRadioGroup
      Left = 166
      Top = 16
      Width = 120
      Height = 105
      Caption = 'Langauge'
      Color = clYellow
      Ctl3D = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clAquamarine
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      Items.Strings = (
        'Afrikaans'
        'English')
      ParentBackground = False
      ParentColor = False
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 1
    end
  end
  object pnl_disc: TPanel
    Left = 139
    Top = 111
    Width = 257
    Height = 41
    Caption = 'Oor verstreke tyd , is die NOG NIE funksioneel'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clInfoText
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
  end
end
