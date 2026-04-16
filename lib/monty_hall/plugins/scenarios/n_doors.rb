# frozen_string_literal: true

require_relative 'base'

module MontyHall
  module Plugins
    module Scenarios
      # Scenario with configurable door and car count.
      class NDoors < Base
        attr_reader :doors, :cars

        def initialize(doors: 3, cars: 1)
          super()
          @doors = doors
          @cars = cars
          validate!
        end

        def setup
          prizes = Array.new(cars) { Models::Car.new } +
                   Array.new(doors - cars) { Models::Goat.new }
          create_doors(prizes)
        end

        def door_count
          @doors
        end

        def winning_door_count
          @cars
        end

        private

        def validate!
          raise ArgumentError, 'Must have at least 3 doors' if doors < 3
          raise ArgumentError, 'Must have at least 1 car' if cars < 1
          raise ArgumentError, 'Cars must be fewer than doors' if cars >= doors
        end
      end
    end
  end
end

MontyHall::Registry::ScenarioRegistry.register(:n_doors, MontyHall::Plugins::Scenarios::NDoors)
