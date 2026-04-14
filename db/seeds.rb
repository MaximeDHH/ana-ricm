# Sections régionales
[
  { numero: 1, nom: "1re Section",         siege: "Les Ulis (91)",      active: true,  email: "section1@anciens-du-ricm.org", description: "Île-de-France, Centre, Nord, Picardie, Haute-Normandie" },
  { numero: 3, nom: "Section Grand Ouest", siege: "Vannes (56)",        active: true,  email: "section3@anciens-du-ricm.org", description: "Bretagne, Basse-Normandie, Pays de Loire" },
  { numero: 4, nom: "4e Section",          siege: "Poitiers (86)",      active: true,  email: "section4@anciens-du-ricm.org", description: "Aquitaine, Limousin, Midi-Pyrénées, Poitou" },
  { numero: 5, nom: "Ex 5e Section",       siege: "Dissoute sept. 2025", active: false, email: nil,                          description: "Rhône, Alpes, Auvergne — délégués maintenus" },
  { numero: 6, nom: "Ex 6e Section",       siege: "Dissoute jan. 2026", active: false, email: nil,                           description: "Grand Est, Bourgogne-Franche-Comté" },
  { numero: 7, nom: "Ex 7e Section",       siege: "Dissoute sept. 2025", active: false, email: nil,                          description: "PACA, Corse, Languedoc-Roussillon" },
  { numero: 8, nom: "8e Section",          siege: "Île de la Réunion",  active: true,  email: "section8@anciens-du-ricm.org", description: "Île de la Réunion" },
].each { |s| Section.find_or_create_by(numero: s[:numero]).update(s) }

# Actualités
[
  {
    titre: "Dissolution des 5e et 7e sections — délégués départementaux maintenus",
    contenu: "Suite aux décisions du bureau national, les 5e et 7e sections sont officiellement dissoutes depuis septembre 2025. Des délégués départementaux assurent la continuité du lien entre les anciens de ces régions et la direction nationale.",
    date_publication: Date.new(2025, 9, 15),
    publie: true
  },
  {
    titre: "Dissolution de la 6e section — janvier 2026",
    contenu: "La 6e section (Grand Est, Bourgogne-Franche-Comté) est dissoute depuis janvier 2026. Les adhérents sont invités à se rapprocher de la direction nationale à Poitiers.",
    date_publication: Date.new(2026, 1, 10),
    publie: true
  },
  {
    titre: "Assemblée générale 2025 — compte-rendu",
    contenu: "L'assemblée générale annuelle s'est tenue à Poitiers. Les membres du bureau national ont été reconduits dans leurs fonctions. Le bilan moral et financier a été approuvé à l'unanimité.",
    date_publication: Date.new(2025, 6, 1),
    publie: true
  }
].each { |a| Actualite.find_or_create_by(titre: a[:titre]).update(a) }

# Admin par défaut
unless Admin.exists?(email: "admin@anciens-du-ricm.org")
  Admin.create!(email: "admin@anciens-du-ricm.org", password: "ricm1930!")
  puts "Admin créé — email: admin@anciens-du-ricm.org / mdp: ricm1930!"
end

puts "Seeds OK — #{Section.count} sections, #{Actualite.count} actualités, #{Admin.count} admin"
