; ================================================
; Bell Pepper Greenhouse Expert System
; ================================================
; INPUTS: growth-stage, leaf-symptom, leaf-surface,
;         stem-symptom, fruit-symptom, pest-sign,
;         soil-condition, temperature, humidity,
;         light, spread-pattern
; OUTPUT: Categorized recommendations (URGENT/WARNING/INFO)
;         grouped by Fertilization, Pest, Disease, Irrigation
; ================================================

; ------------------------------------------------
; TEMPLATES
; ------------------------------------------------

(deftemplate plant
   (slot growth-stage)       ; week number (1-N) or flowering/fruiting
   (slot leaf-symptom)       ; yellowing/browning/spots/curling/white-powder/water-soaked/mosaic-pattern/necrotic-edges/none
   (slot leaf-surface)       ; top/underside/both/unknown
   (slot stem-symptom)       ; blackening/lesions/wilting/normal
   (slot fruit-symptom)      ; rot/sunscald/dark-spots/none
   (slot pest-sign)          ; aphids/whitefly/thrips/mites/caterpillars/none
   (slot soil-condition)     ; dry/moist/waterlogged
   (slot temperature)        ; low/optimal/high/unknown
   (slot humidity)           ; low/optimal/high/unknown
   (slot light)              ; insufficient/adequate/excessive/unknown
   (slot spread-pattern))    ; whole-plant/lower-leaves/upper-leaves/localized

; Tracks which recommendation categories fired (for grouped output)
(deftemplate recommendation
   (slot category)           ; fertilization/pest/disease/irrigation/environment/status
   (slot severity)           ; URGENT/WARNING/INFO
   (slot title)
   (slot diagnosis)
   (slot confidence)
   (slot action))

; Tracks which diagnosis mode was selected
(deftemplate mode
   (slot type))              ; pest/disease/fertilization/irrigation/full

; ------------------------------------------------
; STARTUP - Mode selection menu
; ------------------------------------------------

(defrule show-menu
   =>
   (printout t "=================================================" crlf)
   (printout t "  BELL PEPPER GREENHOUSE EXPERT SYSTEM" crlf)
   (printout t "=================================================" crlf)
   (printout t crlf)

   (printout t "--- PRE-PLANTING PROTOCOL REMINDER ---" crlf)
   (printout t "  - Mix 15:15:15 NPK into substrate before planting." crlf)
   (printout t "  - Soak substrate with Captan fungicide before transplant." crlf)
   (printout t "  - Rotate soil fungicide monthly: Captan -> Topsin..." crlf)
   (printout t crlf)

   (printout t "--- SELECT DIAGNOSIS MODE ---" crlf)
   (printout t "  1. Pest Control" crlf)
   (printout t "  2. Disease Diagnosis" crlf)
   (printout t "  3. Fertilization" crlf)
   (printout t "  4. Irrigation" crlf)
   (printout t "  5. Full Diagnosis (all categories)" crlf)
   (printout t crlf)
   (printout t "Enter choice (1-5): ")
   (bind ?choice (read))
   (if (eq ?choice 1)
    then (assert (mode (type pest)))
    else (if (eq ?choice 2)
         then (assert (mode (type disease)))
         else (if (eq ?choice 3)
              then (assert (mode (type fertilization)))
              else (if (eq ?choice 4)
                   then (assert (mode (type irrigation)))
                   else (assert (mode (type full))))))))

; ------------------------------------------------
; MODE-SPECIFIC QUESTION RULES
; Each rule fires based on selected mode, asks only
; the relevant inputs, and fills safe defaults for
; the rest so no unrelated diagnostic rules fire.
; ------------------------------------------------

(defrule ask-pest-questions
   (mode (type pest))
   =>
   (printout t crlf)
   (printout t "--- PEST CONTROL DIAGNOSIS ---" crlf)
   (printout t crlf)
   (printout t "Leaf symptom (yellowing/browning/spots/curling/white-powder/water-soaked/mosaic-pattern/necrotic-edges/none): ")
   (bind ?leaf (read))
   (printout t "Leaf surface affected (top/underside/both/unknown): ")
   (bind ?surface (read))
   (printout t "Pest sign (aphids/whitefly/thrips/mites/caterpillars/none): ")
   (bind ?pest (read))
   (printout t "Symptom spread pattern (whole-plant/lower-leaves/upper-leaves/localized): ")
   (bind ?spread (read))
   (assert (plant
      (growth-stage unknown)
      (leaf-symptom ?leaf)
      (leaf-surface ?surface)
      (stem-symptom normal)
      (fruit-symptom none)
      (pest-sign ?pest)
      (soil-condition moist)
      (temperature optimal)
      (humidity optimal)
      (light adequate)
      (spread-pattern ?spread)))
   (assert (inputs-collected)))

(defrule ask-disease-questions
   (mode (type disease))
   =>
   (printout t crlf)
   (printout t "--- DISEASE DIAGNOSIS ---" crlf)
   (printout t crlf)
   (printout t "Leaf symptom (yellowing/browning/spots/curling/white-powder/water-soaked/mosaic-pattern/necrotic-edges/none): ")
   (bind ?leaf (read))
   (printout t "Leaf surface affected (top/underside/both/unknown): ")
   (bind ?surface (read))
   (printout t "Stem symptom (blackening/lesions/wilting/normal): ")
   (bind ?stem (read))
   (printout t "Fruit symptom (rot/sunscald/dark-spots/none): ")
   (bind ?fruit (read))
   (printout t "Pest sign (aphids/whitefly/thrips/mites/caterpillars/none): ")
   (bind ?pest (read))
   (printout t "Soil condition (dry/moist/waterlogged): ")
   (bind ?soil (read))
   (printout t "Humidity (low/optimal/high/unknown): ")
   (bind ?humid (read))
   (printout t "Symptom spread pattern (whole-plant/lower-leaves/upper-leaves/localized): ")
   (bind ?spread (read))
   (assert (plant
      (growth-stage unknown)
      (leaf-symptom ?leaf)
      (leaf-surface ?surface)
      (stem-symptom ?stem)
      (fruit-symptom ?fruit)
      (pest-sign ?pest)
      (soil-condition ?soil)
      (temperature optimal)
      (humidity ?humid)
      (light adequate)
      (spread-pattern ?spread)))
   (assert (inputs-collected)))

(defrule ask-fertilization-questions
   (mode (type fertilization))
   =>
   (printout t crlf)
   (printout t "--- FERTILIZATION ADVICE ---" crlf)
   (printout t crlf)
   (printout t "Growth stage - enter week number (1,2,3...) or 'flowering' or 'fruiting': ")
   (bind ?stage (read))
   (printout t "Leaf symptom (yellowing/browning/spots/curling/white-powder/water-soaked/mosaic-pattern/necrotic-edges/none): ")
   (bind ?leaf (read))
   (printout t "Symptom spread pattern (whole-plant/lower-leaves/upper-leaves/localized): ")
   (bind ?spread (read))
   (assert (plant
      (growth-stage ?stage)
      (leaf-symptom ?leaf)
      (leaf-surface unknown)
      (stem-symptom normal)
      (fruit-symptom none)
      (pest-sign none)
      (soil-condition moist)
      (temperature optimal)
      (humidity optimal)
      (light adequate)
      (spread-pattern ?spread)))
   (assert (inputs-collected)))

(defrule ask-irrigation-questions
   (mode (type irrigation))
   =>
   (printout t crlf)
   (printout t "--- IRRIGATION ADVICE ---" crlf)
   (printout t crlf)
   (printout t "Growth stage - enter week number (1,2,3...) or 'flowering' or 'fruiting': ")
   (bind ?stage (read))
   (printout t "Soil condition (dry/moist/waterlogged): ")
   (bind ?soil (read))
   (printout t "Temperature (low/optimal/high/unknown): ")
   (bind ?temp (read))
   (printout t "Humidity (low/optimal/high/unknown): ")
   (bind ?humid (read))
   (assert (plant
      (growth-stage ?stage)
      (leaf-symptom none)
      (leaf-surface unknown)
      (stem-symptom normal)
      (fruit-symptom none)
      (pest-sign none)
      (soil-condition ?soil)
      (temperature ?temp)
      (humidity ?humid)
      (light adequate)
      (spread-pattern localized)))
   (assert (inputs-collected)))

(defrule ask-full-questions
   (mode (type full))
   =>
   (printout t crlf)
   (printout t "--- FULL DIAGNOSIS - ENTER PLANT INFORMATION ---" crlf)
   (printout t crlf)
   (printout t "Growth stage - enter week number (1,2,3...) or 'flowering' or 'fruiting': ")
   (bind ?stage (read))
   (printout t "Leaf symptom (yellowing/browning/spots/curling/white-powder/water-soaked/mosaic-pattern/necrotic-edges/none): ")
   (bind ?leaf (read))
   (printout t "Leaf surface affected (top/underside/both/unknown): ")
   (bind ?surface (read))
   (printout t "Stem symptom (blackening/lesions/wilting/normal): ")
   (bind ?stem (read))
   (printout t "Fruit symptom (rot/sunscald/dark-spots/none): ")
   (bind ?fruit (read))
   (printout t "Pest sign (aphids/whitefly/thrips/mites/caterpillars/none): ")
   (bind ?pest (read))
   (printout t "Soil condition (dry/moist/waterlogged): ")
   (bind ?soil (read))
   (printout t "Temperature (low/optimal/high/unknown): ")
   (bind ?temp (read))
   (printout t "Humidity (low/optimal/high/unknown): ")
   (bind ?humid (read))
   (printout t "Light level (insufficient/adequate/excessive/unknown): ")
   (bind ?light (read))
   (printout t "Symptom spread pattern (whole-plant/lower-leaves/upper-leaves/localized): ")
   (bind ?spread (read))
   (assert (plant
      (growth-stage ?stage)
      (leaf-symptom ?leaf)
      (leaf-surface ?surface)
      (stem-symptom ?stem)
      (fruit-symptom ?fruit)
      (pest-sign ?pest)
      (soil-condition ?soil)
      (temperature ?temp)
      (humidity ?humid)
      (light ?light)
      (spread-pattern ?spread)))
   (assert (inputs-collected)))

; ------------------------------------------------
; OUTPUT HEADER - Echo inputs back for verification
; ------------------------------------------------

(defrule print-input-summary
   (inputs-collected)
   (mode (type ?m))
   (plant (growth-stage ?stage)
          (leaf-symptom ?leaf)
          (leaf-surface ?surface)
          (stem-symptom ?stem)
          (fruit-symptom ?fruit)
          (pest-sign ?pest)
          (soil-condition ?soil)
          (temperature ?temp)
          (humidity ?humid)
          (light ?light)
          (spread-pattern ?spread))
   =>
   (printout t crlf)
   (printout t "=================================================" crlf)
   (printout t "  INPUT SUMMARY  [Mode: " ?m "]" crlf)
   (printout t "=================================================" crlf)
   (printout t "  Growth Stage   : " ?stage crlf)
   (printout t "  Leaf Symptom   : " ?leaf crlf)
   (printout t "  Leaf Surface   : " ?surface crlf)
   (printout t "  Stem Symptom   : " ?stem crlf)
   (printout t "  Fruit Symptom  : " ?fruit crlf)
   (printout t "  Pest Sign      : " ?pest crlf)
   (printout t "  Soil Condition : " ?soil crlf)
   (printout t "  Temperature    : " ?temp crlf)
   (printout t "  Humidity       : " ?humid crlf)
   (printout t "  Light Level    : " ?light crlf)
   (printout t "  Spread Pattern : " ?spread crlf)
   (printout t "=================================================" crlf)
   (printout t crlf))

; ------------------------------------------------
; FERTILIZATION RULES
; Week-based dosing from transplant date
; ------------------------------------------------

; Week 1 - Low dose start, plant establishing roots
(defrule fertilize-week1
   (plant (growth-stage 1))
   =>
   (assert (recommendation
      (category fertilization)
      (severity INFO)
      (title "Week 1 Fertilization")
      (diagnosis "Plant in first week post-transplant. Root establishment phase.")
      (action "Albert Solution: 0.5 g/liter via fertigation. Ca (Calcinit): 0.25 g/liter via fertigation. Do not exceed 2 g/liter concentration for either fertilizer."))))

; Week 2 - Slight increase as plant settles
(defrule fertilize-week2
   (plant (growth-stage 2))
   =>
   (assert (recommendation
      (category fertilization)
      (severity INFO)
      (title "Week 2 Fertilization")
      (diagnosis "Plant in second week post-transplant.")
      (action "Albert Solution: 0.75 g/liter via fertigation. Ca (Calcinit): maintain 0.25 g/liter. Do not exceed 2 g/liter concentration."))))

; Week 3 - Increase feed + start phosphorus for root development
(defrule fertilize-week3
   (plant (growth-stage 3))
   =>
   (assert (recommendation
      (category fertilization)
      (severity INFO)
      (title "Week 3 Fertilization")
      (diagnosis "Root development phase. Begin phosphorus foliar feed.")
      (action "Albert Solution: 1 g/liter via fertigation. Ca (Calcinit): 0.75 g/liter via fertigation. START Basfoliar P-40 (13:40:13): 1-1.5 g/liter foliar spray weekly. Do not exceed 2 g/liter concentration."))))

; Week 4 - Ramp up main fertilizers
(defrule fertilize-week4
   (plant (growth-stage 4))
   =>
   (assert (recommendation
      (category fertilization)
      (severity INFO)
      (title "Week 4 Fertilization")
      (diagnosis "Active vegetative growth. Increase fertilizer rates.")
      (action "Albert Solution: 1.5 g/liter via fertigation (3-4 liters/week). Ca (Calcinit): 1 g/liter via fertigation. Basfoliar P-40: 1-1.5 g/liter foliar spray weekly. Do not exceed 2 g/liter concentration."))))

; Week 5 - Near max concentration
(defrule fertilize-week5
   (plant (growth-stage 5))
   =>
   (assert (recommendation
      (category fertilization)
      (severity INFO)
      (title "Week 5 Fertilization")
      (diagnosis "Established vegetative stage. Approaching full feed rate.")
      (action "Albert Solution: 2 g/liter via fertigation (3-4 liters/week). Ca (Calcinit): 1 g/liter via fertigation. Basfoliar P-40: 1-1.5 g/liter foliar spray weekly. Albert Solution foliar spray: 1 g/liter once per week. Do not exceed 2 g/liter concentration."))))

; Week 6 onwards - Full feed rate, phosphorus continues
(defrule fertilize-week6plus
   (plant (growth-stage ?w))
   (test (and (numberp ?w) (>= ?w 6)))
   =>
   (assert (recommendation
      (category fertilization)
      (severity INFO)
      (title "Week 6+ Fertilization")
      (diagnosis "Full vegetative feed rate. Continue until flowering begins.")
      (action "Albert Solution: 2 g/liter via fertigation (3-4 liters/week). Ca (Calcinit): 1.5-2 g/liter via fertigation (3-4 liters/week). Basfoliar P-40: 1-1.5 g/liter foliar spray weekly. Albert Solution foliar spray: 1 g/liter once per week. Do not exceed 2 g/liter concentration for any fertilizer."))))

; Flowering stage - Switch to potassium, add CalciBoost foliar
(defrule fertilize-flowering
   (plant (growth-stage flowering))
   =>
   (assert (recommendation
      (category fertilization)
      (severity INFO)
      (title "Flowering Stage Fertilization")
      (diagnosis "Flowering stage. Stop phosphorus, introduce potassium and calcium foliar.")
      (action "Albert Solution: 2 g/liter via fertigation (3-4 liters/week). Calcinit (Ca): 2 g/liter via fertigation for root calcium. CalciBoost: 1 g/liter foliar spray weekly (contains boron - supports fruit set). START Krista K-44 / Sul K-44: 1.5 g/liter via fertigation (3 g/week) + 1.5 g/liter foliar spray once per week. STOP Basfoliar P-40."))))

; Fruiting stage - Maintain potassium and calcium
(defrule fertilize-fruiting
   (plant (growth-stage fruiting))
   =>
   (assert (recommendation
      (category fertilization)
      (severity INFO)
      (title "Fruiting Stage Fertilization")
      (diagnosis "Fruiting stage. High potassium and calcium demand for fruit development.")
      (action "Albert Solution: 2 g/liter via fertigation (3-4 liters/week). Calcinit (Ca): 2 g/liter via fertigation. CalciBoost: 1 g/liter foliar spray weekly. Krista K-44 / Sul K-44: 1.5 g/liter via fertigation (3 g/week) + 1.5 g/liter foliar spray once per week. Monitor fruit size and colour for potassium response."))))

; ------------------------------------------------
; DISEASE RULES
; ------------------------------------------------

; Powdery mildew - white powder on TOP of leaf, any humidity
(defrule disease-powdery-mildew
   (plant (leaf-symptom white-powder)
          (leaf-surface top))
   =>
   (assert (recommendation
      (category disease)
      (severity WARNING)
      (title "Powdery Mildew Detected")
      (diagnosis "White powdery coating on top of leaves indicates Powdery Mildew (fungal). Common in warm greenhouse conditions.")
      (confidence 85)
      (action "Apply Custodia (Azoxystrobin + Tebuconazole): follow label rate, foliar spray. Ensure good air circulation in greenhouse. Avoid overhead watering. Repeat application after 10-14 days if symptoms persist. Rotate fungicides monthly to prevent resistance."))))

; Downy mildew - white spots on UNDERSIDE + yellowing + high humidity
(defrule disease-downy-mildew
   (plant (leaf-symptom water-soaked)
          (leaf-surface underside)
          (humidity high))
   =>
   (assert (recommendation
      (category disease)
      (severity WARNING)
      (title "Downy Mildew Detected")
      (diagnosis "Water-soaked lesions with white spots on leaf underside in high humidity indicates Downy Mildew.")
      (confidence 75)
      (action "Apply Ridol (Metalaxyl + Mancozeb): follow label rate, foliar spray. Reduce greenhouse humidity immediately - increase ventilation. Avoid wetting foliage during irrigation. Repeat after 7-10 days."))))

; Downy mildew - white spots specifically on underside variant
(defrule disease-downy-mildew-spots
   (plant (leaf-symptom white-powder)
          (leaf-surface underside)
          (humidity high))
   =>
   (assert (recommendation
      (category disease)
      (severity WARNING)
      (title "Downy Mildew Suspected")
      (diagnosis "White spots on leaf underside with high humidity indicates Downy Mildew. Differentiate from Powdery Mildew by location - underside = Downy, top = Powdery.")
      (confidence 90)
      (action "Apply Ridol (Metalaxyl + Mancozeb): follow label rate, foliar spray. Increase ventilation to reduce humidity below 70%. Re-inspect in 3 days to confirm diagnosis."))))

; Phytophthora - stem blackening + waterlogged soil (URGENT compound rule)
(defrule disease-phytophthora-confirmed
   (plant (stem-symptom blackening)
          (soil-condition waterlogged))
   =>
   (assert (recommendation
      (category disease)
      (severity URGENT)
      (title "Phytophthora Root Rot - CONFIRMED")
      (diagnosis "Stem blackening combined with waterlogged soil is a confirmed Phytophthora / Root Rot infection. Can kill plant rapidly.")
      (confidence 95)
      (action "IMMEDIATE ACTION: Stop all irrigation immediately. Improve drainage urgently. Apply Ridol (Metalaxyl + Mancozeb) as soil drench at label rate. Apply Tizca (Fluazinam) as foliar spray. Remove and destroy severely affected plants to prevent spread. Do not reuse substrate from infected plants."))))

; Root rot early warning - waterlogged + high humidity (compound rule)
(defrule disease-root-rot-risk
   (plant (soil-condition waterlogged)
          (humidity high)
          (stem-symptom normal))
   =>
   (assert (recommendation
      (category disease)
      (severity URGENT)
      (title "Root Rot Risk - High")
      (diagnosis "Waterlogged soil combined with high humidity creates critical root rot conditions even before visible symptoms appear.")
      (confidence 70)
      (action "URGENT: Reduce irrigation immediately. Increase greenhouse ventilation to lower humidity. Apply Ridol (Metalaxyl + Mancozeb) as preventive soil drench. Inspect root zone for early browning."))))

; Anthracnose - dark spots on fruit
(defrule disease-anthracnose
   (plant (fruit-symptom dark-spots))
   =>
   (assert (recommendation
      (category disease)
      (severity WARNING)
      (title "Anthracnose Detected")
      (diagnosis "Dark sunken spots on fruit indicate Anthracnose fungal infection. Spreads rapidly in warm humid conditions.")
      (confidence 50)
      (action "Apply Captan fungicide: follow label rate, foliar and fruit spray. Remove and destroy all affected fruits immediately to prevent spore spread. Apply Custodia (Azoxystrobin + Tebuconazole) as follow-up spray after 7 days. Improve air circulation."))))

; Mosaic virus warning - linked to pest transmission (compound rule)
(defrule disease-mosaic-virus-warning
   (plant (leaf-symptom mosaic-pattern)
          (pest-sign ~none))
   =>
   (assert (recommendation
      (category disease)
      (severity URGENT)
      (title "Viral Mosaic Disease + Pest Transmission Risk")
      (diagnosis "Mosaic pattern on leaves indicates viral infection. Active pest presence means virus is actively spreading through the crop via pest vectors.")
      (confidence 95)
      (action "URGENT: Control pest infestation immediately - see Pest Control recommendation. Remove and destroy infected plants. There is no cure for mosaic virus - prevention through pest control is critical. Disinfect tools between plants. Wash hands before handling healthy plants."))))

; Mosaic virus - no pest present
(defrule disease-mosaic-virus-nopest
   (plant (leaf-symptom mosaic-pattern)
          (pest-sign none))
   =>
   (assert (recommendation
      (category disease)
      (severity WARNING)
      (title "Viral Mosaic Disease Suspected")
      (diagnosis "Mosaic pattern on leaves indicates possible viral infection.")
      (confidence 85)
      (action "Remove and destroy infected plants to prevent spread. Monitor remaining plants closely. There is no chemical cure for mosaic virus. Check for pest entry points as vectors even if not currently visible."))))

; Necrotic edges - possible bacterial blight or tip burn
(defrule disease-necrotic-edges
   (plant (leaf-symptom necrotic-edges))
   =>
   (assert (recommendation
      (category disease)
      (severity WARNING)
      (title "Necrotic Leaf Edges - Blight or Tip Burn")
      (diagnosis "Brown/dead leaf edges may indicate bacterial blight, tip burn from calcium deficiency, or fertilizer salt stress.")
      (confidence 75)
      (action "Check calcium application schedule - increase CalciBoost foliar if behind schedule. Check fertilizer EC levels in substrate - flush if excessive salt buildup suspected. If bacterial blight confirmed, apply copper-based bactericide."))))

; Fruit rot - possible botrytis or bacterial soft rot
(defrule disease-fruit-rot
   (plant (fruit-symptom rot)
          (humidity high))
   =>
   (assert (recommendation
      (category disease)
      (severity URGENT)
      (title "Fruit Rot in High Humidity - Botrytis Risk")
      (diagnosis "Fruit rot combined with high humidity strongly indicates Botrytis (Grey Mold) or bacterial soft rot.")
      (confidence 50)
      (action "Apply Tizca (Fluazinam) foliar spray at label rate targeting fruit and stems. Remove and destroy all rotting fruit immediately. Reduce humidity urgently by increasing ventilation. Avoid wetting fruit during irrigation."))))

; ------------------------------------------------
; PEST CONTROL RULES
; Nano spreader added to every pesticide recommendation
; Resistance rotation warning on every recommendation
; ------------------------------------------------

; Aphids - sucking pest, transmits viruses
(defrule pest-aphids
   (plant (pest-sign aphids))
   =>
   (assert (recommendation
      (category pest)
      (severity WARNING)
      (title "Aphid Infestation Detected")
      (diagnosis "Aphids are sucking pests that colonize growing tips and undersides of leaves. They excrete honeydew causing sooty mold and transmit mosaic viruses.")
      (action "Apply Admire (Imidacloprid - IRAC CODE:4): follow label rate, foliar spray. OR rotate to Transformer (Sulfoxaflor - IRAC CODE:4) next application. Add Nano spreader to spray mix to improve leaf adhesion and coverage. Apply in early morning. WARNING: Do not apply the same chemical group consecutively. Rotate IRAC codes each application to prevent resistance buildup."))))

; Whitefly - transmits viruses, builds resistance fast
(defrule pest-whitefly
   (plant (pest-sign whitefly))
   =>
   (assert (recommendation
      (category pest)
      (severity WARNING)
      (title "Whitefly Infestation Detected")
      (diagnosis "Whitefly causes direct feeding damage and transmits viral diseases. Adults fly when disturbed. Populations build rapidly in warm greenhouses.")
      (action "Apply Admire (Imidacloprid - IRAC CODE:4): follow label rate, foliar spray targeting leaf undersides. Rotate to Transformer (Sulfoxaflor - IRAC CODE:4) next spray cycle. Add Nano spreader to spray mix for better adhesion. Apply in early morning when adults are less active. WARNING: Do not apply the same chemical group consecutively. Rotate IRAC codes each application to prevent resistance buildup."))))

; Thrips - multiple chemical options, serious pest
(defrule pest-thrips
   (plant (pest-sign thrips))
   =>
   (assert (recommendation
      (category pest)
      (severity WARNING)
      (title "Thrips Infestation Detected")
      (diagnosis "Thrips cause silvery scarring on leaves and fruit. They hide inside flowers and growing tips making control difficult. Also transmit Tospoviruses.")
      (action "Rotate between the following IRAC groups each application: 1) Abamectin (CODE:6) - foliar spray at label rate. 2) Fipronil - foliar spray at label rate. 3) Evisect/Thiocyclam (CODE:14) - foliar spray at label rate. 4) Transformer/Sulfoxaflor (CODE:4) or Admire/Imidacloprid (CODE:4). Add Nano spreader to all spray mixes. Direct spray into flower clusters and growing tips. Apply in early morning. WARNING: Do not apply the same chemical group consecutively. Rotate IRAC codes each application to prevent resistance buildup."))))

; Mites - multiple miticide options with clear rotation
(defrule pest-mites
   (plant (pest-sign mites))
   =>
   (assert (recommendation
      (category pest)
      (severity WARNING)
      (title "Spider Mite Infestation Detected")
      (diagnosis "Spider mites cause stippling and bronzing of leaves. Infestations explode in hot dry conditions. They build resistance to miticides extremely fast - rotation is critical.")
      (action "Rotate strictly between these IRAC groups each application: 1) Sanmite/Pyridaben (CODE:21) - foliar spray at label rate. 2) Mitigate/Fenpyroximate (CODE:21A) - foliar spray. 3) Nissoran/Hexythiazox (CODE:10A) - effective on eggs and larvae. 4) Abamectin (CODE:6) - foliar spray. Add Nano spreader to all mite sprays - critical for underleaf coverage. Target leaf undersides where mites feed. Increase greenhouse humidity slightly to slow mite reproduction. WARNING: Do not apply the same chemical group consecutively. Rotate IRAC codes strictly - mites develop resistance within 3-4 generations."))))

; Caterpillars - two chemical options
(defrule pest-caterpillars
   (plant (pest-sign caterpillars))
   =>
   (assert (recommendation
      (category pest)
      (severity WARNING)
      (title "Caterpillar Infestation Detected")
      (diagnosis "Caterpillars cause large irregular holes in leaves and may bore into fruit. Look for frass (droppings) near feeding sites.")
      (action "Apply Chlorantraniliprole (IRAC CODE:28): foliar spray at label rate - highly effective on caterpillars, low mammalian toxicity. Rotate to Spinosad (IRAC CODE:5) next application. Add Nano spreader to spray mix. Target growing tips and inner canopy where caterpillars hide. Apply in early morning or late evening. WARNING: Do not apply the same chemical group consecutively. Rotate IRAC codes each application to prevent resistance buildup."))))

; ------------------------------------------------
; IRRIGATION RULES
; Compound rules using soil + temperature + humidity
; ------------------------------------------------

; Dry soil + high temperature = urgent irrigation needed
(defrule irrigation-urgent-heat-drought
   (plant (soil-condition dry)
          (temperature high))
   =>
   (assert (recommendation
      (category irrigation)
      (severity URGENT)
      (title "Urgent Irrigation Required - Heat + Drought Stress")
      (diagnosis "Dry soil combined with high temperature causes rapid heat stress and wilting. Permanent plant damage occurs quickly in greenhouse conditions.")
      (action "URGENT: Irrigate immediately. Increase irrigation frequency during high temperature periods. Check drip system for blockages. Consider shading if temperature exceeds 35 degrees C. Monitor plants every 2-3 hours during extreme heat."))))

; Waterlogged + high humidity = root rot risk (already in disease section as compound rule)
; Additional irrigation advice for waterlogged alone
(defrule irrigation-waterlogged
   (plant (soil-condition waterlogged)
          (humidity ~high))
   =>
   (assert (recommendation
      (category irrigation)
      (severity WARNING)
      (title "Waterlogged Soil Detected")
      (diagnosis "Overwatering reduces oxygen in root zone and promotes fungal disease even without high humidity.")
      (action "Stop irrigation until substrate surface is dry to touch. Check drip emitter flow rates - reduce if excessive. Ensure drainage holes in growing bags/containers are clear. Allow substrate to partially dry before next irrigation cycle."))))

; Dry soil in flowering/fruiting - potassium deficiency risk amplified
(defrule irrigation-dry-flowering
   (plant (soil-condition dry)
          (growth-stage flowering))
   =>
   (assert (recommendation
      (category irrigation)
      (severity WARNING)
      (title "Dry Soil During Flowering - Blossom Drop Risk")
      (diagnosis "Water stress during flowering causes blossom drop and poor fruit set. Also reduces potassium uptake.")
      (action "Restore consistent moisture immediately. Irrigate in smaller, more frequent cycles rather than one large dose. Ensure K44 fertigation is applied with adequate water volume for nutrient uptake."))))

(defrule irrigation-dry-fruiting
   (plant (soil-condition dry)
          (growth-stage fruiting))
   =>
   (assert (recommendation
      (category irrigation)
      (severity WARNING)
      (title "Dry Soil During Fruiting - Blossom End Rot Risk")
      (diagnosis "Irregular watering during fruiting causes Blossom End Rot (calcium uptake failure) and fruit cracking.")
      (action "Restore consistent moisture immediately. Maintain even soil moisture throughout fruiting. Increase CalciBoost foliar spray if blossom end rot symptoms appear on fruit base."))))

; ------------------------------------------------
; ENVIRONMENTAL STRESS RULES
; ------------------------------------------------

; High temperature stress
(defrule env-heat-stress
   (plant (temperature high)
          (humidity low))
   =>
   (assert (recommendation
      (category environment)
      (severity WARNING)
      (title "Heat + Low Humidity Stress")
      (diagnosis "High temperature combined with low humidity causes rapid water loss, flower abortion, and pollen sterility in bell peppers.")
      (confidence 99)
      (action "Increase ventilation urgently. Use shade nets if available. Increase irrigation frequency. Ideal temperature range for bell pepper is 18-28 degrees C. Ideal humidity is 50-70%."))))

; Low temperature stress
(defrule env-cold-stress
   (plant (temperature low))
   =>
   (assert (recommendation
      (category environment)
      (severity WARNING)
      (title "Low Temperature Stress")
      (diagnosis "Temperature below 15 degrees C slows growth, causes leaf curling, and inhibits nutrient uptake especially phosphorus.")
      (confidence 99)
      (action "Close greenhouse vents during cold nights. Use thermal screens if available. Avoid irrigating with cold water. Reduce fertilizer application rate slightly until temperature recovers."))))

; Insufficient light
(defrule env-low-light
   (plant (light insufficient))
   =>
   (assert (recommendation
      (category environment)
      (severity WARNING)
      (title "Insufficient Light")
      (diagnosis "Low light causes etiolation (stretching), poor fruit set, and increased disease susceptibility especially fungal diseases.")
      (confidence 99)
      (action "Clean greenhouse covering panels/plastic to maximize light transmission. Remove shading nets if installed. Prune excess foliage to improve light penetration into canopy. If natural light is consistently low, consider supplemental lighting for fruiting stage."))))

; Excessive light + high temperature combination
(defrule env-excessive-light-heat
   (plant (light excessive)
          (temperature high))
   =>
   (assert (recommendation
      (category environment)
      (severity WARNING)
      (title "Excessive Light + Heat - Sunscald Risk")
      (diagnosis "Too much direct light combined with high temperature causes sunscald on fruit and leaf bleaching.")
      (confidence 75)
      (action "Install shade netting (30-50% shade) during peak midday hours. Ensure adequate irrigation to support cooling through transpiration."))))

; ------------------------------------------------
; NUTRIENT DEFICIENCY RULES (from visual symptoms)
; ------------------------------------------------

; Yellowing lower leaves = nitrogen or magnesium deficiency
(defrule deficiency-nitrogen
   (plant (leaf-symptom yellowing)
          (spread-pattern lower-leaves))
   =>
   (assert (recommendation
      (category fertilization)
      (severity WARNING)
      (title "Nitrogen Deficiency Suspected")
      (diagnosis "Yellowing starting from lower/older leaves moving upward is a classic nitrogen deficiency sign. Also check for magnesium deficiency (interveinal yellowing).")
      (confidence 80)
      (action "Increase Albert Solution application rate by 0.25 g/liter. Ensure irrigation volume is sufficient for nutrient uptake. If interveinal yellowing (green veins, yellow between), apply Epsom Salt (Magnesium Sulfate) foliar spray at 10 g/liter."))))

; Yellowing whole plant = possible overwatering or root damage
(defrule deficiency-whole-plant-yellowing
   (plant (leaf-symptom yellowing)
          (spread-pattern whole-plant))
   =>
   (assert (recommendation
      (category fertilization)
      (severity WARNING)
      (title "Whole Plant Yellowing - Root Issue Suspected")
      (diagnosis "Yellowing across the whole plant simultaneously suggests root damage, overwatering, or severe nutrient lockout rather than simple deficiency.")
      (confidence 75)
      (action "Check soil condition - if waterlogged, stop irrigation immediately. Inspect roots for browning/rot. Check substrate EC - if too high, flush with plain water. Check pH of irrigation water (ideal 5.8-6.5 for bell pepper)."))))

; Browning leaf edges = potassium deficiency or salt burn
(defrule deficiency-potassium
   (plant (leaf-symptom browning)
          (spread-pattern upper-leaves))
   =>
   (assert (recommendation
      (category fertilization)
      (severity WARNING)
      (title "Potassium Deficiency or Salt Burn")
      (diagnosis "Brown leaf edges on upper/younger leaves indicate potassium deficiency. Also possible fertilizer salt burn if over-applied.")
      (confidence 75)
      (action "If in flowering/fruiting: ensure K44 application is on schedule. If pre-flowering: begin K44 at 1.5 g/liter earlier than planned. Check irrigation volume - low water with high fertilizer causes salt burn. Flush substrate if salt buildup suspected."))))

; Curling leaves = heat, water stress, or virus
(defrule symptom-curling
   (plant (leaf-symptom curling))
   =>
   (assert (recommendation
      (category environment)
      (severity WARNING)
      (title "Leaf Curling Detected")
      (diagnosis "Leaf curling can indicate heat stress, water deficit, broad mite damage, or early viral infection. Check multiple factors.")
      (confidence 70)
      (action "First check soil moisture - irrigate if dry. Check for broad mites under magnification (cause downward curling). Check temperature - if high, increase ventilation. Monitor for mosaic pattern development which indicates viral cause."))))

; ------------------------------------------------
; HEALTHY PLANT STATUS
; ------------------------------------------------

; Healthy plant - no symptoms, no pests, optimal conditions
(defrule status-healthy
   (plant (leaf-symptom none)
          (pest-sign none)
          (stem-symptom normal)
          (fruit-symptom none)
          (soil-condition moist)
          (temperature optimal)
          (humidity optimal))
   =>
   (assert (recommendation
      (category status)
      (severity INFO)
      (title "Plant Status: Healthy")
      (diagnosis "No symptoms detected. Environmental conditions are optimal.")
      (confidence 99)
      (action "Continue current greenhouse management. Maintain monthly soil fungicide rotation (Captan/Topsin). Monitor plants daily for early pest or disease signs. Keep irrigation consistent."))))

; Healthy plant - basic check (no symptoms or pests only)
(defrule status-no-symptoms
   (plant (leaf-symptom none)
          (pest-sign none)
          (stem-symptom normal)
          (fruit-symptom none))
   =>
   (assert (recommendation
      (category status)
      (severity INFO)
      (title "No Active Symptoms Detected")
      (diagnosis "No visible pest or disease symptoms at this time.")
      (confidence 95)
      (action "Continue preventive management. Check environmental conditions. Maintain fertilization schedule for current growth stage."))))

; ------------------------------------------------
; PRINT ALL RECOMMENDATIONS
; Only prints sections that have matching facts.
; URGENT items always printed first across all categories.
; ------------------------------------------------

(defrule print-recommendations
   (declare (salience -100))   ; fires last, after all diagnostic rules
   (inputs-collected)
   =>
   (printout t "=================================================" crlf)
   (printout t "  RECOMMENDATIONS" crlf)
   (printout t "=================================================" crlf)

   ; --- URGENT items across all categories first ---
   (if (any-factp ((?r recommendation)) (eq ?r:severity URGENT))
    then
      (printout t crlf)
      (printout t "--- [!] URGENT ACTIONS ---" crlf)
      (do-for-all-facts ((?r recommendation))
         (eq ?r:severity URGENT)
         (printout t crlf)
         (printout t "[URGENT] [" ?r:category "] " ?r:title crlf)
         (printout t "  DIAGNOSIS : " ?r:diagnosis crlf)
         (printout t "  ACTION    : " ?r:action crlf)))

   ; --- FERTILIZATION ---
   (if (any-factp ((?r recommendation)) (eq ?r:category fertilization))
    then
      (printout t crlf)
      (printout t "--- FERTILIZATION ---" crlf)
      (do-for-all-facts ((?r recommendation))
         (and (eq ?r:category fertilization) (eq ?r:severity WARNING))
         (printout t crlf)
         (printout t "[WARNING] " ?r:title crlf)
         (printout t "  DIAGNOSIS : " ?r:diagnosis crlf)
         (printout t "  ACTION    : " ?r:action crlf))
      (do-for-all-facts ((?r recommendation))
         (and (eq ?r:category fertilization) (eq ?r:severity INFO))
         (printout t crlf)
         (printout t "[INFO] " ?r:title crlf)
         (printout t "  DIAGNOSIS : " ?r:diagnosis crlf)
         (printout t "  ACTION    : " ?r:action crlf)))

   ; --- PEST CONTROL ---
   (if (any-factp ((?r recommendation)) (eq ?r:category pest))
    then
      (printout t crlf)
      (printout t "--- PEST CONTROL ---" crlf)
      (do-for-all-facts ((?r recommendation))
         (and (eq ?r:category pest) (eq ?r:severity WARNING))
         (printout t crlf)
         (printout t "[WARNING] " ?r:title crlf)
         (printout t "  DIAGNOSIS : " ?r:diagnosis crlf)
         (printout t "  ACTION    : " ?r:action crlf)))

   ; --- DISEASE ---
   (if (any-factp ((?r recommendation)) (eq ?r:category disease))
    then
      (printout t crlf)
      (printout t "--- DISEASE ---" crlf)
      (do-for-all-facts ((?r recommendation))
         (and (eq ?r:category disease) (eq ?r:severity WARNING))
         (printout t crlf)
         (printout t "[WARNING] " ?r:title crlf)
         (printout t "  DIAGNOSIS : " ?r:diagnosis crlf)
         (printout t "  ACTION    : " ?r:action crlf)))

   ; --- IRRIGATION ---
   (if (any-factp ((?r recommendation)) (eq ?r:category irrigation))
    then
      (printout t crlf)
      (printout t "--- IRRIGATION ---" crlf)
      (do-for-all-facts ((?r recommendation))
         (and (eq ?r:category irrigation) (neq ?r:severity URGENT))
         (printout t crlf)
         (printout t "[" ?r:severity "] " ?r:title crlf)
         (printout t "  DIAGNOSIS : " ?r:diagnosis crlf)
         (printout t "  ACTION    : " ?r:action crlf)))

   ; --- ENVIRONMENT ---
   (if (any-factp ((?r recommendation)) (eq ?r:category environment))
    then
      (printout t crlf)
      (printout t "--- ENVIRONMENT ---" crlf)
      (do-for-all-facts ((?r recommendation))
         (and (eq ?r:category environment) (neq ?r:severity URGENT))
         (printout t crlf)
         (printout t "[" ?r:severity "] " ?r:title crlf)
         (printout t "  DIAGNOSIS : " ?r:diagnosis crlf)
         (printout t "  ACTION    : " ?r:action crlf)))

   ; --- STATUS ---
   (if (any-factp ((?r recommendation)) (eq ?r:category status))
    then
      (printout t crlf)
      (printout t "--- PLANT STATUS ---" crlf)
      (do-for-all-facts ((?r recommendation))
         (eq ?r:category status)
         (printout t crlf)
         (printout t "[" ?r:severity "] " ?r:title crlf)
         (printout t "  DIAGNOSIS : " ?r:diagnosis crlf)
         (printout t "  ACTION    : " ?r:action crlf)))

   (printout t crlf)
   (printout t "=================================================" crlf)
   (printout t "  END OF RECOMMENDATIONS" crlf)
   (printout t "=================================================" crlf)
   (printout t crlf))
