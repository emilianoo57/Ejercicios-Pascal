program Ejercicio8;

const MAX = 10;
type
    Rango = 1 .. MAX;
    ArregloCaracteres = array [rango] of char;

function maximoArregloCar(ini, fin:rango; a:ArregloCaracteres):rango;
var i, max: integer;
begin
    max:= ini;
    for i:= ini + 1 to fin do if a[max] < a[i] then max:= i; 
    maximoArregloCar:= max;
end;

procedure ordenarArregloCaracteres(var a : ArregloCaracteres);
    function seleccionar(R:rango):rango;
    begin
        seleccionar:= maximoArregloCar(1, R, a) 
    end;

    procedure insertar(i, pos: rango);
    var aux: char;
    begin
    aux:= a[i];
    a[i]:= a[pos];
    a[pos]:= aux
    end;

var i: integer;
begin
    for i:= MAX downto 1 do insertar(i, seleccionar(i))
end;

procedure iniciarArreglo(var a: ArregloCaracteres);
var i: integer;
begin
 for i:= 1 to MAX do read(a[i])
end;

procedure imprimirArreglo(var a: ArregloCaracteres);
var i: integer;
begin
 for i:= 1 to MAX do write(a[i])
end;

var a: ArregloCaracteres;
begin
iniciarArreglo(a);
ordenarArregloCaracteres(a);
imprimirArreglo(a)
end.