// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question
#import "@preview/codelst:2.0.2": sourcecode

#question(
  title: [Threads MbedOS],
  author: "Serge Ayer",
  [
    Soit le programme ci-dessous:
    #sourcecode[```cpp
void led2_thread() {
  DigitalOut led2(LED2);
  while (true) {
    ThisThread::sleep_for(700ms);
    led2 = !led2;
  }
}

int main() {
  Thread thread;
  thread.start(led2_thread);
  DigitalOut led1(LED1);
  while (true) {
    led1 = !led1;
    ThisThread::sleep_for(500ms);
  }
}
    ```]

    - Expliquez le comportement du programme.
    - Expliquez combien et quels threads sont exécutés.
    - MbedOS crée-t-il des threads par défaut au démarrage ? Si oui, lesquels et à quoi servent-ils ?
    - Esquissez un diagramme temporel des états des threads de l'application en supposant que l'inversion d'une LED dure 50 ms.
  ],
  solution: [
    - Le programme fait clignoter LED1 toutes les 500 ms et LED2 toutes les 700 ms.
    - Il exécute au minimum deux threads applicatifs: `main` et `led2_thread`.
    - Mbed OS démarre aussi des threads système. le main thread, le idle thread et le timerthread. Le main thread va exécuter la fonction main écrite par le programmeur, le idle thread est exécuté par le scheduler quand il n'y a pas d'autre thread prêt à être exécuté, et le timer thread exécute les SW timers système et utilisateur.
    - t==0(main running), t==50(sleep), t==500(main running), t==550(sleep), t==700(led2 run
ning), t==750 (sleep)

  ],
)
