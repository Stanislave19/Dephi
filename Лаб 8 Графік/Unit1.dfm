object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Action1'
  ClientHeight = 731
  ClientWidth = 1505
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Visible = True
  OnCreate = FormCreate
  OnResize = FormResize
  TextHeight = 15
  object Image1: TImage
    Left = 406
    Top = 0
    Width = 1099
    Height = 731
    Margins.Right = 1000
    Align = alClient
    Anchors = []
    Stretch = True
    ExplicitHeight = 500
  end
  object Label1: TLabel
    Left = 3
    Top = 43
    Width = 23
    Height = 15
    Caption = 'al = '
  end
  object Label2: TLabel
    Left = 141
    Top = 43
    Width = 21
    Height = 15
    Caption = 'bl ='
  end
  object Label3: TLabel
    Left = 5
    Top = 83
    Width = 21
    Height = 15
    Caption = 'n = '
  end
  object Label4: TLabel
    Left = 8
    Top = 128
    Width = 141
    Height = 15
    Caption = #1058#1086#1074#1097#1080#1085#1072' '#1086#1089#1077#1081' '#1082#1086#1086#1088#1076#1080#1085#1072#1090
  end
  object Label5: TLabel
    Left = 8
    Top = 160
    Width = 116
    Height = 15
    Caption = #1058#1086#1074#1097#1080#1085#1072' '#1083#1110#1085#1110#1111' '#1075#1088#1072#1090#1082#1080
  end
  object Label6: TLabel
    Left = 8
    Top = 192
    Width = 122
    Height = 15
    Caption = #1058#1086#1074#1097#1080#1085#1072' '#1083#1110#1085#1110#1111' '#1075#1088#1072#1092#1110#1082#1072
  end
  object Label7: TLabel
    Left = 88
    Top = 8
    Width = 74
    Height = 15
    Caption = #1052#1077#1078#1110' '#1075#1088#1072#1092#1110#1082#1072
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 406
    Height = 731
    Align = alLeft
    TabOrder = 19
    ExplicitHeight = 723
  end
  object Edit1: TEdit
    Left = 32
    Top = 40
    Width = 89
    Height = 23
    TabOrder = 0
  end
  object Edit2: TEdit
    Left = 168
    Top = 40
    Width = 89
    Height = 23
    TabOrder = 1
  end
  object Edit3: TEdit
    Left = 32
    Top = 80
    Width = 89
    Height = 23
    TabOrder = 2
  end
  object Button1: TButton
    Left = 16
    Top = 368
    Width = 156
    Height = 65
    Caption = #1053#1072#1084#1072#1083#1102#1074#1072#1090#1080' '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -18
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 16
    Top = 439
    Width = 156
    Height = 66
    Caption = #1054#1095#1080#1089#1090#1080#1090#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    OnClick = Button2Click
  end
  object BitBtn1: TBitBtn
    Left = 55
    Top = 511
    Width = 75
    Height = 25
    Kind = bkClose
    NumGlyphs = 2
    TabOrder = 5
  end
  object Button3: TButton
    Left = 8
    Top = 224
    Width = 81
    Height = 25
    Caption = #1050#1086#1083#1110#1088' '#1092#1086#1085#1091
    TabOrder = 6
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 8
    Top = 272
    Width = 81
    Height = 25
    Caption = #1050#1086#1083#1110#1088' '#1075#1088#1072#1090#1082#1080
    TabOrder = 7
    OnClick = Button4Click
  end
  object Button5: TButton
    Left = 8
    Top = 320
    Width = 81
    Height = 25
    Caption = #1050#1086#1083#1110#1088' '#1083#1110#1085#1110#1111
    TabOrder = 8
    OnClick = Button5Click
  end
  object CheckBox1: TCheckBox
    Left = 104
    Top = 228
    Width = 68
    Height = 17
    Caption = #1043#1088#1072#1090#1082#1072
    Checked = True
    State = cbChecked
    TabOrder = 9
  end
  object CheckBox2: TCheckBox
    Left = 104
    Top = 276
    Width = 42
    Height = 17
    Caption = #1054#1089#1110
    Checked = True
    State = cbChecked
    TabOrder = 10
  end
  object CheckBox3: TCheckBox
    Left = 104
    Top = 324
    Width = 58
    Height = 17
    Caption = #1043#1088#1072#1092#1110#1082
    Checked = True
    State = cbChecked
    TabOrder = 11
  end
  object SpinEdit1: TSpinEdit
    Left = 152
    Top = 125
    Width = 33
    Height = 24
    MaxValue = 0
    MinValue = 0
    TabOrder = 12
    Value = 1
  end
  object SpinEdit2: TSpinEdit
    Left = 152
    Top = 155
    Width = 33
    Height = 24
    MaxValue = 0
    MinValue = 0
    TabOrder = 13
    Value = 1
  end
  object SpinEdit3: TSpinEdit
    Left = 153
    Top = 185
    Width = 32
    Height = 24
    MaxValue = 0
    MinValue = 0
    TabOrder = 14
    Value = 1
  end
  object CheckBox4: TCheckBox
    Left = 178
    Top = 228
    Width = 128
    Height = 17
    Caption = #1043#1088#1072#1092#1110#1082' 2 y=x cos(x)'
    TabOrder = 15
  end
  object Button6: TButton
    Left = 178
    Top = 251
    Width = 97
    Height = 25
    Caption = #1050#1086#1083#1110#1088' 2 '#1075#1088#1072#1092#1110#1082#1072
    TabOrder = 16
    OnClick = Button6Click
  end
  object RadioGroup1: TRadioGroup
    Left = 8
    Top = 542
    Width = 185
    Height = 105
    Caption = #1057#1080#1089#1090#1077#1084#1072
    ItemIndex = 0
    Items.Strings = (
      #1044#1077#1082#1072#1088#1090#1086#1074#1072' '#1089#1080#1089#1090#1077#1084#1072
      #1055#1086#1083#1103#1088#1085#1072' '#1089#1080#1089#1090#1077#1084#1072)
    TabOrder = 17
    OnClick = RadioGroup1Click
  end
  object GroupBox1: TGroupBox
    Left = 199
    Top = 526
    Width = 194
    Height = 179
    Caption = #1053#1072#1083#1072#1096#1090#1091#1074#1072#1085#1085#1103' '#1087#1086#1083#1103#1088#1085#1086#1111' '#1089#1080#1089#1090#1077#1084#1080
    TabOrder = 18
    Visible = False
    object Label8: TLabel
      Left = 3
      Top = 143
      Width = 75
      Height = 15
      Caption = #1055#1072#1088#1072#1084#1077#1090#1088' k ='
    end
    object RadioGroup2: TRadioGroup
      Left = 0
      Top = 19
      Width = 155
      Height = 105
      Caption = #1043#1088#1072#1092#1110#1082#1080
      ItemIndex = 0
      Items.Strings = (
        #1050#1072#1088#1076#1110#1086#1111#1076#1072
        #1055#1086#1083#1103#1088#1085#1072' '#1088#1086#1079#1072
        #1040#1088#1093#1110#1084#1077#1076#1086#1074#1072' '#1089#1087#1110#1088#1072#1083#1100'.')
      TabOrder = 0
    end
    object Edit4: TEdit
      Left = 84
      Top = 137
      Width = 57
      Height = 23
      TabOrder = 1
    end
  end
  object ColorDialog1: TColorDialog
    Left = 248
    Top = 424
  end
  object ColorDialog2: TColorDialog
    Left = 216
    Top = 384
  end
  object ColorDialog3: TColorDialog
    Left = 248
    Top = 416
  end
  object ActionList1: TActionList
    Left = 248
    Top = 384
    object Action1: TAction
      Caption = 'Action1'
    end
  end
  object ColorDialog4: TColorDialog
    Left = 216
    Top = 416
  end
end
