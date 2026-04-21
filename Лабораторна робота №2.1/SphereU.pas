unit SphereU;

interface

Uses SysUtils;
Const Pi = 3.14159;
Type
 Sphere = class (TObject) // заголовок оголошення класу Sphere
 Private // специфікатор доступу

 R: Real; //поле класу

 Public  // специфікатор доступу
// Методи класу Sphere
 Constructor Create; // явно оголошений стандартний конструктор Create
 Constructor Creat(x: Real); // власний конструктор із параметром x
 Procedure SetRadius(newRadius: Real);
 Function GetRadius : Real;
 Function GetDiameter : Real;
 Function GetLKola : Real;
 Function GetArea : Real;
 Function GetVolume : Real;
 Procedure DisplayStatistics;
 end;
implementation
 Constructor Sphere.Create; // реалізація стандартного конструктора Create
Begin
 R := 1.0;
end;
Constructor Sphere.Creat (x: Real); // реалізація власного конструктора Creat
Begin
 R := x;
end;
// Реалізація методів класу Sphere
Procedure Sphere.SetRadius (newRadius: Real);
Begin
 if R > 0 then R := newRadius
 else R := 1.0;
end;
Function Sphere.GetRadius: Real;
Begin
 GetRadius := R;
end;
Function Sphere.GetDiameter: Real;
Begin
 GetDiameter := 2.0 * R;
end;
Function Sphere.GetLKola: Real;
Begin
 GetLKola := PI * GetDiameter;
end;
Function Sphere.GetArea: Real;
 Begin
 GetArea := 4.0 * PI * R * R;
end;
Function Sphere.GetVolume : Real;
Var radiusCubed: Real;
Begin
 radiusCubed := R * R * R;
 GetVolume := (4.0 * PI * radiusCubed) / 3.0;
end;
Procedure Sphere.DisplayStatistics;
Begin
 Writeln (' Radius = ', GetRadius);
 Writeln (' Diameter = ', GetDiameter);
 Writeln (' LKola = ', GetLKola:10:5);
 Writeln (' Area = ', GetArea:10:5);
 Writeln (' Volume = ', GetVolume:10:5);
end;
end. // завершення тексту модуля SphereU
end.
