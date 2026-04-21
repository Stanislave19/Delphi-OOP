unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TSmartPrinter = class
  public
  procedure ShowData(msg: string); overload;
  procedure ShowData(num: Integer); overload;
  end;
  TForm1 = class(TForm)
    Button1: TButton;
    Edit1: TEdit;
    Label1: TLabel;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TSmartPrinter.ShowData(msg: string);
begin
  ShowMessage('Ваш текст: ' + msg);
end;

procedure TSmartPrinter.ShowData(num: Integer);
begin
  ShowMessage('Квадрат числа: ' + IntToStr(num * num));
end;

procedure TForm1.Button1Click(Sender: TObject);
var ValueInt: Integer;
    Printer: TSmartPrinter;
begin
Printer := TSmartPrinter.Create;
  if TryStrToInt(Edit1.Text, ValueInt) then
      Printer.ShowData(ValueInt)
  else
      Printer.ShowData(Edit1.Text);
end;

end.
