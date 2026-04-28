function [Raiz, Iter, CondErro] = metodo_newton(f, df, x0, Toler, IterMax)
    x = x0;
    Fx = f(x);
    DFx = df(x);
    Iter = 0;

    fprintf('\nIteração: %d, x: %.6f, DFx: %.6f, Fx: %.6f\n', Iter, x, DFx, Fx);

    while true
        DeltaX = -Fx / DFx;
        x = x + DeltaX;
        
        Fx = f(x);
        DFx = df(x);
        Iter = Iter + 1;
        
        fprintf('Iteração: %d, x: %.6f, DFx: %.6f, Fx: %.6f, DeltaX: %.6f\n', ...
                Iter, x, DFx, Fx, DeltaX);
        
        if (abs(DeltaX) <= Toler && abs(Fx) <= Toler) || DFx == 0 || Iter >= IterMax
            break;
        end
    end

    Raiz = x;

    if abs(DeltaX) <= Toler && abs(Fx) <= Toler
        CondErro = 0;
    else
        CondErro = 1;
    end
end

f = @(x) 8 * (sqrt(400 - x^2) + sqrt(900 - x^2)) - sqrt((400 - x^2) * (900 - x^2));
df = @(x) x*((-2*(x^2 - 650))/sqrt(x^2*(x^2 - 1300) + 360000) - 8*(1/sqrt(400 - x^2) + 1/sqrt(900 - x^2)));

%parâmeteos de entrada: valor inicial, erro tolerado, máximo de iterações

x0 = input("Informe o valor inicial (x0)\n");
Toler = 1e-5;
IterMax = 100;

%parâmetros de saída: raíz, quantidade de iterações e flag de erro
[raiz, iteracoes, erro] = metodo_newton(f, df, x0, Toler, IterMax);

if erro == 0 %raíz encontrada

    fprintf('\nRaiz: %.6f\n', raiz);
    fprintf('Número de iterações: %d\n', iteracoes);

else %raíz não encontrada
    fprintf('O método não convergiu em %d iterações.\n', IterMax);
end

