# frozen_string_literal: true

require_relative 'base'

module MontyHall
  module Plugins
    module Guests
      # Guest that only switches if the host reveals a goat (losing door).
      # This guest is suspicious when the host reveals a winning door,
      # reasoning that switching would be a mistake if a car was shown.
      class SwitchOnGoat < Base
        def decide_switch?(game_state)
          revealed_doors = game_state.revealed_doors.map do |door_number|
            game_state.doors.find { |d| d.number == door_number }
          end

          revealed_doors.any? { |door| !door.winning? }
        end
      end
    end
  end
end

MontyHall::Registry::GuestRegistry.register(:switch_on_goat, MontyHall::Plugins::Guests::SwitchOnGoat)
