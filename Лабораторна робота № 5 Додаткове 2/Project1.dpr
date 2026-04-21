program Project1;
{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  VetU in 'VetU.pas',
  PetU in 'PetU.pas',
  DerivedPetsU in 'DerivedPetsU.pas',
  OwnerU in 'OwnerU.pas';

var
  Me: TOwner;

begin
  Me := TOwner.CreateOwner('Станiслав Савош');
  Me.ShowMyZoo;
  Readln;
end.
