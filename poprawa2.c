#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int numbers[10];
// do ochrony żeby wątki nie wypisywały jednocześnie i nie mieszały tekstu
pthread_mutex_t mtx;

// Do wątku przekazujemy adres liczby, a w funkcji wątku rzutujemy wskaźnik i odczytujemy tę liczbę jako ID wątku.
void *worker(void *arg)
{
    int id = *(int *)arg;

    // Pętla for dzieli tablicę między wątki — każdy wątek zaczyna od swojego ID i wypisuje co trzeci element

    for (int i = id; i < 10; i += 3)
    {
        pthread_mutex_lock(&mtx);
        printf("[Wątek %d] Element[%d] = %d\n", id, i, numbers[i]);
        pthread_mutex_unlock(&mtx);
    }
    return NULL;
}

int main()
{
    // tablica na 3 uchwyty wątkow
    pthread_t t[3];
    int id[3] = {0, 1, 2};

    // ziarno losowania
    srand(time(NULL));
    for (int i = 0; i < 10; i++)
        // wypelnia losowymi liczbami 0-99
        numbers[i] = rand() % 100;

    // Blokada (mutex) służy do tego, żeby w danym momencie tylko jeden wątek wykonywał określony fragment kodu
    pthread_mutex_init(&mtx, NULL);

    // tworzy 3 wątki - każdy wykonuj worker
    for (int i = 0; i < 3; i++)
        pthread_create(&t[i], NULL, worker, &id[i]);

    // main czeka aż wątek się skończy
    for (int i = 0; i < 3; i++)
        pthread_join(t[i], NULL);

    // sprzątanie po mutex
    pthread_mutex_destroy(&mtx);
    return 0;
}

// gcc poprawa2.c -o poprawa2 -pthread
//  ./poprawa2