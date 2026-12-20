# Calculator Flowchart

```mermaid
flowchart TD
 A([Start]) --> B[Display menu]
 B --> C[Read choice]
 C --> D{Valid choice?}
 D -- No --> E[Show invalid choice]
 E --> B
 D -- Exit --> Z[Display Goodbye]
 Z --> X([End])
 D -- Clear --> F[Clear values and display confirmation]
 F --> B
 D -- Arithmetic --> G[Input two numbers]
 G --> H{Operation}
 H -- Addition --> I[Add]
 H -- Subtraction --> J[Subtract]
 H -- Multiplication --> K[Multiply]
 H -- Division --> L{Second number zero?}
 L -- Yes --> M[Show division error]
 L -- No --> N[Divide]
 I --> O[Display result]
 J --> O
 K --> O
 N --> O
 M --> B
 O --> B
```
