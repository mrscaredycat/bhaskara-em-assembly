.data
    # Mensagens apenas para orientar o usuário no terminal
    prompt_a: .string "Digite o valor de a: "
    prompt_b: .string "Digite o valor de b: "
    prompt_c: .string "Digite o valor de c: "

.text
.globl main

# =========================================================
# 1. MAIN DINÂMICA (ENTRADA VIA TECLADO)
# =========================================================
main:
    # --- LER VALOR A ---
    la a0, prompt_a
    li a7, 4           # Print string
    ecall
    li a7, 6           # Read float (resultado vai para fa0)
    ecall
    fmv.s ft0, fa0     # Salva 'a' temporariamente em ft0

    # --- LER VALOR B ---
    la a0, prompt_b
    li a7, 4
    ecall
    li a7, 6
    ecall
    fmv.s ft1, fa0     # Salva 'b' temporariamente em ft1

    # --- LER VALOR C ---
    la a0, prompt_c
    li a7, 4
    ecall
    li a7, 6
    ecall
    fmv.s ft2, fa0     # Salva 'c' temporariamente em ft2

    # --- PREPARAR PILHA PARA O BASKARA ---
    addi sp, sp, -12
    fsw ft0, 8(sp)     # Empilha a
    fsw ft1, 4(sp)     # Empilha b
    fsw ft2, 0(sp)     # Empilha c

    # --- CHAMAR PROCEDIMENTO ---
    jal baskara

    # --- CHAMAR PROCEDIMENTO SHOW (INTEGRAÇÃO) ---
    # Neste ponto:
    # a0 já tem o tipo (1 ou 2)
    # A pilha já tem as raízes no topo
    # jal show         <-- Aqui você chamará o código da sua amiga

    # --- FINALIZAÇÃO ---
    # Se você quiser testar agora, remova o comentário do 'show' acima 
    # apenas quando o código dele estiver pronto.
    li a7, 10
    ecall


# =========================================================
# 2. SEU PROCEDIMENTO (MÓDULO MATEMÁTICO)
# =========================================================
baskara:
    # Recupera parâmetros
    flw fa0, 8(sp)
    flw fa1, 4(sp)
    flw fa2, 0(sp)

    # Constantes
    li t0, 4
    fcvt.s.w ft0, t0
    li t0, 2
    fcvt.s.w ft1, t0
    fmv.w.x ft2, zero

    # Delta
    fmul.s ft3, fa1, fa1
    fmul.s ft4, fa0, fa2
    fmul.s ft4, ft4, ft0
    fsub.s ft3, ft3, ft4

    # Teste de Delta
    flt.s t1, ft3, ft2
    bnez t1, calc_complexas

calc_reais:
    fsqrt.s ft4, ft3
    fneg.s ft5, fa1
    fmul.s ft6, fa0, ft1
    fadd.s ft7, ft5, ft4   
    fdiv.s ft7, ft7, ft6   
    fsub.s ft8, ft5, ft4   
    fdiv.s ft8, ft8, ft6   

    # Empilha raízes
    addi sp, sp, -8
    fsw ft7, 4(sp)
    fsw ft8, 0(sp)
    li a0, 1
    ret

calc_complexas:
    fneg.s ft3, ft3
    fsqrt.s ft4, ft3
    fneg.s ft5, fa1
    fmul.s ft6, fa0, ft1
    fdiv.s ft7, ft5, ft6   
    fdiv.s ft8, ft4, ft6   

    # Empilha raízes
    addi sp, sp, -8
    fsw ft7, 4(sp)
    fsw ft8, 0(sp)
    li a0, 2
    ret