// lib/core/services/ai_health_assistant_service.dart
import '../models/domain_models.dart';
import 'mock_data.dart';

class AiHealthAssistantService {
  AiHealthAssistantService._();

  static const String welcomeMessage =
      "Hello! I'm your MedBD Health Assistant. I can guide you with basic, evidence-based first aid instructions and help you find the right medical specialist for your symptoms.\n\n"
      "⚠️ Note: I provide general health guidance and cannot replace an in-person examination by a licensed medical practitioner. In life-threatening situations, always call emergency services immediately.";

  static const List<String> defaultSuggestions = [
    '🩹 First aid for minor burns',
    '🩸 Bleeding from a minor cut',
    '🚨 Severe chest pain & sweating',
    '🤕 I have frequent headaches',
    '👶 My child has a high fever',
    '🔴 Skin allergy & red rash',
    '🦷 Sudden toothache relief',
    '🦴 Sprained my ankle',
  ];

  /// Processes a user query and returns a structured ChatMessageModel response.
  static Future<ChatMessageModel> processQuery(String query) async {
    // Simulate brief thoughtful thinking delay (600ms)
    await Future.delayed(const Duration(milliseconds: 600));

    final normalized = query.toLowerCase().trim();

    // ── 1. EMERGENCY TRIAGE (HIGHEST PRIORITY) ───────────────────────────
    final isChestPain = normalized.contains('chest pain') ||
        normalized.contains('heart attack') ||
        (normalized.contains('chest') && normalized.contains('tight'));
    final isBreathing = normalized.contains('difficulty breathing') ||
        normalized.contains('cannot breathe') ||
        normalized.contains('short of breath') ||
        normalized.contains('choking');
    final isStroke = normalized.contains('stroke') ||
        normalized.contains('face droop') ||
        normalized.contains('slurred speech') ||
        normalized.contains('paralysis');
    final isSevereBleed = normalized.contains('severe bleed') ||
        normalized.contains('blood won\'t stop') ||
        normalized.contains('gushing blood') ||
        normalized.contains('deep cut');
    final isUnconscious = normalized.contains('unconscious') ||
        normalized.contains('passed out') ||
        normalized.contains('fainted and not waking');
    final isPoison = normalized.contains('poison') ||
        normalized.contains('swallowed chemical') ||
        normalized.contains('overdose');

    if (isChestPain || isBreathing || isStroke || isSevereBleed || isUnconscious || isPoison) {
      String emergencyAdvice = '';
      if (isChestPain) {
        emergencyAdvice =
            "• Stop all physical activity and sit upright in a comfortable position.\n"
            "• Loosen any tight clothing around neck and chest.\n"
            "• Do NOT drive yourself to the hospital.\n"
            "• If prescribed emergency nitroglycerin by your doctor, take as directed.\n"
            "• Remain calm while immediate emergency response is dispatched.";
      } else if (isStroke) {
        emergencyAdvice =
            "• Act F.A.S.T.: Check Face drooping, Arm weakness, Speech difficulty, Time to call emergency.\n"
            "• Keep patient resting on their side if vomiting or unconscious.\n"
            "• Do NOT give any food, liquids, or aspirin.";
      } else if (isBreathing) {
        emergencyAdvice =
            "• Sit upright; do not lie down flat.\n"
            "• Loosen tight collars, ties, or belts.\n"
            "• If the patient has a prescribed rescue inhaler (e.g., Salbutamol), administer 2-4 puffs immediately.\n"
            "• Stay in well-ventilated fresh air while emergency services arrive.";
      } else if (isSevereBleed) {
        emergencyAdvice =
            "• Apply firm, continuous, direct pressure over the wound using a clean cloth or sterile gauze.\n"
            "• Do NOT remove soaked cloths—add more layers on top.\n"
            "• Elevate the injured limb above heart level if no fracture is suspected.";
      } else {
        emergencyAdvice =
            "• Keep the person calm and warm.\n"
            "• Place in the recovery position (on their side) if unconscious and breathing.\n"
            "• Do not induce vomiting unless strictly instructed by emergency toxicology.";
      }

      final cardiologists = MockData.doctors.where((d) => d.specialization == 'Cardiology').toList();

      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text:
            "🚨 CRITICAL EMERGENCY ALERT\n\n"
            "The symptoms you described require IMMEDIATE EMERGENCY MEDICAL EVALUATION. Please call emergency services without delay.\n\n"
            "Immediate First Aid Actions (While waiting for emergency team):\n$emergencyAdvice\n\n"
            "For users in Bangladesh, dial 999 immediately for emergency ambulance and trauma services.",
        isUser: false,
        timestamp: DateTime.now(),
        isEmergency: true,
        emergencyHotline: '999',
        suggestedSpecialization: isChestPain ? 'Cardiology' : 'Emergency Medicine',
        recommendedDoctors: isChestPain ? cardiologists : [],
        suggestedQuestions: [
          'What are typical heart attack symptoms?',
          'How to perform basic CPR?',
          'Find a cardiologist after emergency',
        ],
      );
    }

    // ── 2. FIRST AID GUIDANCE ─────────────────────────────────────────────
    if (normalized.contains('burn') || normalized.contains('scald')) {
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text:
            "🩹 Evidence-Based First Aid for Minor (1st & 2nd Degree) Burns:\n\n"
            "1. Cool the Burn Immediately:\n"
            "   • Hold the burned area under cool running tap water for 10 to 20 minutes.\n"
            "   • ❌ NEVER use ice, ice water, butter, oil, or toothpaste—these can cause tissue damage or infection.\n\n"
            "2. Protect the Area:\n"
            "   • Gently remove rings or tight items before swelling occurs.\n"
            "   • Cover loosely with a sterile, non-stick gauze bandage.\n"
            "   • ❌ Do not pop any blisters that form.\n\n"
            "3. Pain Relief:\n"
            "   • Over-the-counter paracetamol can assist with discomfort.\n\n"
            "⚠️ When to see a doctor:\n"
            "If the burn is larger than 3 inches, on the face, hands, or joints, or shows signs of infection (pus, fever), consult a doctor promptly.",
        isUser: false,
        timestamp: DateTime.now(),
        suggestedSpecialization: 'Dermatology',
        recommendedDoctors: _getDoctorsForSpecialization('Dermatology'),
        suggestedQuestions: [
          'What if a blister pops?',
          'Find a Dermatologist',
          'How to prevent burn scars?',
        ],
      );
    }

    if (normalized.contains('cut') || normalized.contains('bleeding') || normalized.contains('wound') || normalized.contains('scrape')) {
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text:
            "🩸 Step-by-Step First Aid for Minor Cuts and Scrapes:\n\n"
            "1. Stop the Bleeding:\n"
            "   • Apply gentle, direct pressure using a clean cloth or sterile gauze for 2 to 5 minutes.\n\n"
            "2. Clean the Wound:\n"
            "   • Rinse the wound gently with cool or lukewarm clean running tap water.\n"
            "   • Clean around the cut with mild soap; avoid harsh hydrogen peroxide or alcohol inside the wound.\n\n"
            "3. Apply Antiseptic & Bandage:\n"
            "   • Apply a thin layer of antiseptic cream or petroleum jelly to keep the surface moist.\n"
            "   • Cover with a sterile adhesive bandage (Band-Aid) to keep bacteria out.\n\n"
            "⚠️ When to seek medical attention:\n"
            "• Cut is deeper than 1/4 inch or edges gape apart (may need stitches).\n"
            "• Caused by a dirty, rusty metal object and tetanus booster was >5 years ago.\n"
            "• Numbness or weakness occurs downstream from the injury.",
        isUser: false,
        timestamp: DateTime.now(),
        suggestedSpecialization: 'General Practice',
        recommendedDoctors: _getDoctorsForSpecialization('General Practice'),
        suggestedQuestions: [
          'Do I need a tetanus shot?',
          'Find a General Physician',
          'Signs of wound infection',
        ],
      );
    }

    if (normalized.contains('nosebleed') || normalized.contains('bleeding nose') || normalized.contains('nose bleed')) {
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text:
            "👃 First Aid Instructions for Nosebleeds (Epistaxis):\n\n"
            "1. Correct Posture:\n"
            "   • Sit upright and lean slightly forward.\n"
            "   • ❌ NEVER tilt the head backward—this causes blood to drain down the throat and can trigger choking or vomiting.\n\n"
            "2. Pinch the Nose:\n"
            "   • Use your thumb and index finger to firmly pinch the soft fleshy part of both nostrils closed.\n"
            "   • Breathe smoothly through your mouth.\n"
            "   • Hold continuous pressure for at least 10 to 15 minutes without releasing to check.\n\n"
            "3. Cold Compress:\n"
            "   • An ice pack wrapped in a cloth over the bridge of the nose can help constrict blood vessels.\n\n"
            "⚠️ Seek emergency care if bleeding continues past 20 minutes, is unusually heavy, or follows a severe head blow.",
        isUser: false,
        timestamp: DateTime.now(),
        suggestedSpecialization: 'ENT (Otolaryngology)',
        recommendedDoctors: _getDoctorsForSpecialization('ENT (Otolaryngology)'),
        suggestedQuestions: [
          'What causes frequent nosebleeds?',
          'Find an ENT Specialist',
          'First aid for headaches',
        ],
      );
    }

    if (normalized.contains('cpr') || normalized.contains('resuscitation')) {
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text:
            "🫀 Hands-Only CPR for Adult Cardiac Arrest (Non-Responsive & Not Breathing):\n\n"
            "1. Call Emergency Services Immediately (Dial 999 in Bangladesh).\n\n"
            "2. Position the Person:\n"
            "   • Place them face-up on a firm, flat surface.\n\n"
            "3. Hand Placement:\n"
            "   • Place the heel of one hand in the center of the chest (between nipples).\n"
            "   • Interlock your other hand on top with fingers laced.\n\n"
            "4. Push Hard and Fast:\n"
            "   • Keep your arms straight and shoulders directly over your hands.\n"
            "   • Compress at least 2 inches (5 cm) deep.\n"
            "   • Rate: 100 to 120 beats per minute (to the rhythm of 'Stayin Alive').\n"
            "   • Allow complete chest recoil between compressions.\n"
            "   • Continue until emergency paramedics arrive.",
        isUser: false,
        timestamp: DateTime.now(),
        isEmergency: true,
        emergencyHotline: '999',
        suggestedQuestions: [
          'How to use an AED machine?',
          'Find a Cardiologist',
          'First aid for fainting',
        ],
      );
    }

    if (normalized.contains('sprain') || normalized.contains('twisted ankle') || normalized.contains('swollen ankle')) {
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text:
            "🦶 First Aid for Joint Sprains & Strains (The R.I.C.E. Protocol):\n\n"
            "• R - Rest: Protect and immobilize the injured joint. Avoid putting weight on it.\n"
            "• I - Ice: Apply an ice pack wrapped in a towel for 15-20 minutes every 2-3 hours. Do not apply ice directly to skin.\n"
            "• C - Compression: Wrap an elastic bandage (crepe bandage) snugly around the joint. Do not wrap so tightly that it cuts off circulation.\n"
            "• E - Elevation: Prop the injured limb up on pillows above the level of your heart to reduce fluid swelling.\n\n"
            "⚠️ Consult an Orthopedic specialist if you cannot bear any weight, hear a 'pop', or experience severe bone tenderness.",
        isUser: false,
        timestamp: DateTime.now(),
        suggestedSpecialization: 'Orthopedics',
        recommendedDoctors: _getDoctorsForSpecialization('Orthopedics'),
        suggestedQuestions: [
          'Is my ankle sprained or fractured?',
          'Find an Orthopedic Specialist',
          'How long do sprains take to heal?',
        ],
      );
    }

    if (normalized.contains('dehydration') || normalized.contains('thirst') || normalized.contains('heat exhaustion')) {
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text:
            "💧 Evidence-Based Management of Mild to Moderate Dehydration:\n\n"
            "1. Oral Rehydration:\n"
            "   • Drink Oral Rehydration Solution (ORS) slowly in small sips.\n"
            "   • Alternatively, drink coconut water, clear broth, or dilute lemon water with a pinch of salt.\n"
            "   • Avoid sodas, alcohol, or highly caffeinated beverages.\n\n"
            "2. Cool Environment:\n"
            "   • Rest in a shaded, well-ventilated or air-conditioned room.\n"
            "   • Loosen tight, synthetic clothing.\n\n"
            "⚠️ Red Flag Warning:\n"
            "If the person exhibits extreme lethargy, sunken eyes, produces no urine for 8+ hours, or cannot keep fluids down, seek immediate medical care.",
        isUser: false,
        timestamp: DateTime.now(),
        suggestedSpecialization: 'General Practice',
        recommendedDoctors: _getDoctorsForSpecialization('General Practice'),
        suggestedQuestions: [
          'How to make homemade ORS?',
          'Find a General Physician',
          'Heatstroke emergency signs',
        ],
      );
    }

    // ── 3. SYMPTOM-TO-DOCTOR RECOMMENDATION ENGINE ────────────────────────
    if (normalized.contains('headache') || normalized.contains('migraine') || normalized.contains('dizz') || normalized.contains('numbness')) {
      final neurologists = _getDoctorsForSpecialization('Neurology');
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text:
            "Frequent or severe headaches can stem from multiple factors including tension, migraines, eye strain, or neurological causes.\n\n"
            "A **Neurologist** is the specialized physician who evaluates brain and nerve-related conditions.\n\n"
            "Self-Care Holding Measures:\n"
            "• Rest in a quiet, dark room.\n"
            "• Drink plenty of water and apply a cool cloth across your forehead.\n\n"
            "Would you like to consult one of our verified Neurologists below?",
        isUser: false,
        timestamp: DateTime.now(),
        suggestedSpecialization: 'Neurology',
        recommendedDoctors: neurologists,
        suggestedQuestions: [
          'What are migraine triggers?',
          'When is a headache considered serious?',
          'Book an appointment with a Neurologist',
        ],
      );
    }

    if (normalized.contains('skin') || normalized.contains('allergy') || normalized.contains('rash') || normalized.contains('acne') || normalized.contains('itch')) {
      final dermatologists = _getDoctorsForSpecialization('Dermatology');
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text:
            "Skin allergies, persistent rashes, and itching often indicate allergic dermatitis, eczema, or cutaneous sensitivity.\n\n"
            "A certified **Dermatologist** specializes in diagnosing and treating all skin, hair, and nail disorders.\n\n"
            "Initial Care Tips:\n"
            "• Avoid scratching the area to prevent secondary bacterial infection.\n"
            "• Wash with cool water and avoid perfumed soaps or harsh chemicals.\n"
            "• Apply plain petroleum jelly or a soothing moisturizer.\n\n"
            "Here are verified Dermatologists available on MedBD for consultation:",
        isUser: false,
        timestamp: DateTime.now(),
        suggestedSpecialization: 'Dermatology',
        recommendedDoctors: dermatologists,
        suggestedQuestions: [
          'How to treat eczema naturally?',
          'Find a Dermatologist',
          'First aid for insect bites',
        ],
      );
    }

    if (normalized.contains('fever') || normalized.contains('temperature') || normalized.contains('cough') || normalized.contains('cold') || normalized.contains('flu')) {
      final isChild = normalized.contains('child') || normalized.contains('baby') || normalized.contains('kid') || normalized.contains('infant');
      final targetSpec = isChild ? 'Pediatrics' : 'General Practice';
      final doctors = _getDoctorsForSpecialization(targetSpec);

      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: isChild
            ? "When a child develops a fever, proper monitoring is vital. A **Pediatrician** specializes in children's healthcare, growth, and pediatric illnesses.\n\n"
                "First Aid for Child's Fever:\n"
                "• Keep the child comfortably hydrated with frequent fluids/breast milk.\n"
                "• Dress them in light, breathable cotton layers.\n"
                "• Sponge gently with lukewarm (not cold) water if fever is uncomfortable.\n"
                "• ❌ NEVER give aspirin to children under 18 years.\n\n"
                "Recommended Pediatric Specialists on MedBD:"
            : "Fever and flu-like symptoms often indicate a viral or bacterial immune response. A **General Physician** is recommended for complete evaluation.\n\n"
                "General Measures:\n"
                "• Prioritize restful sleep and drink at least 2.5 liters of fluids daily.\n"
                "• Track body temperature twice daily with a digital thermometer.\n\n"
                "Recommended General Physicians available for virtual appointment:",
        isUser: false,
        timestamp: DateTime.now(),
        suggestedSpecialization: targetSpec,
        recommendedDoctors: doctors,
        suggestedQuestions: [
          'When does a fever require hospitalization?',
          isChild ? 'Find a Pediatrician' : 'Find a General Physician',
          'How to use a digital thermometer correctly',
        ],
      );
    }

    if (normalized.contains('tooth') || normalized.contains('teeth') || normalized.contains('gum') || normalized.contains('dental')) {
      final dentists = _getDoctorsForSpecialization('Dentistry');
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text:
            "Toothaches and gum inflammation can result from cavities, dental pulp infections, or gum sensitivity. A **Dentist** or Dental Surgeon provides specialized diagnosis and treatments.\n\n"
            "Temporary Comfort Measures:\n"
            "• Gently rinse your mouth with warm salt water (1/2 tsp salt in warm water).\n"
            "• Floss carefully to remove any trapped food debris.\n"
            "• Apply a cold pack to your cheek if swelling occurs.\n"
            "• ❌ Avoid placing aspirin directly on your gum or tooth.\n\n"
            "Available Dental Specialists on MedBD:",
        isUser: false,
        timestamp: DateTime.now(),
        suggestedSpecialization: 'Dentistry',
        recommendedDoctors: dentists,
        suggestedQuestions: [
          'How to soothe an infected tooth?',
          'Find a Dental Specialist',
          'Best practices for oral hygiene',
        ],
      );
    }

    if (normalized.contains('eye') || normalized.contains('vision') || normalized.contains('blur') || normalized.contains('cataract')) {
      final eyeDoctors = _getDoctorsForSpecialization('Ophthalmology');
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text:
            "Eye discomfort, blurred vision, or irritation requires prompt attention. An **Ophthalmologist** specializes in medical and surgical eye care.\n\n"
            "Care Tips:\n"
            "• Do not rub your eyes.\n"
            "• If foreign debris is present, rinse gently with clean water or sterile saline solution.\n"
            "• Remove contact lenses immediately if irritation occurs.\n\n"
            "Verified Eye Specialists available for consultation:",
        isUser: false,
        timestamp: DateTime.now(),
        suggestedSpecialization: 'Ophthalmology',
        recommendedDoctors: eyeDoctors,
        suggestedQuestions: [
          'Signs of eye strain vs infection',
          'Find an Eye Specialist',
          'First aid for eye injury',
        ],
      );
    }

    if (normalized.contains('pregnancy') || normalized.contains('pregnant') || normalized.contains('period') || normalized.contains('menstrual')) {
      final gynecologists = _getDoctorsForSpecialization('Gynecology & Obstetrics');
      return ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text:
            "For reproductive health concerns, menstrual irregularities, or prenatal pregnancy guidance, consultation with a **Gynecologist & Obstetrician** is recommended.\n\n"
            "Available verified Gynecologists on MedBD:",
        isUser: false,
        timestamp: DateTime.now(),
        suggestedSpecialization: 'Gynecology & Obstetrics',
        recommendedDoctors: gynecologists,
        suggestedQuestions: [
          'What are early pregnancy health essentials?',
          'Find a Gynecologist',
          'Managing menstrual cramps naturally',
        ],
      );
    }

    // ── 4. GENERAL HEALTH CONVERSATION & ASSISTANT FALLBACK ───────────────
    final generalPhysicians = _getDoctorsForSpecialization('General Practice');
    return ChatMessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text:
          "I understand you are experiencing health concerns. Based on your description, I recommend scheduling a consultation with a certified **General Physician** who can perform a comprehensive clinical assessment.\n\n"
          "General Health Guidance:\n"
          "• Maintain adequate hydration and rest.\n"
          "• Note down when your symptoms began, their severity, and any triggers.\n"
          "• Never take prescription antibiotics or steroids without an official doctor's prescription.\n\n"
          "Would you like to explore available doctors below or ask for specific first aid advice?",
      isUser: false,
      timestamp: DateTime.now(),
      suggestedSpecialization: 'General Practice',
      recommendedDoctors: generalPhysicians,
      suggestedQuestions: [
        '🩹 First aid for minor cuts',
        '🤕 Headache relief guidance',
        '🩺 Book with a General Physician',
      ],
    );
  }

  static List<DoctorModel> _getDoctorsForSpecialization(String specName) {
    final matching = MockData.doctors.where((d) {
      return d.specialization.toLowerCase().contains(specName.toLowerCase()) ||
          specName.toLowerCase().contains(d.specialization.toLowerCase());
    }).toList();

    if (matching.isNotEmpty) return matching;

    // Fallback: return general physicians
    return MockData.doctors.where((d) => d.specialization == 'General Practice' || d.specialization == 'Cardiology').take(2).toList();
  }
}
