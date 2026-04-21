unit VetU;

interface
uses SysUtils;

type
  TMicrochip = class
  private
    FChipID: string;
  public
    constructor CreateChip(AID: string);
    function GetChipID: string;
  end;

  TVetPassport = class
  private
    FChip: TMicrochip;
    FDateOfIssue: string;
  public
    constructor CreatePassport(AChipID: string; ADate: string);
    procedure DisplayPassportData;
  end;

implementation

constructor TMicrochip.CreateChip(AID: string);
begin
  FChipID := AID;
end;

function TMicrochip.GetChipID: string;
begin
  Result := FChipID;
end;

constructor TVetPassport.CreatePassport(AChipID: string; ADate: string);
begin
  FChip := TMicrochip.CreateChip(AChipID);
  FDateOfIssue := ADate;
end;

procedure TVetPassport.DisplayPassportData;
begin
  Writeln('Вет. Паспорт Виданий: ', FDateOfIssue);
  Writeln('Мiкрочiп ID: ', FChip.GetChipID);
end;

end.
