# S5 blockers

Unresolved items only. Statuses and full statements are in `Verification_Report.md` §4.

## A. SOURCE_NOT_LOCATED (35)

Ranked by route weight and risk. "Not opened" means a candidate theorem is named but its text was not accessible in this session.

| row_id | route weight | candidate source | what must be checked when opened |
|---|---|---|---|
| PCVB-G-1 (CM part) | 46 direct | Shimura 1971 Thm 5.4; Silverman AT II Thm 4.3, 8.2; Hasse, Crelle 157 (GDZ) for the Hilbert class field parts | Frobenius normalization: the archive uses arithmetic Frobenius and transports by $s^{-1}$ |
| WIDEN:PCVB-Fcov-9 | 35 direct, 70 via `AbelianDeRham` | BBM LNM 930; Lan 2013; Faltings-Chai; Mazur-Messing; Mumford Invent. 42 | split the widening by source first |
| PCVB-Fcov-9 | 56 | Hironaka / Kollár; Messing LNM 264; Mumford Invent. 42; Nadel | `MumfordProportionality` covolume normalization |
| PCVB-Fcov-2 | 50 | Faltings-Chai I.2.7; Serre GAGA (numdam) | Layer-3 items one by one |
| PUBN:SGA7-IX | 37 | SGA 7 I Exp. IX Thm 3.6 | none expected |
| WIDEN:IS and IS | 13 direct, 44 via `ArCalc` | Bost-Gillet-Soulé 1994 §3.2, §4.3; Gillet-Soulé 1990 | $\tfrac12$ conventions; Chow height versus Fubini-Study height in `FubiniStudyChowHeight` |
| WIDEN:PCVB-V7 and PCVB-V7 | 30 | Lan 2013; Faltings-Chai IV | none recorded |
| PUBN:Lazarsfeld | 6 direct, 79 via `NefNumerics` | Lazarsfeld I; Kleiman 1966 | none expected |
| PUBN:AngehrnSiu | 10 direct, 29 via bundle | Angehrn-Siu 1995 | **explicit constants** ($34/\delta$, $2^n$, $\sum 2^{1/e}e/c_e\le1$): high risk; derive from the proof |
| PUBN:MumfordAV | 22 | Mumford GIT §6.2; Mumford AV §4, §16 | none expected |
| PCVB-E-13 | 21 | Hasse 1927 (GDZ); Silverman AT II Thm 5.6 | `weberSet` includes $j/1728$; disc $<-4$ |
| PUBN:Deligne163-b | 10 | Deligne LNM 163; Katz-Oda 1968 | $2\pi i$ in the polarization pairing |
| PUBN:ChowForms | 8 | Chow-van der Waerden 1937 (GDZ); Philippon 1986 (numdam) | none expected |
| WIDEN:BIEXT and BIEXT | 7 | Moret-Bailly, Astérisque 129; SGA 7 VII | none expected |
| PUBN:Fulton | 6 | Fulton Prop. 7.1 | none expected |
| PCVB-Fcov-7 | 4 | Kawamata 1982; Viehweg 1982 (GDZ) | none expected |
| PUBN:GriffithsHarris | 2 | Griffiths-Harris ch. 1 | Chern form normalization |
| PCVB-V11, PCVB-Fcov-3 | n/a | Bost 1996 (numdam); Graftieaux; Gaudron-Rémond | retarget to `LineOfLargeDegree.Statement`, which carries the actual import |
| PCVB-V12, PCVB-Fcov-1 | n/a | Hironaka; Poincaré-Lelong; Moriwaki Cor. 6.4 | unfold `MoriwakiBigStatement`, `HSUse` |
| PCVB-Fth-20 (CM part) | n/a | Gross LNM 776 | minimal discriminant $-p^3$ |
| PCVB-Fcov-4 (Zarhin) | n/a | Zarhin, Invent. Math. 79 (1985) | none expected |
| PCVB-Fcov-8 | n/a | none fixed | find a source for Bertini with simple zeros over number fields |
| PCVB-Fcov-11 | n/a | classical | could be handed to S6 |
| GC-2 | 0 for the three `Published` statements; route via `dvd_discr_torsionField` | Silverman AEC VII.2.2, IV.2.3; Serre-Tate 1968 | downgraded from VERIFIED_DERIVED; repair by inserting the short proof in report §4.14 |
| F4-A1, F4-A4, F4-B1, F4-B2 | n/a | Silverman AT II.2; AEC III.8.1, VII.1, VII.5, IV.1.1 | F4-A4 part letter |
| SGA3 | n/a | SGA 3 VII_A §4.3 | none expected |
| R-4 (S5 part) | n/a | Masser LNM 437; Silverman AT II; AEC IV.1; SGA 3 VII_A; SGA 7 VII | bibliographic only |

## B. MISMATCH_REPAIRABLE awaiting a concrete repair

None. Two repairs that are already written and only need integration:
- Z: the archive drops generic ampleness relative to Zhang Thm 5.2; the perturbation argument in report §2.2 closes it.
- CS: the ledger's "$\mathrm{rd}_E$" statement is the archive's definition of `logOm`; the theorem to cite is the $\sqrt d$ form (report §2.1).

## C. MISMATCH_SERIOUS

None found.

## D. Ownership requiring reassignment

1. `GlobalArtinReciprocity` (363), `RayCharacterArtin` (19), `RayClassFieldMaximalSt` (1) from PCVB-G-1 → S6, with S3 for the Frobenius normalization.
2. `HeckeLAdicCharacter` (26), F-widening of PCVB-G-1 → S3.
3. `RayClassFieldSt` (104), `PrincipalIdealSt` from PCVB-Fth-20 → S6.
4. `SiegelMassRatioCM` from PCVB-Fth-20; PCVB-C-7, C-8, C-9, C-12, C-13; TAM; SA → S2.
5. PCVB-C-14, PCVB-Fcov-6, PCVB-Fcov-10 → S6.
6. Fargues part of PCVB-Fcov-4 and the `FarguesExact` leaf of PCVB-V12 → S4.
7. New groups PrismaticDieudonne, BerthelotOgus, NSW → S4.
8. New groups HilbertModular, DeligneRibet → S2.
9. PCVB-Fth-14 (PEL level structures) → S2.
10. New groups Chevalley1951, Radford, SerreCorpsLocaux, BrauerGroup → S6.
11. New groups Jantzen, SerreLinRep → S1.
12. R-4 items Weil 1964, Mumford Tata III (eighth root), Rao 1993 → S2.
