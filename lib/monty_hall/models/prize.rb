# frozen_string_literal: true

module MontyHall
  module Models
    # Base class for prizes behind doors.
    class Prize
      attr_reader :name

      def initialize(name:)
        @name = name
      end

      def winning?
        raise NotImplementedError, "#{self.class} must implement #winning?"
      end
    end
  end
end
