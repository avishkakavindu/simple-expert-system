# Bell Pepper Greenhouse Expert System

An interactive rule-based expert system built in CLIPS for commercial bell pepper greenhouse management in Sri Lanka.

Two versions are included:

| File | Description |
|---|---|
| `test.clp.cpl` | Basic version (original) |
| `bell_pepper_es.clp` | Advanced version (full system) |

---

## Prerequisites

Download and install **CLIPS 6.4** (or compatible version):
- Windows: https://sourceforge.net/projects/clipsrules/files/CLIPS/6.4/

---

## How to Run (Advanced Version)

### Option 1: CLIPS GUI (Recommended)

1. Open **CLIPS** (the GUI application).
2. Go to **File > Load...** and select `bell_pepper_es.clp`.
3. In the CLIPS console at the bottom, type:
   ```
   (reset)
   (run)
   ```
4. Answer each prompt as it appears.

### Option 2: CLIPS Command Line

```clips
(load "C:\\Users\\Avishka D\\Documents\\MSc\\Sem 3\\Cognitive Systems\\ES\\bell_pepper_es.clp")
(reset)
(run)
```

---

## Interactive Inputs (11 inputs)

The system asks 11 questions. Type one of the accepted values and press Enter.
Enter `unknown` for environmental inputs if you do not have measuring equipment.

| Prompt | Accepted Values |
|---|---|
| Growth stage | Week number: `1` `2` `3` ... or `flowering` `fruiting` |
| Leaf symptom | `yellowing` `browning` `spots` `curling` `white-powder` `water-soaked` `mosaic-pattern` `necrotic-edges` `none` |
| Leaf surface | `top` `underside` `both` `unknown` |
| Stem symptom | `blackening` `lesions` `wilting` `normal` |
| Fruit symptom | `rot` `sunscald` `dark-spots` `none` |
| Pest sign | `aphids` `whitefly` `thrips` `mites` `caterpillars` `none` |
| Soil condition | `dry` `moist` `waterlogged` |
| Temperature | `low` `optimal` `high` `unknown` |
| Humidity | `low` `optimal` `high` `unknown` |
| Light level | `insufficient` `adequate` `excessive` `unknown` |
| Spread pattern | `whole-plant` `lower-leaves` `upper-leaves` `localized` |

---

## Output Format

1. **Input Summary** — all entries echoed back for verification
2. **URGENT Actions** — printed first across all categories
3. **Fertilization** — week-based or stage-based dosing
4. **Pest Control** — chemical recommendations with IRAC rotation warning
5. **Disease** — fungal/viral diagnosis with fungicide recommendation
6. **Irrigation** — soil + temperature + humidity compound advice
7. **Environment** — temperature, humidity, light stress advice
8. **Plant Status** — overall health summary

---

## Diagnostic Coverage

### Fertilization
| Stage | Fertilizer | Method |
|---|---|---|
| Pre-planting | 15:15:15 NPK in substrate | One-time base mix |
| Week 1 | Albert Solution 0.5 g/L + Ca 0.25 g/L | Fertigation |
| Week 2 | Albert Solution 0.75 g/L + Ca 0.25 g/L | Fertigation |
| Week 3 | Albert Solution 1 g/L + Ca 0.75 g/L + Basfoliar P-40 1-1.5 g/L | Fertigation + Foliar |
| Week 4 | Albert Solution 1.5 g/L + Ca 1 g/L + Basfoliar P-40 | Fertigation + Foliar |
| Week 5 | Albert Solution 2 g/L + Ca 1 g/L + Basfoliar P-40 + Albert foliar 1 g/L | Fertigation + Foliar |
| Week 6+ | Albert Solution 2 g/L + Ca 1.5-2 g/L + Basfoliar P-40 | Fertigation + Foliar |
| Flowering | Albert Solution + Calcinit (root) + CalciBoost foliar + K44 starts | Fertigation + Foliar |
| Fruiting | Albert Solution + Calcinit + CalciBoost + K44 continues | Fertigation + Foliar |

> Max concentration: **2 g/liter** for any fertilizer. Never exceed.

### Pest Control
| Pest | Chemicals (IRAC Code) |
|---|---|
| Aphids | Admire/Imidacloprid (CODE:4), Transformer/Sulfoxaflor (CODE:4) |
| Whitefly | Admire (CODE:4), Transformer (CODE:4) |
| Thrips | Abamectin (CODE:6), Fipronil, Evisect/Thiocyclam (CODE:14), Transformer (CODE:4), Admire (CODE:4) |
| Mites | Sanmite/Pyridaben (CODE:21), Mitigate/Fenpyroximate (CODE:21A), Nissoran/Hexythiazox (CODE:10A), Abamectin (CODE:6) |
| Caterpillars | Chlorantraniliprole (CODE:28), Spinosad (CODE:5) |

> **Nano spreader** is added to every pesticide recommendation.
> **Resistance rotation warning** is included in every pesticide recommendation.

### Diseases
| Disease | Key Symptoms | Fungicide |
|---|---|---|
| Powdery Mildew | White powder on top of leaf | Custodia (Azoxystrobin + Tebuconazole) |
| Downy Mildew | White spots on leaf underside + high humidity | Ridol (Metalaxyl + Mancozeb) |
| Phytophthora / Root Rot | Stem blackening + waterlogged soil | Ridol + Tizca (URGENT) |
| Anthracnose | Dark sunken spots on fruit | Captan + Custodia |
| Botrytis / Fruit Rot | Fruit rot + high humidity | Tizca (Fluazinam) |
| Mosaic Virus | Mosaic leaf pattern + active pest | Pest control + remove plants (URGENT) |

> Monthly soil fungicide rotation: **Captan → Topsin → Captan**
> Pre-transplant: **Soak substrate with Captan**

### Compound (Multi-factor) Rules
| Conditions | Outcome |
|---|---|
| Waterlogged + high humidity + normal stem | Root rot risk — URGENT |
| Stem blackening + waterlogged | Confirmed Phytophthora — URGENT |
| Mosaic pattern + active pest | Viral spread via pest — URGENT |
| Dry soil + high temperature | Heat + drought — URGENT irrigation |
| Dry soil + flowering stage | Blossom drop risk |
| Dry soil + fruiting stage | Blossom end rot risk |
