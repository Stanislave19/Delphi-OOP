object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 155
  ClientWidth = 205
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Random1: TRandom
    Left = 72
    Top = 40
    Width = 51
    Height = 15
    Caption = 'Random1'
    min = 0
    max = 7
    GetMax = Random1GetMax
  end
  object Button1: TButton
    Left = 48
    Top = 72
    Width = 105
    Height = 41
    Caption = #1053#1072#1090#1080#1089#1082#1072#1081'!'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    OnClick = Button1Click
  end
end
