Program Project1;

{$APPTYPE CONSOLE}

Uses SysUtils,
     Points in 'Points.pas',
     Sichu in 'Sichu.pas',
     SphereU in 'SphereU.pas';

Var
  S: Sphere;

Begin
  S := Sphere.Creat(1, 2, 5, 5);
  WriteLn('Coords & Rad = ', S.GetPoint);
  WriteLn('Volume Sphere = ', S.Volume:10:4);
  ReadLn;
End.
