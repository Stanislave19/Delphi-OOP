unit Random;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Random;

type
  TForm1 = class(TForm)
    Random1: TRandom;
    Button1: TButton;
    procedure Random1GetMax(Sender: TObject);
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

procedure TForm1.Button1Click(Sender: TObject);
begin
Random1.GetNumber;
end;

procedure TForm1.Random1GetMax(Sender: TObject);
begin
Form1.Caption:=' Event GetMax ';
end;

end.
