object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 308
  ClientWidth = 440
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object L_a: TLabel
    Left = 7
    Top = 35
    Width = 19
    Height = 15
    Caption = 'x = '
  end
  object L_b: TLabel
    Left = 5
    Top = 83
    Width = 21
    Height = 15
    Caption = 'b = '
  end
  object L_c: TLabel
    Left = 6
    Top = 139
    Width = 20
    Height = 15
    Caption = 'c = '
  end
  object L_X1: TLabel
    Left = 232
    Top = 64
    Width = 25
    Height = 15
    Caption = 'x1 = '
  end
  object L_X2: TLabel
    Left = 232
    Top = 120
    Width = 25
    Height = 15
    Caption = 'x2 = '
  end
  object In_a: TEdit
    Left = 32
    Top = 32
    Width = 121
    Height = 23
    TabOrder = 0
  end
  object In_b: TEdit
    Left = 32
    Top = 80
    Width = 121
    Height = 23
    TabOrder = 1
  end
  object In_c: TEdit
    Left = 32
    Top = 136
    Width = 121
    Height = 23
    TabOrder = 2
  end
  object B_Rozv: TButton
    Left = 72
    Top = 200
    Width = 75
    Height = 25
    Caption = #1056#1086#1079#1074#39#1103#1078#1080
    TabOrder = 3
    OnClick = B_RozvClick
  end
  object B_End: TButton
    Left = 232
    Top = 200
    Width = 75
    Height = 25
    Caption = #1047#1072#1082#1110#1085#1095#1091#1081
    TabOrder = 4
    OnClick = B_EndClick
  end
end
