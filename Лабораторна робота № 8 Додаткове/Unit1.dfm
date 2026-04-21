object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 123
  ClientWidth = 188
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Label1: TLabel
    Left = 32
    Top = 8
    Width = 101
    Height = 15
  end
  object PasswordEdit1: TPasswordEdit
    Left = 32
    Top = 29
    Width = 121
    Height = 23
    MaxLength = 20
    TabOrder = 0
    MinLength = 6
    OnWeakPassword = PasswordEdit1WeakPassword
  end
  object Button1: TButton
    Left = 32
    Top = 64
    Width = 121
    Height = 33
    Caption = #1055#1077#1088#1077#1074#1110#1088#1082#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    OnClick = Button1Click
  end
end
