#include <iostream>

int main(int argc, char const *argv[])
{
    int n;
    std::cin >> n;

    for(long long k = 1; k <= n; k++)
    {
        // Combinatorics Formula = n! / r!(n-r)! 
        long long posibilities = k * k * (k * k - 1) / 2;

        long long invalid_posibilities = 4 * (k - 1) * (k - 2);

        std::cout << posibilities - invalid_posibilities << std::endl;
    }
    return 0;
}
