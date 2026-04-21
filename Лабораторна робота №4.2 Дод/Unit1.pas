unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, Vcl.StdCtrls;

type

TAnimal = class
  public
    function Speak: string; virtual; abstract;
  end;

  TCat = class(TAnimal)
  public
    function Speak: string; override;
  end;

  TDog = class(TAnimal)
  public
    function Speak: string; override;
  end;

  TCow = class(TAnimal)
  public
    function Speak: string; override;
  end;

  TForm1 = class(TForm)
    lblSound: TLabel;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    BitBtn1: TBitBtn;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

function TCat.Speak: string;
begin
  Result := 'Мяу!';
end;

function TDog.Speak: string;
begin
  Result := 'Гав! Гав!';
end;

function TCow.Speak: string;
begin
  Result := 'Муууу!';
end;

procedure TForm1.Button1Click(Sender: TObject);
var
  Animal: TAnimal;
begin
  Animal := TCat.Create;
  lblSound.Caption := 'Кіт каже: ' + Animal.Speak;
end;

procedure TForm1.Button2Click(Sender: TObject);
var
  Animal: TAnimal;
begin
  Animal := TDog.Create;
  lblSound.Caption := 'Собака каже: ' + Animal.Speak;
end;

procedure TForm1.Button3Click(Sender: TObject);
var
  Animal: TAnimal;
begin
  Animal := TCow.Create;
  lblSound.Caption := 'Корова каже: ' + Animal.Speak;
end;

end.
