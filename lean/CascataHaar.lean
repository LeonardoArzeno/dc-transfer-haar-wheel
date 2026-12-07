/-!
# Cascata Multiescala de Haar na Roda Primorial (Lean 4 puro)

Formaliza, sem dependências externas (zero `sorry`, zero axiomas extras):
1. A identidade telescópica exata da pirâmide de Haar (`identidade_cascata_haar`):
   `2^J * a(W) = a(2^J * W) + ∑_{j=0}^{J-1} 2^(J - 1 - j) * detalheHaar a W j`.
   (Forma livre de denominadores sobre `Int`, equivalente a dividir por `2^J`:
    `a(W) = 2^{-J} a(2^J W) + ∑_{j=0}^{J-1} 2^{-(j+1)} d_{2^{j+1} W}`.)
2. A cota triangular exata (`cota_cascata_haar`).
3. O teorema de redução wavelet na roda por contradição (`reducao_wavelet_roda`):
   se a ausência de um mínimo (primo gêmeo) na caixa `[z, z^2)` força o piso cúbico
   de Hölder `2^J * H ≤ |2^J * a(W)|`, enquanto o topo + soma dos detalhes de Haar
   da roda finita ficam estritamente abaixo de `2^J * H`, então existe um mínimo
   na caixa.
-/

namespace CascataHaar

/-- Coeficiente de detalhe de Haar na escala `2^(j+1) * W`:
`d(j) = 2 * a(2^j * W) - a(2^(j+1) * W)`. -/
def detalheHaar (a : Nat → Int) (W j : Nat) : Int :=
  2 * a (2 ^ j * W) - a (2 ^ (j + 1) * W)

/-- Soma ponderada dos detalhes de Haar multiplicada por `2^J`:
`S(J) = ∑_{j=0}^{J-1} 2^(J - 1 - j) * detalheHaar a W j`.
Recursivamente: `S(0) = 0` e `S(J+1) = 2 * S(J) + detalheHaar a W J`. -/
def somaDetalhes (a : Nat → Int) (W : Nat) : Nat → Int
  | 0 => 0
  | J + 1 => 2 * somaDetalhes a W J + detalheHaar a W J

/-- **Identidade Telescópica Exata da Cascata de Haar (forma inteira).**
Para qualquer sequência de somas parciais `a : Nat → Int`, qualquer janela `W`
e qualquer profundidade `J`:
`2^J * a(W) = a(2^J * W) + somaDetalhes a W J`. -/
theorem identidade_cascata_haar (a : Nat → Int) (W J : Nat) :
    (2 : Int) ^ J * a W = a (2 ^ J * W) + somaDetalhes a W J := by
  induction J with
  | zero =>
    simp [somaDetalhes]
  | succ J ih =>
    unfold somaDetalhes detalheHaar
    have hpow : (2 : Int) ^ (J + 1) = 2 * (2 : Int) ^ J := by
      rw [Int.pow_succ, Int.mul_comm]
    rw [hpow, Int.mul_assoc, ih]
    omega

/-- Valor absoluto inteiro `|x| : Int`. -/
def absInt (x : Int) : Int := if 0 ≤ x then x else -x

theorem absInt_nonneg (x : Int) : 0 ≤ absInt x := by
  unfold absInt
  split <;> omega

theorem absInt_add_le (x y : Int) : absInt (x + y) ≤ absInt x + absInt y := by
  unfold absInt
  split <;> split <;> split <;> omega

/-- **Cota Triangular da Cascata de Haar.**
`|2^J * a(W)| ≤ |a(2^J * W)| + |somaDetalhes a W J|`. -/
theorem cota_cascata_haar (a : Nat → Int) (W J : Nat) :
    absInt ((2 : Int) ^ J * a W) ≤
      absInt (a (2 ^ J * W)) + absInt (somaDetalhes a W J) := by
  rw [identidade_cascata_haar a W J]
  exact absInt_add_le _ _

/-- **Teorema de Redução Wavelet na Roda (Prova por Contradição).**
Se a ausência de um mínimo (primo gêmeo) na caixa completa `[z, z^2)` força o piso
cúbico de Hölder `H_scaled ≤ |2^J * a(W)|`, enquanto a cascata de Haar da roda finita
satisfaz `|a(2^J * W)| + |somaDetalhes a W J| < H_scaled`, então existe
obrigatoriamente um mínimo (primo gêmeo) na caixa. -/
theorem reducao_wavelet_roda {P : Prop} (a : Nat → Int) (W J : Nat) (H_scaled : Int)
    (hHolder : ¬ P → H_scaled ≤ absInt ((2 : Int) ^ J * a W))
    (hCascata : absInt (a (2 ^ J * W)) + absInt (somaDetalhes a W J) < H_scaled) :
    P := by
  by_cases hP : P
  · exact hP
  · have h1 := hHolder hP
    have h2 := cota_cascata_haar a W J
    omega

end CascataHaar
