import 'package:flutter/material.dart';
import 'package:padhai/models/subject.dart';

const List<String> availableSemesters = [
  'Semester 7',
  'Semester 8',
  'Semester 9',
  'Semester 10',
];

const List<Subject> semester7Subjects = [
  Subject(
    title: 'Constitutional Law II',
    code: 'LC 0701',
    semester: 'Semester 7',
    subtitle: 'Federalism, Emergency & Writs',
    icon: Icons.account_balance_wallet,
    color: Color(0xFF5C6BC0),
    progress: 0.0,
    objectives:
        'Examine Centre-State legislative, administrative and financial relations, emergency provisions, judicial review, and constitutional remedies.',
    modules: [
      Module(
        title: 'Module 01: Union & State Executive',
        content:
            'President and Governor powers (Art 52-78, 153-167), Pardoning Power (Art 72, 161), Ordinance-making power (Art 123, 213), Council of Ministers.',
      ),
      Module(
        title: 'Module 02: Union & State Legislature',
        content:
            'Parliamentary privileges (Art 105, 194), Anti-Defection Law (10th Schedule), Money Bills vs Financial Bills (Art 110, 117).',
      ),
      Module(
        title: 'Module 03: Judiciary & Writ Jurisdiction',
        content:
            'Supreme Court (Art 124-147), High Courts (Art 214-231), Writ Remedies (Art 32 & 226), Basic Structure Doctrine, Collegium system.',
      ),
      Module(
        title: 'Module 04: Federalism & Centre-State Relations',
        content:
            'Seventh Schedule Lists, Doctrines of Pith & Substance, Colorable Legislation, Repugnancy (Art 254), GST Council (Art 279A).',
      ),
      Module(
        title: 'Module 05: Emergency & Amendment',
        content:
            'National Emergency (Art 352), President Rule (Art 356), Financial Emergency (Art 360), Amending Power under Art 368.',
      ),
    ],
    recommendedReadings: [
      'M.P. Jain',
      'V.N. Shukla',
      'H.M. Seervai',
      'D.D. Basu',
    ],
    keySections: [
      'Art 32 & Art 226: Writ Jurisdiction',
      'Art 136: Special Leave Petition',
      'Art 141: Binding Nature of SC Precedents',
      'Art 245-254: Legislative Relations & Repugnancy',
      'Art 352, 356, 360: Emergency Provisions',
      'Art 368: Constitutional Amendments',
    ],
  ),
  Subject(
    title: 'Transfer of Property Act',
    code: 'LC 0702',
    semester: 'Semester 7',
    subtitle: 'Sale, Mortgage, Lease & Gift',
    icon: Icons.home_work,
    color: Color(0xFF26A69A),
    progress: 0.0,
    objectives:
        'Understand substantive rules governing inter vivos transfer of immovable and movable property in India.',
    modules: [
      Module(
        title: 'Module 01: General Principles (Sec 5-53A)',
        content:
            'Transfer of property definition, Spes Successionis (Sec 6), Conditions restraining alienation (Sec 10), Rule against Perpetuity (Sec 14), Lis Pendens (Sec 52), Part Performance (Sec 53A).',
      ),
      Module(
        title: 'Module 02: Sale & Exchange (Sec 54-57, 118-121)',
        content:
            'Essentials of Sale, Contract for Sale vs Sale, Rights & liabilities of buyer and seller.',
      ),
      Module(
        title: 'Module 03: Mortgages & Charges (Sec 58-104)',
        content:
            'Six kinds of mortgages, Right of Redemption (Sec 60), Clog on Redemption, Marshalling & Contribution.',
      ),
      Module(
        title: 'Module 04: Leases & Gifts (Sec 105-129)',
        content:
            'Duration and termination of leases (Sec 106), Forfeiture, Essentials of valid Gift, Onerous Gifts, Revocation.',
      ),
    ],
    recommendedReadings: [
      'Mulla on Transfer of Property',
      'R.K. Sinha',
      'G.C.V. Subba Rao',
      'Poonam Pradhan Saxena',
    ],
    keySections: [
      'Sec 6: Non-transferable properties',
      'Sec 14: Rule against Perpetuity',
      'Sec 41: Ostensible Owner',
      'Sec 52: Doctrine of Lis Pendens',
      'Sec 53A: Part Performance',
      'Sec 58 & 60: Mortgage & Redemption',
    ],
  ),
  Subject(
    title: 'Company Law',
    code: 'LC 0703',
    semester: 'Semester 7',
    subtitle: 'Companies Act, 2013 & Governance',
    icon: Icons.business,
    color: Color(0xFF42A5F5),
    progress: 0.0,
    objectives:
        'Analyze corporate personality, incorporation, capital raising, corporate governance, and insolvency frameworks.',
    modules: [
      Module(
        title: 'Module 01: Nature & Incorporation',
        content:
            'Separate legal personality, Lifting the Corporate Veil, Kinds of Companies, MOA & AOA, Doctrine of Ultra Vires & Indoor Management.',
      ),
      Module(
        title: 'Module 02: Share Capital & Debentures',
        content:
            'Prospectus & mis-statements, Equity vs Preference shares, Buy-back, Transfer/Transmission, Charges.',
      ),
      Module(
        title: 'Module 03: Directors & Meetings',
        content:
            'Appointment, Independent & Woman Directors, Duties (Sec 166), Board & General Meetings, CSR (Sec 135).',
      ),
      Module(
        title: 'Module 04: Oppression, Mismanagement & Winding Up',
        content:
            'Foss v. Harbottle rule & exceptions, NCLT/NCLAT remedies (Sec 241-246), Winding up & IBC overview.',
      ),
    ],
    recommendedReadings: [
      'Avtar Singh',
      'A. Ramaiya',
      'G.K. Kapoor',
      'N.V. Paranjape',
    ],
    keySections: [
      'Sec 2(20) & Sec 9: Company & Body Corporate',
      'Sec 4 & 5: MOA & AOA',
      'Sec 135: Corporate Social Responsibility',
      'Sec 166: Duties of Directors',
      'Sec 241-242: Oppression & Mismanagement',
    ],
  ),
  Subject(
    title: 'Administrative Law',
    code: 'LC 0704',
    semester: 'Semester 7',
    subtitle: 'Delegated Legislation & Natural Justice',
    icon: Icons.admin_panel_settings,
    color: Color(0xFF7E57C2),
    progress: 0.0,
    objectives:
        'Study administrative discretion, delegated legislation controls, principles of natural justice, and judicial review.',
    modules: [
      Module(
        title: 'Module 01: Evolution & Rule of Law',
        content:
            'Dicey Rule of Law, Separation of Powers, Classification of Administrative Actions.',
      ),
      Module(
        title: 'Module 02: Delegated Legislation',
        content:
            'Reasons for growth, Excessive Delegation, Parliamentary, Procedural & Judicial Control.',
      ),
      Module(
        title: 'Module 03: Principles of Natural Justice',
        content:
            'Nemo judex in causa sua (Rule against Bias), Audi alteram partem (Fair Hearing), Reasoned Decisions, Post-decisional hearing.',
      ),
      Module(
        title: 'Module 04: Tribunals, Ombudsman & Liability',
        content:
            'Administrative Tribunals (Art 323A/323B), Lokpal & Lokayuktas, Tortious & Contractual liability of State (Art 299, 300).',
      ),
    ],
    recommendedReadings: [
      'I.P. Massey',
      'C.K. Takwani',
      'M.P. Jain & S.N. Jain',
      'Wade & Forsyth',
    ],
    keySections: [
      'Art 299: Government Contracts',
      'Art 300: Suits against State',
      'Art 311: Civil Servants Safeguards',
      'Art 323A & 323B: Administrative Tribunals',
    ],
  ),
  Subject(
    title: 'Public International Law',
    code: 'LP 0705',
    semester: 'Semester 7',
    subtitle: 'Treaties, Recognition & UN Charter',
    icon: Icons.public,
    color: Color(0xFF29B6F6),
    progress: 0.0,
    objectives:
        'Examine sources of international law, statehood, recognition, treaties, diplomatic immunity, and peaceful dispute settlement.',
    modules: [
      Module(
        title: 'Module 01: Nature & Sources',
        content:
            'Art 38(1) ICJ Statute, Custom, Treaties, Jus Cogens, Relationship with Municipal Law (Monism vs Dualism).',
      ),
      Module(
        title: 'Module 02: State Recognition & Succession',
        content:
            'Montevideo criteria, De facto vs De jure recognition, Constitutive vs Declaratory theories, State responsibility.',
      ),
      Module(
        title: 'Module 03: Law of the Sea, Extradition & Asylum',
        content:
            'UNCLOS zones (Territorial Sea, EEZ, High Seas), Extradition principles, Diplomatic & Territorial Asylum.',
      ),
      Module(
        title: 'Module 04: UN Organs & ICJ',
        content:
            'Security Council, General Assembly, ICJ contentious and advisory jurisdiction, Use of force (Art 2(4) & Art 51).',
      ),
    ],
    recommendedReadings: [
      'Malcolm Shaw',
      'S.K. Kapoor',
      'J.G. Starke',
      'Ian Brownlie',
    ],
    keySections: [
      'ICJ Statute Art 38(1): Sources of International Law',
      'UN Charter Art 2(4) & Art 51: Use of Force & Self-Defence',
      'Vienna Convention on Law of Treaties 1969',
      'UNCLOS 1982: Maritime Zones',
    ],
  ),
];

/// Static syllabus catalog for Semester 8 subjects.
const List<Subject> semester8Subjects = [
  Subject(
    title: 'Labour and Industrial Law',
    code: 'LC 0801',
    semester: 'Semester 8',
    subtitle: 'Code of Wages & Industrial Relations',
    icon: Icons.engineering,
    color: Color(0xFFE57373),
    progress: 0.3,
    objectives:
        'To protect labour rights, regulate labour relations, and understand the rights/obligations of workers, unions, and employers.',
    modules: [
      Module(
        title: 'Module 01: Constitutional Provisions on Labour Legislations',
        content:
            'Labour legislations and Fundamental Rights, Directive Principles of State Policy, and distribution of legislative powers.',
      ),
      Module(
        title: 'Module 02: Settlement of Industrial Disputes',
        content: 'Mechanisms for conflict resolution in industrial settings.',
      ),
      Module(
        title:
            'Module 03: The Industrial Disputes Act, 1947 & Unfair Labour Practices',
        content:
            'The Industrial Disputes Act, 1947: Objectives, Definitions (Industry, Industrial Disputes), Settlement Authorities/Procedures, Strikes, Lock-outs, Lay-off, Retrenchment, Recovery of Dues.\n\nUnfair Labour Practices: Under the Maharashtra Recognition of Trade Unions and Prevention of Unfair Labour Practices Act 1971.\n\nThe Industrial Employment (Standing Orders) Act, 1946: Model Standing Orders (Misconducts), Disciplinary Proceedings (Inquiry, Charge-sheet, Punishment).',
      ),
      Module(
        title: 'Module 04: The Factories Act, 1948',
        content:
            'Objectives, Definitions, Health, Safety, Welfare Measures, Working Hours (Adults), Employment of Young Persons/Women, Leaves.',
      ),
      Module(
        title: "Module 05: The Employees' Compensation Act, 1923",
        content:
            "Objects, Definitions, Employer's Liability, Compensation Amount, Doctrines of Notional Extension and Added Peril.",
      ),
      Module(
        title:
            'Module 06: The Contract Labour (Regulation and Abolition) Act, 1970',
        content:
            'Registration of establishments, Licensing of Contractors, Welfare/Health of labour, Penalties.',
      ),
      Module(
        title: 'Module 07: Laws Relating to Wages',
        content:
            'The Minimum Wages Act, 1948: Definition of Wages, Fixation/Revision of Minimum Wages, Wage Theories.\n\nThe Payment of Wages Act, 1936: Payment, Deductions, Authorities.',
      ),
    ],
    recommendedReadings: [
      'Avtar Singh',
      'G.M. Kothari',
      'H.L. Kumar',
      'P.L. Malik',
      'S.D. Puri',
      'S.N. Mishra',
      'V.G. Goswami',
    ],
    keySections: [
      'ID Act Sec 2(j): Definition of Industry',
      'ID Act Sec 2(oo) & 25F: Retrenchment & Conditions Precedent',
      'ID Act Sec 22-24: Strikes and Lock-outs',
      'EC Act Sec 3: Employer Liability & Notional Extension',
      'Factories Act Sec 2(k) & 2(m): Manufacturing Process & Factory',
    ],
  ),
  Subject(
    title: 'Jurisprudence',
    code: 'LC 0802',
    semester: 'Semester 8',
    subtitle: 'Legal Theory & Philosophy',
    icon: Icons.gavel,
    color: Color(0xFFBA68C8),
    progress: 0.1,
    objectives:
        'To develop an analytical approach to the nature of law, legal systems, and basic legal concepts like Rights, Property, and Liability.',
    modules: [
      Module(
        title: 'Module 01: Introduction to Jurisprudence',
        content:
            'Meaning, Nature, Utility; Classification of Law; Relationship between Law and Morality.',
      ),
      Module(
        title: 'Module 02: Sources of Law',
        content:
            'Legislation: Kinds, merits/demerits.\nPrecedent: Theories, Stare Decisis, Art 141, ratio decidendi, obiter dicta, prospective overruling.\nCustom: Essentials, kinds, Volkgeist.\nJuristic Writings: Significance.',
      ),
      Module(
        title: 'Module 03: Natural Law Theories',
        content:
            'Classical: Plato, Aristotle, St. Augustine, Aquinas.\nSocial Contract: Grotius, Hobbes, Locke, Rousseau.\nRevival: Lon Fuller, H.L.A. Hart on Natural Law, John Finnis.',
      ),
      Module(
        title: 'Module 04: Legal Positivism',
        content:
            "Bentham and John Austin; Hart's concept of law; Kelsen's Theory.",
      ),
      Module(
        title: 'Module 05: Sociological, Realist and Historical Schools',
        content:
            'Sociological: Roscoe Pound.\nRealist: American (Holmes, Llewellyn, Frank) and Scandinavian (Hagerstrom, Ross, Olivercrona).\nHistorical: Savigny, Maine; Comparison with Analytical School.',
      ),
      Module(
        title: 'Module 06: Critical Legal Studies',
        content:
            'Feminist Jurisprudence: Liberal, Radical, Postmodern.\nCritical Race Theory: Critique of Liberalism/Civil Rights Scholarship, Reconstruction Jurisprudence.',
      ),
      Module(
        title: 'Module 07: Rights and Duties',
        content:
            'Definitions, Characteristics, Kinds, Theories, Hohfeldian Classification.',
      ),
      Module(
        title: 'Module 08: Concept of Property and Obligations',
        content:
            'Property: Meaning, Kinds, Theories, Acquisition.\nObligations: Definition, Solitary, Sources.',
      ),
      Module(
        title: 'Module 09: Concepts of Ownership and Possession',
        content:
            'Ownership: Characteristics, Subject-matter, Kinds, Modes of acquisition.\nPossession: Meaning, Kinds, Acquisition, Remedies.\nComparison of Ownership and Possession.',
      ),
      Module(
        title: 'Module 10: Concept of Person',
        content:
            'Natural vs Legal, Status of animals/dead/unborn, Kinds of Legal Persons, Theories of Legal Personality.',
      ),
      Module(
        title: 'Module 11: Concept of Title',
        content:
            'Definition, Classification, Agreements (Importance, Kinds, Validity).',
      ),
      Module(
        title: 'Module 12: Concept of Liability',
        content:
            'Civil vs Penal, Conditions, Measures of Liability, Strict/Absolute Liability, Vicarious Liability, Corporations.',
      ),
    ],
    recommendedReadings: [
      'Bodenheimer',
      'Salmond (Fitzgerald)',
      'W. Friedman',
      'H.L.A. Hart',
      'Roscoe Pound',
      'V.D. Mahajan',
    ],
    keySections: [
      "Austin's Command Theory (Sovereign, Command, Sanction)",
      "Kelsen's Pure Theory & Grundnorm",
      "Hart's Primary & Secondary Rules (Rule of Recognition)",
      "Pound's Social Engineering & Jural Postulates",
      'Hohfeldian Jural Correlatives & Opposites',
    ],
  ),
  Subject(
    title: 'Law of Evidence',
    code: 'LC 0803',
    semester: 'Semester 8',
    subtitle: 'Indian Evidence Act, 1872',
    icon: Icons.visibility,
    color: Color(0xFF64B5F6),
    progress: 0.5,
    objectives:
        'Principles of evidence law, application in proceedings, and IT Act provisions.',
    modules: [
      Module(
        title: 'Module 01: Introduction (Sections 1-5)',
        content:
            'Importance, Civil/Criminal role, Interpretation clause, Presumptions (May/Shall/Conclusive), IT Act definitions, Relevancy vs Admissibility.',
      ),
      Module(
        title: 'Module 02: Relevancy of Facts I',
        content:
            'Relevant Facts (Sec 6-16), Admissions (Sec 17-23, 31), Confessions (Sec 24-30).',
      ),
      Module(
        title: 'Module 03: Relevancy of Facts II',
        content:
            'Persons who cannot be found (Sec 32-33), Special Circumstances (Sec 34-39), Judgments (Sec 40-44).',
      ),
      Module(
        title: 'Module 04: Relevancy of Facts III',
        content:
            'Opinions (Sec 45-51), Character (Sec 52-55), Facts needing no proof (Sec 56-58).',
      ),
      Module(
        title: 'Module 05: Oral and Documentary Evidence I',
        content: 'Oral (Sec 59-60), Documentary (Sec 61-78).',
      ),
      Module(
        title: 'Module 06/07: Oral and Documentary Evidence II',
        content:
            'Presumptions as to Documents/Electronic Records (Sec 79-90A).\nExclusion of Oral by Documentary Evidence (Sec 91-100).',
      ),
      Module(
        title: 'Module 07 (continued): Burden of Proof',
        content:
            'Burden of Proof (Sec 101-111), Presumptions (Sec 111A-114A), Estoppel (Sec 115-117).',
      ),
      Module(
        title: 'Module 08: Witnesses and Examinations',
        content:
            'Witnesses (Sec 118-134), Examinations (Sec 135-166), Improper Admission/Rejection (Sec 167).',
      ),
    ],
    recommendedReadings: [
      'V.P. Sarathi',
      'M. Monir',
      'Avtar Singh',
      'Ratanlal and Dhirajlal',
      'Sarkar',
      'Batuklal',
    ],
    keySections: [
      'Sec 6: Res Gestae',
      'Sec 24-27: Confessions & Discovery Statement',
      'Sec 32(1): Dying Declaration',
      'Sec 65B: Admissibility of Electronic Records',
      'Sec 101-106: Burden of Proof',
      'Sec 115: Doctrine of Estoppel',
    ],
  ),
  Subject(
    title: 'ADR',
    code: 'LP 0804',
    semester: 'Semester 8',
    subtitle: 'Mediation & Arbitration',
    icon: Icons.handshake,
    color: Color(0xFF81C784),
    progress: 0.0,
    objectives:
        'Acquaint students with ADR modes (Arbitration, Conciliation, etc.), procedures, and practical applications. Marking: Written Exam (80 Marks) + Written Submissions/Viva (20 Marks).',
    modules: [
      Module(
        title: 'Module 01: ADR Mechanisms',
        content:
            'Definitions/History; Legal Services Authority Act 1987 (Structure/Functions); Forms (Negotiation, Mediation, Conciliation, Arbitration, Lok Adalat).',
      ),
      Module(
        title: 'Module 02: Negotiation and Mediation',
        content:
            'Negotiation: Theories, Types, Process, International negotiation.\nMediation: Theories, Role, Good offices.',
      ),
      Module(
        title: 'Module 03: Conciliation',
        content:
            'Under Arb & Conciliation Act 1996; Role of Conciliator, Techniques, Termination.',
      ),
      Module(
        title: 'Module 04: Arbitration',
        content:
            'History, Types (Domestic, International, Institutional), Advantages/Disadvantages.',
      ),
      Module(
        title: 'Module 05: Arbitration Agreement',
        content:
            'Essentials, Validity, Severability, Binding on third parties, Court referral.',
      ),
      Module(
        title: 'Module 06: Arbitral Tribunal',
        content:
            'Constitution, Disclosures/Disqualification, Jurisdiction, Interim measures (Tribunal vs Court).',
      ),
      Module(
        title: 'Module 07: Arbitration Proceedings and Award',
        content:
            'Procedure, Evidence, Confidentiality, Fast track; Awards (Types, Finality, Correction); Setting aside awards, Enforcement.',
      ),
      Module(
        title: 'Module 08: International Perspectives and Foreign Awards',
        content:
            'UNCITRAL Model Law, Geneva Protocol 1923, New York Convention 1958, Enforcement of Foreign Awards.',
      ),
    ],
    recommendedReadings: [
      'Justice R.P. Sethi',
      'Madhusudan Saharay',
      'Avtar Singh',
      'Ashwini Kumar Bansal',
    ],
    keySections: [
      'Sec 7 & 8: Arbitration Agreement & Court Referral',
      'Sec 9 & 17: Interim Measures',
      'Sec 11: Appointment of Arbitrators',
      'Sec 16: Kompetenz-Kompetenz Principle',
      'Sec 34: Setting Aside Arbitral Award',
      'Sec 48: Enforcement of Foreign Awards',
    ],
  ),
  Subject(
    title: 'Civil Minor Acts',
    code: 'LO 0808',
    semester: 'Semester 8',
    subtitle: 'Specific Relief & Limitation Act',
    icon: Icons.account_balance,
    color: Color(0xFFFFB74D),
    progress: 0.2,
    objectives: 'Understanding of various minor civil legislations.',
    modules: [
      Module(
        title: 'Mod 1: The Interest Act, 1978',
        content: 'Power to allow interest, Sec 34 CPC, Arbitrators.',
      ),
      Module(
        title: 'Mod 2: Maharashtra Civil Courts Act, 1869',
        content: 'District Courts, Civil Judges (Jurisdiction/Transfer).',
      ),
      Module(
        title: 'Mod 3: Suits Valuation Act, 1887',
        content: 'Valuation of Land/Suits, Objections.',
      ),
      Module(
        title: 'Mod 4: Maharashtra Court Fees Act, 1959',
        content: 'Computation, Ad-valorem/Fixed fees, Refund, Exemptions.',
      ),
      Module(
        title: 'Mod 5: Registration Act, 1908',
        content:
            'Compulsory/Optional documents, Procedure, Effect of non-registration.',
      ),
      Module(
        title: 'Mod 6: Maharashtra Stamp Act, 1958',
        content:
            'Liability, Adjudication, Penalties for not duly stamped instruments.',
      ),
      Module(
        title: 'Mod 7: Negotiable Instruments Act, 1881',
        content:
            'Types, Negotiation, Presentment, Dishonour (Criminal liability), Crossed cheques.',
      ),
    ],
    recommendedReadings: [
      'Bhashyam & Adiga (NI Act)',
      'Mulla (Registration Act)',
      'A.K. Gupte (Maharashtra Acts)',
    ],
    keySections: [
      'Registration Act Sec 17 & 49: Compulsory Registration & Effect',
      'NI Act Sec 4, 5, 6: Promissory Note, Bill of Exchange, Cheque',
      'NI Act Sec 138: Dishonour of Cheque',
      'NI Act Sec 139 & 143A: Presumption & Interim Compensation',
      'CPC Sec 34 & Interest Act Sec 3: Award of Interest',
    ],
  ),
];

const List<Subject> semester9Subjects = [
  Subject(
    title: 'Criminal Procedure Code',
    code: 'LC 0901',
    semester: 'Semester 9',
    subtitle: 'Investigation, Bail & Trial (CrPC/BNSS)',
    icon: Icons.policy,
    color: Color(0xFFEF5350),
    progress: 0.0,
    objectives:
        'Master criminal procedure from FIR and investigation to arrest, bail, charge framing, trial, and appeals.',
    modules: [
      Module(
        title: 'Module 01: Courts, Arrest & Rights of Arrested Person',
        content:
            'Hierarchy of Criminal Courts, Cognizable vs Non-cognizable offences, Arrest without warrant (Sec 41), Arnesh Kumar guidelines, Sec 50/57.',
      ),
      Module(
        title: 'Module 02: FIR, Investigation & Charge Sheet',
        content:
            'FIR (Sec 154), Zero FIR, Investigation procedure, Statements under Sec 161 & 164, Default Bail (Sec 167(2)), Final Report (Sec 173).',
      ),
      Module(
        title: 'Module 03: Bail & Anticipatory Bail',
        content:
            'Bailable vs Non-bailable offences (Sec 436-437), Anticipatory Bail (Sec 438), Cancellation of Bail (Sec 439).',
      ),
      Module(
        title: 'Module 04: Trial, Appeals & Inherent Powers',
        content:
            'Warrant vs Summons Trial, Plea Bargaining, Compounding of offences (Sec 320), Inherent Powers of High Court (Sec 482).',
      ),
    ],
    recommendedReadings: ['R.V. Kelkar', 'Ratanlal & Dhirajlal', 'S.N. Misra'],
    keySections: [
      'Sec 41 & 41A: Arrest & Notice of Appearance',
      'Sec 154: First Information Report',
      'Sec 164: Recording of Confessions',
      'Sec 167(2): Default / Statutory Bail',
      'Sec 438 & 482: Anticipatory Bail & HC Inherent Powers',
    ],
  ),
  Subject(
    title: 'Civil Procedure Code & Limitation',
    code: 'LC 0902',
    semester: 'Semester 9',
    subtitle: 'Jurisdiction, Pleadings & Execution',
    icon: Icons.balance,
    color: Color(0xFFAB47BC),
    progress: 0.0,
    objectives:
        'Understand civil suit lifecycle, jurisdiction, res judicata, pleadings, injunctions, execution, and limitation rules.',
    modules: [
      Module(
        title: 'Module 01: Jurisdiction, Res Sub Judice & Res Judicata',
        content:
            'Suits of Civil Nature (Sec 9), Stay of Suit (Sec 10), Res Judicata (Sec 11), Place of Suing (Sec 15-20).',
      ),
      Module(
        title: 'Module 02: Pleadings, Summons & Interim Orders',
        content:
            'Plaint (O.7), Written Statement & Set-off (O.8), Temporary Injunctions (O.39 R.1-2), Summary Suits (O.37).',
      ),
      Module(
        title: 'Module 03: Execution, Appeal, Review & Revision',
        content:
            'Execution modes (Sec 51, O.21), First & Second Appeals (Sec 96, 100), Reference, Review (Sec 114), Revision (Sec 115).',
      ),
      Module(
        title: 'Module 04: The Limitation Act, 1963',
        content:
            'Bar of Limitation (Sec 3), Condonation of Delay (Sec 5), Legal Disability (Sec 6), Acknowledgment (Sec 18).',
      ),
    ],
    recommendedReadings: [
      'C.K. Takwani',
      'Mulla on CPC',
      'J.D. Jain (Limitation Act)',
    ],
    keySections: [
      'CPC Sec 9, 10, 11: Civil Nature, Res Sub Judice & Res Judicata',
      'CPC Sec 151: Inherent Powers of Civil Court',
      'Order 39 Rules 1-2: Temporary Injunctions',
      'Limitation Act Sec 3 & 5: Bar & Sufficient Cause',
    ],
  ),
  Subject(
    title: 'Intellectual Property Law',
    code: 'LO 0904',
    semester: 'Semester 9',
    subtitle: 'Patents, Copyright & Trademarks',
    icon: Icons.lightbulb_outline,
    color: Color(0xFFFFA726),
    progress: 0.0,
    objectives:
        'Explore protection and enforcement of patents, trademarks, copyrights, designs, and geographical indications.',
    modules: [
      Module(
        title: 'Module 01: Copyright Act, 1957',
        content:
            'Subject matter, Ownership, Term, Moral Rights (Sec 57), Fair Dealing (Sec 52), Infringement & Remedies.',
      ),
      Module(
        title: 'Module 02: Trade Marks Act, 1999',
        content:
            'Absolute & Relative Grounds of Refusal (Sec 9, 11), Passing Off vs Infringement, Well-known Marks.',
      ),
      Module(
        title: 'Module 03: Patents Act, 1970',
        content:
            'Patentability criteria, Non-patentable inventions (Sec 3(d)), Compulsory Licensing (Sec 84), Revocation.',
      ),
    ],
    recommendedReadings: ['V.K. Ahuja', 'P. Narayanan', 'Elizabeth Verkey'],
    keySections: [
      'Copyright Act Sec 52 & 57: Fair Dealing & Moral Rights',
      'Patents Act Sec 3(d) & 84: Evergreening Bar & Compulsory Licence',
      'Trade Marks Act Sec 27 & 29: Passing Off & Infringement',
    ],
  ),
];

const List<Subject> semester10Subjects = [
  Subject(
    title: 'Environmental Law',
    code: 'LC 1002',
    semester: 'Semester 10',
    subtitle: 'EP Act, NGT & Sustainable Development',
    icon: Icons.eco,
    color: Color(0xFF66BB6A),
    progress: 0.0,
    objectives:
        'Study constitutional environmental mandates, pollution control statutes, NGT jurisdiction, and environmental doctrines.',
    modules: [
      Module(
        title: 'Module 01: Constitutional Mandate & Doctrines',
        content:
            'Art 21, Art 48A, Art 51A(g), Polluter Pays, Precautionary Principle, Public Trust Doctrine, Intergenerational Equity.',
      ),
      Module(
        title: 'Module 02: Water, Air & Environment Protection Acts',
        content:
            'Water Act 1974, Air Act 1981, Environment (Protection) Act 1986, EIA Notifications.',
      ),
      Module(
        title: 'Module 03: Wildlife, Forests & NGT Act, 2010',
        content:
            'Wildlife Protection Act 1972, Forest Conservation Act 1980, National Green Tribunal powers and appeals.',
      ),
    ],
    recommendedReadings: [
      'Shyam Divan & Armin Rosencranz',
      'P. Leelakrishnan',
      'S.C. Shastri',
    ],
    keySections: [
      'Art 21, 48A, 51A(g): Right to Clean Environment',
      'EP Act 1986 Sec 3 & 5: Central Govt Powers',
      'NGT Act 2010 Sec 14 & 20: Jurisdiction & Principles',
    ],
  ),
  Subject(
    title: 'Cyber & IT Law',
    code: 'LO 1003',
    semester: 'Semester 10',
    subtitle: 'Information Technology Act & Data Privacy',
    icon: Icons.security,
    color: Color(0xFF26C6DA),
    progress: 0.0,
    objectives:
        'Analyze electronic signatures, e-commerce, intermediary liability, cyber offences, and digital data protection.',
    modules: [
      Module(
        title: 'Module 01: E-Governance & Digital Signatures',
        content:
            'Legal recognition of electronic records (Sec 4-5), Digital vs Electronic signatures, Certifying Authorities.',
      ),
      Module(
        title: 'Module 02: Cyber Offences & Intermediary Liability',
        content:
            'Sec 43, 66, 66C, 66D, 66E, 67, Intermediary Safe Harbour (Sec 79), Shreya Singhal ruling on Sec 66A.',
      ),
      Module(
        title: 'Module 03: Data Protection & Privacy',
        content:
            'Right to Privacy (Puttaswamy), Digital Personal Data Protection Act principles, Consent & Data Fiduciary duties.',
      ),
    ],
    recommendedReadings: ['Apar Gupta', 'Vakul Sharma', 'Pavan Duggal'],
    keySections: [
      'IT Act Sec 43 & 66: Computer Related Offences',
      'IT Act Sec 66A (Struck Down) & Sec 79 (Safe Harbour)',
      'DPDP Act: Consent & Data Principal Rights',
    ],
  ),
  Subject(
    title: 'Taxation Law',
    code: 'LC 1001',
    semester: 'Semester 10',
    subtitle: 'Income Tax Act & GST Framework',
    icon: Icons.receipt_long,
    color: Color(0xFF8D6E63),
    progress: 0.0,
    objectives:
        'Understand direct tax principles under the Income Tax Act, 1961 and indirect tax architecture under GST.',
    modules: [
      Module(
        title: 'Module 01: Basic Concepts & Residential Status',
        content:
            'Previous year vs Assessment year, Residential status (Sec 6), Agricultural income, Heads of income.',
      ),
      Module(
        title: 'Module 02: Computation & Deductions',
        content:
            'Salaries, House Property, PGBP, Capital Gains, Income from Other Sources, Deductions under Chapter VI-A.',
      ),
      Module(
        title: 'Module 03: GST & Tax Authorities',
        content:
            'CGST, SGST, IGST, Input Tax Credit, Assessment, Appeals and Penalties.',
      ),
    ],
    recommendedReadings: ['Vinod K. Singhania', 'Girish Ahuja', 'Kailash Rai'],
    keySections: [
      'Income Tax Act Sec 2(31): Person',
      'Sec 6: Residential Status',
      'Sec 14: Five Heads of Income',
      'Art 246A & 279A: GST Legislative Power & Council',
    ],
  ),
];

const Map<String, List<Subject>> subjectsBySemester = {
  'Semester 7': semester7Subjects,
  'Semester 8': semester8Subjects,
  'Semester 9': semester9Subjects,
  'Semester 10': semester10Subjects,
};

final List<Subject> allSubjects = [
  ...semester7Subjects,
  ...semester8Subjects,
  ...semester9Subjects,
  ...semester10Subjects,
];
