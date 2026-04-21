unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs;

type
  TAnimal = class
  Public
    name: String;
  Published
    Constructor Create(name: String);
  end;

  TCat = class(TAnimal);
  TDog = class(TAnimal);

  TForm1 = class(TForm)
    procedure FormCreate(Sender: TObject);
  private
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

Constructor TAnimal.Create(name: String);
Begin
  Self.name := name;
end;

procedure TForm1.FormCreate(Sender: TObject);
Var
  animal: TAnimal;
  cat: TCat;
  dog: TDog;
begin
  cat := TCat.Create('Мурзик');
  dog := TDog.Create('Рекс');

  If cat is TAnimal then
    ShowMessage(cat.name + ' - це тварина');

  If dog is TAnimal then
    ShowMessage(dog.name + ' - це тварина');

  animal := cat;

  If animal is TCat then
    ShowMessage(cat.name + ' - це кіт');

  If animal is TDog
    then ShowMessage(cat.name + ' - це собака')
    else ShowMessage(cat.name + ' - це не собака!');
end;

end.
