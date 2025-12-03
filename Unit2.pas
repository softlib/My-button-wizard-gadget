unit Unit2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs
  ,MouseHook, Vcl.StdCtrls, Vcl.ExtCtrls
  ;

type
  TForm2 = class(TForm)
    GroupBox1: TGroupBox;
    LabeledEdit1: TLabeledEdit;
    LabeledEdit2: TLabeledEdit;
    btnStart: TButton;
    lblStatus: TLabel;
    Button1: TButton;
    Timer1: TTimer;
    Timer2: TTimer;
    Button2: TButton;
    Memo1: TMemo;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnStartClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    mhook: TMouseHook;
    Clickpos: TPoint; //鼠标当前所在的位置坐标点对象
    procedure HookMouseMove(const h: HWND; const X, Y: Integer);
  end;

var
  Form2: TForm2;

implementation
uses uMyUtils,SIMouseKeyboard,MyIOUtils;

{$R *.dfm}

{ TForm2 }

procedure TForm2.btnStartClick(Sender: TObject);
begin
if btnStart.Caption = '开始取坐标' then
  begin
    if mhook.Start then
    begin
      btnStart.Caption := '停止取坐标';
      lblStatus.caption:='提示：按下回车键可停止取坐标！';
      lblStatus.Font.Color:=clBlue;
    end;
  end
  else
  begin
    mhook.Stop;
    btnStart.Caption := '开始取坐标';
    lblStatus.caption:='准备就绪';
    lblStatus.Font.Color:=clblack;
    if ''<>trim(LabeledEdit1.Text) then
      Timer1.Enabled:=true;
  end;
end;

procedure TForm2.Button1Click(Sender: TObject);
begin
  Timer1.Enabled:=false;
end;



procedure TForm2.FormCreate(Sender: TObject);
begin
 mhook := TMouseHook.Create;
 mhook.DLLName := 'mousehook.dll';
 mhook.Blocked := False;
 mhook.OnMouseMove := HookMouseMove;
 lblStatus.caption:='准备就绪';
end;

procedure TForm2.FormDestroy(Sender: TObject);
begin
 mhook.Free;
end;

procedure TForm2.HookMouseMove(const h: HWND; const X, Y: Integer);
begin
  getcursorpos(Clickpos);
  if  btnStart.Caption = '停止取坐标' then
   begin
    LabeledEdit1.Text := inttostr(Clickpos.X);
    LabeledEdit2.Text := inttostr(Clickpos.Y);
   end
end;

procedure TForm2.Timer1Timer(Sender: TObject);
var
  WX_Handle:thandle;
begin
 Timer1.Enabled:=false;

 if findwindow('H5SubscriptionProfileWnd','公众号')>0 then  //打开了公众号
 begin
   if ''<>trim(LabeledEdit1.Text) then
   begin
    uMyUtils.ClickMouseAt(strtoint(LabeledEdit1.Text),strtoint(LabeledEdit2.Text));
     sleep(500);
     TThread.CreateAnonymousThread(procedure
     var WX_Handle:thandle;
     begin
        sleep(10000);
        WX_Handle:=findwindow('CefWebViewWnd','微信');  //用微信登录了公众号
        if WX_Handle>0 then
           sendmessage(WX_Handle,WM_CLOSE,0,0);
     end).Start;
   end;
 end;
 sleep(5000);
 Timer1.Enabled:=true;
end;

function GetHexColorAt():string;
var
 dc:HDC;
 RGB:COLORREF;
 pt:TPoint;
begin  //获取屏幕上某个坐标处（例如：605,157）的颜色值   $4EBB00    $F7F7F7
  result:='';
  pt.X:=21;
  pt.Y:=34;
  try
    if findwindow('Search2Wnd','搜一搜')>0 then
    begin
     winapi.Windows.SetForegroundWindow(findwindow('Search2Wnd','搜一搜'));
     dc:=GetDC(findwindow('Search2Wnd','搜一搜'));
   //  GetCursorPos(pt);
     if dc>0 then
     begin
      RGB:=GetPixel(dc,pt.X,pt.Y);
      Result:= format('$%.6x', [RGB]);
     end;
    end;
  finally
    releaseDC(0,dc);
  end;
end;

procedure ClickSearchBox();
var
 mp:TPoint;
begin
 mp.X:=screen.WorkAreaWidth div 2-80 ;
 mp.Y:=((screen.WorkAreaHeight div 2) div 2)-36;
 uMyUtils.MoveMouseTo(mp);
end;

procedure ClearSearchBox();
var
 mp:TPoint;
begin
 mp.X:=screen.WorkAreaWidth div 2+180 ;
 mp.Y:=((screen.WorkAreaHeight div 2) div 2)-36;
 uMyUtils.MoveMouseTo(mp);
end;

procedure SelectSearchOption();
var
 mp:TPoint;
begin
 mp.X:=screen.WorkAreaWidth div 2-80 ;
 mp.Y:=((screen.WorkAreaHeight div 2) div 2);
 uMyUtils.MoveMouseTo(mp);
end;

procedure ClickTargetArea();
var
 mp:TPoint;
begin
 mp.X:=screen.WorkAreaWidth div 2-80 ;
 mp.Y:=((screen.WorkAreaHeight div 2) div 2)+100;
 uMyUtils.MoveMouseTo(mp);
end;

procedure Follow_Official_Account();
var
 mp:TPoint;
begin //关注公众号
 mp.X:=screen.WorkAreaWidth div 2-90 ;
 mp.Y:=(screen.WorkAreaHeight div 2)-80;
 uMyUtils.MoveMouseTo(mp);
end;

procedure TForm2.Timer2Timer(Sender: TObject);
var
  hSearch,hActive:THandle;
begin// Exit;
  hSearch:=0;
  hActive:= 0;
  Timer2.Enabled:=false;
  while hSearch=0 do
  begin
    application.ProcessMessages; sleep(100);
    hSearch:=findwindow('Search2Wnd','搜一搜');
    hActive:= winapi.Windows.GetForegroundWindow;
  end;

  if (hSearch>0) and (hActive=hSearch) then
    begin
       //输入公众号名称

       // showmessage('输入公众号名称');
        SelectSearchOption();
        sleep(1000);
        ClearSearchBox();
        sleep(300);
        ClickSearchBox();
        sleep(300);
        //在搜索框中输入“常州国家高新区"
       // SIKeyInput('ipyt1lgpeymusaq1',300); //这里是用五笔输入法打出来的文字
        TThread.CreateAnonymousThread(procedure begin
           MyIOUtils.AppendContentsToFile('colors.txt',  GetHexColorAt(),TEncoding.UTF8);
        end).Start;

        SIKeyInput('hhituqce1ddip',300); // 上海交通大学
        application.ProcessMessages;
        sleep(4400);
        //单击搜索到的公众号
        ClickTargetArea();

        //关注公众号
        sleep(2500);
        Follow_Official_Account();
        sleep(500);
    end
    else
    begin
      winapi.Windows.SetForegroundWindow(hSearch);
      Timer2.Enabled:=true;
    end;
end;



procedure TForm2.Button2Click(Sender: TObject);
var
 pt:TPoint;
begin
 pt.X:=21;
 pt.Y:=23;
 showmessage(GetHexColorAt());
end;

end.
