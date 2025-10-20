object frm_logs: Tfrm_logs
  Left = 0
  Top = 0
  Caption = 'Logs'
  ClientHeight = 642
  ClientWidth = 759
  Color = clBackground
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object btn_exit: TBitBtn
    Left = 662
    Top = 592
    Width = 75
    Height = 25
    Caption = '&Exit'
    Kind = bkClose
    NumGlyphs = 2
    TabOrder = 0
  end
  object mem_logs: TRichEdit
    Left = 16
    Top = 8
    Width = 721
    Height = 569
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    ScrollBars = ssBoth
    TabOrder = 1
  end
end
