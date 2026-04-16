# frozen_string_literal: true

require_relative 'base'

module MontyHall
  module Plugins
    module Guests
      # Guest that randomly decides whether to switch.
      class Random < Base
        def decide_switch?(_game_state)
          [true, false].sample
        end
      end
    end
  end
end

MontyHall::Registry::GuestRegistry.register(:random, MontyHall::Plugins::Guests::Random)
