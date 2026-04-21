unit PetU;
interface
uses SysUtils;

type
  TPet = class(TObject)
  private

    Name: string;    // Кличка
    Species: string; // Вид
    Age: Real;       // Вік
    Weight: Real;    // Вага

  public
    constructor Create;
    constructor CreateFull(AName, ASpecies: string; AAge, AWeight: Real);

    procedure SetWeight(NewWeight: Real);
    procedure SetAge(NewAge: Real);
    function GetName: string;
    function GetSpecies: string;
    function GetWeight: Real;
    function GetHumanAge: Integer;   // Перерахунок у людські роки
    function GetDailyFood: Real;     // Розрахунок норми корму
    procedure DisplayPassport;       // Вивід тварини
  end;

implementation

constructor TPet.Create;
begin
  Name := 'Невiдомо';
  Species := 'Невiдомо';
  Age := 0;
  Weight := 0;
end;

constructor TPet.CreateFull(AName, ASpecies: string; AAge, AWeight: Real);
begin
  Name := AName;
  Species := ASpecies;
  Age := AAge;
  Weight := AWeight;
end;

procedure TPet.SetWeight(NewWeight: Real);
begin
  if NewWeight > 0 then
    Weight := NewWeight
  else
    Weight := 0.5;
end;

procedure TPet.SetAge(NewAge: Real);
begin
  if NewAge > 0 then
    Age := NewAge
  else
    Age := 1;
end;

function TPet.GetName: string;
begin
  Result := Name;
end;

function TPet.GetSpecies: string;
begin
  Result := Species;
end;

function TPet.GetWeight: Real;
begin
  Result := Weight;
end;


function TPet.GetHumanAge: Integer;
begin
    Result := Round(Age * 15);
end;

function TPet.GetDailyFood: Real;
begin
  Result := Weight * 0.03; // 3% від маси тіла
end;

procedure TPet.DisplayPassport;
begin
  Writeln('   Паспорт тварини: ', Name);
  Writeln(' Вид:          ', Species);
  Writeln(' Вiк:          ', Age:0:1, ' р. (як ', GetHumanAge, ' люд. рокiв)');
  Writeln(' Вага:         ', Weight:0:2, ' кг');
  Writeln(' Денна норма корму:  ', GetDailyFood:0:3, ' кг корму');
  Writeln;
end;

end.
