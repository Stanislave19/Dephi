object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'Form2'
  ClientHeight = 639
  ClientWidth = 908
  Color = clAliceblue
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnResize = FormResize
  TextHeight = 15
  object Image1: TImage
    Left = 369
    Top = 0
    Width = 539
    Height = 639
    Align = alClient
    Proportional = True
    Stretch = True
    ExplicitLeft = 375
    ExplicitTop = 8
    ExplicitWidth = 626
    ExplicitHeight = 637
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 369
    Height = 639
    Align = alLeft
    Anchors = [akLeft, akBottom]
    TabOrder = 0
    ExplicitHeight = 631
    DesignSize = (
      369
      639)
    object Label7: TLabel
      Left = 120
      Top = 40
      Width = 84
      Height = 15
      Anchors = [akLeft]
      Caption = #1052#1077#1078#1110' '#1087#1086' '#1086#1089#1110' '#1054#1061
    end
    object Label6: TLabel
      Left = 8
      Top = 361
      Width = 96
      Height = 15
      Anchors = [akLeft]
      Caption = #1058#1086#1074#1097#1080#1085#1072' '#1075#1088#1072#1092#1110#1082#1072
    end
    object Label5: TLabel
      Left = 8
      Top = 313
      Width = 120
      Height = 15
      Anchors = [akLeft]
      Caption = #1058#1086#1074#1097#1080#1085#1072' '#1083#1110#1085#1110#1081' '#1075#1088#1072#1090#1082#1080
    end
    object Label4: TLabel
      Left = 8
      Top = 268
      Width = 141
      Height = 15
      Anchors = [akLeft]
      Caption = #1058#1086#1074#1097#1080#1085#1072' '#1086#1089#1077#1081' '#1082#1086#1086#1088#1076#1080#1085#1072#1090
    end
    object Label3: TLabel
      Left = 39
      Top = 152
      Width = 15
      Height = 15
      Anchors = [akLeft]
      Caption = 'n='
    end
    object Label2: TLabel
      Left = 39
      Top = 107
      Width = 15
      Height = 15
      Anchors = [akLeft]
      Caption = 'b='
    end
    object Label1: TLabel
      Left = 39
      Top = 67
      Width = 14
      Height = 15
      Anchors = [akLeft]
      Caption = #1072'='
    end
    object SpinEdit1: TSpinEdit
      Left = 160
      Top = 265
      Width = 121
      Height = 24
      Anchors = [akLeft]
      MaxValue = 30
      MinValue = 2
      TabOrder = 0
      Value = 2
      ExplicitTop = 262
    end
    object SpinEdit2: TSpinEdit
      Left = 160
      Top = 310
      Width = 121
      Height = 24
      Anchors = [akLeft]
      MaxValue = 30
      MinValue = 1
      TabOrder = 1
      Value = 1
      ExplicitTop = 306
    end
    object SpinEdit3: TSpinEdit
      Left = 160
      Top = 358
      Width = 121
      Height = 24
      Anchors = [akLeft]
      MaxValue = 30
      MinValue = 1
      TabOrder = 2
      Value = 1
      ExplicitTop = 353
    end
    object Edit1: TEdit
      Left = 136
      Top = 64
      Width = 121
      Height = 23
      Anchors = [akLeft]
      TabOrder = 3
      Text = '-15'
      ExplicitTop = 63
    end
    object Edit3: TEdit
      Left = 136
      Top = 150
      Width = 121
      Height = 23
      Anchors = [akLeft]
      TabOrder = 4
      Text = '800'
      ExplicitTop = 148
    end
    object Edit2: TEdit
      Left = 136
      Top = 104
      Width = 121
      Height = 23
      Anchors = [akLeft]
      TabOrder = 5
      Text = '15'
      ExplicitTop = 103
    end
    object CheckBox5: TCheckBox
      Left = 151
      Top = 206
      Width = 97
      Height = 17
      Anchors = [akLeft]
      Caption = 'x*sin(x)'
      TabOrder = 6
      ExplicitTop = 203
    end
    object CheckBox4: TCheckBox
      Left = 30
      Top = 206
      Width = 97
      Height = 17
      Anchors = [akLeft]
      Caption = 'x*cos(x)'
      Checked = True
      State = cbChecked
      TabOrder = 7
      ExplicitTop = 203
    end
    object CheckBox3: TCheckBox
      Left = 184
      Top = 434
      Width = 97
      Height = 17
      Anchors = [akLeft]
      Caption = #1043#1088#1072#1092#1110#1082
      TabOrder = 8
    end
    object CheckBox2: TCheckBox
      Left = 184
      Top = 411
      Width = 97
      Height = 17
      Anchors = [akLeft]
      Caption = #1054#1089#1110
      TabOrder = 9
    end
    object Button6: TButton
      Left = 8
      Top = 428
      Width = 137
      Height = 25
      Anchors = [akLeft]
      Caption = #1050#1086#1083#1110#1088' '#1075#1088#1072#1090#1082#1080' '#1110' '#1086#1089#1077#1081
      TabOrder = 10
      OnClick = Button6Click
    end
    object CheckBox1: TCheckBox
      Left = 184
      Top = 388
      Width = 97
      Height = 17
      Anchors = [akLeft]
      Caption = #1043#1088#1072#1090#1082#1072
      TabOrder = 11
    end
    object Button5: TButton
      Left = 151
      Top = 229
      Width = 75
      Height = 25
      Anchors = [akLeft]
      Caption = #1050#1086#1083#1110#1088' '#1092'2'
      TabOrder = 12
      OnClick = Button5Click
      ExplicitTop = 226
    end
    object Button4: TButton
      Left = 8
      Top = 237
      Width = 75
      Height = 25
      Anchors = [akLeft]
      Caption = #1050#1086#1083#1110#1088' '#1092'1'
      TabOrder = 13
      OnClick = Button4Click
      ExplicitTop = 234
    end
    object Button3: TButton
      Left = 8
      Top = 398
      Width = 137
      Height = 21
      Anchors = [akLeft]
      Caption = #1050#1086#1083#1110#1088' '#1092#1086#1085#1091
      ParentShowHint = False
      ShowHint = False
      TabOrder = 14
      OnClick = Button3Click
    end
    object Button2: TButton
      Left = 120
      Top = 459
      Width = 90
      Height = 41
      Anchors = [akLeft]
      Caption = #1054#1095#1080#1089#1090#1080#1090#1080
      TabOrder = 15
      OnClick = Button2Click
    end
    object Button1: TButton
      Left = 5
      Top = 459
      Width = 99
      Height = 41
      Anchors = [akLeft]
      Caption = #1053#1072#1084#1072#1083#1102#1074#1072#1090#1080
      TabOrder = 16
      OnClick = Button1Click
    end
    object BitBtn1: TBitBtn
      Left = 70
      Top = 506
      Width = 75
      Height = 25
      Anchors = [akLeft]
      Caption = #1047#1072#1082#1088#1080#1090#1080
      TabOrder = 17
      OnClick = BitBtn1Click
    end
    object RadioGroup1: TRadioGroup
      Left = 0
      Top = 534
      Width = 185
      Height = 105
      Caption = #1057#1080#1089#1090#1077#1084#1072
      Items.Strings = (
        #1044#1077#1082#1072#1088#1090#1086#1074#1072' '#1089#1080#1089#1090#1077#1084#1072
        #1055#1086#1083#1103#1088#1085#1072' '#1089#1080#1089#1090#1077#1084#1072)
      TabOrder = 18
    end
  end
  object ActionList1: TActionList
    Left = 80
    Top = 744
  end
  object ColorDialog1: TColorDialog
    Left = 280
    Top = 744
  end
  object ColorDialog2: TColorDialog
    Left = 448
    Top = 760
  end
  object ColorDialog3: TColorDialog
    Left = 568
    Top = 760
  end
  object ColorDialog4: TColorDialog
    Left = 296
    Top = 96
  end
end
