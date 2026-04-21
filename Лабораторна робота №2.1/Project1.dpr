program Project1;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  SphereU in 'SphereU.pas';

  Var MySphere: Sphere; // оголошення об’єкту MySphere
 nSphere: Sphere; // оголошення об’єкту nSphere
 newRadius: Real; // оголошення робочої змінної newRadius

begin

MySphere := Sphere.Create; // створюємо об’єкт MySphere, використовуючи стандартний конструктор
MySphere.DisplayStatistics; // виводимо на екран статистику
Writeln(' =========='); // друкуємо розділювач
nSphere := Sphere.Creat(15.1); // створюємо об’єкт nSphere, використовуючи власний конструктор
nSphere.DisplayStatistics; // виводимо на екран статистику
Writeln(' **********'); // друкуємо розділювач
newRadius := 3; // робочій змінній надаємо значення радіусу кулі
MySphere.SetRadius(newRadius); // записуємо нове значення радіусу кулі у поле R класу Sphere
Writeln(' N_LKola = ', 2.0 * Pi * MySphere.GetRadius);
MySphere.DisplayStatistics; // виводимо на екран статистику
Writeln;
Readln;

end.
