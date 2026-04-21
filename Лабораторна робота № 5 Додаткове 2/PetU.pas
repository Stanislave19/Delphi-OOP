unit PetU;

interface
uses SysUtils;

type
  TPet = class
  protected
    FName: string;
    FAnimalType: string;
    FAge: Real;
    FWeight: Real;
  public
    constructor CreateFull(AName, AType: string; AAge, AWeight: Real);
    procedure DisplayBaseInfo;
  end;

implementation

constructor TPet.CreateFull(AName, AType: string; AAge, AWeight: Real);
begin
  FName := AName;
  FAnimalType := AType;
  FAge := AAge;
  FWeight := AWeight;
end;

procedure TPet.DisplayBaseInfo;
begin
  Writeln('Iм''я: ', FName, ' | Вiк: ', FAge:0:1, ' | Вага: ', FWeight:0:1, ' кг');
end;

end.
