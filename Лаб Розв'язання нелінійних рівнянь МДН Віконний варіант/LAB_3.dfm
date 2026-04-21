object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 506
  ClientWidth = 422
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object LabelA: TLabel
    Left = 8
    Top = 24
    Width = 68
    Height = 15
    Caption = #1047#1085#1072#1095#1077#1085#1085#1103' '#1072': '
  end
  object LabelB: TLabel
    Left = 8
    Top = 64
    Width = 69
    Height = 15
    Caption = #1047#1085#1072#1095#1077#1085#1085#1103' b: '
  end
  object LabelEps: TLabel
    Left = 8
    Top = 104
    Width = 80
    Height = 15
    Caption = #1047#1085#1072#1095#1077#1085#1085#1103' Eps: '
  end
  object LabelLmax: TLabel
    Left = -3
    Top = 144
    Width = 90
    Height = 15
    Caption = ' '#1047#1085#1072#1095#1077#1085#1085#1103' Lmax:'
  end
  object EditA: TEdit
    Left = 94
    Top = 21
    Width = 121
    Height = 23
    TabOrder = 0
  end
  object EditB: TEdit
    Left = 94
    Top = 61
    Width = 121
    Height = 23
    TabOrder = 1
  end
  object EditEps: TEdit
    Left = 94
    Top = 101
    Width = 121
    Height = 23
    TabOrder = 2
  end
  object EditLmax: TEdit
    Left = 93
    Top = 141
    Width = 121
    Height = 23
    TabOrder = 3
  end
  object Output: TMemo
    Left = 16
    Top = 192
    Width = 385
    Height = 306
    Lines.Strings = (
      '')
    ReadOnly = True
    TabOrder = 4
  end
  object ButtonCalculate: TButton
    Left = 256
    Top = 140
    Width = 113
    Height = 25
    Caption = #1054#1073#1095#1080#1089#1083#1080#1090#1080
    TabOrder = 5
    OnClick = ButtonCalculateClick
  end
end
