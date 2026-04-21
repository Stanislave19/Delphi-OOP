program Project1;
{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  PetU in 'PetU.pas',
  DogU in 'DogU.pas',
  RegDogU in 'RegDogU.pas';

type
  TPetArray = array[1..3] of TPet;

var
  Pets: TPetArray;
  i: Integer;

begin
  Pets[1] := TPet.Create('Кiт Мурзiк', 3.0, 4.5);

  Pets[2] := TDog.Create('Пес Рекс', 5.0, 12.0, 'Дворняга', False);

  Pets[3] := TRegisteredDog.Create('Долар', 2.0, 35.5, 'Вiвчарка', True, 'UA-2024-112233', '11.03.2024');

  for i := 1 to 3 do
    Writeln('Pets[', i, '] = ', Pets[i].GetInfo);

  Writeln('Данi паспорта (Pets[3]): ', TRegisteredDog(Pets[3]).GetPassportInfo);

  Readln;
end.
