unit DerivedPetsU;

interface

uses SysUtils, PetU;

type
  TDog = class(TPet)
  private
    FBreed: string;
    FIsTrained: Boolean;
  public
    constructor CreateDog(AName: string; AAge, AWeight: Real; ABreed: string; ATrained: Boolean);

    function GetBreed: string;
    function GetTrainedStatus: Boolean;
    procedure SetTrainedStatus(NewStatus: Boolean);
    procedure DisplayDogInfo;
  end;

  TBird = class(TPet)
  private

    FBirdType: string;
    FWingSpan: Real;

  public
    constructor CreateBird(AName: string; AAge, AWeight: Real; ABirdType: string; AWingSpan: Real);

    function GetBirdType: string;
    function GetWingSpan: Real;
    procedure DisplayBirdInfo;
  end;

implementation

constructor TDog.CreateDog(AName: string; AAge, AWeight: Real; ABreed: string; ATrained: Boolean);
begin
  inherited CreateFull(AName, 'Пес', AAge, AWeight);
  FBreed := ABreed;
  FIsTrained := ATrained;
end;

function TDog.GetBreed: string;
begin
  Result := FBreed;
end;

function TDog.GetTrainedStatus: Boolean;
begin
  Result := FIsTrained;
end;

procedure TDog.SetTrainedStatus(NewStatus: Boolean);
begin
  FIsTrained := NewStatus;
end;

procedure TDog.DisplayDogInfo;
begin
  Writeln('--- Данi про собаку ---');
  DisplayPassport;
  Writeln(' Порода:       ', FBreed);
  if FIsTrained then
    Writeln(' Дресирування: Пройдено')
  else
    Writeln(' Дресирування: Не пройдено');
  Writeln('-----------------------');
end;

constructor TBird.CreateBird(AName: string; AAge, AWeight: Real; ABirdType: string; AWingSpan: Real);
begin
  inherited CreateFull(AName, 'Птах', AAge, AWeight);
  FBirdType := ABirdType;
  FWingSpan := AWingSpan;
end;

function TBird.GetBirdType: string;
begin
  Result := FBirdType;
end;

function TBird.GetWingSpan: Real;
begin
  Result := FWingSpan;
end;

procedure TBird.DisplayBirdInfo;
begin
  Writeln('--- Данi про птаха ---');
  DisplayPassport;
  Writeln(' Тип птаха:   ', FBirdType);
  Writeln(' Розмах крил: ', FWingSpan:0:2, ' м');
  Writeln('----------------------');
end;

end.
