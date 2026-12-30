import 'package:padhai/models/flashcard.dart';
import 'package:padhai/models/landmark_case.dart';
import 'package:padhai/models/legal_term.dart';
import 'package:padhai/models/quiz_question.dart';
import 'package:padhai/models/study_note.dart';

/// Built-in landmark Indian and international cases for law exam preparation.
const List<LandmarkCase> landmarkCases = [
  LandmarkCase(
    id: 'case_bwssb',
    title: 'Bangalore Water Supply & Sewerage Board v. A. Rajappa',
    citation: 'AIR 1978 SC 548',
    year: 1978,
    subjectCode: 'LC 0801',
    topic: 'Definition of Industry (Triple Test)',
    facts:
        'Employees of the statutory Board challenged penalties and raised an industrial dispute; the Board claimed it was not an "industry" under Sec 2(j) of the ID Act.',
    held:
        'Laid down the Triple Test: systematic activity, cooperation between employer and employee, and production/distribution of goods or services calculated to satisfy human wants brings an enterprise within "industry", regardless of profit motive.',
  ),
  LandmarkCase(
    id: 'case_rangaswami',
    title: 'T.K. Rangarajan v. Government of Tamil Nadu',
    citation: 'AIR 2003 SC 3032',
    year: 2003,
    subjectCode: 'LC 0801',
    topic: 'Right to Strike',
    facts:
        'Government employees went on an indefinite strike and were dismissed en masse; they challenged the dismissal claiming a fundamental right to strike.',
    held:
        'Government employees have no fundamental, legal, or moral right to go on strike. Strikes disrupt public administration and cause hardship to society.',
  ),
  LandmarkCase(
    id: 'case_saurashtra_salt',
    title: 'Saurashtra Salt Manufacturing Co. v. Bai Valu Raja',
    citation: 'AIR 1958 SC 881',
    year: 1958,
    subjectCode: 'LC 0801',
    topic: 'Doctrine of Notional Extension',
    facts:
        'A workman drowned while crossing a creek in a public ferry on his way home after work; his dependents claimed compensation under the Employees Compensation Act.',
    held:
        'Explained the doctrine of notional extension: employment may extend to the means of access/egress if the employer provided or controlled it, but crossing a public creek in a public boat was outside employment.',
  ),
  LandmarkCase(
    id: 'case_kesavananda',
    title: 'Kesavananda Bharati v. State of Kerala',
    citation: 'AIR 1973 SC 1461',
    year: 1973,
    subjectCode: 'LC 0701',
    topic: 'Basic Structure Doctrine',
    facts:
        'Challenged the validity of the 24th, 25th, and 29th Constitutional Amendments restricting fundamental rights to property.',
    held:
        'A 13-judge bench held that Parliament can amend any part of the Constitution under Art 368, provided it does not alter or destroy its "Basic Structure".',
  ),
  LandmarkCase(
    id: 'case_bommai',
    title: 'S.R. Bommai v. Union of India',
    citation: 'AIR 1994 SC 1918',
    year: 1994,
    subjectCode: 'LC 0701',
    topic: 'Federalism & Art 356 President Rule',
    facts:
        'Several State Governments were dismissed under Art 356; petitioners challenged the presidential proclamations as politically motivated.',
    held:
        'Federalism and secularism are part of the Basic Structure. Proclamations under Art 356 are subject to judicial review and legislative floor test is the proper test of majority.',
  ),
  LandmarkCase(
    id: 'case_salomon',
    title: 'Salomon v. A. Salomon & Co. Ltd.',
    citation: '[1897] AC 22',
    year: 1897,
    subjectCode: 'LC 0703',
    topic: 'Separate Legal Personality',
    facts:
        'Mr. Salomon incorporated his boot business with his family as nominal shareholders and held secured debentures; upon liquidation, unsecured creditors claimed the company was his agent.',
    held:
        'Upon incorporation, a company becomes a distinct legal person separate from its subscribers and shareholders, even in a "one-man" company.',
  ),
  LandmarkCase(
    id: 'case_kraipak',
    title: 'A.K. Kraipak v. Union of India',
    citation: 'AIR 1970 SC 150',
    year: 1970,
    subjectCode: 'LC 0704',
    topic: 'Rule Against Bias (Natural Justice)',
    facts:
        'An acting Chief Conservator of Forests sat on the selection board that selected candidates including himself for the Indian Forest Service.',
    held:
        'Distinction between quasi-judicial and administrative functions has thinned; principles of natural justice apply to administrative inquiries too. A person cannot be a judge in his own cause.',
  ),
  LandmarkCase(
    id: 'case_pakala',
    title: 'Pakala Narayana Swami v. Emperor',
    citation: 'AIR 1939 PC 47',
    year: 1939,
    subjectCode: 'LC 0803',
    topic: 'Dying Declaration & Confession',
    facts:
        'The deceased told his wife he was going to Berhampur to collect debt from the accused; his mutilated body was later found in a trunk.',
    held:
        'The statement fell under Sec 32(1) as "circumstances of the transaction which resulted in his death". Also defined "confession" as an unequivocal admission of the offence or substantially all facts constituting it.',
  ),
  LandmarkCase(
    id: 'case_pulukuri',
    title: 'Pulukuri Kottaya v. Emperor',
    citation: 'AIR 1947 PC 67',
    year: 1947,
    subjectCode: 'LC 0803',
    topic: 'Discovery Statement (Sec 27)',
    facts:
        'The accused made a statement while in police custody leading to the recovery of a spear; the prosecution sought to admit the entire statement.',
    held:
        'Under Sec 27, only that portion of information given by an accused in custody which relates distinctly to the fact thereby discovered is admissible, not past criminal admissions.',
  ),
  LandmarkCase(
    id: 'case_anvar_arjun',
    title: 'Arjun Panditrao Khotkar v. Kailash Kushanrao Gorantyal',
    citation: '(2020) 7 SCC 1',
    year: 2020,
    subjectCode: 'LC 0803',
    topic: 'Electronic Evidence (Sec 65B)',
    facts:
        'Election petition challenged nomination papers using video footage without a Sec 65B(4) certificate.',
    held:
        'A certificate under Sec 65B(4) is mandatory for admissibility of secondary electronic evidence, unless the original electronic device itself is produced as primary evidence.',
  ),
  LandmarkCase(
    id: 'case_balco',
    title: 'Bharat Aluminium Co. (BALCO) v. Kaiser Aluminium',
    citation: '(2012) 9 SCC 552',
    year: 2012,
    subjectCode: 'LP 0804',
    topic: 'Part I Applicability & Seat of Arbitration',
    facts:
        'Question arose whether Indian courts could exercise Part I jurisdiction (e.g., Sec 9 or Sec 34) in foreign-seated international commercial arbitrations.',
    held:
        'Overruled Bhatia International prospectively: Part I of the Arbitration & Conciliation Act, 1996 applies only to arbitrations seated in India.',
  ),
  LandmarkCase(
    id: 'case_perkins',
    title: 'Perkins Eastman Architects DPC v. HSCC (India) Ltd.',
    citation: '(2020) 20 SCC 760',
    year: 2020,
    subjectCode: 'LP 0804',
    topic: 'Unilateral Appointment of Arbitrator',
    facts:
        'An arbitration clause empowered the Managing Director of one party to appoint a sole arbitrator unilaterally.',
    held:
        'A person having an interest in the dispute or its outcome is ineligible to unilaterally appoint a sole arbitrator (Sec 12(5) & Seventh Schedule).',
  ),
  LandmarkCase(
    id: 'case_modi_cements',
    title: 'Modi Cements Ltd. v. Kuchil Kumar Nandi',
    citation: '(1998) 3 SCC 249',
    year: 1998,
    subjectCode: 'LO 0808',
    topic: 'Stop Payment & Sec 138 NI Act',
    facts:
        'Drawer issued a "stop payment" instruction to the bank before presentation of a cheque and claimed Sec 138 did not apply.',
    held:
        'Once a cheque is drawn and issued, stopping payment still attracts criminal liability under Sec 138 of the Negotiable Instruments Act, 1881.',
  ),
  LandmarkCase(
    id: 'case_arnesh_kumar',
    title: 'Arnesh Kumar v. State of Bihar',
    citation: '(2014) 8 SCC 273',
    year: 2014,
    subjectCode: 'LC 0901',
    topic: 'Arrest Safeguards (Sec 41 CrPC)',
    facts:
        'Apprehension of routine arrest in Sec 498A IPC matrimonial complaints carrying up to 7 years imprisonment.',
    held:
        'Police must not arrest mechanically in offences punishable up to 7 years; must satisfy Sec 41 checklist and serve Sec 41A notice of appearance.',
  ),
  LandmarkCase(
    id: 'case_lalita_kumari',
    title: 'Lalita Kumari v. Govt. of Uttar Pradesh',
    citation: '(2014) 2 SCC 1',
    year: 2014,
    subjectCode: 'LC 0901',
    topic: 'Mandatory Registration of FIR (Sec 154)',
    facts:
        'Question whether police have discretion to conduct a preliminary inquiry before registering an FIR when information discloses a cognizable offence.',
    held:
        'Registration of FIR under Sec 154 CrPC is mandatory if information discloses commission of a cognizable offence; preliminary inquiry is permissible only in limited categories (matrimonial, commercial, medical negligence, corruption, abnormal delay).',
  ),
  LandmarkCase(
    id: 'case_mc_mehta_oleum',
    title: 'M.C. Mehta v. Union of India (Oleum Gas Leak)',
    citation: 'AIR 1987 SC 1086',
    year: 1987,
    subjectCode: 'LC 1002',
    topic: 'Rule of Absolute Liability',
    facts:
        'Oleum gas leaked from Shriram Foods and Fertilisers in Delhi causing injury and panic.',
    held:
        'Evolved Absolute Liability: an enterprise engaged in a hazardous or inherently dangerous activity owes an absolute, non-delegable duty with no Rylands v. Fletcher exceptions.',
  ),
  LandmarkCase(
    id: 'case_shreya_singhal',
    title: 'Shreya Singhal v. Union of India',
    citation: 'AIR 2015 SC 1523',
    year: 2015,
    subjectCode: 'LO 1003',
    topic: 'Free Speech Online & Sec 66A IT Act',
    facts:
        'Challenged Sec 66A of the IT Act, 2000 for vague criminalization of online speech.',
    held:
        'Struck down Sec 66A in entirety as unconstitutional under Art 19(1)(a) for vagueness and overbreadth; read down Sec 79(3)(b) to require actual court order or government notification.',
  ),
  LandmarkCase(
    id: 'case_novartis',
    title: 'Novartis AG v. Union of India',
    citation: '(2013) 6 SCC 1',
    year: 2013,
    subjectCode: 'LO 0904',
    topic: 'Evergreening & Sec 3(d) Patents Act',
    facts:
        'Novartis sought a patent for the beta-crystalline form of Imatinib Mesylate (Glivec).',
    held:
        'Rejected patent under Sec 3(d) as it failed to demonstrate enhanced therapeutic efficacy over the known substance, preventing pharmaceutical evergreening.',
  ),
];

/// Legal maxims, doctrines, and Latin phrases for quick exam revision.
const List<LegalTerm> legalTerms = [
  LegalTerm(
    term: 'Ratio Decidendi',
    meaning:
        'The reason for deciding; the binding legal principle of a judgment.',
    category: 'Jurisprudence',
    application:
        'Forms the binding precedent under Art 141 of the Constitution.',
  ),
  LegalTerm(
    term: 'Obiter Dicta',
    meaning: 'Things said by the way; incidental remarks by a judge.',
    category: 'Jurisprudence',
    application: 'Persuasive value only, not strictly binding on lower courts.',
  ),
  LegalTerm(
    term: 'Stare Decisis',
    meaning: 'To stand by things decided.',
    category: 'Jurisprudence',
    application: 'Ensures certainty and consistency in judicial decisions.',
  ),
  LegalTerm(
    term: 'Grundnorm',
    meaning: 'Basic norm from which all other legal norms derive validity.',
    category: 'Jurisprudence',
    application: "Core of Hans Kelsen's Pure Theory of Law.",
  ),
  LegalTerm(
    term: 'Audi Alteram Partem',
    meaning: 'Hear the other side.',
    category: 'Administrative Law',
    application: 'Pillar of Natural Justice requiring notice and fair hearing.',
  ),
  LegalTerm(
    term: 'Nemo Judex in Causa Sua',
    meaning: 'No person can be a judge in their own cause.',
    category: 'Administrative Law',
    application: 'Rule against pecuniary, personal, or official bias.',
  ),
  LegalTerm(
    term: 'Res Gestae',
    meaning: 'Things done; facts forming part of the same transaction.',
    category: 'Evidence Law',
    application: 'Admissible under Section 6 of the Indian Evidence Act, 1872.',
  ),
  LegalTerm(
    term: 'Falsus in Uno, Falsus in Omnibus',
    meaning: 'False in one thing, false in everything.',
    category: 'Evidence Law',
    application:
        'Not a mandatory rule in India; courts sift truth from falsehood.',
  ),
  LegalTerm(
    term: 'Estoppel',
    meaning:
        'Preclusion from asserting something contrary to prior representation.',
    category: 'Evidence Law',
    application: 'Codified in Sections 115-117 of the Evidence Act.',
  ),
  LegalTerm(
    term: 'Kompetenz-Kompetenz',
    meaning: 'Competence of a tribunal to rule on its own jurisdiction.',
    category: 'ADR',
    application:
        'Recognized under Section 16 of the Arbitration & Conciliation Act, 1996.',
  ),
  LegalTerm(
    term: 'Res Judicata',
    meaning: 'A matter already judged cannot be re-litigated.',
    category: 'Civil Procedure',
    application: 'Section 11 CPC prevents multiplicity of civil suits.',
  ),
  LegalTerm(
    term: 'Res Sub Judice',
    meaning: 'A matter currently under judicial consideration.',
    category: 'Civil Procedure',
    application:
        'Section 10 CPC stays a subsequently instituted parallel suit.',
  ),
  LegalTerm(
    term: 'Lis Pendens',
    meaning:
        'A pending lawsuit; property under litigation cannot be alienated to defeat decree.',
    category: 'Property Law',
    application: 'Section 52 of the Transfer of Property Act, 1882.',
  ),
  LegalTerm(
    term: 'Spes Successionis',
    meaning: 'A mere chance or expectation of succeeding to property.',
    category: 'Property Law',
    application:
        'Non-transferable under Section 6(a) of the Transfer of Property Act.',
  ),
  LegalTerm(
    term: 'Ubi Jus Ibi Remedium',
    meaning: 'Where there is a right, there is a remedy.',
    category: 'Constitutional / Torts',
    application: 'Basis for civil actions and writ remedies under Art 32/226.',
  ),
  LegalTerm(
    term: 'Actus Non Facit Reum Nisi Mens Sit Rea',
    meaning:
        'An act does not make a person guilty unless the mind is also guilty.',
    category: 'Criminal Law',
    application:
        'Requires both guilty act (actus reus) and guilty intent (mens rea).',
  ),
  LegalTerm(
    term: 'Ultra Vires',
    meaning: 'Beyond the powers.',
    category: 'Company / Admin Law',
    application:
        'Contracts outside MOA objects or delegated legislation beyond parent Act.',
  ),
  LegalTerm(
    term: 'Pith and Substance',
    meaning: 'True nature and character of a legislation.',
    category: 'Constitutional Law',
    application: 'Resolves overlapping entries between Union and State Lists.',
  ),
  LegalTerm(
    term: 'Pacta Sunt Servanda',
    meaning: 'Agreements must be kept in good faith.',
    category: 'International Law',
    application:
        'Article 26 of the Vienna Convention on the Law of Treaties, 1969.',
  ),
  LegalTerm(
    term: 'Jus Cogens',
    meaning:
        'Peremptory norms of general international law from which no derogation is permitted.',
    category: 'International Law',
    application: 'Prohibition of genocide, slavery, torture, and aggression.',
  ),
  LegalTerm(
    term: 'Polluter Pays Principle',
    meaning:
        'Polluting entities must bear the cost of remediation and victim compensation.',
    category: 'Environmental Law',
    application:
        'Applied by SC in Vellore Citizens Welfare Forum & NGT Act Sec 20.',
  ),
];

/// Pre-seeded revision flashcards across subjects.
const List<Flashcard> defaultFlashcards = [
  Flashcard(
    subjectCode: 'LC 0801',
    front:
        'What is the Triple Test laid down in Bangalore Water Supply v. A. Rajappa (1978)?',
    back:
        'An undertaking is an "industry" under Sec 2(j) ID Act if there is: (1) systematic activity, (2) cooperation between employer and employees, and (3) production/distribution of goods or services for human wants (profit motive irrelevant).',
  ),
  Flashcard(
    subjectCode: 'LC 0801',
    front:
        'What are the 3 conditions precedent for valid retrenchment under Sec 25F ID Act?',
    back:
        '(1) 1 month written notice or wages in lieu of notice, (2) retrenchment compensation at 15 days average pay per completed year of service, and (3) notice served on the appropriate Government.',
  ),
  Flashcard(
    subjectCode: 'LC 0801',
    front:
        'What is the Doctrine of Notional Extension under the Employees Compensation Act, 1923?',
    back:
        'Extends the course of employment in time and space beyond the physical workplace to reasonable means of access/egress controlled or provided by the employer.',
  ),
  Flashcard(
    subjectCode: 'LC 0802',
    front:
        "What are the three components of John Austin's Analytical Positivism?",
    back:
        'Law is the (1) Command of a (2) Sovereign (habitually obeyed by bulk of society, obeys no one) backed by (3) Sanction.',
  ),
  Flashcard(
    subjectCode: 'LC 0802',
    front:
        'Distinguish between Jural Correlatives and Jural Opposites in Hohfeldian analysis.',
    back:
        'Correlatives (Right-Duty, Privilege-No-right, Power-Liability, Immunity-Disability) show vertical pairs between two persons. Opposites (Right-No-right, Privilege-Duty, Power-Disability, Immunity-Liability) show contradictory positions in one person.',
  ),
  Flashcard(
    subjectCode: 'LC 0802',
    front: "What is H.L.A. Hart's Rule of Recognition?",
    back:
        'The master secondary rule that identifies which primary rules belong to a legal system and resolves uncertainty.',
  ),
  Flashcard(
    subjectCode: 'LC 0803',
    front:
        'When is a confession made to a police officer admissible under the Indian Evidence Act?',
    back:
        'Never as a whole confession (Sec 25 & 26 bar it), EXCEPT the distinct part leading to discovery of a material fact under Section 27 while in custody (Pulukuri Kottaya).',
  ),
  Flashcard(
    subjectCode: 'LC 0803',
    front:
        'What are the 3 kinds of presumptions under Section 4 of the Evidence Act?',
    back:
        '1. May presume (discretionary, rebuttable)\n2. Shall presume (mandatory until disproved)\n3. Conclusive proof (irrebuttable once basic fact is proved).',
  ),
  Flashcard(
    subjectCode: 'LC 0803',
    front:
        'What did Arjun Panditrao Khotkar (2020) decide regarding Section 65B?',
    back:
        'Production of a Section 65B(4) certificate is mandatory for secondary electronic evidence; only waived if the original device itself is produced.',
  ),
  Flashcard(
    subjectCode: 'LP 0804',
    front: 'What is the Kompetenz-Kompetenz principle in Arbitration?',
    back:
        'Under Sec 16 of the Arbitration & Conciliation Act, 1996, an arbitral tribunal has the competence to rule on its own jurisdiction, including validity of the arbitration agreement.',
  ),
  Flashcard(
    subjectCode: 'LP 0804',
    front:
        'What is the limitation period to apply to set aside an arbitral award under Sec 34?',
    back:
        '3 months from receipt of the award, extendable by at most 30 additional days on showing sufficient cause (Sec 34(3)).',
  ),
  Flashcard(
    subjectCode: 'LO 0808',
    front:
        'What is the effect of non-registration of a compulsorily registrable document under Sec 49 Registration Act?',
    back:
        'It cannot affect any immovable property comprised therein or be received as evidence of any transaction affecting such property, except as evidence of a contract in a suit for specific performance or collateral transaction.',
  ),
  Flashcard(
    subjectCode: 'LO 0808',
    front:
        'What are the essential timelines for a Sec 138 NI Act cheque dishonour complaint?',
    back:
        'Cheque presented within 3 months -> Legal demand notice within 30 days of bank memo -> 15 days given to drawer to pay -> Complaint filed within 30 days after expiry of 15-day notice period.',
  ),
  Flashcard(
    subjectCode: 'LC 0701',
    front: 'Compare Writ Jurisdiction under Article 32 vs Article 226.',
    back:
        'Art 32 (SC) is itself a Fundamental Right and is limited to enforcement of Fundamental Rights. Art 226 (HC) is discretionary and covers both Fundamental Rights AND "any other legal right".',
  ),
  Flashcard(
    subjectCode: 'LC 0702',
    front: 'What is the Doctrine of Part Performance (Sec 53A TPA)?',
    back:
        'Protects a transferee who, under a written signed contract for consideration, takes possession (or continues in possession) and performs or is willing to perform their part, even if formal registration is incomplete (shield, not sword).',
  ),
  Flashcard(
    subjectCode: 'LC 0703',
    front: 'What is the Doctrine of Indoor Management (Turquand Rule)?',
    back:
        'Outsiders dealing with a company in good faith may presume internal procedural requirements under MOA/AOA have been duly complied with.',
  ),
  Flashcard(
    subjectCode: 'LC 0901',
    front: 'What is Default / Statutory Bail under Sec 167(2) CrPC?',
    back:
        'An indefeasible right to bail if police fail to file the charge-sheet within 90 days (offences punishable with death, life, or 10+ years) or 60 days (other offences).',
  ),
  Flashcard(
    subjectCode: 'LC 0902',
    front:
        'Distinguish between Res Sub Judice (Sec 10) and Res Judicata (Sec 11) CPC.',
    back:
        'Sec 10 stays the trial of a parallel pending suit on the same matter between the same parties. Sec 11 bars trying a subsequent suit on a matter already finally decided on merits.',
  ),
  Flashcard(
    subjectCode: 'LC 1002',
    front:
        'How does Absolute Liability (M.C. Mehta) differ from Strict Liability (Rylands v. Fletcher)?',
    back:
        'Absolute Liability applies to hazardous/inherently dangerous enterprises with NO exceptions (not even Act of God or third-party act), unlike Strict Liability.',
  ),
];

/// Built-in MCQ question bank for offline practice across subjects.
const List<QuizQuestion> practiceQuizQuestions = [
  // Labour Law (LC 0801)
  QuizQuestion(
    id: 'q_lab_1',
    subjectCode: 'LC 0801',
    question:
        'Which landmark Supreme Court judgment laid down the "Triple Test" for defining "Industry" under Section 2(j) of the Industrial Disputes Act, 1947?',
    options: [
      'T.K. Rangarajan v. Govt. of Tamil Nadu',
      'Bangalore Water Supply & Sewerage Board v. A. Rajappa',
      'Saurashtra Salt Mfg. Co. v. Bai Valu Raja',
      'Workmen of Dimakuchi Tea Estate v. Management',
    ],
    correctIndex: 1,
    explanation:
        'In Bangalore Water Supply (1978), Justice Krishna Iyer laid down the Triple Test for "industry" under Section 2(j).',
  ),
  QuizQuestion(
    id: 'q_lab_2',
    subjectCode: 'LC 0801',
    question:
        'Under Section 25F of the Industrial Disputes Act, retrenchment compensation is calculated at:',
    options: [
      '7 days average pay for every completed year',
      '15 days average pay for every completed year of continuous service',
      '30 days average pay for every completed year',
      '10 days basic pay only',
    ],
    correctIndex: 1,
    explanation:
        'Section 25F(b) requires compensation equivalent to 15 days average pay for every completed year of continuous service or part thereof in excess of 6 months.',
  ),
  QuizQuestion(
    id: 'q_lab_3',
    subjectCode: 'LC 0801',
    question:
        'Under the Factories Act, 1948, an adult worker generally cannot be required to work in a factory for more than how many hours in a week?',
    options: ['40 hours', '44 hours', '48 hours', '54 hours'],
    correctIndex: 2,
    explanation:
        'Section 51 of the Factories Act, 1948 caps weekly working hours for an adult worker at 48 hours.',
  ),
  QuizQuestion(
    id: 'q_lab_4',
    subjectCode: 'LC 0801',
    question:
        'The Doctrine of Notional Extension is associated with which legislation?',
    options: [
      'Payment of Wages Act, 1936',
      'Minimum Wages Act, 1948',
      "Employees' Compensation Act, 1923",
      'Industrial Employment (Standing Orders) Act, 1946',
    ],
    correctIndex: 2,
    explanation:
        "It expands \"arising out of and in the course of employment\" under Section 3 of the Employees' Compensation Act, 1923.",
  ),

  // Jurisprudence (LC 0802)
  QuizQuestion(
    id: 'q_jur_1',
    subjectCode: 'LC 0802',
    question:
        'Who propounded the "Pure Theory of Law" centered around the concept of Grundnorm?',
    options: ['John Austin', 'Hans Kelsen', 'H.L.A. Hart', 'Roscoe Pound'],
    correctIndex: 1,
    explanation:
        'Hans Kelsen introduced the Pure Theory of Law, structuring norms in a hierarchy topped by the Grundnorm.',
  ),
  QuizQuestion(
    id: 'q_jur_2',
    subjectCode: 'LC 0802',
    question:
        'In Hohfeldian jural analysis, what is the jural correlative of a "Power"?',
    options: ['Duty', 'No-right', 'Liability', 'Disability'],
    correctIndex: 2,
    explanation:
        'Power and Liability are jural correlatives: if A has a legal power over B, B has a corresponding liability.',
  ),
  QuizQuestion(
    id: 'q_jur_3',
    subjectCode: 'LC 0802',
    question:
        'The concept of "Volksgeist" (spirit of the people) belongs to which school of jurisprudence?',
    options: [
      'Analytical School',
      'Historical School (Savigny)',
      'Sociological School',
      'American Realist School',
    ],
    correctIndex: 1,
    explanation:
        'Friedrich Carl von Savigny of the Historical School argued that law grows organically out of the Volksgeist.',
  ),
  QuizQuestion(
    id: 'q_jur_4',
    subjectCode: 'LC 0802',
    question:
        'According to Roscoe Pound, the task of law is "Social Engineering", meaning:',
    options: [
      'Strict adherence to sovereign commands',
      'Balancing competing social, public, and individual interests',
      'Deriving law exclusively from natural morality',
      'Predicting what courts will actually do',
    ],
    correctIndex: 1,
    explanation:
        'Roscoe Pound viewed law as an instrument of social engineering to satisfy maximum human wants with minimum friction.',
  ),

  // Law of Evidence (LC 0803)
  QuizQuestion(
    id: 'q_evi_1',
    subjectCode: 'LC 0803',
    question:
        'Section 6 of the Indian Evidence Act, 1872 embodies which doctrine?',
    options: ['Estoppel', 'Res Judicata', 'Res Gestae', 'Burden of Proof'],
    correctIndex: 2,
    explanation:
        'Section 6 deals with relevancy of facts forming part of the same transaction (Doctrine of Res Gestae).',
  ),
  QuizQuestion(
    id: 'q_evi_2',
    subjectCode: 'LC 0803',
    question:
        'Which Supreme Court decision clarified that a Section 65B(4) certificate is mandatory for secondary electronic evidence?',
    options: [
      'Pulukuri Kottaya v. Emperor',
      'Arjun Panditrao Khotkar v. Kailash Kushanrao Gorantyal',
      'Pakala Narayana Swami v. Emperor',
      'State of U.P. v. Deoman Upadhyaya',
    ],
    correctIndex: 1,
    explanation:
        'Arjun Panditrao Khotkar (2020) upheld Anvar P.V., holding a Sec 65B(4) certificate mandatory for secondary electronic records.',
  ),
  QuizQuestion(
    id: 'q_evi_3',
    subjectCode: 'LC 0803',
    question:
        'Leading questions may ordinarily be asked without court permission during:',
    options: [
      'Examination-in-chief',
      'Cross-examination',
      'Re-examination',
      'All stages equally',
    ],
    correctIndex: 1,
    explanation:
        'Under Section 143 of the Indian Evidence Act, leading questions may be asked in cross-examination.',
  ),
  QuizQuestion(
    id: 'q_evi_4',
    subjectCode: 'LC 0803',
    question:
        'Under Section 112 of the Evidence Act, legitimacy of a child born during a valid marriage or within 280 days after dissolution is:',
    options: [
      'May presume',
      'Shall presume',
      'Conclusive proof (rebuttable only by non-access)',
      'Irrelevant fact',
    ],
    correctIndex: 2,
    explanation:
        'Section 112 establishes conclusive proof of legitimacy unless non-access between the spouses is proved.',
  ),

  // ADR (LP 0804)
  QuizQuestion(
    id: 'q_adr_1',
    subjectCode: 'LP 0804',
    question:
        'Under Section 8 of the Arbitration & Conciliation Act, 1996, when must a party apply to refer a dispute to arbitration?',
    options: [
      'At any time before final judgment',
      'Not later than the date of submitting the first statement on the substance of the dispute',
      'Only after issues are framed',
      'Within 30 days of execution of the contract',
    ],
    correctIndex: 1,
    explanation:
        'Section 8(1) mandates applying before or when submitting the first statement on the substance of the dispute.',
  ),
  QuizQuestion(
    id: 'q_adr_2',
    subjectCode: 'LP 0804',
    question:
        'Which case overruled Bhatia International and held that Part I of the Arbitration Act applies only to India-seated arbitrations?',
    options: [
      'BALCO v. Kaiser Aluminium',
      'Perkins Eastman v. HSCC',
      'ONGC v. Saw Pipes',
      'Afcons Infrastructure v. Cherian Varkey',
    ],
    correctIndex: 0,
    explanation:
        'BALCO (2012) held Part I is territorially restricted to arbitrations seated in India.',
  ),
  QuizQuestion(
    id: 'q_adr_3',
    subjectCode: 'LP 0804',
    question:
        'Is an award passed by a Lok Adalat under the Legal Services Authorities Act, 1987 appealable?',
    options: [
      'Yes, before the High Court',
      'Yes, before the District Judge within 30 days',
      'No, it is final and binding with no appeal',
      'Only with leave of the Supreme Court',
    ],
    correctIndex: 2,
    explanation:
        'Under Section 21(2) of the Legal Services Authorities Act, 1987, a Lok Adalat award is final and binding and no appeal lies against it.',
  ),

  // Civil Minor Acts (LO 0808)
  QuizQuestion(
    id: 'q_cma_1',
    subjectCode: 'LO 0808',
    question:
        'Under Section 138 of the Negotiable Instruments Act, 1881, within how many days of receiving bank dishonour memo must the payee send a demand notice?',
    options: ['15 days', '30 days', '45 days', '60 days'],
    correctIndex: 1,
    explanation:
        'Proviso (b) to Section 138 requires sending written notice within 30 days of receiving information of dishonour from the bank.',
  ),
  QuizQuestion(
    id: 'q_cma_2',
    subjectCode: 'LO 0808',
    question:
        'Under Section 23 of the Registration Act, 1908, a document (other than a will) must normally be presented for registration within:',
    options: ['2 months', '4 months from execution', '6 months', '1 year'],
    correctIndex: 1,
    explanation:
        'Section 23 stipulates 4 months from the date of execution (extendable by up to 4 further months under Sec 25 on payment of fine).',
  ),

  // Constitutional Law II (LC 0701)
  QuizQuestion(
    id: 'q_con_1',
    subjectCode: 'LC 0701',
    question:
        'Which writ is issued to inquire into the legality of a person holding a public office?',
    options: ['Mandamus', 'Certiorari', 'Quo Warranto', 'Prohibition'],
    correctIndex: 2,
    explanation:
        'Quo Warranto ("by what authority") challenges an unauthorized occupant of a substantive public office.',
  ),
  QuizQuestion(
    id: 'q_con_2',
    subjectCode: 'LC 0701',
    question:
        'Under Article 356, judicial review of President Rule proclamations and the floor test rule were affirmed in:',
    options: [
      'A.K. Gopalan v. State of Madras',
      'S.R. Bommai v. Union of India',
      'Minerva Mills v. Union of India',
      'Maneka Gandhi v. Union of India',
    ],
    correctIndex: 1,
    explanation:
        'S.R. Bommai (1994) established judicial review over Art 356 and mandated a legislative floor test.',
  ),

  // Criminal Procedure (LC 0901) & CPC (LC 0902)
  QuizQuestion(
    id: 'q_crpc_1',
    subjectCode: 'LC 0901',
    question:
        'The maximum total period for which an accused can be detained in custody without filing a charge-sheet for an offence punishable with life imprisonment is:',
    options: ['15 days', '60 days', '90 days', '180 days'],
    correctIndex: 2,
    explanation:
        'Section 167(2)(a)(i) CrPC sets 90 days for offences punishable with death, life imprisonment, or 10+ years.',
  ),
  QuizQuestion(
    id: 'q_cpc_1',
    subjectCode: 'LC 0902',
    question:
        'Which section of the Code of Civil Procedure, 1908 codifies the doctrine of Res Judicata?',
    options: ['Section 9', 'Section 10', 'Section 11', 'Section 151'],
    correctIndex: 2,
    explanation:
        'Section 11 CPC bars trying any suit or issue directly and substantially in issue in a former finally decided suit.',
  ),

  // Environmental & Cyber Law
  QuizQuestion(
    id: 'q_env_1',
    subjectCode: 'LC 1002',
    question:
        'Section 20 of the National Green Tribunal Act, 2010 requires the NGT to apply which principles?',
    options: [
      'Sustainable Development, Precautionary Principle, Polluter Pays',
      'Caveat Emptor and Privity',
      'Stare Decisis only',
      'Absolute Sovereign Immunity',
    ],
    correctIndex: 0,
    explanation:
        'Section 20 mandates applying Sustainable Development, the Precautionary Principle, and the Polluter Pays Principle.',
  ),
  QuizQuestion(
    id: 'q_it_1',
    subjectCode: 'LO 1003',
    question:
        'Which provision of the Information Technology Act, 2000 grants conditional "safe harbour" immunity to intermediaries?',
    options: ['Section 43', 'Section 66A', 'Section 79', 'Section 84'],
    correctIndex: 2,
    explanation:
        'Section 79 protects intermediaries observing due diligence from liability for third-party information.',
  ),
];

/// Curated quick-revision Indian Law notes for the Home Continue Studying section.
final List<StudyNote> curatedStudyNotes = [
  StudyNote(
    subjectCode: 'LC 0803',
    title: 'Indian Evidence Act: Res Gestae, Confessions & Burden of Proof',
    content:
        '• Nature: Procedural/Adjective law (lex fori); applies to judicial proceedings, not affidavits or arbitrations.\n'
        '• Res Gestae (Sec 6): Facts forming part of the same transaction are admissible as an exception to hearsay.\n'
        '• Dying Declaration (Sec 32(1)): Statement regarding cause of death or circumstances of transaction resulting in death (Pakala Narayana Swami v. Emperor).\n'
        '• Confessions (Sec 24–27): Confessions to police (Sec 25) or in police custody without Magistrate (Sec 26) are inadmissible, except discovery statements under Sec 27 (Pulukuri Kottaya).\n'
        '• Presumptions (Sec 4): May presume (discretionary), Shall presume (rebuttable mandate), Conclusive proof (irrebuttable).\n'
        '• Estoppel (Sec 115): Bars a party from denying truth of an intentional representation acted upon by another.',
    updatedAt: DateTime(2026, 12, 30),
  ),
  StudyNote(
    subjectCode: 'LC 0802',
    title: 'Jurisprudence: Schools of Law & Hohfeldian Rights',
    content:
        '• Analytical Positivism: Law as it is (positum). Austin (Command of Sovereign + Sanction), Kelsen (Pure Theory & Grundnorm), Hart (Primary & Secondary Rules).\n'
        '• Natural Law: Law as it ought to be based on morality and reason (Aquinas, Locke, Fuller, Finnis).\n'
        '• Historical School: Law grows from societal spirit / Volksgeist (Savigny).\n'
        '• Sociological School: Law as Social Engineering balancing competing interests (Roscoe Pound).\n'
        '• Hohfeldian Correlatives: Right–Duty, Privilege–No-right, Power–Liability, Immunity–Disability.\n'
        '• Possession vs Ownership: Possession is de facto control + animus possidendi; Ownership is de jure bundle of rights.',
    updatedAt: DateTime(2026, 12, 30),
  ),
  StudyNote(
    subjectCode: 'LC 0801',
    title: 'Labour Law: Industry, Retrenchment & Notional Extension',
    content:
        '• Industry (Sec 2(j) ID Act): Triple Test from Bangalore Water Supply v. A. Rajappa — systematic activity, employer-employee cooperation, production/distribution of goods or services.\n'
        '• Retrenchment (Sec 2(oo) & 25F): 1 month notice/pay + 15 days average pay per completed year + notice to appropriate Government.\n'
        '• Strikes & Lock-outs (Sec 22–24): Prior notice required in public utility services; no fundamental right to strike (T.K. Rangarajan).\n'
        '• Factories Act, 1948: Adult weekly hours capped at 48 hours (Sec 51); mandatory health, safety, and welfare measures.\n'
        "• Employees' Compensation Act, 1923: Doctrine of Notional Extension expands course of employment to employer-controlled access/egress.",
    updatedAt: DateTime(2026, 12, 30),
  ),
  StudyNote(
    subjectCode: 'LP 0804',
    title: 'ADR: Arbitration Act 1996 & Lok Adalats',
    content:
        '• Arbitration Agreement (Sec 7–8): Must be in writing; judicial authority must refer parties to arbitration if applied before first statement.\n'
        '• Seat vs Venue (BALCO): Part I of the 1996 Act applies only to arbitrations seated in India.\n'
        '• Kompetenz-Kompetenz (Sec 16): Arbitral tribunal rules on its own jurisdiction.\n'
        '• Setting Aside Award (Sec 34): Limited grounds (incapacity, invalid agreement, natural justice, public policy); 3 months + 30 days max.\n'
        '• Lok Adalats (Legal Services Authorities Act, 1987): Award has civil court decree status and is final with no appeal.',
    updatedAt: DateTime(2026, 12, 30),
  ),
  StudyNote(
    subjectCode: 'LC 0701',
    title: 'Constitutional Law: Writs, Basic Structure & Art 356',
    content:
        '• Basic Structure Doctrine (Kesavananda Bharati, 1973): Parliament can amend the Constitution under Art 368 but cannot destroy its Basic Structure.\n'
        '• Writ Jurisdiction: Art 32 (SC, Fundamental Right itself) vs Art 226 (HC, covers Fundamental Rights and other legal rights).\n'
        '• Five Writs: Habeas Corpus, Mandamus, Prohibition, Certiorari, Quo Warranto.\n'
        '• Art 356 President Rule (S.R. Bommai, 1994): Subject to judicial review; legislative majority tested on the floor of the House.',
    updatedAt: DateTime(2026, 12, 30),
  ),
];
