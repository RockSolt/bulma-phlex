# frozen_string_literal: true

module BulmaPhlex
  # Base component for all BulmaPhlex components.
  #
  # Inherits from `Phlex::HTML` and provides common utility methods shared across all components.
  #
  class Base < Phlex::HTML
    # The `with_content` method (and its corresponding class method) is new in Phlex 3.0 and is
    # used to handle a block, which is no longer valid at initialization.
    #
    # When this library requires Phlex 3.0 (or a 2.4 release includes the methods), these methods
    # can be removed.
    #
    # https://github.com/yippee-fun/phlex/pull/1104
    unless method_defined?(:with_content)

      def self.with_content(*, **, &)
        new(*, **).with_content(&)
      end

      def with_content(&block)
        raise(Phlex::ArgumentError, "with_content requires a block.") unless block

        @_content_block = block
        self
      end
    end
  end
end
