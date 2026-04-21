unit DerivedPetsU;

interface
uses SysUtils, PetU, VetU;

type
  TDog = class(TPet)
  private
    FBreed: string;
    FIsTrained: Boolean;
    FPassport: TVetPassport;
  public
    constructor CreateDog(AName: string; AAge, AWeight: Real; ABreed: string;
                          ATrained: Boolean; AChipID, ADate: string);
    procedure DisplayDogInfo;
  end;

implementation

constructor TDog.CreateDog(AName: string; AAge, AWeight: Real; ABreed: string;
                           ATrained: Boolean; AChipID, ADate: string);
begin
  inherited CreateFull(AName, 'Пес', AAge, AWeight);
  FBreed := ABreed;
  FIsTrained := ATrained;
  FPassport := TVetPassport.CreatePassport(AChipID, ADate);
end;

procedure TDog.DisplayDogInfo;
begin
  Writeln('--- Данi про собаку ---');
  DisplayBaseInfo;
  FPassport.DisplayPassportData;
  Writeln('Порода: ', FBreed);
  if FIsTrained then Writeln('Дресирування: Пройдено')
                else Writeln('Дресирування: Не пройдено');
  Writeln('-----------------------');
end;

end.
