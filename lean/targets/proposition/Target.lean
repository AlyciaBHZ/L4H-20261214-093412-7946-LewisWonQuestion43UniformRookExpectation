import Mathlib

open scoped BigOperators

abbrev LewisWonQ43Cell (n : ℕ) := Fin n × Fin n

def lewisWonQ43SameAcross {n : ℕ} (W : Finset (LewisWonQ43Cell n))
    (c d : LewisWonQ43Cell n) : Prop :=
  c.1 = d.1 ∧ ∀ j : Fin n, min c.2 d.2 ≤ j → j ≤ max c.2 d.2 → (c.1, j) ∈ W

def lewisWonQ43SameDown {n : ℕ} (W : Finset (LewisWonQ43Cell n))
    (c d : LewisWonQ43Cell n) : Prop :=
  c.2 = d.2 ∧ ∀ i : Fin n, min c.1 d.1 ≤ i → i ≤ max c.1 d.1 → (i, c.2) ∈ W

/-- A subset of the white cells meeting every maximal white run exactly once. -/
def lewisWonQ43IsCompletePlacement {n : ℕ} (W R : Finset (LewisWonQ43Cell n)) : Prop :=
  R ⊆ W ∧
    (∀ c ∈ R, ∀ d ∈ R, c ≠ d →
      ¬ lewisWonQ43SameAcross W c d ∧ ¬ lewisWonQ43SameDown W c d) ∧
    ∀ c ∈ W, (∃ d ∈ R, lewisWonQ43SameAcross W c d) ∧ (∃ d ∈ R, lewisWonQ43SameDown W c d)

noncomputable def lewisWonQ43RookCount {n : ℕ} (W : Finset (LewisWonQ43Cell n)) : ℕ := by
  classical
  exact (W.powerset.filter (fun R => lewisWonQ43IsCompletePlacement W R)).card

/-- The mean over all black-and-white arrays of the prescribed size. -/
noncomputable def lewisWonQ43UniformExpectation (n : ℕ) : ℚ :=
  let total := ∑ W ∈ (Finset.univ : Finset (LewisWonQ43Cell n)).powerset, lewisWonQ43RookCount W
  (total : ℚ) / (2 : ℚ) ^ (n * n)

/-- States 0, 1 and 2 mean no open white run, an open run without a rook,
and an open run with one rook, respectively. -/
abbrev LewisWonQ43RunState := Fin 3

def lewisWonQ43BlackStep : Matrix LewisWonQ43RunState LewisWonQ43RunState ℕ := fun a b =>
  if (a = 0 ∨ a = 2) ∧ b = 0 then 1 else 0

def lewisWonQ43WhiteStep : Matrix LewisWonQ43RunState LewisWonQ43RunState ℕ := fun a b =>
  if ((a = 0 ∨ a = 1) ∧ b = 1) ∨ (a = 2 ∧ b = 2) then 1 else 0

def lewisWonQ43RookStep : Matrix LewisWonQ43RunState LewisWonQ43RunState ℕ := fun a b =>
  if (a = 0 ∨ a = 1) ∧ b = 2 then 1 else 0

/-- Both runs read the same symbol at their intersecting cell. -/
def lewisWonQ43CellTransfer (v w : LewisWonQ43RunState) :
    Matrix LewisWonQ43RunState LewisWonQ43RunState ℕ := fun a b =>
  lewisWonQ43BlackStep a b * lewisWonQ43BlackStep v w +
    lewisWonQ43WhiteStep a b * lewisWonQ43WhiteStep v w +
    lewisWonQ43RookStep a b * lewisWonQ43RookStep v w

abbrev LewisWonQ43ColumnStates (n : ℕ) := Fin n → LewisWonQ43RunState

/-- Advance all column states by one row, starting with horizontal state 0 and
accepting horizontal states 0 and 2. The factors are in increasing column order. -/
def lewisWonQ43RowTransfer (n : ℕ) :
    Matrix (LewisWonQ43ColumnStates n) (LewisWonQ43ColumnStates n) ℕ := fun s t =>
  let row : Matrix LewisWonQ43RunState LewisWonQ43RunState ℕ :=
    (List.ofFn (fun j : Fin n => lewisWonQ43CellTransfer (s j) (t j))).prod
  row 0 0 + row 0 2

/-- Start every column in state 0 and accept final columns in states 0 and 2. -/
noncomputable def lewisWonQ43TransferTotal (n : ℕ) : ℕ := by
  classical
  exact ∑ t : LewisWonQ43ColumnStates n,
    if ∀ j : Fin n, t j ≠ 1 then (lewisWonQ43RowTransfer n ^ n) (fun _ => 0) t else 0

/-- Lewis–Won, Question 4.3, third part, expressed as an exact transfer-matrix evaluation. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    lewisWonQ43UniformExpectation n = (lewisWonQ43TransferTotal n : ℚ) / (2 : ℚ) ^ (n * n)
