#include <iostream>
#include <vector>
// Напишу тут только функцию сории, потом хочу сделать отдельно 

using namespace std;

int my_stupid_search(vector<int> vec, int n, int item)
{
	int guess = 0;
	for (int i = 0; i < n;++i)
	{
		if (vec[i] == item)
		{
			guess = i; // Я понимаю да это тупо, но почему нет? 
				   // тем более если в гроках используют это в бинарном
			return guess;
		}
		
	}
	return -1;

}

int main()
{
	int n, item;cin >> n>>item;
	vector<int> vec(n);
	
	for (int &x : vec) cin >> x;
	//for(int i = 0; i < n;++i) cin >> vec[i];
	
	int rez = -1;  rez =  my_stupid_search(vec,n,item);
	if (rez>=0)
		cout <<"Вот по этому индексу найдено число: "<< rez << endl;
	else 
		cout << "К сожалению такого элемента в массиве нет"<< endl;
	return 0;
}
