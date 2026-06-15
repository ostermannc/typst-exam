// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question
#import "@preview/codelst:2.0.2": sourcecode

#question(
  title: [Programmation concurrente avec MbedOS],
  author: "Serge Ayer",
  [
    Soit le programme ci-dessous:

    - Une structure de données `Measurement` est définie pour sauvegarder des mesures de courant.
    - Une instance de `Mail` contenant `kNbrOfElements` instances de `Measurement` est définie avec le nom `mailBox`.
    - La fonction `main` configure le bouton pour appeler la fonction `measure()` sur pression du bouton, puis lit les données de mesures de l'instance `mailBox`.

    Vous devez compléter les parties notées TODO afin qu'une mesure soit faite à chaque pression du bouton et que le programme principal affiche ces données.

    #sourcecode[```cpp
    // TODO define kNbrOfElements
    Mail<Measurement, kNbrOfElements> mailBox;
    void measure(void)
    {
      // TODO implement the function
    }
    int main()
    {
      InterruptIn button(PUSH_BUTTON);
      button.fall(measure);
      while (true) {
        Measurement* pMeasurement =
          mailBox.try_get_for(Kernel::wait_for_u32_forever);
        if (pMeasurement != nullptr) {
          printf("\nVoltage: %.2f V\n\r", pMeasurement->voltage_);
          printf("Current: %.2f A\n\r", pMeasurement->current_);
          printf("Measurement counter: %lu\n\r", pMeasurement->counter_);
          mailBox.free(pMeasurement);
        }
      }
    }
```]
  ],
  solution: [
    ```cpp
    static constexpr uint16_t kNbrOfElements = 16;
    Mail<Measurement, kNbrOfElements> mailBox;

    void measure(void)
    {
      static uint32_t counter = 0;
      Measurement* pMeasurement = mailBox.try_alloc();
      if (pMeasurement != nullptr) {
        pMeasurement->current_ = 1;
        pMeasurement->voltage_ = 2;
        pMeasurement->counter_ = counter++;
        mailBox.put(pMeasurement);
      }
    }

    int main()
    {
      InterruptIn button(PUSH_BUTTON);
      button.fall(measure);
      while (true) {
        Measurement* pMeasurement = mailBox.try_get_for(Kernel::wait_for_u32_forever);
        if (pMeasurement != nullptr) {
          printf("\nVoltage: %.2f V\n\r", pMeasurement->voltage_);
          printf("Current: %.2f A\n\r", pMeasurement->current_);
          printf("Measurement counter: %lu\n\r", pMeasurement->counter_);
          mailBox.free(pMeasurement);
        }
      }
    }
    ```
  ],
)
