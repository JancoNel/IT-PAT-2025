object Koverte: TKoverte
  Left = 0
  Top = 0
  Caption = 'Koverte'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBackground
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object DBGrid1: TDBGrid
    Left = 8
    Top = 8
    Width = 608
    Height = 329
    DataSource = dmLibre.dsr_koverte
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
  object DBNavigator1: TDBNavigator
    Left = 80
    Top = 360
    Width = 240
    Height = 25
    DataSource = dmLibre.dsr_koverte
    TabOrder = 1
  end
  object BitBtn1: TBitBtn
    Left = 432
    Top = 361
    Width = 75
    Height = 25
    Caption = '&Close'
    TabOrder = 2
  end
end
