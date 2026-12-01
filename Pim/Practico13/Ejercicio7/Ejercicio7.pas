program Ejercicio7;

const N = 10;

type arreglo = record
    tope: 0..N;
    arr: array [1..N] of integer;
    end;

procedure ordenarArreglo(var A: arreglo);
var i: integer;
    function seleccionar(n: integer):integer;
    begin
        seleccionar:= n;
    end;

    procedure insertar(n: integer; pos: integer);

        procedure rec(n, val: integer);
        begin
            if n = A.tope then A.arr[n]:= val {si el limite es el tope se inserta en ese lugar, estando ordenado trivialmente}
            else if val <= A.arr[n + 1] then A.arr[n]:= val {si el valor del elemento seleccionado es menor al del siguiente desde donde se esta recorriendo se inserta en ese lugar}
            else {si el valor es mayor al siguiente se mueve el elemento de la posicion n+1 al anterior y se llama a la funcion recursiva adelantando la busqueda al siguiente}
            begin 
                A.arr[n]:= A.arr[n + 1]; 
                rec(n + 1, val) 
            end;
        end;

    begin rec(n, A.arr[pos]) end;

begin
    for i:= A.tope downto 1 do 
        insertar(i, seleccionar(i)) {seleccionar(i) es un elemento del arreglo desordenado y i es el limite de la parte del arreglo ordenado}
end;

procedure leerArreglo(var A: arreglo);
var valor: integer;
begin
    with A do 
    begin
        tope := 0;
        read(valor);
        while (valor <> -1) and (tope < N) do 
        begin
            arr[tope + 1]:= valor;
            tope := tope + 1;
            read(valor)
        end;
    end;
end;

procedure mostrarArregloOrdenado(A: arreglo);
var i: integer;
begin
    for i:= 1 to A.tope do write(A.arr[i]:0, '|')
end;

var A: arreglo;

begin
leerarreglo(A);
ordenarArreglo(A);
mostrarArregloOrdenado(A);
end.