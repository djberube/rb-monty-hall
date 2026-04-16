# frozen_string_literal: true

require_relative 'base'

module MontyHall
  module Plugins
    module Guests
      # Guest that never switches doors.
      class NeverSwitch < Base
        def decide_switch?(_game_state)
          false
        end
      end
    end
  end
end

MontyHall::Registry::GuestRegistry.register(:never_switch, MontyHall::Plugins::Guests::NeverSwitch)
