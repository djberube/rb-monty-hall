# frozen_string_literal: true

require_relative 'base'

module MontyHall
  module Plugins
    module Guests
      # Guest that only switches if the host reveals a car (winning door).
      # This guest reasons that if a car was revealed, their original choice
      # might not be the only winning door, so they switch.
      class SwitchOnCar < Base
        def decide_switch?(game_state)
          revealed_doors = game_state.revealed_doors.map do |door_number|
            game_state.doors.find { |d| d.number == door_number }
          end

          revealed_doors.any?(&:winning?)
        end
      end
    end
  end
end

MontyHall::Registry::GuestRegistry.register(:switch_on_car, MontyHall::Plugins::Guests::SwitchOnCar)
