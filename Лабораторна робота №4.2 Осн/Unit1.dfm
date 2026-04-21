object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'CCM '#1044#1077#1084#1086'-'#1087#1088#1086#1075#1088#1072#1084#1072' '#1059#1089#1087#1072#1076#1082#1091#1074#1072#1085#1085#1103' '#1072#1073#1089#1090#1088#1072#1082#1090#1085#1086#1075#1086' '#1082#1083#1072#1089#1091
  ClientHeight = 192
  ClientWidth = 425
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Label1: TLabel
    Left = 24
    Top = 32
    Width = 181
    Height = 25
    Caption = #1052#1110#1090#1082#1072' '#1087#1086#1074#1110#1076#1086#1084#1083#1077#1085#1085#1103
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -18
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object BitBtn1: TBitBtn
    Left = 272
    Top = 36
    Width = 75
    Height = 25
    Kind = bkClose
    NumGlyphs = 2
    TabOrder = 0
  end
  object Button1: TButton
    Left = 24
    Top = 104
    Width = 105
    Height = 41
    Caption = 'GO TStringField'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 160
    Top = 104
    Width = 105
    Height = 41
    Caption = 'GO TIntegerField'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 296
    Top = 104
    Width = 105
    Height = 42
    Caption = 'GO TExtendedField'
    TabOrder = 3
    OnClick = Button3Click
  end
end
