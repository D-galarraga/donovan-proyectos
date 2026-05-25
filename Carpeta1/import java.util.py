def pad_left_zeros(bin_str, length):
    return bin_str.zfill(length)

def binario_a2(binario, bits):
    binario = pad_left_zeros(binario, bits)
    # Invertir los bits
    invertido = ''.join('1' if b == '0' else '0' for b in binario)
    # Sumar 1
    suma = suma_binaria(invertido, pad_left_zeros("1", bits))
    return suma

def suma_binaria(a, b):
    resultado = ''
    carry = 0
    for i in range(len(a)-1, -1, -1):
        bit_a = int(a[i])
        bit_b = int(b[i])
        suma = bit_a + bit_b + carry
        resultado = str(suma % 2) + resultado
        carry = suma // 2
    return resultado

def binario_a_decimal_signado(binario):
    if binario[0] == '0':
        return int(binario, 2)
    else:
        # Negativo: invertir bits y sumar 1 para obtener el valor absoluto
        invertido = ''.join('1' if b == '0' else '0' for b in binario)
        valor = int(invertido, 2) + 1
        return -valor

# =====================
# Programa principal
# =====================

# 1. Ingreso de datos
num1 = float(input("Ingresa el minuendo (decimal): "))
num2 = float(input("Ingresa el sustraendo (decimal): "))

# 2. Diferencia en decimal
diferencia = num1 - num2
print(f"\nDiferencia en decimal: {diferencia}")

# 3. Convertir parte entera a binario
ent1 = int(num1)
ent2 = int(num2)
bin1 = bin(ent1)[2:]
bin2 = bin(ent2)[2:]
print(f"Minuendo en binario: {bin1}")
print(f"Sustraendo en binario: {bin2}")

# 4. Complemento a 2 del sustraendo
bits = 8
bin2_a2 = binario_a2(bin2, bits)
print(f"Sustraendo en A2 ({bits} bits): {bin2_a2}")

# 5. Suma binaria
bin1_padded = pad_left_zeros(bin1, bits)
resultado_bin = suma_binaria(bin1_padded, bin2_a2)
print(f"Resultado binario de la resta: {resultado_bin}")

# 6. Convertir a decimal con signo
resultado_dec = binario_a_decimal_signado(resultado_bin)
print(f"Resultado en decimal: {resultado_dec}")
