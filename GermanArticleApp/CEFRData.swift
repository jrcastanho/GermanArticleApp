// CEFRData.swift

import Foundation

struct CEFRData {
    static let levels: [Level] = [
        // MARK: - A1 Level (42 words)
        Level(name: "A1", decks: [
            Deck(name: "Greetings & People", iconName: "person.wave.2.fill", words: [
                Word(german: "Name", english: "name", article: "der"), Word(german: "Tag", english: "day", article: "der"), Word(german: "Mann", english: "man", article: "der"), Word(german: "Frau", english: "woman", article: "die"), Word(german: "Freund", english: "friend (male)", article: "der"), Word(german: "Mensch", english: "person", article: "der")
            ]),
            Deck(name: "Family", iconName: "house.fill", words: [
                Word(german: "Familie", english: "family", article: "die"), Word(german: "Mutter", english: "mother", article: "die"), Word(german: "Vater", english: "father", article: "der"), Word(german: "Eltern", english: "parents", article: "die"), Word(german: "Kind", english: "child", article: "das"), Word(german: "Sohn", english: "son", article: "der"), Word(german: "Tochter", english: "daughter", article: "die"), Word(german: "Bruder", english: "brother", article: "der"), Word(german: "Schwester", english: "sister", article: "die")
            ]),
            Deck(name: "Food & Drink", iconName: "fork.knife", words: [
                Word(german: "Apfel", english: "apple", article: "der"), Word(german: "Brot", english: "bread", article: "das"), Word(german: "Wasser", english: "water", article: "das"), Word(german: "Kaffee", english: "coffee", article: "der"), Word(german: "Tee", english: "tea", article: "der"), Word(german: "Käse", english: "cheese", article: "der"), Word(german: "Saft", english: "juice", article: "der"), Word(german: "Ei", english: "egg", article: "das"), Word(german: "Salz", english: "salt", article: "das")
            ]),
            Deck(name: "At Home", iconName: "bed.double.fill", words: [
                Word(german: "Haus", english: "house", article: "das"), Word(german: "Wohnung", english: "apartment", article: "die"), Word(german: "Zimmer", english: "room", article: "das"), Word(german: "Küche", english: "kitchen", article: "die"), Word(german: "Bad", english: "bathroom", article: "das"), Word(german: "Bett", english: "bed", article: "das"), Word(german: "Tisch", english: "table", article: "der"), Word(german: "Stuhl", english: "chair", article: "der"), Word(german: "Fenster", english: "window", article: "das")
            ]),
            Deck(name: "Time", iconName: "calendar", words: [
                Word(german: "Zeit", english: "time", article: "die"), Word(german: "Uhr", english: "clock", article: "die"), Word(german: "Woche", english: "week", article: "die"), Word(german: "Monat", english: "month", article: "der"), Word(german: "Jahr", english: "year", article: "das"), Word(german: "Morgen", english: "morning", article: "der"), Word(german: "Abend", english: "evening", article: "der"), Word(german: "Nacht", english: "night", article: "die")
            ])
        ]),
        // MARK: - A2 Level (46 words)
        Level(name: "A2", decks: [
            Deck(name: "Shopping & City", iconName: "cart.fill", words: [
                Word(german: "Geschäft", english: "store", article: "das"), Word(german: "Markt", english: "market", article: "der"), Word(german: "Preis", english: "price", article: "der"), Word(german: "Geld", english: "money", article: "das"), Word(german: "Bahnhof", english: "train station", article: "der"), Word(german: "Flughafen", english: "airport", article: "der"), Word(german: "Hotel", english: "hotel", article: "das"), Word(german: "Restaurant", english: "restaurant", article: "das"), Word(german: "Stadt", english: "city", article: "die"), Word(german: "Bank", english: "bank", article: "die")
            ]),
            Deck(name: "Work & Profession", iconName: "briefcase.fill", words: [
                Word(german: "Beruf", english: "profession", article: "der"), Word(german: "Arbeit", english: "work", article: "die"), Word(german: "Kollege", english: "colleague (m)", article: "der"), Word(german: "Büro", english: "office", article: "das"), Word(german: "Firma", english: "company", article: "die"), Word(german: "Termin", english: "appointment", article: "der"), Word(german: "Gehalt", english: "salary", article: "das"), Word(german: "Vertrag", english: "contract", article: "der")
            ]),
            Deck(name: "Health & Body", iconName: "heart.fill", words: [
                Word(german: "Körper", english: "body", article: "der"), Word(german: "Kopf", english: "head", article: "der"), Word(german: "Arm", english: "arm", article: "der"), Word(german: "Bein", english: "leg", article: "das"), Word(german: "Hand", english: "hand", article: "die"), Word(german: "Fuß", english: "foot", article: "der"), Word(german: "Arzt", english: "doctor", article: "der"), Word(german: "Krankenhaus", english: "hospital", article: "das"), Word(german: "Auge", english: "eye", article: "das"), Word(german: "Mund", english: "mouth", article: "der")
            ]),
            Deck(name: "Travel & Transport", iconName: "airplane", words: [
                Word(german: "Reise", english: "journey", article: "die"), Word(german: "Zug", english: "train", article: "der"), Word(german: "Auto", english: "car", article: "das"), Word(german: "Fahrrad", english: "bicycle", article: "das"), Word(german: "Bus", english: "bus", article: "der"), Word(german: "Straße", english: "street", article: "die"), Word(german: "Ticket", english: "ticket", article: "das"), Word(german: "Koffer", english: "suitcase", article: "der"), Word(german: "Flug", english: "flight", article: "der")
            ]),
            Deck(name: "Clothing", iconName: "tshirt.fill", words: [
                Word(german: "Kleidung", english: "clothing", article: "die"), Word(german: "Hose", english: "pants", article: "die"), Word(german: "Hemd", english: "shirt", article: "das"), Word(german: "Jacke", english: "jacket", article: "die"), Word(german: "Schuh", english: "shoe", article: "der"), Word(german: "Rock", english: "skirt", article: "der"), Word(german: "Hut", english: "hat", article: "der"), Word(german: "Mantel", english: "coat", article: "der"), Word(german: "Kleid", english: "dress", article: "das")
            ])
        ]),
        // MARK: - B1 Level (55 words)
        Level(name: "B1", decks: [
            Deck(name: "Media & News", iconName: "newspaper.fill", words: [
                Word(german: "Zeitung", english: "newspaper", article: "die"), Word(german: "Nachricht", english: "news/message", article: "die"), Word(german: "Fernseher", english: "TV set", article: "der"), Word(german: "Film", english: "movie", article: "der"), Word(german: "Musik", english: "music", article: "die"), Word(german: "Buch", english: "book", article: "das"), Word(german: "Internet", english: "internet", article: "das"), Word(german: "Radio", english: "radio", article: "das"), Word(german: "Artikel", english: "article", article: "der")
            ]),
            Deck(name: "Education", iconName: "graduationcap.fill", words: [
                Word(german: "Schule", english: "school", article: "die"), Word(german: "Universität", english: "university", article: "die"), Word(german: "Student", english: "student (m)", article: "der"), Word(german: "Professor", english: "professor (m)", article: "der"), Word(german: "Prüfung", english: "exam", article: "die"), Word(german: "Fach", english: "subject", article: "das"), Word(german: "Hausaufgabe", english: "homework", article: "die"), Word(german: "Note", english: "grade", article: "die"), Word(german: "Unterricht", english: "lesson/class", article: "der")
            ]),
            Deck(name: "Feelings & Opinions", iconName: "text.bubble.fill", words: [
                Word(german: "Gefühl", english: "feeling", article: "das"), Word(german: "Liebe", english: "love", article: "die"), Word(german: "Angst", english: "fear", article: "die"), Word(german: "Glück", english: "happiness/luck", article: "das"), Word(german: "Meinung", english: "opinion", article: "die"), Word(german: "Idee", english: "idea", article: "die"), Word(german: "Problem", english: "problem", article: "das"), Word(german: "Wunsch", english: "wish", article: "der"), Word(german: "Traum", english: "dream", article: "der")
            ]),
            Deck(name: "Environment", iconName: "leaf.fill", words: [
                Word(german: "Umwelt", english: "environment", article: "die"), Word(german: "Natur", english: "nature", article: "die"), Word(german: "Baum", english: "tree", article: "der"), Word(german: "Fluss", english: "river", article: "der"), Word(german: "Berg", english: "mountain", article: "der"), Word(german: "Wetter", english: "weather", article: "das"), Word(german: "Sonne", english: "sun", article: "die"), Word(german: "Mond", english: "moon", article: "der"), Word(german: "Stern", english: "star", article: "der"), Word(german: "Wald", english: "forest", article: "der")
            ]),
            Deck(name: "Abstract Concepts", iconName: "brain.head.profile", words: [
                Word(german: "Grund", english: "reason", article: "der"), Word(german: "Teil", english: "part", article: "der"), Word(german: "Weg", english: "way/path", article: "der"), Word(german: "Art", english: "type/kind", article: "die"), Word(german: "Zukunft", english: "future", article: "die"), Word(german: "Vergangenheit", english: "past", article: "die"), Word(german: "Gegenwart", english: "present", article: "die"), Word(german: "Unterschied", english: "difference", article: "der"), Word(german: "Vorteil", english: "advantage", article: "der"), Word(german: "Nachteil", english: "disadvantage", article: "der"), Word(german: "Anfang", english: "beginning", article: "der"), Word(german: "Ende", english: "end", article: "das")
            ])
        ]),
        // MARK: - B2 Level (60 words)
        Level(name: "B2", decks: [
            Deck(name: "Politics & Society", iconName: "building.columns.fill", words: [
                Word(german: "Regierung", english: "government", article: "die"), Word(german: "Gesetz", english: "law", article: "das"), Word(german: "Wahl", english: "election", article: "die"), Word(german: "Gesellschaft", english: "society", article: "die"), Word(german: "Wirtschaft", english: "economy", article: "die"), Word(german: "Bürger", english: "citizen", article: "der"), Word(german: "Steuer", english: "tax", article: "die"), Word(german: "Macht", english: "power/might", article: "die"), Word(german: "Krieg", english: "war", article: "der"), Word(german: "Frieden", english: "peace", article: "der")
            ]),
            Deck(name: "Culture & Art", iconName: "theatermasks.fill", words: [
                Word(german: "Kultur", english: "culture", article: "die"), Word(german: "Kunst", english: "art", article: "die"), Word(german: "Geschichte", english: "history", article: "die"), Word(german: "Literatur", english: "literature", article: "die"), Word(german: "Theater", english: "theater", article: "das"), Word(german: "Konzert", english: "concert", article: "das"), Word(german: "Museum", english: "museum", article: "das"), Word(german: "Musik", english: "music", article: "die"), Word(german: "Ausstellung", english: "exhibition", article: "die")
            ]),
            Deck(name: "Technology & Science", iconName: "desktopcomputer", words: [
                Word(german: "Technik", english: "technology", article: "die"), Word(german: "Wissenschaft", english: "science", article: "die"), Word(german: "Computer", english: "computer", article: "der"), Word(german: "Forschung", english: "research", article: "die"), Word(german: "Entwicklung", english: "development", article: "die"), Word(german: "Maschine", english: "machine", article: "die"), Word(german: "Fortschritt", english: "progress", article: "der"), Word(german: "Erfindung", english: "invention", article: "die")
            ]),
            Deck(name: "Work & Career", iconName: "chart.bar.xaxis", words: [
                Word(german: "Karriere", english: "career", article: "die"), Word(german: "Erfolg", english: "success", article: "der"), Word(german: "Projekt", english: "project", article: "das"), Word(german: "Team", english: "team", article: "das"), Word(german: "Chef", english: "boss", article: "der"), Word(german: "Besprechung", english: "meeting", article: "die"), Word(german: "Aufgabe", english: "task", article: "die"), Word(german: "Verantwortung", english: "responsibility", article: "die")
            ]),
            Deck(name: "Advanced Concepts", iconName: "lightbulb.fill", words: [
                Word(german: "Bedingung", english: "condition", article: "die"), Word(german: "Möglichkeit", english: "possibility", article: "die"), Word(german: "Wirklichkeit", english: "reality", article: "die"), Word(german: "Grundlage", english: "basis/foundation", article: "die"), Word(german: "Ziel", english: "goal/aim", article: "das"), Word(german: "Zweck", english: "purpose", article: "der"), Word(german: "Wert", english: "value", article: "der"), Word(german: "Sinn", english: "meaning/sense", article: "der"), Word(german: "Bereich", english: "area/field", article: "der"), Word(german: "Rahmen", english: "frame/scope", article: "der"), Word(german: "Eindruck", english: "impression", article: "der"), Word(german: "Ausdruck", english: "expression", article: "der"), Word(german: "Vergleich", english: "comparison", article: "der"), Word(german: "Zusammenhang", english: "context/connection", article: "der"), Word(german: "Einfluss", english: "influence", article: "der")
            ])
        ]),
        // MARK: - C1 Level (65 words)
        Level(name: "C1", decks: [
            Deck(name: "Academia & Research", iconName: "books.vertical.fill", words: [
                Word(german: "Studie", english: "study/paper", article: "die"), Word(german: "Analyse", english: "analysis", article: "die"), Word(german: "Theorie", english: "theory", article: "die"), Word(german: "Begriff", english: "term/concept", article: "der"), Word(german: "Kontext", english: "context", article: "der"), Word(german: "Erkenntnis", english: "insight/finding", article: "die"), Word(german: "Quelle", english: "source", article: "die"), Word(german: "Fakultät", english: "faculty", article: "die"), Word(german: "Abhandlung", english: "treatise/paper", article: "die"), Word(german: "Dissertation", english: "dissertation", article: "die")
            ]),
            Deck(name: "Law & Justice", iconName: "scalemass.fill", words: [
                Word(german: "Recht", english: "law/right", article: "das"), Word(german: "Gericht", english: "court", article: "das"), Word(german: "Anwalt", english: "lawyer", article: "der"), Word(german: "Richter", english: "judge", article: "der"), Word(german: "Urteil", english: "verdict/judgment", article: "das"), Word(german: "Gerechtigkeit", english: "justice", article: "die"), Word(german: "Klage", english: "lawsuit", article: "die"), Word(german: "Beweis", english: "proof/evidence", article: "der")
            ]),
            Deck(name: "Philosophy & Thought", iconName: "brain", words: [
                Word(german: "Gedanke", english: "thought", article: "der"), Word(german: "Bewusstsein", english: "consciousness", article: "das"), Word(german: "Existenz", english: "existence", article: "die"), Word(german: "Prinzip", english: "principle", article: "das"), Word(german: "Ethik", english: "ethics", article: "die"), Word(german: "Logik", english: "logic", article: "die"), Word(german: "Vernunft", english: "reason", article: "die"), Word(german: "Zweifel", english: "doubt", article: "der")
            ]),
            Deck(name: "The Arts & Aesthetics", iconName: "paintbrush.pointed.fill", words: [
                Word(german: "Ästhetik", english: "aesthetics", article: "die"), Word(german: "Darstellung", english: "representation", article: "die"), Word(german: "Epoche", english: "epoch/era", article: "die"), Word(german: "Gattung", english: "genre", article: "die"), Word(german: "Meisterwerk", english: "masterpiece", article: "das"), Word(german: "Perspektive", english: "perspective", article: "die"), Word(german: "Stil", english: "style", article: "der"), Word(german: "Symbol", english: "symbol", article: "das")
            ]),
            Deck(name: "Complex Emotions & States", iconName: "staroflife.shield.fill", words: [
                Word(german: "Begeisterung", english: "enthusiasm", article: "die"), Word(german: "Enttäuschung", english: "disappointment", article: "die"), Word(german: "Sehnsucht", english: "longing/yearning", article: "die"), Word(german: "Verzweiflung", english: "despair", article: "die"), Word(german: "Zuversicht", english: "confidence", article: "die"), Word(german: "Gelassenheit", english: "serenity/composure", article: "die"), Word(german: "Neugier", english: "curiosity", article: "die"), Word(german: "Einsamkeit", english: "loneliness", article: "die"), Word(german: "Geborgenheit", english: "sense of security", article: "die")
            ]),
            Deck(name: "Bureaucracy", iconName: "archivebox.fill", words: [
                Word(german: "Antrag", english: "application/request", article: "der"), Word(german: "Behörde", english: "authority/agency", article: "die"), Word(german: "Genehmigung", english: "permit/approval", article: "die"), Word(german: "Formular", english: "form", article: "das"), Word(german: "Verfahren", english: "procedure/process", article: "das"), Word(german: "Vorschrift", english: "regulation", article: "die"), Word(german: "Zuständigkeit", english: "responsibility/jurisdiction", article: "die"), Word(german: "Nachweis", english: "proof/verification", article: "der")
            ])
        ]),
        // MARK: - C2 Level (70 words)
        Level(name: "C2", decks: [
            Deck(name: "Nuanced Concepts", iconName: "wand.and.stars", words: [
                Word(german: "Ambiguität", english: "ambiguity", article: "die"), Word(german: "Diskurs", english: "discourse", article: "der"), Word(german: "Paradigma", english: "paradigm", article: "das"), Word(german: "Sachverhalt", english: "facts of a case", article: "der"), Word(german: "Verhältnis", english: "relationship/ratio", article: "das"), Word(german: "Wechselwirkung", english: "interaction", article: "die"), Word(german: "Eigenschaft", english: "quality/characteristic", article: "die"), Word(german: "Gegebenheit", english: "given fact/circumstance", article: "die")
            ]),
            Deck(name: "Linguistics & Rhetoric", iconName: "text.book.closed.fill", words: [
                Word(german: "Metapher", english: "metaphor", article: "die"), Word(german: "Rhetorik", english: "rhetoric", article: "die"), Word(german: "Semantik", english: "semantics", article: "die"), Word(german: "Syntax", english: "syntax", article: "die"), Word(german: "Konnotation", english: "connotation", article: "die"), Word(german: "Dialekt", english: "dialect", article: "der"), Word(german: "Jargon", english: "jargon", article: "der")
            ]),
            Deck(name: "Advanced Society", iconName: "person.2.crop.square.stack.fill", words: [
                Word(german: "Hegemonie", english: "hegemony", article: "die"), Word(german: "Pluralismus", english: "pluralism", article: "der"), Word(german: "Säkularisierung", english: "secularization", article: "die"), Word(german: "Gefüge", english: "structure/framework", article: "das"), Word(german: "Leitbild", english: "role model/ideal", article: "das"), Word(german: "Souplesse", english: "finesse/smoothness", article: "die"), Word(german: "Missstand", english: "grievance/injustice", article: "der")
            ]),
            Deck(name: "Formal & Official Terms", iconName: "doc.text.fill", words: [
                Word(german: "Befugnis", english: "authority/power", article: "die"), Word(german: "Ermessen", english: "discretion", article: "das"), Word(german: "Sachverständige", english: "expert (f)", article: "die"), Word(german: "Mandat", english: "mandate", article: "das"), Word(german: "Protokoll", english: "protocol/minutes", article: "das"), Word(german: "Präzedenzfall", english: "precedent", article: "der"), Word(german: "Rechtssprechung", english: "jurisprudence", article: "die")
            ]),
            Deck(name: "Literary & Archaic", iconName: "scroll.fill", words: [
                Word(german: "Ode", english: "ode", article: "die"), Word(german: "Epos", english: "epic poem", article: "das"), Word(german: "Fabel", english: "fable", article: "die"), Word(german: "Mär", english: "tale/rumor (archaic)", article: "die"), Word(german: "Minne", english: "courtly love (archaic)", article: "die"), Word(german: "Wonne", english: "bliss/delight (poetic)", article: "die"), Word(german: "Oheim", english: "uncle (archaic)", article: "der")
            ]),
            Deck(name: "Economics & Finance", iconName: "dollarsign.circle.fill", words: [
                Word(german: "Insolvenz", english: "insolvency", article: "die"), Word(german: "Rendite", english: "return/yield", article: "die"), Word(german: "Konjunktur", english: "economic cycle", article: "die"), Word(german: "Bruttoinlandsprodukt", english: "Gross Domestic Product (GDP)", article: "das"), Word(german: "Deflation", english: "deflation", article: "die"), Word(german: "Währung", english: "currency", article: "die"), Word(german: "Aktie", english: "share/stock", article: "die")
            ]),
            Deck(name: "The Human Condition", iconName: "figure.mind.and.body", words: [
                Word(german: "Vergänglichkeit", english: "transience", article: "die"), Word(german: "Melancholie", english: "melancholy", article: "die"), Word(german: "Empathie", english: "empathy", article: "die"), Word(german: "Resilienz", english: "resilience", article: "die"), Word(german: "Instinkt", english: "instinct", article: "der"), Word(german: "Intellekt", english: "intellect", article: "der"), Word(german: "Charisma", english: "charisma", article: "das"), Word(german: "Dilemma", english: "dilemma", article: "das"), Word(german: "Schicksal", english: "fate/destiny", article: "das")
            ])
        ])
    ]
}
