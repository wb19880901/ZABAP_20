CLASS z03_constantes_20 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z03_constantes_20 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Ejercicio 1 — Tu primera constante
* Declara una constante de tipo entero (ejemplo edad mínima),
* asígnale el valor 18 en la propia declaración y muéstrala en consola.
*
* Ejemplo:
* Edad mínima: 18

* CONSTANTS c_edad_minima TYPE i VALUE  18.
* out->write( |Edad mínima: { c_edad_minima }| ).



* Ejercicio 2 — Comprobar que una constante NO puede cambiar
* Declara una constante de tipo entero con valor 18 y muéstrala.
* Después intenta cambiar su valor a 21.
* Observa el error que muestra ABAP.
*
* IMPORTANTE: una constante no puede modificarse después de declararla.

*    CONSTANTS c_edad_minima TYPE i VALUE  18.
*
*    c_edad_minima = 21. "Aquí sí: error de sintaxis, no se puede modificar una constante
*
*    out->write( c_edad_minima ).



* Ejercicio 3 — Constante de texto
* Declara una constante de tipo string (ejemplo nombre de empresa),
* asígnale el valor 'SAP' y muéstrala en consola.
*
* Ejemplo:
* SAP

*    CONSTANTS c_nombre_empresa TYPE string VALUE 'SAP'.
*    out->write( c_nombre_empresa ).

* Ejercicio 4 — Varias constantes en el mismo programa
* Declara dos constantes:
* - Una de texto (ejemplo país)
* - Una numérica (ejemplo IVA)
*
* Asigna valores y muestra ambas, cada una con su propia línea
* de out->write.
*
* Ejemplo:
* España
* 21

*    CONSTANTS c_pais TYPE string VALUE 'ESPAÑA'.
*    CONSTANTS c_numerica TYPE i VALUE 21.
*    out->write( c_pais ).
*    out->write( c_numerica ).

* Ejercicio 5 — Constante dentro de una frase (plantilla de string)
* Declara una constante de tipo string (ejemplo moneda)
* y utiliza una plantilla de string para mostrar su valor
* integrado dentro de una frase.
*
* Ejemplo:
* La moneda utilizada es EUR.

*CONSTANTS c_moneda TYPE string VALUE 'EUR'.
*out->write( |La moneda utilizada es { c_moneda }.| ).


* Ejercicio 6 — Constante de tipo fecha
* Declara una constante de tipo d (fecha),
* asígnale como valor el 1 de enero de 2025
* y muéstrala utilizando una plantilla de string.
*
* Ejemplo:
* 2025-01-01

*    CONSTANTS c_fecha TYPE d VALUE '20250101'.
*    out->write( |{ c_fecha DATE = ISO }| ).


* Ejercicio 7 — Combinar variables y constantes
* Declara:
* - Una constante para el IVA
* - Una variable para el nombre del producto
* - Una variable para el precio
*
* Asigna los valores correspondientes y muestra todos los datos
* en una sola frase utilizando una plantilla de string.
*
* Ejemplo:
* Producto: Teclado, precio: 19.99, IVA: 21

*    constants C_iva type i value 21.
*    DATA v_producto TYPE string VALUE 'Teclado'.
*    DATA v_precio TYPE p LENGTH 8 DECIMALS 2 VALUE '19.99'.
*
*    out->write( |Producto: { v_producto }, precio: { v_precio }, IVA: { C_iva }| ).


* Ejercicio 8 — Reto final
* Declara tres constantes de distinto tipo que representen:
* - Nombre de la empresa
* - IVA
* - Fecha de inicio
*
* Asígnales valores y muéstralas todas en una sola frase
* utilizando una plantilla de string.
*
* Ejemplo:
* Empresa: SAP, IVA: 21, fecha de inicio: 2025-01-01

    CONSTANTS c_empresa TYPE string VALUE 'SAP'.
    CONSTANTS c_impuesto TYPE i VALUE 21.
    CONSTANTS c_fecha_inicio TYPE d VALUE '20250101'.
    out->write( |Empresa: { c_empresa }, IVA: { c_impuesto }, fecha de inicio: { c_fecha_inicio DATE = ISO }| ).

  ENDMETHOD.
ENDCLASS.
