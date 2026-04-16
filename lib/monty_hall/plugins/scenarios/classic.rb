# frozen_string_literal: true

require_relative 'base'

module MontyHall
  module Plugins
    module Scenarios
      # Classic 3-door, 1-car scenario.
      class Classic < Base
        def setup
          prizes = [Models::Car.new, Models::Goat.new, Models::Goat.new]
          create_doors(prizes)
        end

        def door_count
          3
        end

        def winning_door_count
          1
        end
      end
    end
  end
end

MontyHall::Registry::ScenarioRegistry.register(:classic, MontyHall::Plugins::Scenarios::Classic)
