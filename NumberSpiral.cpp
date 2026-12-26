#include <iostream>

int main(int argc, char const *argv[])
{
    long long tests;
    std::cin >> tests;

    while (tests--)
    {
        long long y, x;
        std::cin >> y >> x;

        long long z = std::max(y, x);
        if(z % 2 == 0)
        {
            if(y == z)
                std::cout << z * z - x + 1 << std::endl;
            else
                std::cout << (z - 1) * (z - 1) + y << std::endl;
        }
        else
        {
            if(x == z)
                std::cout << z * z - y + 1 << std::endl;
            else
                std::cout << (z - 1) * (z - 1) + x << std::endl;
        }

    }
    return 0;
}
