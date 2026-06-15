// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question
#import "@preview/codelst:2.0.2": sourcecode

#question(
  title: [Programmation concurrente avec MbedOS],
  author: "Serge Ayer",
  [
    Le programme suivant fait clignoter deux LEDs avec des périodes différentes en utilisant des threads/tâches de Mbed OS:

    #sourcecode[```cpp
    class Device {
    private:
      const std::chrono::milliseconds sleepTime_;
      DigitalOut led_;

    public:
      Device(const std::chrono::milliseconds sleepTime, PinName pinName)
          : sleepTime_(sleepTime), led_(pinName) {
      }

      void task() {
        while (true) {
          led_ = 1;
          ThisThread::sleep_for(sleepTime_);
          led_ = 0;
          ThisThread::sleep_for(sleepTime_);
        }
      }
    };

    int main() {
      Device device1(2000ms, LED1);
      Device device2(5000ms, LED2);
      Thread thread1;
      thread1.start(callback(&device1, &Device::task));
      Thread thread2;
      thread2.start(callback(&device2, &Device::task));
      ...
    }
```]

    Dans la version du programme ci-dessus, il est possible que deux LEDs soient enclenchées en même temps. Vous devez modifier la classe `Device` afin d'éviter ce comportement et d'assurer qu'au maximum *une seule LED soit enclenchée* en tout temps.

    Seule la classe `Device` doit être modifiée et la fonction `main` reste inchangée. Le programme doit fonctionner quelles que soient les valeurs de `sleepTime` passées à la construction de l'instance.
  ],
  solution: [
    Note: la solution proposée utilise un sémaphore pour assurer qu'une seule LED est allumée à la fois. Le sémaphore est partagé entre toutes les instances de `Device` grâce à l'utilisation de `inline static` (could be defined in the .cpp and declared here without inline).
    Since the question does not says anything about timing artefacts on blinking periods are ignored. 

    #sourcecode[```cpp
    class Device {
    private:
      const std::chrono::milliseconds sleepTime_;
      DigitalOut led_;
      inline static Semaphore sem_{1};

    public:
      Device(const std::chrono::milliseconds sleepTime, PinName pinName)
          : sleepTime_(sleepTime), led_(pinName) {
      }

      void task() {
        while (true) {
          sem_.acquire();
          led_ = 1;
          ThisThread::sleep_for(sleepTime_);
          sem_.release();
          led_ = 0;
          ThisThread::sleep_for(sleepTime_);
        }
      }
    };
```]
  ],
)
