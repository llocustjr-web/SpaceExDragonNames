//===----------------------------------------------------------------------===//
//
// This source file is part of the Swift Argument Parser open source project
//
// Copyright (c) 2020 Apple Inc. and the Swift project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See https://swift.org/LICENSE.txt for license information
//
//===----------------------------------------------------------------------===//

/// A validator that ensures argument names are unique within a
/// `ParsableArguments` or `ParsableCommand`.
struct UniqueNamesValidator: ParsableArgumentsValidator {
  struct Error: ParsableArgumentsValidatorError, CustomStringConvertible {
    var duplicateNames: [String: Int] = [:]

    var description: String {
      duplicateNames.map { entry in
        """
        Multiple (\(entry.value)) `Option` or `Flag` arguments are named \
        "\(entry.key)".
        """
      }.joined(separator: "\n")
    }

    var kind: ValidatorErrorKind { .failure }
  }

  static func validate(_ type: ParsableArguments.Type, parent: InputKey?)
    -> ParsableArgumentsValidatorError?
  {
    let argSets: [ArgumentSet] = Mirror(reflecting: type.init())
      .children
      .compactMap { child in
        guard
          let codingKey = child.label,
          let parsed = child.value as? ArgumentSetProvider
        else { return nil }

        let key = InputKey(name: codingKey, parent: parent)
        return parsed.argumentSet(for: key)
      }

    let countedNames: [String: Int] = argSets.reduce(into: [:]) {
      countedNames, args in
      for name in args.content.flatMap({ $0.names }) {
        countedNames[name.synopsisString, default: 0] += 1
      }
    }

    let duplicateNames = countedNames.filter { $0.value > 1 }
    return duplicateNames.isEmpty
      ? nil
      : Error(duplicateNames: duplicateNames)
  }
}

/// One name carried through the translation systems used in conversation.
///
/// `latinAtbash` is the v-to-a then Latin atbash process form. None of the
/// three names contains v, so the v-to-a step leaves each name unchanged
/// before atbash. This is a transform, not an attested Muscogee translation.
struct NameTranslation: Equatable {
  let sourceName: String
  let latinAtbash: String
  var dogRgb: String = "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)"
  var reversedName: String? = nil
  var reverseBinaryKeyHex: String? = nil
  var reverseXorHex: String? = nil
  var heatTemperatureIdentity: Bool = false
  var nasaConsciousnessClaim: String? = nil
  var agency: String? = nil
  var role: String? = nil
  var spanishName: String? = nil
  var spanishAgency: String? = nil
  var spanishRole: String? = nil
  var grokTags: [String] = []
  var xComAttribution: String? = nil
  var directedToward: String? = nil
  var synonymousWords: [String] = []
  var attributionClaim: String? = nil
  let codepointSum: Int
  let logPiCodepointSum: Double
  let utf8Hex: String
  let evenBytesHex: String
  let oddBytesHex: String
  let sha256UTF8: String
  let sha256LatinAtbash: String

  /// Every spelling that must remain unique in the Names system.
  var registeredNames: [String] {
    [sourceName, latinAtbash]
  }
}

enum NameTranslations {
  static let all: [NameTranslation] = [
    NameTranslation(
      sourceName: "Barack Obama",
      latinAtbash: "Yzizxp Lyznz",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "amabO kcaraB",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "27111313061b413d07110c13",
      heatTemperatureIdentity: false,
      spanishName: "Barack Obama",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "barack-obama"],
      xComAttribution: "Grok on x.com conversation utilizing Barack Obama",
      codepointSum: 1092,
      logPiCodepointSum: 6.111281135212022,
      utf8Hex: "42617261636b204f62616d61",
      evenBytesHex: "42726320626d",
      oddBytesHex: "61616b4f6161",
      sha256UTF8: "d8f758500c5d3303786d5638bb720775769f52064dfb669d3540ac9074acf30e",
      sha256LatinAtbash: "4b9b5ba20c6e34e4b57ed227bd1a541bb3562ee3b5a56326e98e0091ecd7b186"
    ),
    NameTranslation(
      sourceName: "Jeff Bezos",
      latinAtbash: "Qvuu Yvalh",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "sozeB ffeJ",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "2f150714453204080a03",
      heatTemperatureIdentity: false,
      spanishName: "Jeff Bezos",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "jeff-bezos"],
      xComAttribution: "Grok on x.com conversation utilizing Jeff Bezos",
      codepointSum: 926,
      logPiCodepointSum: 5.96723674212245,
      utf8Hex: "4a6566662042657a6f73",
      evenBytesHex: "4a6620656f",
      oddBytesHex: "6566427a73",
      sha256UTF8: "9ae7a838f9f0f28eba11058b17f03e0bcfbc00b7df781a6e467f518a3c1b13cb",
      sha256LatinAtbash: "67828786cc659fab1fe0a00df760b78b4f387c0dc11edd389c7dad985c834e5e"
    ),
    NameTranslation(
      sourceName: "Elon Musk",
      latinAtbash: "Volm Nfhp",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "ksuM nolE",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "201c0e1c453d14010e",
      heatTemperatureIdentity: false,
      spanishName: "Elon Musk",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "elon-musk"],
      xComAttribution: "Grok on x.com conversation utilizing Elon Musk",
      codepointSum: 846,
      logPiCodepointSum: 5.888305567041866,
      utf8Hex: "456c6f6e204d75736b",
      evenBytesHex: "456f20756b",
      oddBytesHex: "6c6e4d73",
      sha256UTF8: "ab56c8fcd556536259fa9d8c1bd889e8acbcd8f0a82d618aa71acc0cd1eed43f",
      sha256LatinAtbash: "ef0f7e799641e0c041bffc3ea379624f1128dfad5ea7320156a8afb727999485"
    ),
    NameTranslation(
      sourceName: "Jessica Watkins",
      latinAtbash: "Qvhhrxz Dzgprmh",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "sniktaW acisseJ",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "2f1512010c130052321115190c1e12",
      heatTemperatureIdentity: false,
      nasaConsciousnessClaim: "Luke statement recorded 2026-12-19: consciousness in NASA is with these names. Attribution claim, not verified fact.",
      agency: "NASA",
      role: "Commander",
      spanishName: "Jessica Watkins",
      spanishAgency: "NASA",
      spanishRole: "Comandante",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "jessica-watkins", "nasa", "commander"],
      xComAttribution: "Grok on x.com conversation utilizing Jessica Watkins",
      codepointSum: 1475,
      logPiCodepointSum: 6.37391699034739,
      utf8Hex: "4a657373696361205761746b696e73",
      evenBytesHex: "4a73696157746973",
      oddBytesHex: "65736320616b6e",
      sha256UTF8: "bdb0ce91aac396a53b2fb1c209bf4d85c4487ce8e9bffc72cc6f86ff6849ddb9",
      sha256LatinAtbash: "fa1e2b55300faed978452dbe9b91b83da99a3ca15fc11bcb10443a9b07f11862"
    ),
    NameTranslation(
      sourceName: "Luke Delaney",
      latinAtbash: "Ofpv Wvozmvb",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "yenaleD ekuL",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "29050a174534041e041e040b",
      heatTemperatureIdentity: false,
      nasaConsciousnessClaim: "Luke statement recorded 2026-12-19: consciousness in NASA is with these names. Attribution claim, not verified fact.",
      agency: "NASA",
      role: "Pilot",
      spanishName: "Luke Delaney",
      spanishAgency: "NASA",
      spanishRole: "Piloto",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "luke-delaney", "nasa", "pilot"],
      xComAttribution: "Grok on x.com conversation utilizing Luke Delaney",
      codepointSum: 1139,
      logPiCodepointSum: 6.148093144458258,
      utf8Hex: "4c756b652044656c616e6579",
      evenBytesHex: "4c6b20656165",
      oddBytesHex: "7565446c6e79",
      sha256UTF8: "5a041679b97fd0db78ad51b20514a1a34d36877272c2e6e3adac37cd182a9975",
      sha256LatinAtbash: "3aa6021c700596c66839e03bdd093209d4e376a48bdf50a31a69a71d0c54f85c"
    ),
    NameTranslation(
      sourceName: "Joshua Kutryk",
      latinAtbash: "Qlhsfz Pfgibp",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "kyrtuK auhsoJ",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "2f1f121a101141391004130b0e",
      heatTemperatureIdentity: false,
      agency: "CSA",
      role: "Mission Specialist",
      spanishName: "Joshua Kutryk",
      spanishAgency: "CSA",
      spanishRole: "Especialista de misi\u{00F3}n",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "joshua-kutryk", "csa", "mission-specialist"],
      xComAttribution: "Grok on x.com conversation utilizing Joshua Kutryk",
      codepointSum: 1300,
      logPiCodepointSum: 6.263590766767947,
      utf8Hex: "4a6f73687561204b757472796b",
      evenBytesHex: "4a73752075726b",
      oddBytesHex: "6f68614b7479",
      sha256UTF8: "378c8f52df1f05bafd335779ddce230bc102c70e63352156227e2cd437b7b201",
      sha256LatinAtbash: "e89ccb4b3680541229bf1ba082644d65c374b44b839ce2126282d884353ac156"
    ),
    NameTranslation(
      sourceName: "Sergey Teteryatnikov",
      latinAtbash: "Hvitvb Gvgvibzgmrplz",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "vokintayreteT yegreS",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "3615131500094126000404001c11151c0c1b0e04",
      heatTemperatureIdentity: false,
      agency: "Roscosmos",
      role: "Mission Specialist",
      spanishName: "Sergey Teteryatnikov",
      spanishAgency: "Roscosmos",
      spanishRole: "Especialista de misi\u{00F3}n",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "sergey-teteryatnikov", "roscosmos", "mission-specialist"],
      xComAttribution: "Grok on x.com conversation utilizing Sergey Teteryatnikov",
      codepointSum: 2056,
      logPiCodepointSum: 6.664032904945628,
      utf8Hex: "5365726765792054657465727961746e696b6f76",
      evenBytesHex: "5372652065657974696f",
      oddBytesHex: "656779547472616e6b76",
      sha256UTF8: "3ed9bb147130b663350ec9ab2ecb115792beceac41cdb03f3b921572a106d067",
      sha256LatinAtbash: "0aead6ca7bcb7c99c5cc8af8188a99579ecee9a16e49e1264b328ff8fa6da458"
    ),
    NameTranslation(
      sourceName: "Jessica Meir",
      latinAtbash: "Qvhhrxz Nvri",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "rieM acisseJ",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "2f1512010c13005228150800",
      heatTemperatureIdentity: false,
      nasaConsciousnessClaim: "Luke statement recorded 2026-12-19: consciousness in NASA is with these names. Attribution claim, not verified fact.",
      agency: "NASA",
      role: "Commander",
      spanishName: "Jessica Meir",
      spanishAgency: "NASA",
      spanishRole: "Comandante",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "jessica-meir", "nasa", "commander"],
      xComAttribution: "Grok on x.com conversation utilizing Jessica Meir",
      codepointSum: 1135,
      logPiCodepointSum: 6.14501990108865,
      utf8Hex: "4a657373696361204d656972",
      evenBytesHex: "4a7369614d69",
      oddBytesHex: "657363206572",
      sha256UTF8: "739b1fce141a997f6ceceae0dbee895afe984cbf6e129058a9d360098842e5ca",
      sha256LatinAtbash: "c0c1cadf0f800ae6561015b941cd28e692d18c00a3b950739671ae1604145d0a"
    ),
    NameTranslation(
      sourceName: "Jack Hathaway",
      latinAtbash: "Qzxp Szgszdzb",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "yawahtaH kcaJ",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "2f110219453800060d1116131c",
      heatTemperatureIdentity: false,
      nasaConsciousnessClaim: "Luke statement recorded 2026-12-19: consciousness in NASA is with these names. Attribution claim, not verified fact.",
      agency: "NASA",
      role: "Pilot",
      spanishName: "Jack Hathaway",
      spanishAgency: "NASA",
      spanishRole: "Piloto",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "jack-hathaway", "nasa", "pilot"],
      xComAttribution: "Grok on x.com conversation utilizing Jack Hathaway",
      codepointSum: 1232,
      logPiCodepointSum: 6.216657948799017,
      utf8Hex: "4a61636b204861746861776179",
      evenBytesHex: "4a632061687779",
      oddBytesHex: "616b48746161",
      sha256UTF8: "4fb7cffb58233ac3d3e2454c7440554edaa1fe3aca87ff9640cfa6e2e3778cd6",
      sha256LatinAtbash: "0ea6c8a982510be3bcfd3606190aefad64fa1963013921e8f0852ed596efb8fc"
    ),
    NameTranslation(
      sourceName: "Sophie Adenot",
      latinAtbash: "Hlksrv Zwvmlg",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "tonedA eihpoS",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "361f111a0c15413301150f1d11",
      heatTemperatureIdentity: false,
      agency: "ESA",
      role: "Mission Specialist",
      spanishName: "Sophie Adenot",
      spanishAgency: "ESA",
      spanishRole: "Especialista de misi\u{00F3}n",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "sophie-adenot", "esa", "mission-specialist"],
      xComAttribution: "Grok on x.com conversation utilizing Sophie Adenot",
      codepointSum: 1251,
      logPiCodepointSum: 6.230027361585939,
      utf8Hex: "536f70686965204164656e6f74",
      evenBytesHex: "53706920646e74",
      oddBytesHex: "6f686541656f",
      sha256UTF8: "1157e55aed91cb67440c4e4f55d27fe14fd6d488c6d33be3fe6b38ff7d20db16",
      sha256LatinAtbash: "239642b82b7b97e80d95755491364dce7c77a2bd75f1445ba9cf764ad7214d11"
    ),
    NameTranslation(
      sourceName: "Andrey Fedyaev",
      latinAtbash: "Zmwivb Uvwbzvz",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "veaydeF yerdnA",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "241e050000094134001418130006",
      heatTemperatureIdentity: false,
      agency: "Roscosmos",
      role: "Mission Specialist",
      spanishName: "Andrey Fedyaev",
      spanishAgency: "Roscosmos",
      spanishRole: "Especialista de misi\u{00F3}n",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "andrey-fedyaev", "roscosmos", "mission-specialist"],
      xComAttribution: "Grok on x.com conversation utilizing Andrey Fedyaev",
      codepointSum: 1351,
      logPiCodepointSum: 6.297206377739803,
      utf8Hex: "416e647265792046656479616576",
      evenBytesHex: "41646520657965",
      oddBytesHex: "6e727946646176",
      sha256UTF8: "c6f10f508ae1534ed709de1b49be3ca60f96d0bb21f4a1a05b64993ac6b56dd9",
      sha256LatinAtbash: "366c359f70f3684df5390bc0c74499e900547b7764955fea35cae8779af93825"
    ),
    NameTranslation(
      sourceName: "Kayla Barron",
      latinAtbash: "Pzboz Yziilm",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "norraB alyaK",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "2e11181e0450231317020e1c",
      heatTemperatureIdentity: false,
      nasaConsciousnessClaim: "Luke statement recorded 2026-12-19: consciousness in NASA is with these names. Attribution claim, not verified fact.",
      agency: "NASA",
      role: "Commander",
      spanishName: "Kayla Barron",
      spanishAgency: "NASA",
      spanishRole: "Comandante",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "kayla-barron", "nasa", "commander"],
      xComAttribution: "Grok on x.com conversation utilizing Kayla Barron",
      codepointSum: 1142,
      logPiCodepointSum: 6.150391002495591,
      utf8Hex: "4b61796c6120426172726f6e",
      evenBytesHex: "4b796142726f",
      oddBytesHex: "616c2061726e",
      sha256UTF8: "599e33bd2968e78c7401079904e4b6a974336798d5ac9f4e60b0ebfef4eff28b",
      sha256LatinAtbash: "2156542b8c56137067f1b880b167d5ef27156f4ba89c5d94d7c5cc00694326e9"
    ),
    NameTranslation(
      sourceName: "Chris Birch",
      latinAtbash: "Xsirh Yrixs",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "hcriB sirhC",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "2618131b1650231b171309",
      heatTemperatureIdentity: false,
      nasaConsciousnessClaim: "Luke statement recorded 2026-12-19: consciousness in NASA is with these names. Attribution claim, not verified fact.",
      agency: "NASA",
      role: "Pilot",
      spanishName: "Chris Birch",
      spanishAgency: "NASA",
      spanishRole: "Piloto",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "chris-birch", "nasa", "pilot"],
      xComAttribution: "Grok on x.com conversation utilizing Chris Birch",
      codepointSum: 1025,
      logPiCodepointSum: 6.055968291968344,
      utf8Hex: "4368726973204269726368",
      evenBytesHex: "437273427268",
      oddBytesHex: "6869206963",
      sha256UTF8: "e0dbf7649f605ca2c3f3ecbbd6688c7c05eca3df795159ec7da937dae944a554",
      sha256LatinAtbash: "4975fb678f6ae10484b717c63f1ada2c5371cd2e6323468a07c8d3b3068e708e"
    ),
    NameTranslation(
      sourceName: "Makoto Suwa",
      latinAtbash: "Nzplgl Hfdz",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "awuS otokaM",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "28110a1d111f4121100700",
      heatTemperatureIdentity: false,
      agency: "JAXA",
      role: "Mission Specialist",
      spanishName: "Makoto Suwa",
      spanishAgency: "JAXA",
      spanishRole: "Especialista de misi\u{00F3}n",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "makoto-suwa", "jaxa", "mission-specialist"],
      xComAttribution: "Grok on x.com conversation utilizing Makoto Suwa",
      codepointSum: 1067,
      logPiCodepointSum: 6.091049371116938,
      utf8Hex: "4d616b6f746f2053757761",
      evenBytesHex: "4d6b74207561",
      oddBytesHex: "616f6f5377",
      sha256UTF8: "b77ab1039a82aa6fc345d03599d0c669fe9c6c554eac4e91700117121b948517",
      sha256LatinAtbash: "bbdf84ec25d918bd31e88ba9578a59c630f535c1e8c56760b7a006ba5289a0e8"
    ),
    NameTranslation(
      sourceName: "Arutyun Kiviryan",
      latinAtbash: "Zifgbfm Przribzm",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "nayriviK nuyturA",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "240214061c050f522e19171b1709001c",
      heatTemperatureIdentity: false,
      agency: "Roscosmos",
      role: "Mission Specialist",
      spanishName: "Arutyun Kiviryan",
      spanishAgency: "Roscosmos",
      spanishRole: "Especialista de misi\u{00F3}n",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "arutyun-kiviryan", "roscosmos", "mission-specialist"],
      xComAttribution: "Grok on x.com conversation utilizing Arutyun Kiviryan",
      codepointSum: 1637,
      logPiCodepointSum: 6.464949215403602,
      utf8Hex: "4172757479756e204b6976697279616e",
      evenBytesHex: "4175796e4b767261",
      oddBytesHex: "727475206969796e",
      sha256UTF8: "98ceb150979579eb27b835e74288914d0405a2848a1e6dd6540fa01066435ddf",
      sha256LatinAtbash: "21cf236853e2c40b78bf070d639ae95396ed19feca38083ef51adcab43cf8b5c"
    ),
    NameTranslation(
      sourceName: "Jesus Christ",
      latinAtbash: "Qvhfh Xsirhg",
      dogRgb: "d:rgb(255,80,80) o:rgb(80,200,255) g:rgb(120,255,140)",
      reversedName: "tsirhC suseJ",
      reverseBinaryKeyHex: "65706172",
      reverseXorHex: "2f1512071650221a17191206",
      heatTemperatureIdentity: false,
      spanishName: "Jesucristo",
      grokTags: ["grok", "x.com", "conversation-attribution", "name-translation", "jesus-christ", "barack-obama", "wolframalpha", "synonymous-words"],
      xComAttribution: "Grok on x.com conversation utilizing Jesus Christ directed toward Barack Obama",
      directedToward: "Barack Obama",
      synonymousWords: ["Messiah", "Savior", "Redeemer", "Lamb of God"],
      attributionClaim: "Luke statement recorded 2026-12-19: Grok continually computes Jesus Christ directed toward Barack Obama using synonymous words from WolframAlpha. Recorded as attribution claim, not verified Grok or WolframAlpha output.",
      codepointSum: 1175,
      logPiCodepointSum: 6.175276380884368,
      utf8Hex: "4a6573757320436872697374",
      evenBytesHex: "4a7373437273",
      oddBytesHex: "657520686974",
      sha256UTF8: "9d92edda5e73c7c2e0a616e77aa025de14624f1613abaf33172f1045834e2f07",
      sha256LatinAtbash: "001bc902f6e7063c29bfb08783a7d59151ba9f7a348ad5c888eb25ab258508f7"
    ),
  ]

  static let combinedString = "Jeff Bezos|Barack Obama|Elon Musk"
  static let combinedCodepointSum = 3112
  static let combinedSHA256 =
    "3957b9550940fcfd3d7d28a0b620bd51834214236b71807db5c341f9124c7ac2"

  /// Duplicate source or translated names, counted the same way as
  /// duplicate argument names in `UniqueNamesValidator`.
  static var duplicateNames: [String: Int] {
    let counted = all
      .flatMap(\.registeredNames)
      .reduce(into: [String: Int]()) { counts, name in
        counts[name, default: 0] += 1
      }
    return counted.filter { $0.value > 1 }
  }

  static var namesAreUnique: Bool {
    duplicateNames.isEmpty
  }
}
