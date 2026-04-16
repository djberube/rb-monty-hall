# frozen_string_literal: true

require_relative 'prize'

module MontyHall
  module Models
    # A losing prize (the goat).
    class Goat < Prize
      def initialize
        super(name: 'Goat')
      end

      def winning?
        false
      end
    end
  end
end
