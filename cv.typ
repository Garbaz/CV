// Build: typst compile cv.typ tobias_hoffmann_cv.pdf
// Contact details and layout settings are in metadata.toml.
// Fonts: Roboto, Source Sans 3, Font Awesome 7 Free (desktop OTFs)
#import "@preview/brilliant-cv:4.1.1": cv, cv-entry, cv-section, cv-skill, h-bar
#import "@preview/fontawesome:0.6.2": fa-icon

#let metadata = toml("metadata.toml")
#let accent = rgb(metadata.layout.awesome_color)
// Visible hyperlink: coloured and underlined
#let ext(url, body) = link(url, text(fill: accent, underline(offset: 2pt, body)))
// Same, with an "opens elsewhere" icon
#let ext-icon(url, body) = [#ext(url, body)#h(3pt)#link(url, text(fill: accent, size: 0.75em, fa-icon("arrow-up-right-from-square", solid: true)))]
// "Label  value" pairs on one line
#let facts(..items) = items.pos().map(((label, value)) => [#text(fill: luma(110), label)#h(5pt)#value]).join(h(18pt))

#set document(title: "Tobias Hoffmann – Curriculum Vitae", author: "Tobias Hoffmann")

// The same line, set closely under a job's bullet points
#let job-facts(..items) = block(above: 7pt, facts(..items))

// Contact rows, laid out by hand so no separator ends up at the end of a line
#let info = metadata.personal.info
#let item(icon, body) = box[#fa-icon(icon)#h(5pt)#body]
#let header-info = (
  (item("location-dot", info.location),),
  (
    link("mailto:" + info.email, item("envelope", info.email)),
    link("tel:" + info.phone.replace(regex("[ ()]"), ""), item("phone", info.phone)),
    link("https://" + info.homepage, item("github", info.homepage)),
  ),
  (
    item("cake-candles", info.birth),
    item("flag", info.nationality),
    item("user", info.gender),
  ),
).map(row => row.join(h-bar())).join(linebreak())

#show: cv.with(metadata, profile-photo: image("photo.png"), header-info: header-info)

#cv-section("Work")

#cv-entry(
  title: [Technical Staff & Research Consultant (part-time): AI & HPC],
  society: [University of Freiburg · Rechenzentrum],
  date: [15 Sep 2026 – 30 Nov 2026],
  location: [Freiburg im Breisgau, Germany],
  description: [
    - Consulting researchers on AI and HPC topics and developing infrastructure usage strategies
    - Administrating AI and HPC hardware and software infrastructure
    #job-facts(
      ([Website], ext-icon("https://uni-freiburg.de/rz/")[uni-freiburg.de/rz]),
    )
  ],
)

#cv-entry(
  title: [Research Assistant],
  society: [University of Freiburg · Digital Humanities Lab],
  date: [1 Jan 2026 – 14 Sep 2026],
  location: [Freiburg im Breisgau, Germany],
  description: [
    - Develop research tools (automatic speech transcription, large language models)
    - Set up GPU servers and maintain a modern computer lab for students and researchers
    #job-facts(
      ([Website], ext-icon("https://digital-humanities.uni-freiburg.de/")[digital-humanities.uni-freiburg.de]),
    )
  ],
)

#cv-entry(
  title: [Research Assistant],
  society: [University of Freiburg · Cognitive Science],
  date: [1 Apr 2023 – 14 Sep 2026],
  location: [Freiburg im Breisgau, Germany],
  description: [
    - Develop tools for cognitive science research
    - Extract interpretable measures from large language models to compare with neurological and psychological signals
    #job-facts(
      ([Website], ext-icon("https://uni-freiburg.de/cognition/")[uni-freiburg.de/cognition]),
      ([Contact], ext("mailto:lars.konieczny@cognition.uni-freiburg.de")[lars.konieczny\@cognition.uni-freiburg.de]),
    )
  ],
)

#cv-entry(
  title: [Research Assistant],
  society: [Universitätsklinikum Freiburg · Klinik für Psychosomatische Medizin und Psychotherapie],
  date: [1 Apr 2025 – 31 Dec 2025],
  location: [Freiburg, Germany],
  description: [
    - Develop transcription, diarization and pose estimation frameworks
    - Apply them to empiric research on verbal and non-verbal communication in therapy settings
    #job-facts(
      ([Website], ext-icon("https://www.uniklinik-freiburg.de/psychosomatik.html")[uniklinik-freiburg.de/psychosomatik]),
    )
  ],
)

#cv-entry(
  title: [Research Assistant],
  society: [University of Freiburg · Digital Humanities Lab],
  date: [15 May 2024 – 31 Mar 2025],
  location: [Freiburg im Breisgau, Germany],
  description: [
    - Develop research tools (automatic transcription, LLMs)
    - Set up a modern computer lab with Linux desktop & server environments
    #job-facts(
      ([Website], ext-icon("https://digital-humanities.uni-freiburg.de/")[digital-humanities.uni-freiburg.de]),
    )
  ],
)

#cv-section("Education")

#cv-entry(
  title: [Computer Science, MSc (ECTS: 120)],
  society: link("https://www.tf.uni-freiburg.de/en")[University of Freiburg],
  date: [1 Apr 2024 – Current],
  location: [Freiburg im Breisgau, Germany],
  description: facts(
    ([Thesis (in progress)], [Telemetry-Based Motion Compensation for UAV-Borne Radar Systems]),
  ),
)

#cv-entry(
  title: [Computer Science, BSc (ECTS: 180)],
  society: link("https://www.tf.uni-freiburg.de/en")[University of Freiburg],
  date: [1 Oct 2020 – 30 Sep 2023],
  location: [Freiburg im Breisgau, Germany],
  description: facts(
    ([Final grade], [*1,7* (US-GPA: 3.3)]),
    ([Thesis], ext-icon("https://raw.githubusercontent.com/Garbaz/bachelor-thesis/master/latex/thesis.pdf")[Embedded Probabilistic Programming in Rust]),
  ),
)

#cv-entry(
  title: [Mathematics, Electrical Engineering],
  society: link("https://www.kit.edu/english/")[Karlsruhe Institute of Technology],
  date: [1 Oct 2016 – 31 Mar 2020],
  location: [Karlsruhe, Germany],
  description: [],
)

#cv-entry(
  title: [Computer Science, Abitur (German Highschool Qualification)],
  society: link("https://www.rfgs.de/")[Richard-Fehrenbach-Gewerbeschule],
  date: [1 Sep 2013 – 31 Jul 2016],
  location: [Freiburg im Breisgau, Germany],
  description: facts(([Final grade], [*1,5* (US-GPA: 3.5)])),
)

#cv-section("Skills")

#let level(body) = text(fill: luma(110), body)

#cv-skill(type: [Programming], info: [Python, Rust, C, shell scripting])
#cv-skill(type: [Systems], info: [Linux, Git, Docker, firmware development])
#cv-skill(type: [Hardware], info: [Electronics prototyping, 3D printing, CAD, FPV drones])
#cv-skill(type: [Science], info: [Probability theory, type theory, physics simulation, cognitive science, geospatial data, RF and radar principles])
#cv-skill(type: [Languages], info: [German #level[(native)], English #level[(C2)], Japanese #level[(A1)], Chinese #level[(A1)]])
#cv-skill(type: [Interests], info: [Bouldering, hiking, music, history])
