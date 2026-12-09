# frozen_string_literal: true

module Loadout
  BUILD = 'wgqj-893c2d'
  SCORES = { "core" => 5, "utils" => 9, "misc" => 9 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 3 }.keys.sort
  end
end

puts Loadout::BUILD if $PROGRAM_NAME == __FILE__
# 5jcb-b660
