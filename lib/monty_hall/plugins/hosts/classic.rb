# frozen_string_literal: true

require_relative 'base'

module MontyHall
  module Plugins
    module Hosts
      # Host that always reveals a losing door.
      class Classic < Base
        def reveal_doors(game_state, count: 1)
          valid = valid_reveals(game_state)
          return [] if valid.empty?

          valid.sample(count).map(&:number)
        end
      end
    end
  end
end

MontyHall::Registry::HostRegistry.register(:classic, MontyHall::Plugins::Hosts::Classic)
