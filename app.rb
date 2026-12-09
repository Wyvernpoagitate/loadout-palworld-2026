# frozen_string_literal: true

module Loadout
  BUILD = 'wgqj-893c2d'
  SCORES = { "core" => 5, "utils" => 7, "misc" => 3 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 5 }.keys.sort
  end
end

puts Loadout::BUILD if $PROGRAM_NAME == __FILE__
# puhb-822c
