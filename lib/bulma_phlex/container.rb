# frozen_string_literal: true

module BulmaPhlex
  # Renders a responsive, horizontally centered [Bulma container](https://bulma.io/documentation/layout/container/).
  #
  # With no sizing options, uses Bulma's default responsive container widths.
  # Sizing strategies are mutually exclusive:
  # - constrain_from: :desktop (the default behavior), :widescreen, or :fullhd
  #   leaves the width unconstrained below that breakpoint.
  # - max_width: :tablet, :desktop, or :widescreen caps the responsive width.
  # - fluid: true removes the maximum width and adds horizontal padding.
  #
  # Sizing values accept symbols or strings. Additional HTML attributes are
  # forwarded to the div, with custom classes merged into the container classes.
  #
  #   render BulmaPhlex::Container.new(max_width: :desktop) do
  #     p { "Content" }
  #   end
  class Container < BulmaPhlex::Base
    # **Parameters**
    #
    # - `constrain_from` — Optional breakpoint to constrain the container width from (desktop, widescreen, fullhd)
    # - `max_width` — Optional breakpoint to set the maximum container width (tablet, desktop, widescreen)
    # - `fluid` — Optional boolean to make the container fluid (removes max width and adds horizontal padding)
    # - `**html_attributes` — Optional hash of additional HTML attributes to add to the container div
    def self.new(constrain_from: nil, max_width: nil, fluid: false, **html_attributes)
      super
    end

    def initialize(constrain_from: nil, max_width: nil, fluid: false, **html_attributes)
      @constrain_from = validate_size(:constrain_from, constrain_from, %w[desktop widescreen fullhd])
      @max_width = validate_size(:max_width, max_width, %w[tablet desktop widescreen])

      raise ArgumentError, "fluid must be true or false" unless [true, false].include?(fluid)

      if [@constrain_from, @max_width, fluid || nil].compact.length > 1
        raise ArgumentError, "constrain_from, max_width, and fluid: true are mutually exclusive"
      end

      @fluid = fluid
      @html_attributes = html_attributes
    end

    def view_template(&)
      div(**mix({ class: container_classes }, @html_attributes), &)
    end

    private

    def container_classes
      classes = ["container"]
      classes << "is-#{@constrain_from}" if @constrain_from && @constrain_from != "desktop"
      classes << "is-max-#{@max_width}" if @max_width
      classes << "is-fluid" if @fluid
      classes
    end

    def validate_size(name, value, allowed)
      return if value.nil?
      return value.to_s if (value.is_a?(Symbol) || value.is_a?(String)) && allowed.include?(value.to_s)

      raise ArgumentError, "#{name} must be one of #{allowed.join(", ")}, or nil"
    end
  end
end
