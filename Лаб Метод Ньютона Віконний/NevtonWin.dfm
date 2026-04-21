object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 318
  ClientWidth = 360
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Label1: TLabel
    Left = 16
    Top = 24
    Width = 23
    Height = 15
    Caption = 'a  = '
  end
  object LabelB: TLabel
    Left = 18
    Top = 64
    Width = 24
    Height = 15
    Caption = 'b  = '
  end
  object LabelEps: TLabel
    Left = 18
    Top = 104
    Width = 32
    Height = 15
    Caption = 'Eps = '
  end
  object LabalKmax: TLabel
    Left = 7
    Top = 152
    Width = 43
    Height = 15
    Caption = 'Kmax = '
  end
  object EditA: TEdit
    Left = 56
    Top = 21
    Width = 121
    Height = 23
    TabOrder = 0
  end
  object EditB: TEdit
    Left = 56
    Top = 61
    Width = 121
    Height = 23
    TabOrder = 1
  end
  object EditEps: TEdit
    Left = 56
    Top = 101
    Width = 121
    Height = 23
    TabOrder = 2
  end
  object EditKmax: TEdit
    Left = 56
    Top = 149
    Width = 121
    Height = 23
    TabOrder = 3
  end
  object ButtonCalculate: TButton
    Left = 208
    Top = 24
    Width = 115
    Height = 33
    Caption = #1054#1073#1095#1080#1089#1083#1080#1090#1080
    TabOrder = 4
    OnClick = ButtonCalculateClick
  end
  object ButtonClear: TButton
    Left = 208
    Top = 120
    Width = 115
    Height = 33
    Caption = #1054#1095#1080#1089#1090#1080#1090#1080
    TabOrder = 5
    OnClick = ButtonClearClick
  end
  object MemoResult: TMemo
    Left = 8
    Top = 200
    Width = 329
    Height = 89
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 6
  end
end
