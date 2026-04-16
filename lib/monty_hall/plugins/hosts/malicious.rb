# frozen_string_literal: true

require_relative 'base'

module MontyHall
  module Plugins
    module Hosts
      # Host that prefers revealing cars to make switching harmful.
      class Malicious < Base
        def reveal_doors(game_state, count: 1)
          car_doors = game_state.doors.select do |door|
            door.winning? && !door.selected? && !door.open?
          end

          if car_doors.any?
            car_doors.sample(count).map(&:number)
          else
            valid_reveals(game_state).sample(count).map(&:number)
          end
        end
      end
    end
  end
end

MontyHall::Registry::HostRegistry.register(:malicious, MontyHall::Plugins::Hosts::Malicious)
