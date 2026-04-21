unit OwnerU;

interface
uses SysUtils, DerivedPetsU;

type
  TOwner = class
  private
    FOwnerName: string;
    FGuardDog: TDog;
  public
    constructor CreateOwner(AName: string);
    procedure ShowMyZoo;
  end;

implementation

constructor TOwner.CreateOwner(AName: string);
begin
  FOwnerName := AName;
  FGuardDog := TDog.CreateDog('Рекс', 2.0, 35.5, 'Нiмецька вiвчарка', True,
                              'UA-2026-112233', '11.03.2024');
end;

procedure TOwner.ShowMyZoo;
begin
  Writeln('Власник: ', FOwnerName);
  Writeln('Мої тварини:');
  FGuardDog.DisplayDogInfo;
end;

end.
