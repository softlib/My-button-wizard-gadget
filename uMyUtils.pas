unit uMyUtils;

interface
uses windows,messages;

procedure ClickMouseAt(sX,sY:integer);
procedure MoveMouseTo(Point:TPoint);
procedure ClickButton(btn:Thandle);

implementation

procedure ClickMouseAt(sX,sY:integer);
begin
  //模拟单击鼠标一次
  SetCursorPos(sX,sY);
  mouse_event(MOUSEEVENTF_LEFTDOWN, sX, sY, 0, 0);
  mouse_event(MOUSEEVENTF_LEFTUP, sX, sY, 0, 0);
end;

procedure MoveMouseTo(Point:TPoint);
begin
   SetCursorPos(Point.X,Point.Y);//移动鼠标
   Mouse_event(MOUSEEVENTF_LEFTDOWN,0,0,0,0);//模拟鼠标按下左键后松开
   Mouse_event(MOUSEEVENTF_LEFTUP,0,0,0,0);
end;

procedure ClickButton(btn:Thandle);
begin
  postMessage(btn,WM_LBUTTONDOWN,VK_LBUTTON,0);   //  MK_LBUTTON   0231028E    $1f0028
  postMessage(btn,WM_LBUTTONUP,0,0);
  postMessage(btn,WM_LBUTTONDOWN,VK_LBUTTON,0);   //  MK_LBUTTON   0231028E    $1f0028
  postMessage(btn,WM_LBUTTONUP,0,0);
end;



end.
