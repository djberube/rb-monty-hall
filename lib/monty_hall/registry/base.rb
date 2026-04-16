# frozen_string_literal: true

module MontyHall
  module Registry
    # Base class for plugin registries.
    class Base
      class << self
        def register(name, klass)
          registry[name.to_sym] = klass
        end

        def get(name)
          registry[name.to_sym]
        end

        def list
          registry.keys
        end

        def create(name, **options)
          klass = get(name)
          raise ArgumentError, "Unknown #{registry_type}: #{name}" unless klass

          klass.new(**options)
        end

        private

        def registry
          @registry ||= {}
        end

        def registry_type
          name.split('::').last.sub('Registry', '').downcase
        end
      end
    end
  end
end
