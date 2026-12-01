program Ejercicio3;

const
    MAX = 10; {entero mayor estricto que 0}
type
    TComparacion = (mayor, menor, igual);
    TTexto = record
        nombre : array [1 .. MAX] of char;
        tope : 0 .. MAX;
    end;
    ArregloNombres = array [1..MAX] of TTexto;

function comparacionNombres(n1, n2:TTexto):TComparacion;
var i, minTope: integer;

begin
    i:= 1;
    if n1.tope < n2.tope then minTope:= n1.tope 
    else minTope:= n2.tope;

    while (i <= minTope) and (n1.nombre[i] = n2.nombre[i]) do i:= i + 1;

    if i <= minTope then 
        if n1.nombre[i] < n2.nombre[i] then comparacionNombres:= menor
        else comparacionNombres:= mayor
    else
        if (minTope = n1.tope) and (minTope = n2.tope) then comparacionNombres:= igual
        else if (minTope = n1.tope) then comparacionNombres:= menor
        else comparacionNombres:= mayor
end;

function buscarNombre(n:TTexto; a:arregloNombres; T: integer):integer; {Se supone que el arreglo de entrada esta ordenado segun el orden lexicografico}
var L, R, medio, resultado: integer;
    comparacion: TComparacion;
begin
   L:= 1;
   R:= T;
   resultado:= 0;
   while (L <= R) do
   begin
    medio:= (L + R) div 2;
    comparacion:= comparacionNombres(a[medio], n);
    if comparacion = igual then 
    begin 
        resultado:= medio; 
        R:= medio - 1
    end
    else if comparacion = menor then L:= medio + 1
    else R:= medio - 1;
   end;
   buscarNombre:= resultado
end;

procedure ordenarArreglo(var a: arregloNombres; tope: integer);
var i:integer;

    function seleccionar(R:integer):integer;
    var i, maximo: integer;
        comparacion: TComparacion;
    begin
        maximo:= 1;
        for i:= 2 to R do 
        begin
            comparacion:= comparacionNombres(a[maximo], a[i]);
            if comparacion = menor then maximo:= i
        end;
        seleccionar:= maximo
    end;

    procedure insertar(L, pos: integer);
    var aux: TTexto;
    begin
        aux:= a[L];
        a[L]:= a[pos];
        a[pos]:= aux
    end;

begin
 for i:= tope downto 2 do insertar(i, seleccionar(i))
end;

procedure leerNombres(var a:TTexto);
var j: integer;
begin
    write('ingresa el largo del nombre: ');
    readln(a.tope);
    write('ingresa el nombre: ');
    for j:= 1 to a.tope do read(a.nombre[j]) 
end;

procedure leerArreglo(var a: arregloNombres; tope: integer);
var i: integer;
begin
    for i:=1 to tope do leerNombres(a[i]);
end;

procedure imprimirArreglo(a: arregloNombres; tope: integer);
var i, j: integer;
begin
    for i:= 1 to tope do 
    begin
        for j:= 1 to a[i].tope do write(a[i].nombre[j]);
        write(' | ')
    end;
    writeln()
end;

var a: arregloNombres;
    n: TTexto;
    resultado: integer;
    tope: integer;

begin

write('ingresa el tope del arreglo: ');
readln(tope);
leerArreglo(a, tope);

ordenarArreglo(a, tope);
write('arreglo ordenado: ');
imprimirArreglo(a, tope);

writeln('ingresa el nombre para buscar');
leerNombres(n);
resultado:= buscarNombre(n, a, tope);
writeln(resultado:0)

end.