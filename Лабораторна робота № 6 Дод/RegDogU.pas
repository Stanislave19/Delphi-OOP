unit RegDogU;

interface
uses SysUtils, DogU;

type
  TRegisteredDog = class(TDog)
  protected
    FChipID: string;
    FDateOfIssue: string;
  public
    constructor Create(AName: string; AAge, AWeight: Real; ABreed: string;
                       ATrained: Boolean; AChipID, ADate: string);
    function GetPassportInfo: string;
  end;

implementation

constructor TRegisteredDog.Create(AName: string; AAge, AWeight: Real; ABreed: string;
                                  ATrained: Boolean; AChipID, ADate: string);
begin
  inherited Create(AName, AAge, AWeight, ABreed, ATrained);
  FChipID := AChipID;
  FDateOfIssue := ADate;
end;

function TRegisteredDog.GetPassportInfo: string;
begin
  Result := 'Чiп: ' + FChipID + ', Виданий: ' + FDateOfIssue;
end;

end.
