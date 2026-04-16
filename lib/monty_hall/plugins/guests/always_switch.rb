# frozen_string_literal: true

require_relative 'base'

module MontyHall
  module Plugins
    module Guests
      # Guest that always switches doors when offered.
      class AlwaysSwitch < Base
        def decide_switch?(_game_state)
          true
        end
      end
    end
  end
end

MontyHall::Registry::GuestRegistry.register(:always_switch, MontyHall::Plugins::Guests::AlwaysSwitch)
