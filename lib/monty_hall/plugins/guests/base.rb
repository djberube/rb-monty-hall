# frozen_string_literal: true

module MontyHall
  module Plugins
    module Guests
      # Base class for guest strategies.
      class Base
        def initialize(**_options)
          # Base accepts and ignores unknown options for compatibility
        end

        def make_initial_choice(game_state)
          game_state.doors.sample.number
        end

        def decide_switch?(game_state)
          raise NotImplementedError, "#{self.class} must implement #decide_switch?"
        end
      end
    end
  end
end
