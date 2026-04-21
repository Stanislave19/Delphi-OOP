unit PetU;

interface
uses SysUtils;

type
  TPet = class
  protected
    FName: string;
    FAge: Real;
    FWeight: Real;
  public
    constructor Create(AName: string; AAge, AWeight: Real);
    function GetInfo: string; virtual;
  end;

implementation

constructor TPet.Create(AName: string; AAge, AWeight: Real);
begin
  FName := AName;
  FAge := AAge;
  FWeight := AWeight;
end;

function TPet.GetInfo: string;
begin
  Result := 'Iм''я: ' + FName + ' (Вiк: ' + FloatToStr(FAge) + ', Вага: ' + FloatToStr(FWeight) + ')';
end;

end.
