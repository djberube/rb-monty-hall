# frozen_string_literal: true

module MontyHall
  module Plugins
    module Scenarios
      # Base class for game scenarios.
      class Base
        def initialize(**_options)
          # Base accepts and ignores unknown options for compatibility
        end

        def setup
          raise NotImplementedError, "#{self.class} must implement #setup"
        end

        def door_count
          raise NotImplementedError, "#{self.class} must implement #door_count"
        end

        def winning_door_count
          raise NotImplementedError, "#{self.class} must implement #winning_door_count"
        end

        def description
          "#{door_count} doors, #{winning_door_count} car(s)"
        end

        protected

        def create_doors(prizes)
          prizes.shuffle.each_with_index.map do |prize, index|
            Models::Door.new(number: index, prize: prize)
          end
        end
      end
    end
  end
end
