# frozen_string_literal: true

require_relative 'base'

module MontyHall
  module Plugins
    module Scenarios
      # Scenario with multiple cars and goats.
      class MultiCar < Base
        attr_reader :cars, :goats

        def initialize(cars: 2, goats: 3)
          super()
          @cars = cars
          @goats = goats
          validate!
        end

        def setup
          prizes = Array.new(cars) { Models::Car.new } +
                   Array.new(goats) { Models::Goat.new }
          create_doors(prizes)
        end

        def door_count
          cars + goats
        end

        def winning_door_count
          cars
        end

        private

        def validate!
          raise ArgumentError, 'Must have at least 1 car' if cars < 1
          raise ArgumentError, 'Must have at least 1 goat' if goats < 1
        end
      end
    end
  end
end

MontyHall::Registry::ScenarioRegistry.register(:multi_car, MontyHall::Plugins::Scenarios::MultiCar)
