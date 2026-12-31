# frozen_string_literal: true

require "test_helper"

module BulmaPhlex
  class Table
    class EmptyStateTest < Minitest::Test
      include TagOutputAssertions

      def test_message_replaces_the_table_and_pagination
        result = Table.new([]).call do |table|
          table.column("Name", &:name)
          table.paginate { |page| "/users?page=#{page}" }
          table.when_empty("No <users> & groups")
        end

        assert_html_equal '<div class="notification">No &lt;users&gt; &amp; groups</div>', result
      end

      def test_block_renders_custom_markup_without_a_notification
        result = Table.new([]).call do |table|
          table.when_empty { table.p(class: "help") { "No users" } }
        end

        assert_html_equal '<p class="help">No users</p>', result
      end

      def test_block_can_return_text
        result = Table.new([]).call { |table| table.when_empty { "No <users>" } }

        assert_equal "No &lt;users&gt;", result
      end

      def test_populated_table_does_not_run_the_block
        result = Table.new(["Ada"], id: "users").call do |table|
          table.when_empty { flunk "unexpected empty state" }
          table.row { |name| { id: name } }
          table.column("Name", &:itself)
        end

        assert_html_equal <<~HTML, result
          <table class="table" id="users">
            <thead><th>Name</th></thead>
            <tbody><tr id="Ada"><td>Ada</td></tr></tbody>
          </table>
        HTML
      end

      def test_loads_rows_before_checking_for_an_empty_state
        rows = []
        rows.define_singleton_method(:load) { ["Ada"] }

        result = Table.new(rows).call do |table|
          table.column("Name", &:itself)
          table.when_empty("No users")
        end

        assert_html_includes result, "<td>Ada</td>"
      end

      def test_enumerating_rows_once_preserves_the_first_record
        names = %w[Ada Grace]
        rows = Enumerator.new { |yielder| yielder << names.shift until names.empty? }

        result = Table.new(rows).call do |table|
          table.column("Name", &:itself)
          table.when_empty("No users")
        end

        assert_html_includes result, "<tbody><tr><td>Ada</td></tr><tr><td>Grace</td></tr></tbody>"
        refute_includes result, "No users"
      end
    end
  end
end
