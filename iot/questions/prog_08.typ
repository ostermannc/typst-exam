// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question
#import "@preview/codelst:2.0.2": sourcecode

#question(
  title: [MbedOS - shared object],
  author: "Serge Ayer",
  [
    Soit la classe `SharedData` ci-après:

    #sourcecode[```cpp
    class SharedData {
    public:
      SharedData(float initValue) : mutex_(), condition_(mutex_) {
        value_ = initValue;
      }
      ~SharedData() {
        delete &condition_;
        delete &mutex_;
      }
      void setData(float value) {
        mutex_.lock();
        value_ = value;
        condition_.notify_all();
        mutex_.unlock();
      }
      float getData() {
        mutex_.lock();
        condition_.wait();
        float value = value_;
        mutex_.unlock();
        return value;
      }
    private:
      float value_ = 0.0;
      Mutex mutex_;
      ConditionVariable condition_;
    };
```]

    - Expliquer aussi précisément que possible ce que fait cette classe. Expliquez plus particulièrement les attributs `mutex_` et `condition_`.
    - Coder un cas d'utilisation simple en C++ (MbedOS) d'utilisation de cette classe.
  ],
  solution: [
    La classe fournit une solution naïve de publisher/subscribers (producer/consumers) via `ConditionVariable` pour échanger une donnée de type `float`.

    Exemple d'utilisation complet:

    #sourcecode[```cpp
    void subscriberTask(SharedData* data)
    {
      while (true) {
        printf("%s receives %f \n", ThisThread::get_name(), data->getData());
      }
    }

    int main() // publisher aussi
    {
      SharedData data(0.0);
      Thread subscriberThread1(osPriorityNormal, OS_STACK_SIZE, NULL, "Subscriber1");
      Thread subscriberThread2(osPriorityNormal, OS_STACK_SIZE, NULL, "Subscriber2");

      subscriberThread1.start(callback(subscriberTask, &data));
      subscriberThread2.start(callback(subscriberTask, &data));

      float value = 0;
      while (true) {
        printf("publisher %f\n", value);
        data.setData(value = value + 2.0f);
        ThisThread::sleep_for(2s);
      }
    }
```]
  ],
)
