object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Componenta_CCM'
  ClientHeight = 170
  ClientWidth = 207
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Random1: TRandom
    Left = 64
    Top = 32
    Width = 51
    Height = 15
    Caption = 'Random1'
    min = 0
    max = 9
    GetMax = Random1GetMax
  end
  object Button1: TButton
    Left = 40
    Top = 72
    Width = 97
    Height = 41
    Caption = #1053#1072#1090#1080#1089#1082#1072#1081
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
