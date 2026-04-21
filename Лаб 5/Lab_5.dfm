object Form1: TForm1
  Left = 0
  Top = 0
  Caption = #1057#1057#1052' '#1056#1086#1079#1074#39#1103#1079#1072#1085#1085#1103' '#1085#1077#1083#1110#1085#1110#1081#1085#1080#1093' '#1088#1110#1074#1085#1103#1085#1100
  ClientHeight = 324
  ClientWidth = 721
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Label1: TLabel
    Left = 280
    Top = 24
    Width = 78
    Height = 17
    Caption = #1042#1093#1110#1076#1085#1110' '#1076#1072#1085#1085#1110
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clFuchsia
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 254
    Top = 48
    Width = 20
    Height = 15
    Caption = 'a = '
  end
  object Label3: TLabel
    Left = 253
    Top = 96
    Width = 21
    Height = 15
    Caption = 'b = '
  end
  object Label4: TLabel
    Left = 242
    Top = 141
    Width = 32
    Height = 15
    Caption = 'Eps = '
  end
  object Label5: TLabel
    Left = 231
    Top = 192
    Width = 43
    Height = 15
    Caption = 'Kmax = '
    Visible = False
  end
  object Label6: TLabel
    Left = 448
    Top = 24
    Width = 69
    Height = 17
    Caption = #1056#1077#1079#1091#1083#1100#1090#1072#1090#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clFuchsia
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label7: TLabel
    Left = 381
    Top = 47
    Width = 61
    Height = 15
    Caption = #1050#1086#1088#1110#1085#1100' x* ='
  end
  object Label8: TLabel
    Left = 375
    Top = 96
    Width = 49
    Height = 15
    Caption = #1050#1110#1083#1100#1082#1110#1089#1090#1100
  end
  object RadioGroupMethod: TRadioGroup
    Left = 24
    Top = 24
    Width = 185
    Height = 105
    Caption = '    '#1054#1073#1077#1088#1110#1090#1100' '#1084#1077#1090#1086#1076':'
    DefaultHeaderFont = False
    HeaderFont.Charset = DEFAULT_CHARSET
    HeaderFont.Color = clWindowText
    HeaderFont.Height = -13
    HeaderFont.Name = 'Segoe UI'
    HeaderFont.Style = [fsBold]
    ItemIndex = 0
    Items.Strings = (
      #1052#1077#1090#1086#1076' '#1076#1110#1083#1077#1085#1085#1103' '#1085#1072#1074#1087#1110#1083
      #1052#1077#1090#1086#1076' '#1053#1100#1102#1090#1086#1085#1072
      'abubu')
    TabOrder = 0
  end
  object RadioGroup2: TRadioGroup
    Left = 24
    Top = 167
    Width = 185
    Height = 105
    Caption = '    '#1054#1073#1077#1088#1110#1090#1100' '#1088#1110#1074#1085#1085#1103#1085':'
    DefaultHeaderFont = False
    HeaderFont.Charset = DEFAULT_CHARSET
    HeaderFont.Color = clWindowText
    HeaderFont.Height = -13
    HeaderFont.Name = 'Segoe UI'
    HeaderFont.Style = [fsBold]
    ItemIndex = 0
    Items.Strings = (
      'x * x - 4'
      '3 * x - 4 * ln(x) - 5')
    TabOrder = 1
  end
  object Edit1: TEdit
    Left = 280
    Top = 45
    Width = 89
    Height = 23
    TabOrder = 2
  end
  object Edit2: TEdit
    Left = 280
    Top = 93
    Width = 89
    Height = 23
    TabOrder = 3
  end
  object Edit3: TEdit
    Left = 280
    Top = 138
    Width = 89
    Height = 23
    TabOrder = 4
  end
  object Edit4: TEdit
    Left = 280
    Top = 189
    Width = 89
    Height = 23
    TabOrder = 5
    Visible = False
  end
  object Edit5: TEdit
    Left = 448
    Top = 45
    Width = 89
    Height = 23
    TabOrder = 6
  end
  object Edit6: TEdit
    Left = 448
    Top = 93
    Width = 89
    Height = 23
    TabOrder = 7
  end
  object Button1: TButton
    Left = 393
    Top = 137
    Width = 90
    Height = 25
    Caption = #1056#1086#1079#1074#39#1103#1079#1072#1090#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 8
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 504
    Top = 137
    Width = 90
    Height = 25
    Caption = #1054#1095#1080#1089#1090#1080#1090#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 9
    OnClick = Button2Click
  end
  object BitBtn1: TBitBtn
    Left = 447
    Top = 188
    Width = 90
    Height = 25
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    Kind = bkClose
    NumGlyphs = 2
    ParentFont = False
    TabOrder = 10
  end
  object CheckBox1: TCheckBox
    Left = 560
    Top = 71
    Width = 161
    Height = 17
    Caption = #1060#1086#1088#1084#1072#1090#1085#1077' '#1074#1080#1074#1077#1076#1077#1085#1085#1103
    TabOrder = 11
  end
end
