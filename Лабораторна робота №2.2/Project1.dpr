program Project1;

{$APPTYPE CONSOLE}
{$R *.res}

uses

  System.SysUtils,
  PetU in 'PetU.pas',
  DerivedPetsU in 'DerivedPetsU.pas';

var
  GuardDog: TDog;
  Eagle: TBird;

begin
  //Демонстрація роботи з класом TDog
  GuardDog := TDog.CreateDog('Рекс', 2.0, 35.5, 'Нiмецька вiвчарка', False);
  GuardDog.DisplayDogInfo;
  Writeln('Собака пройшов курс дресирування...');
  GuardDog.SetTrainedStatus(True);
  GuardDog.DisplayDogInfo;
  //  Демонстрація роботи з класом TBird
  Eagle := TBird.CreateBird('Беркут', 4.5, 5.2, 'Хижий птах', 2.10);
  Eagle.DisplayBirdInfo;
  Readln;
end.
