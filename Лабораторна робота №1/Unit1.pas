unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, Vcl.StdCtrls,
  Vcl.Samples.Spin, Vcl.ExtCtrls;

type
 Vector = array [0..1000] of Real; // координати графіків
 Vec = array [0..50] of Real; //  коефіцієнти ряду Фур’є
  TForm1 = class(TForm)
    Image1: TImage;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    SpinEdit1: TSpinEdit;
    SpinEdit2: TSpinEdit;
    SpinEdit3: TSpinEdit;
    SpinEdit4: TSpinEdit;
    Button1: TButton;
    BitBtn1: TBitBtn;
    ComboBox1: TComboBox;
    Label11: TLabel;
    ComboBox2: TComboBox;
    Label12: TLabel;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  Xe, Ye: Vector; // координати табульованої періодичної функції
  Xg, Yg: Vector; // координати табульованої суми ряду Фур'є
  a, b, c: Vec; // коефіцієнти ряду Фур'є
  Ne, Ngr: Integer; // Ne = Ngr кількість точок обох графіків
  Ng: Integer; // кількість гармонік
  Tp: Real; // період функції
  al, bl: Real; // область визначення функції Tp = bl – al

implementation

{$R *.dfm}

Function f(x: Real): Real;
Begin
  case Form1.ComboBox1.ItemIndex of
    0: Result := Sin(x);
    1: if x < (al + (bl - al) / 2) then Result := 1 else Result := -1;
    2: Result := x / (bl - al);
    else Result := Sin(x);
  end;
End;


Procedure TabF(Var Xe: Vector; Var Ye: Vector);// табуляція функції
Var h: Real;
 i: Integer;
Begin
h := (bl - al) / Ne;
 Xe[0]:= al;
 For i := 0 to Ne - 1 do
 Begin
 Ye[i] := f(Xe[i]);
 Xe[i+1] := Xe[i] + h;
 End;
End;

Procedure Furje(Xe, Ye: Vector; Ne: Integer; var Yg: Vector);
Var i, k,Method : Integer;
 w, KOM, S, G, D: Real;
Begin
 Ng := StrToInt(Form1.Edit3.text); // вводимо кількість гармонік
 TP := bl - al; // TP – період функції
// Обчислення коефіцієнтів ряду Фур'є
 w := 2 * Pi / TP;
 For k := 1 to Ng do
 Begin
 KOM := k * w;
 G := 0.0; D := 0.0;
 if Form1.ComboBox2.ItemIndex = 0 then
 begin
     // ПРЯМОКУТНИКІВ
 For i := 1 to Ne - 1 do
 Begin
 S := KOM * Xe[i];
 G := G + Ye[i] * Cos(S);
 D := D + Ye[i] * Sin(S);
 End;
 end
 else
 begin
     //  ТРАПЕЦІЙ
 For i := 0 to Ne - 1 do
 Begin
 G := G + (Ye[i] * Cos(KOM * Xe[i]) + Ye[i+1] * Cos(KOM * Xe[i+1])) / 2;
 D := D + (Ye[i] * Sin(KOM * Xe[i]) + Ye[i+1] * Sin(KOM * Xe[i+1])) / 2;
 End;
 end;
a[k] := 2 * G / Ne;
b[k] := 2 * D / Ne;
c[k] := Sqrt(Sqr(a[k]) + Sqr(b[k]));
 End;
 a[0] := 0.0;
 For i := 1 to Ne - 1 do
 a[0] := a[0] + Ye[i];
 a[0] := a[0] / Ne;
 For i := 0 to Ne - 1 do // побудова і табуляція суми ряду Фур’є
 Begin
 S := 0; D := Xe[i] * w;
 For k := 1 to Ng do
 Begin
 KOM := k * D;
 S := S + b[k] * Sin(KOM) + a[k] * Cos(KOM);
 End;
 Yg[i] := a[0] + S;
 End;
End;
procedure TForm1.Button1Click(Sender: TObject);
var
  p, zx, zy, ay, bx, krx, kry, xx, yy, Gx, Gy: Real;
  i, j, krokx, kroky, drv, drm, visx, visy, L: Integer;
  minYg, maxYg, maxx, maxy, minx, miny, kx,maxc,w,  ky: Real;
Procedure Garm(Ng: Integer; c: Vec);
Var i, Krokx, x: Integer;
Begin
 Krokx := (Image1.ClientWidth - 2 * L) div Ng;
 maxc := c[1];
 For I := 2 to Ng do
 If c[i] > MaxC then MaxC := c[i];
 Ky := (Image1.ClientHeight div 2) / MaxC;
With Image1.Canvas do
Begin
 Pen.Color := clHighLight;
 Pen.Width := 2;
 MoveTo(L, L + 20 );
 LineTo(L + 10, L + 10);
 LineTo(L + 20, L + 20);
 MoveTo(L + 10, L + 10);
 LineTo(L + 10, Image1.ClientHeight - 50);
 LineTo(Image1.ClientWidth-20, Image1.ClientHeight-50);
 MoveTo(Image1.ClientWidth-40, Image1.ClientHeight-60);
 LineTo(Image1.ClientWidth-20, Image1.ClientHeight-50);
 LineTo(Image1.ClientWidth-40, Image1.ClientHeight-40);
 TextOut(L - 2, L ,'C');
 TextOut(ClientWidth - 50, ClientHeight - 25 ,'W');
 Pen.Color := clFuchsia;
 Pen.Width := 2;
 x := KrokX + 20;
 w := 2 * Pi /(bl - al);
 For i:= 1 to Ng do
 Begin
 MoveTo(Round(x)+3,Image1.ClientHeight-50);
 LineTo(Round(x)+3,Image1.ClientHeight - 50 - Round(ky * c[i]));
 TextOut(round(x), Image1.ClientHeight - Round(ky * c[i]) - 65,
 FloatToStrF(c[i],ffGeneral,0,0));
 Ellipse(Round(x),Image1.ClientHeight-53, Round(x)+5,Image1.ClientHeight-48);
 Ellipse(Round(x)+1,Image1.ClientHeight-50-Round(ky*c[i]),Round(x) + 7,
 Image1.ClientHeight-50-Round(ky*c[i]) + 5);
 x := x + KrokX;
 End;
 x := KrokX + 19;
TextOut(round(x), Image1.ClientHeight - 30,'W='+ FloatToStrF(w, ffGeneral,0,0));
End;
End;
Begin
Ne := StrToInt(Edit4.Text);
 Ngr:= Ne;
 al := StrToFloat(Form1.Edit1.Text);
 bl := StrToFloat(Form1.Edit2.Text);
 TabF( Xe, Ye); // табуляція заданої періодичної функції
 Furje(Xe,Ye,Ne,Yg); // обчислення коефіцієнтів ряду Фур'є і табуляція суми ряду
// Будуємо графіки обох функцій Ye(Xe) та Yg(Xe)
 L := 40; // відступ від країв компоненти TImage
 With Form1.Image1 do
 Begin
 Canvas.Pen.Width := 2;
 Canvas.Pen.Color := clBlue;
 Canvas.Pen.Style := psSolid;
 Canvas.Rectangle(1, 1, Width - 1, Height - 1);
 MinYg := Yg[0];
 MaxYg := Yg[0];
 For i := 1 to Ngr - 1 do
 Begin
 If MaxYg < Yg[i] then
 MaxYg := Yg[i];
 If MinYg > Yg[i] then
 MinYg := Yg[i];
 End;
 MinX := Xe[0]; MaxX := Xe[Ne-1];
 MinY := Ye[0]; MaxY := Ye[0];
 For i := 1 to Ne - 1 do
 Begin
 If MaxY< Ye[i] then MaxY := Ye[i];
If MinY> Ye[i] then MinY := Ye[i];
 End;
 If MaxY < MaxYg then
 MaxY := MaxYg;
 If MinY > MinYg then
 MinY := MinYg;
// Обчислюємо значення коефіцієнтів масштабування
 Kx := (Width - 2 * L) /(MaxX - MinX);
 Ky := (Height - 2 * L) /(MinY - MaxY);
 Zx := (Width * MinX - L * (MinX + MaxX)) / (MinX - MaxX);
 Zy := (Height * MaxY - L * (MinY + MaxY)) / (MaxY - MinY);
 End;
// Обчислюємо розташування плаваючих осей
If MinX * MaxX <= 0.0 then Gx := 0.0;
If (MinX * MaxX > 0.0) then Gx := MinX;
If (MinX * MaxX > 0.0) then Gx := MinX;
If (MinX * MaxX > 0.0) and (MinX < 0.0) then Gx := MaxX;
If MinY * MaxY <= 0.0 then Gy := 0.0;
If (MinY * MaxY > 0.0) and (MinY > 0.0) then Gy := MinY;
If (MinY * MaxY > 0.0) and (MinY < 0.0) then Gy := MaxY;
With Form1.Image1.Canvas do // ------------------------
Begin
 Pen.Color := clSilver;
 Pen.Width := SpinEdit3.Value;
 KrokX := (Width - 2 * L) div 10;
 KrokY := (Height - 2 * L) div 10;
 For i := 0 to 10 do
 Begin
 MoveTo(L, Round(Ky * Gy + Zy) + i * KrokY);
 LineTo(Width - L, Round(Ky * Gy + Zy) + i * KrokY);
 MoveTo(L, Round(Ky * Gy + Zy) - i * KrokY);
 LineTo(Width - L, Round(Ky * Gy + Zy) - i * KrokY);
 MoveTo(Round(Kx * Gx + Zx) + i * KrokX,L);
 LineTo(Round(Kx * Gx + Zx) + i * KrokX, Height - L);
 MoveTo(Round(Kx * Gx + Zx) - i * KrokX, L);
 LineTo(Round(Kx * Gx + Zx) - i * KrokX, Height - L);
 End;
xx := MinX;
yy := MaxY;
KrX := (MaxX - MinX) / 10.0;
KrY := (MaxY - MinY) / 10.0;
For i:= 0 to 9 do
 Begin
 TextOut(L + 4 + i * KrokX,
 Round(Ky * Gy + Zy) - L + 43, FloatToStrF(XX, ffGeneral, 2, 5));
 TextOut(Round(Kx*Gx+Zx)-L+10,
 L + i * KrokY - 5, FloatToStrF(YY, ffGeneral, 2, 5));
 Pen.Color:=clFuchsia;
 XX := XX + KrX;
 yy := yy - KrY;
 End;
 Pen.Style := psSolid; // малюємо плаваючі осі----------
 Pen.Color := clGreen;
 Pen.Width := SpinEdit2.Value;
 MoveTo(L, Round(Ky * Gy + Zy));
 LineTo(Round(Width - L), Round(Ky * Gy + Zy));
 MoveTo(Round(Kx * Gx + Zx), L);
 LineTo(Round(Kx * Gx + Zx), Round( Height - L));
Pen.Width := SpinEdit1.Value;
Pen.Color := clFuchsia;
MoveTo(Round(Kx * Xe[0]+Zx), Round(Ky * Ye[0] + Zy));
For i := 0 to Ne - 1 do
 LineTo(Round(Kx * Xe[i]+Zx), Round(Ky * Ye[i] + zy));
 Pen.Width:=SpinEdit2.Value;
 Pen.Color := clGreen;
 MoveTo(Round (Kx*Xe[0]+Zx), Round(Ky * Yg[0] + Zy));
For i := 0 to Ne - 1 do
 LineTo(Round (Kx*Xe[i]+Zx), Round(Ky * Yg[i] + Zy));
end;
 ShowMessage('Показати гармоніки ?');
 Image1.Picture := nil;
 Garm(Ng, c);
end;

END.
