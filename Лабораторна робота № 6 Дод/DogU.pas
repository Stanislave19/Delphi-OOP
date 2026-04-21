unit DogU;

interface
uses SysUtils, PetU;

type
  TDog = class(TPet)
  protected
    FBreed: string;
    FIsTrained: Boolean;
  public
    constructor Create(AName: string; AAge, AWeight: Real; ABreed: string; ATrained: Boolean);
    function GetInfo: string; override;
  end;

implementation

constructor TDog.Create(AName: string; AAge, AWeight: Real; ABreed: string; ATrained: Boolean);
begin
  inherited Create(AName, AAge, AWeight);
  FBreed := ABreed;
  FIsTrained := ATrained;
end;

function TDog.GetInfo: string;
var
  TrainStr: string;
begin
  if FIsTrained then TrainStr := 'Так' else TrainStr := 'Нi';
  Result := (inherited GetInfo) + ' | Порода: ' + FBreed + ' | Дресирування: ' + TrainStr;
end;

end.
