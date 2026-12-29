# How a CRKP isolate gets reported in Germany

Author: Maeve Geiger
Started: 2026-12-29
Status: draft. Sources are listed in section 5; unresolved points in section 4.

Purpose: map the routes by which a carbapenem-resistant *Klebsiella pneumoniae* (CRKP) isolate enters German and international surveillance data, and assess each data handover using the CDC surveillance-evaluation attributes.

## 1. Flowchart

Source numbers in brackets refer to section 5.

```mermaid
flowchart TD
    P[Patient sample] --> L[Medical laboratory]
    L -->|participating labs, continuous transmission [S1]| ARS[ARS - RKI]
    ARS -->|selected anonymised raw data, once a year [S1]| EARS[EARS-Net - ECDC]
    ARS -->|selected aggregated data, since 2016 [S1]| GLASS[WHO GLASS]
    L -->|legal notification, IfSG para. 7 [S5, S6]| GA[Local health office]
    GA -->|by next working day [S7]| LAND[State authority]
    LAND -->|by next working day [S7]| RKI[RKI]
    L -->|optional, free submission of isolates with suspected carbapenemase [S10]| NRZ[NRZ for gram-negative hospital pathogens]
    NRZ -->|annual report in Epidemiologisches Bulletin [S10, S11]| PUB[Public report]
```

## 2. Evaluation table

| Question (CDC attribute) | ARS | EARS-Net | IfSG notifications | NRZ |
|---|---|---|---|---|
| Who passes data on? Compulsory or voluntary? (completeness) | Medical laboratories that sign a participation agreement [S1, p. 2]. Participation is voluntary [S2]. | Data come from national AMR surveillance initiatives and/or laboratory networks, reported to ECDC by appointed national representatives [S8]. For Germany: ARS [S1, p. 2]. | Laboratories [S6]. Legally required [S5]. The duty applies to the heads of all private and public diagnostic laboratories, including hospital laboratories [S7b, para. 8(1) no. 2]. | Laboratories may submit isolates; the service is free of charge [S10, p. 4]. |
| What is counted? (case definition) | All clinically relevant bacterial pathogens from all specimen types taken in inpatient and outpatient care [S2]. Labs transmit the S/I/R interpretation (plus "NI", not interpretable); MIC values are optional [S15]. The breakpoint standard (EUCAST, DIN or CLSI, with version) is recorded per laboratory, not per isolate [S15, p. 4]. Reason for sampling ("diagnostisch" or "Screening") is a mandatory variable; screening samples are to be excluded from epidemiological key figures, in practice identified via specimen type [S15, p. 3]. | Invasive isolates only: blood and cerebrospinal fluid [S8]. | Enterobacterales with a carbapenemase determinant or with resistance to meropenem; reportable for infection or colonisation [S5, item 52 b]. | Isolates with phenotypic or genotypic suspicion of a carbapenemase [S10, p. 4]. |
| What share of Germany is covered? (representativeness) | 2025: 932 of 1,841 hospitals (50.6%), including 859 of 1,484 general hospitals (57.9%). Practices: 26,314 in ARS; national coverage 43.5%, calculated without Bavaria because the number of Bavarian practices in ARS cannot be determined. Denominators: hospital statistics retrieved 12.08.2026, practice statistics retrieved 07.10.2026 [S3, p. 3]. Coverage of general hospitals ranges from 23.7% (Baden-Württemberg) to 100% (Saarland) [S3, p. 3]. RKI defines representativeness as the distribution of hospitals by region and level of care, and of practices by region and specialty [S4]. 126 laboratories transmitted data for 2025 [S18]. | | Legally, every diagnostic laboratory is covered [S7b]; actual reporting completeness not documented. | |
| How long until data appears? (timeliness) | Labs transmit continuously and confirm their data once a year; raw data go to EARS-Net once a year [S1, p. 1, 2, 4]. Results are published in an interactive database on the ARS homepage; no update schedule is stated [S1, p. 1, 3]. | Data for year t are reported to ECDC in year t+1 (2024 data reported in 2025) [S9]. | Laboratory to local health office without delay, at the latest within 24 hours [S7c, para. 9(3)]; the responsible office is where the patient stays, or where the sender is based if that is unknown [S7c, para. 9(4)]. Local health office to state authority to RKI, each step by the next working day [S7]. | Annual report: 2023 data published 9 Jan 2025 [S10]; 2024 data published 15 May 2025 [S11]. |
| What drops out or changes over time? (data quality) | Only data released by the lab as complete and correct/plausible enter the results database [S1, p. 3]. The interactive database shows no result when a query returns fewer than 50 isolates [S12]. Repeat isolates are removed by counting only the first isolate of a pathogen per patient per quarter [S16]. | ECDC states that the EARS-Net indicator (resistance to imipenem/meropenem) can underestimate carbapenemase producers, especially those with OXA-48-like enzymes. The statement appears in the E. coli section [S13, p. 5]. | Notification started 1 May 2016 under the IfSG-Meldepflicht-Anpassungsverordnung, worded as "Carbapenem-Nichtempfindlichkeit" [S6]. The RKI case-definition category was renamed between the 2019 and 2023 versions [S14]. The wording "Resistenz gegenüber Meropenem" was introduced by Article 7 of the Apothekenversorgung-Weiterentwicklungsgesetz (law of 26 June 2026, BGBl. 2026 I Nr. 195) [S17, p. 29; S5]. According to the bill, the law enters into force the day after promulgation [S17, Art. 9, p. 32]. Counts before and after mid-2026 are therefore not directly comparable. | |

## 3. Other findings

- ARS practice coverage (computed from S3, p. 3): the 26,314 practices include 2,214 with unknown region. Without them, the 15 states other than Bavaria account for 24,100 practices, i.e. 39.8% of the 60,538 practices in those states; RKI's 43.5% counts the unknown-region practices in the numerator. Hospitals: 929 assigned to a state plus 3 unknown = 932.
- Genomic surveillance: RKI lists carbapenem-resistant Enterobacterales as a priority A pathogen for integrated genomic surveillance, planned as a full survey [S19]. At EU level, ECDC runs periodic genomic surveys of carbapenem-resistant Enterobacterales, most recently the CRE25 survey [S20].
- EU legal basis: antimicrobial resistance is listed as a special health issue under EU epidemiological surveillance; Member States apply the case definitions of Implementing Decision (EU) 2018/945 when submitting data [S21, Art. 2].

- NRZ, 2023 data: OXA-48 was again by far the most commonly detected carbapenemase in Germany (836 isolates) [S10, p. 5]. NDM-1 detections rose 10.7% from 2022 to 2023 (610 to 657), partly linked to patients from Ukraine; most NDM-1 detections were in K. pneumoniae (n = 437) [S10, p. 7].

## 4. Open questions

1. Unknown-region practices: could some of the 2,214 practices with unknown region be in Bavaria? If so, RKI's 43.5% would be overstated (see section 3).
2. Screening samples in ARS: the variable plan requires exclusion from key figures [S15, p. 3]. Not yet confirmed how the public interactive database applies this.
3. How ARS counts "I" (susceptible, increased exposure) when calculating resistance proportions: not stated in S1, S12, S15 or S16. No RKI document stating this has been found yet; contact the ARS team.
4. Exact in-force date of the 2026 IfSG change: check the promulgation date in BGBl. 2026 I Nr. 195.
5. NRZ representativeness: the report does not discuss submission bias [S10]. Does the submission criterion (suspected carbapenemase) affect trend interpretation? This needs analysis, not a source.
6. Genomic surveillance pathway: how isolates reach RKI's integrated genomic surveillance (via NRZ or directly) is not yet documented; not included in the flowchart.
7. Actual completeness of IfSG notifications and whether EARS-Net reporting is legally mandatory for Member States (S21 sets case definitions but this was not confirmed as a reporting obligation).

## 5. Sources

All accessed 2026-12-29.

| # | Source | URL | Version / date |
|---|---|---|---|
| S1 | RKI: ARS Surveillanceprotokoll | https://amr.rki.de/Docs/ARS/ARS_Surveillanceprotokoll.pdf | Nov 2021 |
| S2 | Noll I, Abu Sin M, Eckmanns T: Antibiotikaresistenz: Vergleich mit europäischen Daten. Dtsch Arztebl 2017;114(47):A 2209 | https://edoc.rki.de/bitstream/176904/2954/1/29lFDw2mX3vU.pdf | 24 Nov 2017 |
| S3 | RKI: ARS Statistik 2023–2025, table "Versorgungseinrichtungen in ARS – Regionale Verteilung 2025" | https://amr.rki.de/Docs/ARS/Coverage.pdf | 2026 |
| S4 | Noll I, Schweickert B, Abu Sin M, Feig M, Claus H, Eckmanns T: Daten zur Antibiotikaresistenzlage in Deutschland. Vier Jahre Antibiotika-Resistenz-Surveillance (ARS). Bundesgesundheitsblatt 2012;55:1370–1376. DOI 10.1007/s00103-012-1559-3 | https://edoc.rki.de/bitstream/176904/1692/1/20nf4C5d79VI.pdf | 2012 |
| S5 | Infektionsschutzgesetz § 7 Abs. 1 Nr. 52 b | https://www.gesetze-im-internet.de/ifsg/__7.html | current version |
| S6 | RKI: IfSG-Meldepflicht-Anpassungsverordnung: Zur Umsetzung der neuen Meldepflichten. Epid Bull 16/2016. DOI 10.17886/EpiBull-2016-026 | https://edoc.rki.de/bitstream/176904/2308/1/24XIetYkk8IW6.pdf | 25 Apr 2016 |
| S7 | Infektionsschutzgesetz § 11 | https://www.gesetze-im-internet.de/ifsg/__11.html | current version |
| S8 | ECDC: European Antimicrobial Resistance Surveillance Network (EARS-Net) | https://ecdc.europa.eu/en/about-us/networks/disease-networks-and-laboratory-networks/ears-net-data | page last updated 19 Nov 2025 |
| S9 | ECDC: Antimicrobial resistance in the EU/EEA (EARS-Net). Annual Epidemiological Report for 2024, Methods | https://www.ecdc.europa.eu/sites/default/files/documents/antimicrobial-resistance-eu-annual-epidemiological-report-2024.pdf | Nov 2025 |
| S10 | Pfennigwerth N, Cremanns M, Eisfeld J, Hans J, Anders A, Gatermann S: Bericht des Nationalen Referenzzentrums für gramnegative Krankenhauserreger, 2023. Epid Bull 2/2025. DOI 10.25646/12964 | https://edoc.rki.de/handle/176904/12363 | 9 Jan 2025 |
| S11 | RKI website, publication entry: Report of the National Reference Center for Gram-Negative Hospital Pathogens for 2024, Epid Bull 20-21/2025. DOI 10.25646/13143 | https://www.rki.de/EN | 15 May 2025; report not yet read |
| S12 | RKI: ARS Parameter | https://amr.rki.de/Docs/ARS/Parameter.pdf | Version 01.16, 2016 |
| S13 | ECDC: Rapid risk assessment. Carbapenem-resistant Enterobacterales, fourth update. DOI 10.2900/9622442 | https://www.ecdc.europa.eu/sites/default/files/documents/carbapenem-resistant-enterobacterales%E2%80%93fourth-update_0.pdf | 18 Nov 2026 |
| S14 | RKI: Falldefinitionen des Robert Koch-Instituts, Stand 01.09.2023. Copy attached to RKI open-data records on Zenodo; original on rki.de not located | https://zenodo.org/records/14160329/files/2023-09-01_RKI-Falldefinition.pdf | 1 Sep 2023 |
| S15 | RKI: ARS Variablenplan (annex to the ARS protocol) | https://amr.rki.de/Docs/ARS/ARS_Anlagen.pdf | Nov 2017 |
| S16 | RKI, Kommission ART: overview table of resistance surveillance systems in Germany, row ARS ("copy strain Bereinigung: erstes Isolat des Erregers pro Patient pro Quartal"). Full PDF could not be loaded; text taken from the indexed excerpt, to be checked in the original | https://www.rki.de/DE/Themen/Infektionskrankheiten/Antibiotikaresistenz/Kommission-ART/Surveillance/Surveillance_Resistenzen_Uebersicht.pdf | no date found |
| S7b | Infektionsschutzgesetz § 8 | https://www.gesetze-im-internet.de/ifsg/__8.html | current version |
| S7c | Infektionsschutzgesetz § 9 | https://www.gesetze-im-internet.de/ifsg/__9.html | current version |
| S17 | Deutscher Bundestag, Drucksache 21/4084: Gesetzentwurf der Bundesregierung, Apothekenversorgung-Weiterentwicklungsgesetz (ApoVWG) | https://dserver.bundestag.de/btd/21/040/2104084.pdf | 11 Feb 2026 |
| S18 | RKI press release: Neue RKI-Daten zu Antibiotikaresistenzen und -verbrauch | https://www.rki.de/DE/Aktuelles/Neuigkeiten-und-Presse/Meldungen-PM/Meldungen/2026-09-09_ARS-AVS.html | 9 Sep 2026 |
| S19 | RKI: Integrated Genomic Surveillance (IGS) | https://rki.de/EN/Content/infections/IGS/IGS_node.html | no date on page |
| S20 | ECDC: Protocol for genomic surveillance of carbapenem-resistant Enterobacterales 2025 (CRE25 survey) | https://www.ecdc.europa.eu/sites/default/files/documents/Protocol%20for%20genomic%20surveillance%20of%20carbapenem-resistant%20Enterobacterales%202025%20%28CRE25%20survey%29.pdf | Oct 2025 |
| S21 | Commission Implementing Decision (EU) 2018/945 on the communicable diseases and related special health issues to be covered by epidemiological surveillance | https://eur-lex.europa.eu/eli/dec_impl/2018/945/oj/eng | 22 Jun 2018 |

AI-generated literature overview (Claude, Anthropic, 1 Dec 2026), used for orientation only; no entry relies on it.
