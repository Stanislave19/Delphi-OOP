object Form1: TForm1
  Left = 0
  Top = 0
  Caption = #1050#1072#1083#1100#1082#1091#1083#1103#1090#1086#1088' '#1057#1057#1052
  ClientHeight = 202
  ClientWidth = 324
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Label1: TLabel
    Left = 125
    Top = 20
    Width = 20
    Height = 15
    Caption = 'a = '
  end
  object Label2: TLabel
    Left = 227
    Top = 20
    Width = 18
    Height = 15
    Caption = 'b ='
  end
  object Label3: TLabel
    Left = 125
    Top = 58
    Width = 64
    Height = 15
    Caption = #1056#1077#1079#1091#1083#1100#1090#1072#1090' ='
  end
  object Button1: TButton
    Left = 8
    Top = 8
    Width = 97
    Height = 41
    Caption = '+'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 8
    Top = 55
    Width = 97
    Height = 42
    Caption = '-'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button3: TButton
    Left = 8
    Top = 103
    Width = 97
    Height = 41
    Caption = '*'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button4: TButton
    Left = 8
    Top = 150
    Width = 97
    Height = 41
    Caption = '/'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    OnClick = Button1Click
  end
  object Edit1: TEdit
    Left = 143
    Top = 17
    Width = 65
    Height = 23
    TabOrder = 4
  end
  object Edit2: TEdit
    Left = 251
    Top = 17
    Width = 65
    Height = 23
    TabOrder = 5
  end
  object Edit3: TEdit
    Left = 195
    Top = 55
    Width = 121
    Height = 23
    TabOrder = 6
  end
end
