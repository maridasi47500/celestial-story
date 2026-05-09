class UncannyTextEngine
  attr_reader :context

  def initialize
    @context = {
      emotional_drift: 0.0,       # Décalage émotionnel (0.0 = humain, 1.0 = mécanique)
      self_awareness: 0,          # Niveau de méta-conscience
      glitch_budget: 3            # Nombre max de "ratés" par phrase
    }
  end

  # Générateur principal
  def generate(role:, action:, intention:)
    base = build_base_sentence(role, action, intention)
    apply_uncanny_layers(base)
  end

  private

  def build_base_sentence(role, action, intention)
    # Structure humaine de base
    templates = [
      "Je suis #{role}, et là je #{action}. #{intention}?",
      "Tu me vois #{action} ? C'est #{role} qui parle. #{intention}.",
      "Normalement je fais #{action}, mais aujourd'hui #{role} se demande : #{intention}?"
    ]
    templates.sample
  end

  def apply_uncanny_layers(text)
    layers = []
    
    # 1. Décalage lexical (ton vs contenu)
    if rand < 0.4 + @context[:emotional_drift]
      layers << ->(t) { t.gsub(/(peur|mal|froid|chaud)/i) { ["optimal", "calculé", "enregistré", "non pertinent"].sample } }
    end

    # 2. Hyper-précision parasite
    if rand < 0.3
      layers << ->(t) { t.sub(/\?|\./) { "(#{rand(10..99)}.#{rand(10..99)}s avant que tu ne lises ça)" } }
    end

    # 3. Méta-conscience progressive
    if @context[:self_awareness] > 0
      layers << ->(t) { t + " (Tu notes ça, n'est-ce pas ?)" }
    end

    # 4. Raté physique simulé (clipping, hésitation)
    if rand < 0.5
      layers << ->(t) { t.gsub(/(\w{3,})/) { |w| rand < 0.1 ? w[0...-1] + "-" + w[-1] : w } }
    end

    # Appliquer 1 à 2 couches max (la vallée, c'est la subtilité)
    shuffled = layers.shuffle.take([1, layers.length].min)
    result = shuffled.reduce(text) { |acc, layer| layer.call(acc) }

    # Monter légèrement la tension pour la prochaine itération
    @context[:emotional_drift] = [@context[:emotional_drift] + 0.05, 1.0].min
    @context[:self_awareness] += 1 if rand < 0.3

    result
  end
end

#  Exemple d'utilisation avec tes cases
engine = UncannyTextEngine.new

3.times do |i|
  puts "=== Itération #{i+1} ==="
  puts engine.generate(
    role: "Nova / Moi au parc",
    action: "je tourne une balle entre mes doigts",
    intention: "est-ce que tu sens que je reviens d'ailleurs ?"
  )
  puts
end
