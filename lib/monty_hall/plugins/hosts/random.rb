# frozen_string_literal: true

require_relative 'base'

module MontyHall
  module Plugins
    module Hosts
      # Host that randomly reveals any non-selected door.
      class Random < Base
        def reveal_doors(game_state, count: 1)
          available = game_state.doors.reject do |door|
            door.selected? || door.open?
          end
          return [] if available.empty?

          available.shuffle.take(count).map(&:number)
        end
      end
    end
  end
end

MontyHall::Registry::HostRegistry.register(:random, MontyHall::Plugins::Hosts::Random)
