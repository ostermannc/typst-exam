// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question
#import "@preview/codelst:2.0.2": sourcecode

#question(
  title: [Programmation en C++],
  author: "Serge Ayer",
  [
    Soit le diagramme de classe fourni. Ecrivez la definition des classes correspondantes en C++.

    #align(center)[
      #image("prog_3.png", width: 50%)
    ]

  ],
  solution: [
    #sourcecode[```cpp
    class ISensor {
    public:
      virtual float getMeasurement() = 0;
    };

    class SensorBase : public ISensor {
    protected:
      float lastMeasurement_ = 0.0f;
    };

    class TemperatureSensor : public SensorBase {
    public:
      float getMeasurement() override;
    };

    class HumiditySensor : public SensorBase {
    public:
      float getMeasurement() override;
    };
```]
  ],
)
