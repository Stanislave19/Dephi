object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 310
  ClientWidth = 368
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Vertex1: TLabel
    Left = 11
    Top = 32
    Width = 63
    Height = 15
    Caption = #1042#1077#1088#1096#1080#1085#1072' 1:'
  end
  object Vertex2: TLabel
    Left = 11
    Top = 72
    Width = 63
    Height = 15
    Caption = #1042#1077#1088#1096#1080#1085#1072' 2:'
  end
  object Vertex3: TLabel
    Left = 8
    Top = 112
    Width = 63
    Height = 15
    Caption = #1042#1077#1088#1096#1080#1085#1072' 3:'
  end
  object Label1: TLabel
    Left = 8
    Top = 154
    Width = 45
    Height = 15
    Caption = #1058#1086#1095#1082#1072' 4:'
  end
  object Label2: TLabel
    Left = 8
    Top = 264
    Width = 56
    Height = 15
    Caption = #1056#1077#1079#1091#1083#1100#1090#1072#1090':'
  end
  object LabelResult: TLabel
    Left = 76
    Top = 264
    Width = 3
    Height = 15
  end
  object Label3: TLabel
    Left = 80
    Top = 32
    Width = 13
    Height = 15
    Caption = 'X1'
  end
  object Label4: TLabel
    Left = 157
    Top = 32
    Width = 13
    Height = 15
    Caption = 'Y1'
  end
  object Label5: TLabel
    Left = 80
    Top = 72
    Width = 13
    Height = 15
    Caption = 'X2'
  end
  object Label6: TLabel
    Left = 80
    Top = 112
    Width = 13
    Height = 15
    Caption = 'X3'
  end
  object Label7: TLabel
    Left = 157
    Top = 72
    Width = 13
    Height = 15
    Caption = 'Y2'
  end
  object Label8: TLabel
    Left = 157
    Top = 112
    Width = 13
    Height = 15
    Caption = 'Y3'
  end
  object Label9: TLabel
    Left = 59
    Top = 154
    Width = 13
    Height = 15
    Caption = 'X4'
  end
  object Label10: TLabel
    Left = 144
    Top = 154
    Width = 13
    Height = 15
    Caption = 'Y4'
  end
  object EditX1: TEdit
    Left = 99
    Top = 29
    Width = 49
    Height = 23
    TabOrder = 0
  end
  object EditY1: TEdit
    Left = 176
    Top = 29
    Width = 49
    Height = 23
    TabOrder = 1
  end
  object EditX2: TEdit
    Left = 96
    Top = 69
    Width = 49
    Height = 23
    TabOrder = 2
  end
  object EditY2: TEdit
    Left = 176
    Top = 69
    Width = 49
    Height = 23
    TabOrder = 3
  end
  object EditX3: TEdit
    Left = 96
    Top = 109
    Width = 49
    Height = 23
    TabOrder = 4
  end
  object EditY3: TEdit
    Left = 176
    Top = 109
    Width = 49
    Height = 23
    TabOrder = 5
  end
  object EditX4: TEdit
    Left = 76
    Top = 151
    Width = 49
    Height = 23
    TabOrder = 6
  end
  object EditY4: TEdit
    Left = 157
    Top = 151
    Width = 49
    Height = 23
    TabOrder = 7
  end
  object ButtonCalculate: TButton
    Left = 11
    Top = 200
    Width = 78
    Height = 25
    Caption = #1054#1073#1095#1080#1089#1083#1080#1090#1080
    TabOrder = 8
    OnClick = ButtonCalculateClick
  end
  object ButtonCLear: TButton
    Left = 114
    Top = 200
    Width = 76
    Height = 25
    Caption = #1054#1095#1080#1089#1090#1080#1090#1080
    TabOrder = 9
    OnClick = ButtonCLearClick
  end
  object ButtonExit: TButton
    Left = 226
    Top = 200
    Width = 76
    Height = 25
    Caption = #1042#1080#1081#1090#1080' '
    TabOrder = 10
    OnClick = ButtonExitClick
  end
end
