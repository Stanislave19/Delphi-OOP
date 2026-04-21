unit SichU;

Interface
Uses POINTS, SysUtils;
Type Sich = class(Point)
Protected
Rad: Real;

Public
Constructor Creat (x, y, z, r: Real);
Procedure SetSich (x, y, z, r: Real);
Procedure SetRad (r: Real);
Function GetPoint: String;
Function GetRad: Real;
end;

Implementation

Procedure Sich.SetRad(r: Real);
Begin
 if r >= 0 then Rad := r
 else Rad := 0;
end;

Constructor Sich.Creat(x, y, z, r: Real);
Begin
  Inherited Creat(x, y, z);
  SetRad(r);
end;

Procedure Sich.SetSich(x, y, z, r: Real);
Begin
  SetPoint(x, y, z);
  SetRad(r);
end;

Function Sich.GetPoint: String;
Begin
  Result := (Inherited GetPoint) + ', Rad=' + FloatToStr(Rad);
end;

Function Sich.GetRad: Real;
Begin
 Result := Rad;
end;

end.


