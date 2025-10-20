object frm_credits: Tfrm_credits
  Left = 0
  Top = 0
  Caption = 'Credits'
  ClientHeight = 441
  ClientWidth = 624
  Color = clWindowText
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object red_credits: TRichEdit
    Left = 88
    Top = 96
    Width = 427
    Height = 105
    Color = clBackground
    Font.Charset = ANSI_CHARSET
    Font.Color = clDeeppink
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    Lines.Strings = (
      'Op die oomblik word die program ontwikkel vir my'
      'IT PAT maar daar is planne om dit better as goodbudget.com te'
      
        'maak na die PAT en nie net vir skole gebruik maar enige maatskap' +
        'py '
      'Die program gaan open-source op github.com wees.'
      ''
      '- Janco')
    ParentFont = False
    ReadOnly = True
    TabOrder = 0
  end
  object pnl_socials: TPanel
    Left = 96
    Top = 255
    Width = 137
    Height = 129
    Color = clHotLight
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clInfoText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 1
    object lbl_info: TLabel
      Left = 40
      Top = 19
      Width = 58
      Height = 21
      Caption = 'My links'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clCrimson
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object btn_github: TButton
      Left = 32
      Top = 87
      Width = 75
      Height = 25
      Caption = 'Github'
      TabOrder = 0
      OnClick = btn_githubClick
    end
    object btn_mywebsite: TButton
      Left = 32
      Top = 56
      Width = 75
      Height = 25
      Caption = 'Website'
      TabOrder = 1
      OnClick = btn_mywebsiteClick
    end
  end
  object Panel1: TPanel
    Left = 272
    Top = 255
    Width = 137
    Height = 129
    Color = clHotLight
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clInfoText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 2
    object Label1: TLabel
      Left = 24
      Top = 19
      Width = 84
      Height = 21
      Caption = 'Project links'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clCrimson
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Button1: TButton
      Left = 32
      Top = 87
      Width = 75
      Height = 25
      Caption = 'Github'
      TabOrder = 0
      OnClick = Button1Click
    end
    object btn_pw: TButton
      Left = 32
      Top = 56
      Width = 75
      Height = 25
      Caption = 'Website'
      TabOrder = 1
      OnClick = btn_pwClick
    end
  end
  object BitBtn1: TBitBtn
    Left = 440
    Top = 308
    Width = 75
    Height = 25
    Kind = bkClose
    NumGlyphs = 2
    TabOrder = 3
  end
end
