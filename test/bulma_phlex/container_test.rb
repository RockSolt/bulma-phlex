# frozen_string_literal: true

require "test_helper"

module BulmaPhlex
  class ContainerTest < Minitest::Test
    include TagOutputAssertions

    def test_default_container
      assert_equal '<div class="container"></div>', Container.new.call
    end

    def test_renders_block_content
      component = Container.new
      result = component.call { |container| container.p { "Content" } }

      assert_html_equal '<div class="container"><p>Content</p></div>', result
    end

    def test_constrain_from_breakpoints
      {
        desktop: "container",
        widescreen: "container is-widescreen",
        fullhd: "container is-fullhd"
      }.each do |breakpoint, classes|
        [breakpoint, breakpoint.to_s].each do |value|
          component = Container.new(constrain_from: value)
          assert_html_equal %(<div class="#{classes}"></div>), component.call
        end
      end
    end

    def test_max_width_presets
      %i[tablet desktop widescreen].each do |breakpoint|
        [breakpoint, breakpoint.to_s].each do |value|
          component = Container.new(max_width: value)
          assert_html_equal %(<div class="container is-max-#{breakpoint}"></div>), component.call
        end
      end
    end

    def test_fluid_container
      assert_equal '<div class="container is-fluid"></div>', Container.new(fluid: true).call
    end

    def test_merges_custom_classes_and_forwards_html_attributes
      component = Container.new(
        max_width: :desktop, class: "modal-content", id: "content", data: { role: "example" }
      )
      html = component.call

      assert_html_equal <<~HTML, html
        <div class="container is-max-desktop modal-content" id="content" data-role="example"></div>
      HTML
    end

    def test_rejects_invalid_constrain_from
      [:tablet, :invalid, "is-fullhd", false].each do |value|
        error = assert_raises(ArgumentError) { Container.new(constrain_from: value) }

        assert_match(/constrain_from must be/, error.message)
      end
    end

    def test_rejects_invalid_max_width
      [:fullhd, :invalid, "is-max-desktop", false].each do |value|
        error = assert_raises(ArgumentError) { Container.new(max_width: value) }

        assert_match(/max_width must be/, error.message)
      end
    end

    def test_rejects_non_boolean_fluid
      [nil, "true", :fluid, 1].each do |value|
        assert_raises(ArgumentError) { Container.new(fluid: value) }
      end
    end

    def test_rejects_conflicting_sizing_strategies
      [
        { constrain_from: :fullhd, max_width: :tablet },
        { constrain_from: :desktop, max_width: :desktop },
        { constrain_from: :widescreen, fluid: true },
        { max_width: :desktop, fluid: true },
        { constrain_from: :fullhd, max_width: :desktop, fluid: true }
      ].each do |options|
        error = assert_raises(ArgumentError) { Container.new(**options) }

        assert_match(/mutually exclusive/, error.message)
      end
    end
  end
end
