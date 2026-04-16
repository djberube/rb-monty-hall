# frozen_string_literal: true

module MontyHall
  module Plugins
    module Hosts
      # Base class for host strategies.
      class Base
        def initialize(**_options)
          # Base accepts and ignores unknown options for compatibility
        end

        def reveal_doors(game_state, count: 1)
          raise NotImplementedError, "#{self.class} must implement #reveal_doors"
        end

        protected

        def valid_reveals(game_state)
          game_state.doors.reject do |door|
            door.selected? || door.open? || door.winning?
          end
        end
      end
    end
  end
end
