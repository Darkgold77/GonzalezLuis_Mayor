.data
    
    #Procedemos a declar las variables de tipo String
    mensaje_bienvenida: .asciiz ". Bienvenido...¿Cuántos números deseas comparar? \n"
    validacion: .asciiz "Debes ingresar mínimo tres, máximo cinco números" 
    numero: .asciiz "Por favor, introduce número: "
    mayor: .asciiz "El número mayor es: "
    validacion3: .asciiz "Todos los números ingresados son iguales"

.text
.globl main

main:

 solicitar_cantidad:

    #Este bloque muestra el mesnaje de bienvenida y solicita la cantidaad de numeros a comparar
    li $v0, 4
    la $a0, mensaje_bienvenida
    syscall
    
    #Este bloque permite leer la cantidad de números que el usuario desea comparar
    li $v0, 5
    syscall
    move $t0, $v0 
    
    #Para validar que efectivamente la cantidad de números ingresados estén entre 3  a 5 números 
    blt $t0, 3, mostrar_validacion
    bgt $t0, 5, mostrar_validacion
    j inicia_comparacion
    
  mostrar_validacion:
    li $v0,4
    la $a0, validacion
    syscall
    j solicitar_cantidad
    
 inicia_comparacion:
    
    #vamos a inicializar los registros que usaremos
    li $t1, 0             # Para llevar la cuenta de los números ingresados
    li $t2, -2147483648   # -2147483648 es el menor número posible en este entorno, lo que permite que cualquier numero ingresado primeramente, sea el mayor
    li $t3, 0             # va contando cuntos números ingresados son iguales, si al final todos son igules muestra la alerta 
    li $t4, 0             # registra el primer número
    
  bucle_lectura:                     #Aquí anunciamos un punto de referencia para saltos y un bucle
    beq $t1, $t0, comparacion   #si $t1 y $t2 son iguales se produce un salto 

    # Solicitamos los números
    li $v0, 4
    la $a0, numero
    syscall
    
    # Se lee el número ingresdo y lo mueve a una variable temporal
    li $v0, 5
    syscall
    move $t5, $v0         


    #Guarda el primer número ingresado  para comparar igualdad
    beq $t1, 0, numero_guardado
    bne $t5, $t4, diferentes
    addi $t3, $t3, 1      # si los números son iguales, se aumenta en uno e contador
    numero_guardado:
      move $t4, $t5
    
    #Si encuentra que no son iguales
    
  diferentes:
    # Compara con el numero mayor actual
    bgt $t5, $t2, Mayor
    j continua_bucle

  Mayor:
    move $t2, $t5

  continua_bucle:
    addi $t1, $t1, 1
    j bucle_lectura

  comparacion:
  # Si encuetra que todo son iguales
     addi $t6, $t0, -1
     beq $t3, $t6, todos_iguales

  # Se muestra  el número mayor
     li $v0, 4
     la $a0, mayor
     syscall

  #imprimimos
     li $v0, 1
     move $a0, $t2
     syscall
     j end
     
 #Validamos cuando son iguales
 todos_iguales:
     li $v0, 4
     la $a0, validacion3
     syscall
     j end

 end:
    li $v0, 10
    syscall







