object Form2: TForm2
  Left = 0
  Top = 0
  Caption = #25105#30340#25353#38190#31934#28789#23567#24037#20855
  ClientHeight = 389
  ClientWidth = 635
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 16
    Top = 24
    Width = 329
    Height = 129
    Caption = #33719#21462#24819#35201#21333#20987#20301#32622#30340#22352#26631#65306
    TabOrder = 0
    object lblStatus: TLabel
      Left = 32
      Top = 88
      Width = 41
      Height = 13
      Caption = 'lblStatus'
    end
    object LabeledEdit1: TLabeledEdit
      Left = 32
      Top = 40
      Width = 121
      Height = 24
      Color = 9159884
      EditLabel.Width = 54
      EditLabel.Height = 13
      EditLabel.Caption = #24038#65288'X'#65289#65306
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object LabeledEdit2: TLabeledEdit
      Left = 184
      Top = 40
      Width = 121
      Height = 24
      Color = 6488064
      EditLabel.Width = 54
      EditLabel.Height = 13
      EditLabel.Caption = #39030#65288'Y'#65289#65306
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object btnStart: TButton
      Left = 216
      Top = 83
      Width = 89
      Height = 25
      Caption = #24320#22987#21462#22352#26631
      TabOrder = 2
      OnClick = btnStartClick
    end
  end
  object Button1: TButton
    Left = 232
    Top = 168
    Width = 75
    Height = 25
    Caption = #20572#27490#36816#34892
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 86
    Top = 192
    Width = 75
    Height = 25
    Caption = #21462#39068#33394#20540
    TabOrder = 2
    OnClick = Button2Click
  end
  object Memo1: TMemo
    Left = 24
    Top = 224
    Width = 161
    Height = 153
    Lines.Strings = (
      'Memo1')
    ScrollBars = ssVertical
    TabOrder = 3
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 6000
    OnTimer = Timer1Timer
    Left = 392
    Top = 16
  end
  object Timer2: TTimer
    OnTimer = Timer2Timer
    Left = 416
    Top = 136
  end
end
