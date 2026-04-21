unit SphereU;

Interface

Uses SICHU;

Type
Sphere = class(Sich)

Public
Constructor Creat(x, y, z, r: Real);
Function Volume: Real;
end;

Implementation

Constructor Sphere.Creat(x, y, z, r: Real);
Begin
  Inherited Creat(x, y, z, r);
end;

Function Sphere.Volume: Real;
Begin
  Result := (4.0 / 3.0) * Pi * Rad * Rad * Rad;
end;

end.
