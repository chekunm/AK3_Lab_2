.syntax unified
.cpu cortex-m4
.thumb

.global lab1
.type lab1, %function
.type fact, %function

lab1:
  push {r4, r5, lr} // збереження робочих регістрів і LR

  mov  r0, #11 // a
  mov  r1, #7 // b
  mov  r2, #4 // c

  add  r3, r0, r1 // r3 = a + b
  lsrs r4, r3, #1 // r4 = (a + b) / 2

  mov  r0, r2 // передача c у процедуру факторіала
  bl   fact // r0 = c!

  add  r0, r0, r4 // r0 = (a + b) / 2 + c!

  pop  {r4, r5, pc} // повернення з функції
.size lab1, .-lab1

fact:
  push {r1, r2, lr} // збереження службових регістрів

  mov  r1, #1 // r1 = результат факторіала
  mov  r2, r0 // r2 = поточний множник

fact_loop:
  cmp  r2, #1 // перевірка завершення циклу
  ble  fact_done // вихід, якщо r2 <= 1
  mul  r1, r1, r2 // r1 = r1 * r2
  subs r2, r2, #1 // r2 = r2 - 1
  b    fact_loop // повторення циклу

fact_done:
  mov  r0, r1 // повернення факторіала у r0

  pop  {r1, r2, pc} // вихід з процедури
.size fact, .-fact
