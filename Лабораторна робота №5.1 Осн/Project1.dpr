program Project1;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  Points in 'Points.pas',
  SICHU in 'SICHU.pas',
  SPHEREU in 'SPHEREU.pas';

Var P: Point;
 S: Sphere;

Begin
P := Point.Creat(1, 2, 3);
WriteLn(' Coords Point = ',P.GetPoint);
S := Sphere.Creat(1, 2, 5, 5);
WriteLn(' Coords Center = ',S.GetPoint);
WriteLn(' Volume Sphere = ',S.Volume:10:4);
ReadLn;
End.



