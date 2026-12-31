[![Gem Version](https://badge.fury.io/rb/bulma-phlex.svg)](https://badge.fury.io/rb/bulma-phlex)
[![Tests](https://github.com/RockSolt/bulma-phlex/actions/workflows/test.yml/badge.svg)](https://github.com/RockSolt/bulma-phlex/actions/workflows/test.yml)
[![RuboCop](https://github.com/RockSolt/bulma-phlex/actions/workflows/rubocop.yml/badge.svg)](https://github.com/RockSolt/bulma-phlex/actions/workflows/rubocop.yml)

# Bulma Components Built with Phlex

This gem provides a set of ready-to-use [Phlex](https://github.com/phlex-ruby/phlex) components for common [Bulma](https://bulma.io/) components and elements, making it easy to build beautiful, responsive interfaces with a clean, Ruby-focused API.

## Table of Contents

- [Installation](#installation)
- [Configuration](#configuration)
- [Usage](#usage)
  - [Breadcrumb](#breadcrumb)
  - [Button](#button)
  - [Card](#card)
  - [Columns](#columns)
  - [Container](#container)
  - [Dropdown](#dropdown)
  - [File Upload](#file-upload)
  - [Form Field](#form-field)
  - [Grid](#grid)
  - [Hero](#hero)
  - [Icon](#icon)
  - [Image](#image)
  - [Level](#level)
  - [Media Object](#media-object)
  - [Menu](#menu)
  - [Message](#message)
  - [Modal](#modal)
  - [NavigationBar](#navigationbar)
  - [Notification](#notification)
  - [Pagination](#pagination)
  - [Progress Bar](#progress-bar)
  - [Table](#table)
  - [Tabs](#tabs)
  - [Tag](#tag)
  - [Title and Subtitle](#title-and-subtitle)
- [Development](#development)
- [Contributing](#contributing)
- [License](#license)
- [Credits](#credits)

## Installation

Add this line to your application's Gemfile:

```ruby
gem "bulma-phlex"
```

And then execute:

```bash
bundle install
```

Or install it yourself as:

```bash
gem install bulma-phlex
```

### Dependencies

This gem requires:

- Ruby 3.3 or higher
- Phlex 2.4.4 or higher
- Bulma CSS (which you'll need to include in your application)

> [!Note]
> To use Phlex 3.x you must be on release `0.19.0` or higher.

### Required Setup

1. Include Bulma CSS in your application. You can add it via npm/yarn, CDN, or the [bulma-rails](https://github.com/joshuajansen/bulma-rails) gem.

2. Require the gem in your code:

```ruby
require "bulma-phlex"
```

## Configuration

Icons chosen internally by components can be configured globally. The default icons are Font Awesome 7 solid icons, but you can change them to other icons by providing the appropriate class names.

```ruby
BulmaPhlex.configure do |config|
  config.icons.sort = {
    ascending: "fa-solid fa-arrow-up",
    descending: "fa-solid fa-arrow-down",
    inactive: "fa-solid fa-sort"
  }
  config.icons.dropdown = "fa-solid fa-chevron-down"
  config.icons.file_upload = "fa-solid fa-upload"
  config.icons.conditional = "fa-solid fa-check"
end
```

Sortable columns also accept an `icons:` hash for a per-column override. Dropdowns accept `icon:` and conditional table columns accept `icon_class:`.

## Usage

Use the Phlex components in your Rails views or any Ruby application that supports Phlex components.

### Breadcrumb

Renders a [Bulma breadcrumb](https://bulma.io/documentation/components/breadcrumb/) navigation element. Each breadcrumb item is added via the `item` method on the yielded component.

```ruby
render BulmaPhlex::Breadcrumb.new do |bc|
  bc.item("Bulma", href: "/")
  bc.item("Components", href: "/components")
  bc.item("Breadcrumb")
end
```

It supports options for **alignment** (centered, right-aligned), **separator** style (arrow, bullet, dot, or succeeds), and **size** (small, medium, large). Items also support an optional `icon` argument.

### Button

Renders a [Bulma button](https://bulma.io/documentation/elements/button/) element with support for color, size, style modifiers, and left/right icons.

The component generates a `<button>` by default. Pass an `href:` attribute to generate an `<a>` element instead. Pass `input: "submit"` (or `"button"` or `"reset"`) to generate an `<input>` element.

```ruby
BulmaPhlex::Button("Like", color: "primary", size: "large", icon: "fa-solid fa-thumbs-up")
BulmaPhlex::Button(href: "/profile") { "View Profile" }
BulmaPhlex::Button(input: "submit", color: "success")
```

The button label can be passed in as a string or in a block.

### Card

Renders a [Bulma card](https://bulma.io/documentation/components/card/) with an optional header, image, content area, and footer links. Each section is populated via builder methods on the yielded component.

```ruby
render BulmaPhlex::Card.new do |card|
  card.header("Card Title")
  card.image(src: "image.jpg", alt: "Card image")
  card.content do
    "This is some card content"
  end
  card.footer_link("View", "/view", target: "_blank")
  card.footer_link("Edit", "/edit", icon: "fa-solid fa-pen-to-square")
end
```

The `header` method accepts a string, for a simple title, or a block for custom content.

Use method `footer_item` for full control of the footer items. Class `footer-item` must be on the outer element
of the block.

### Columns

Renders the [Bulma columns](https://bulma.io/documentation/columns/basics/) wrapper `div` with the `columns` class and handles all layout options. Each column inside the block is responsible for its own `column` class and sizing.

```ruby
render BulmaPhlex::Columns.new(gap: 4, multiline: true) do
  div(class: "column is-one-third") { "Column 1" }
  div(class: "column is-one-third") { "Column 2" }
  div(class: "column is-one-third") { "Column 3" }
end
```

The `gap:` option accepts either an integer (0–8) or a hash keyed by breakpoint for responsive gap sizes.

### Container

Renders a responsive, horizontally centered [Bulma container](https://bulma.io/documentation/layout/container/) `div`. With no sizing options, it uses Bulma's default responsive container widths.

```ruby
render BulmaPhlex::Container.new(max_width: :desktop, id: "main-content", class: "custom-class") do
  p { "Page content" }
end
```

Choose one of three mutually exclusive sizing strategies:

- `constrain_from:` — `:desktop` (the default behavior), `:widescreen`, or `:fullhd`. Leaves the width unconstrained below that breakpoint.
- `max_width:` — `:tablet`, `:desktop`, or `:widescreen`. Caps the responsive container width at the selected breakpoint's width.
- `fluid: true` — Removes the maximum width and adds horizontal padding.

Breakpoint values accept symbols or strings. Combining sizing strategies raises `ArgumentError`; `fluid:` must be `true` or `false`. Additional HTML attributes are forwarded to the container, and custom classes are merged with the generated classes.

### Dropdown

Renders a [Bulma dropdown](https://bulma.io/documentation/components/dropdown/) menu. Supports click-to-toggle (default, via a Stimulus controller) and hoverable (no JavaScript) modes.

```ruby
render BulmaPhlex::Dropdown.new("Next Actions...") do |dropdown|
  dropdown.link "View Profile", "/profile"
  dropdown.link "Go to Settings", "/settings"
  dropdown.divider
  dropdown.item("This is just a text item")
  dropdown.item { div(class: "has-text-weight-bold") { "Bold item" } }
end
```

Set `click: false` to use hover mode instead of the Stimulus controller.

Use method `header` to add a non-clickable header item. The method takes an optional `divider` argument. (This is not in the Bulma library.)

```ruby
  dropdown.header("Actions", divider: true)
```

### File Upload

Renders a styled [Bulma file upload](https://bulma.io/documentation/form/file/) input. The component generates the container and structural elements, then yields for the `<input>` element itself.

```ruby
render BulmaPhlex::FileUpload.new(color: "primary") do |data_attributes|
  input(type: "file", class: "file-input", data: data_attributes)
end
```

Set `name: true` to include a file name display element. When enabled, Stimulus data attributes are wired up automatically. The controller is not included in this gem; an [example implementation](https://github.com/RockSolt/bulma-phlex-rails/blob/main/app/javascript/controllers/bulma_phlex/file_input_display_controller.js) is available in the `bulma-phlex-rails` gem.

### Form Field

Renders a [Bulma form field](https://bulma.io/documentation/form/general/#form-field) grouping a label, control, and optional help text. Set the label via the `label` method (string or block) and the input via the `control` method.

```ruby
render BulmaPhlex::FormField.new(help: "We'll never share your email.") do |field|
  field.label("Email Address", for: "user_email_address")
  field.control { input(name: "user[email_address]", type: "email") }
end
```

The `column:` and `grid:` options integrate the field into Bulma's column and grid layout systems. Both accept `true`, a size string, or a breakpoint hash.

### Grid

Renders a [Bulma smart grid](https://bulma.io/documentation/grid/smart-grid/) layout. Supports fixed column counts, auto-count, minimum column width, and independent gap control.

```ruby
render BulmaPhlex::Grid.new(minimum_column_width: 16) do
  @tiles.each do |tile|
    div(class: "cell") { render tile }
  end
end
```

### Hero

Renders a [Bulma hero](https://bulma.io/documentation/layout/hero/) section with support for color and size options.

Content can be provided three ways: as `title:` and `subtitle:` keyword arguments, as a plain block for the body, or by calling `head`, `body`, and `foot` on the yielded component for full control over each section.

```ruby
render BulmaPhlex::Hero.new(title: "Welcome", subtitle: "Glad you're here!", color: "primary")

render BulmaPhlex::Hero.new(color: "info", size: "large") do |hero|
  hero.head { "header content" }
  hero.body { "body content" }
  hero.foot { "footer content" }
end
```

### Icon

Renders a [Bulma icon](https://bulma.io/documentation/elements/icon/) element. Supports color, size, optional text alongside the icon, and left/right positioning for use inside form controls.

When text is rendered alongside the icon, Bulma allows the text and icon to wrap by default. Pass `nowrap: true` when they form a compact UI unit that should stay together, such as a sortable table heading, toolbar action, button label, or navigation item. Leave it unset when the text should be allowed to wrap in a constrained container.

```ruby
render BulmaPhlex::Icon.new("fa-solid fa-user")
render BulmaPhlex::Icon.new("fa-solid fa-home", size: :large, color: :primary, text_right: "Home")
render BulmaPhlex::Icon.new("fa-solid fa-sort", text_left: "Revenue", nowrap: true)
```

### Image

Renders a [Bulma image](https://bulma.io/documentation/elements/image/) element. Supports size, ratio, rounded, and additional HTML attributes (on either the wrapping `figure` element or the `img` element).

```ruby
render BulmaPhlex::Image.new(src: "image.jpg", size: 64)

render BulmaPhlex::Image.new(
  src: "image.jpg",
  alt: "An image",
  rounded: true,
  ratio: "16by9",
  img_attributes: { class: "custom-img-class", id: "image-id" },
  class: "custom-class", id: "figure-image-id")
```

### Level

Renders the [Bulma level](https://bulma.io/documentation/layout/level/) horizontal layout component. Place items in the left section, right section, or centered via the `left`, `right`, and `item` builder methods. Each can be called multiple times.

```ruby
render BulmaPhlex::Level.new do |level|
  level.left { button(class: "button") { "Back" } }
  level.right { button(class: "button is-primary") { "Save" } }
end
```

### Media Object

Renders a [Bulma media object](https://bulma.io/documentation/layout/media-object/) with an optional left image/icon, right content, and main body content. Each section is populated via builder methods on the yielded component.

```ruby
render BulmaPhlex::MediaObject.new do |media|
  media.left { img(src: "/avatar.png", alt: "Avatar") }
  media.content { "This is the main content of the media object." }
  media.right { button(class: "button is-small") { "Action" } }
end
```

If the left content is an image, method `image` can be used instead of `left` to automatically build the supporting HTML structure.

```ruby
render BulmaPhlex::MediaObject.new do |media|
  media.image(src: "/avatar.png", alt: "Avatar", size: 64, rounded: true)
  media.content { "This is the main content of the media object." }
end
```

### Menu

Renders a [Bulma menu](https://bulma.io/documentation/components/menu/) with support for labels, lists, and nested lists.

```ruby
render BulmaPhlex::Menu.new do |menu|
  menu.label("General")
  menu.list do
    menu.item("Dashboard", href: "/dashboard", active: true)
    menu.item("Customers", href: "/customers")
  end

  menu.label("Administration")
  menu.list do
    menu.item("Team Settings", href: "/teams/settings")
    menu.item("Manage Your Team", href: "/teams/dashboard") do
      menu.item("Members", href: "/members")
      menu.item("Plugins", href: "/plugins")
      menu.item("Add a member", href: "/add-member")
    end
  end
end
```

Nested lists can be created by passing a block to the `item` method. An expandable section (header opens and closes but is not a link) can be created with the `expandable_item` method.

```ruby
render BulmaPhlex::Menu.new do |menu|
  menu.label("General")
  menu.list do
    menu.item("Dashboard", href: "/dashboard", active: true)
    menu.expandable_item("Customers") do
      menu.item("Active Customers", href: "/customers/active")
      menu.item("Inactive Customers", href: "/customers/inactive")
    end
  end
end
```

### Message

Renders a [Bulma message](https://bulma.io/documentation/components/message/) component with a header, optional delete button, and body.

```ruby
render BulmaPhlex::Message.new("Hello World", color: "info", delete: true) do
  "Look, it's a deletable message box!"
end
```

### Modal

Renders a [Bulma modal](https://bulma.io/documentation/components/modal/) dialog overlay with a background, content area, and close button. Content is provided via a block.

```ruby
render BulmaPhlex::Modal.new do
  div(class: "box") do
    h1(class: "title") { "Modal Title" }
    p { "This is the modal content." }
  end
end
```

The modal is shown by adding the `is-active` class to the container — nothing in the component does this automatically. The default Stimulus controller (`bulma-phlex--modal`) handles open/close behavior. Pass a custom `data_attributes_builder:` to integrate with a different JavaScript setup.

### NavigationBar

Renders a [Bulma navbar](https://bulma.io/documentation/components/navbar/) with support for branding, left/right nav links, and dropdown menus. Collapses automatically on mobile via the `bulma-phlex--navigation-bar` Stimulus controller (provided by the `bulma-phlex-rails` gem).

```ruby
render BulmaPhlex::NavigationBar.new(color: "primary") do |navbar|
  navbar.brand { a(href: "/", class: "navbar-item") { "My App" } }

  navbar.left do
    a(href: "/", class: "navbar-item") { "Home" }
    a(href: "/products", class: "navbar-item") { "Products" }
  end

  navbar.right do
    a(href: "/about", class: "navbar-item") { "About" }
  end
end
```

> [!NOTE]
> Setting `container: true` (or a constraint string like `"is-max-desktop"`) wraps the navbar content in a Bulma container for fixed-width layout. The navbar's background color still spans the full viewport width.

### Notification

Renders a [Bulma notification](https://bulma.io/documentation/elements/notification/) alert box with support for color and mode options.

```ruby
render BulmaPhlex::Notification.new(color: "info", delete: true) do
  "This is an informational notification."
end
```

The `delete:` option adds a dismiss button. It accepts `true` or a hash of HTML attributes for the button — useful for hooking into a Stimulus controller.

```ruby
render BulmaPhlex::Notification.new(color: "warning", delete: { data: { action: "bulma-phlex--notification#close" } }) do
  "This notification has a wired-up close button."
end
```

### Pagination

Renders the [Bulma pagination](https://bulma.io/documentation/components/pagination/) component with previous/next links, numbered page links, ellipses for skipped ranges, and an item count summary. Only renders when there is more than one page of results.

```ruby
render BulmaPhlex::Pagination.new(@products, ->(page) { products_path(page: page) })
```

The first argument must be a pager object responding to `current_page`, `total_pages`, `per_page`, `total_count`, `previous_page`, and `next_page`.

### Progress Bar

Renders a [Bulma progress bar](https://bulma.io/documentation/elements/progress/) element. Supports color and size options.

```ruby
render BulmaPhlex::ProgressBar.new(color: "success", size: "large", value: 75, max: 100) { "75%" }
```

Omitting `value:` and `max:` produces an indeterminate (animated) progress bar.

### Table

Renders a [Bulma table](https://bulma.io/documentation/elements/table/) for a collection of records. Columns are defined via builder methods on the yielded component.

```ruby
render BulmaPhlex::Table.new(@users, fullwidth: true, hoverable: true) do |table|
  table.column("Name") { |user| user.full_name }
  table.column("Email", &:email)
  table.column("Actions") do |user|
    link_to "Edit", edit_user_path(user), class: "button is-small"
  end
end
```

In addition to `column`, two specialized column methods are available:

- `date_column(header, format: "%Y-%m-%d")` — formats the value with `strftime`
- `conditional_icon(header, icon_class:)` — shows the configured conditional icon, or the supplied icon, when the block returns truthy

#### Sortable columns

Pass a sort hash with the URL for the next sort state to add a sortable header. The component renders the sort link, icon, and accessible sort state; your application remains responsible for interpreting the sort parameters and ordering the records.

```ruby
render BulmaPhlex::Table.new(@users) do |table|
  table.column(
    "Name",
    sort: { href: users_path(sort: "name") }
  ) { |user| user.full_name }

  table.date_column(
    "Joined",
    sort: {
      href: users_path(sort: "created_at"),
      current_direction: :descending
    }
  ) { |user| user.created_at }
end
```

Set `current_direction:` to `:ascending` or `:descending` for the currently active column. Pass additional attributes for the generated link with `link_attributes:`. The component generates an accessible label from the column header and sort state.

#### Pagination

To add pagination to the table, call `paginate` with a block that returns a path given a page number:

```ruby
table.paginate { |page| products_path(page: page) }
```

#### Empty states

Call `when_empty` inside the table builder to render a message in a `BulmaPhlex::Notification` when the collection has no rows:

```ruby
render BulmaPhlex::Table.new(@users) do |table|
  table.column("Name", &:full_name)
  table.column("Email", &:email)

  table.when_empty("No users found")
end
```

For custom content, pass a block instead of a message:

```ruby
render BulmaPhlex::Table.new(@users) do |table|
  table.column("Name", &:full_name)

  table.when_empty do
    p { "No users match your search. Try another search." }
  end
end
```

The empty state replaces the entire table, including its headers and pagination. Custom block content is rendered without a Notification wrapper, and the block takes precedence if both a message and a block are supplied. When rows are present, the table renders normally. Without `when_empty`, an empty table renders normally as well.

#### Custom row attributes

Pass HTML attributes to the `tr` elements via the `row` method, using either keyword arguments or a block
that receives the record for the row:

```ruby
table.row(class: "custom-row-class") { |row| { id: "row-id-#{row.id}" } }
```

#### Responsive columns

Hide columns on smaller screens with the column `hidden` option:

```ruby
table.column("Email", hidden: { mobile: true }) { |user| user.email }
```

### Tabs

Renders a [Bulma tabs](https://bulma.io/documentation/components/tabs/) component with tabbed navigation and associated content panels. Supports alignment, size, and style options (boxed, toggle, rounded, fullwidth).

```ruby
render BulmaPhlex::Tabs.new(boxed: true) do |tabs|
  tabs.tab(id: "profile", title: "Profile", active: true) { "Profile content" }
  tabs.tab(id: "settings", title: "Settings", icon: "fa-solid fa-gear") { "Settings content" }
end
```

Tab switching is handled by the `bulma-phlex--tabs` Stimulus controller. The controller is not included in this gem; an [example implementation](https://github.com/RockSolt/bulma-phlex-rails/blob/main/app/javascript/controllers/bulma_phlex/tabs_controller.js) is available in the `bulma-phlex-rails` gem. Pass a custom `data_attributes_builder:` to integrate with a different JavaScript setup.

An optional right-side element (e.g. a button) can be placed alongside the tab bar via `right_content`.

### Tag

Renders the [Bulma tag](https://bulma.io/documentation/elements/tag/) component. Supports color, size, rounded, and an optional inline delete button.

```ruby
render BulmaPhlex::Tag.new("New", color: "primary", rounded: true)
render BulmaPhlex::Tag.new("Sale", light: "danger")
```

The element type is inferred from the attributes: an `href:` produces an `<a>`, a `data-action` or `delete: true` produces a `<button>`, and otherwise a `<span>` is used.

### Title and Subtitle

Renders a [Bulma title](https://bulma.io/documentation/elements/title/) with an optional subtitle. Supports sizes 1–6 for both elements and a `spaced:` option to increase the gap between them.

```ruby
render BulmaPhlex::Title.new("Hello World")
render BulmaPhlex::Title.new("Dr. Strangelove", size: 2, subtitle: "Or: How I Learned to Stop Worrying and Love the Bomb")
```

When `size:` is set but `subtitle_size:` is not, the subtitle size defaults to `size + 2`.

## Upgrading to 0.8

> [!IMPORTANT]
> The 0.8.0 release includes breaking changes. The namespace for the components has been changed from `Components::Bulma` to `Components::BulmaPhlex`.

This can generally be handled with a _Find-and-Replace_:

**Find:** `Bulma::`
**Replace:** `BulmaPhlex::`

Note that this change was also applied to the expected Stimulus controllers. References such as the Navigation bar have been updated from `bulma--navigation-bar` to `bulma-phlex--navigation-bar`.

Finally, the optional Rails extensions for the Card and Table components have been moved to the `bulma-phlex-rails` gem. If you are using this with Rails, you should use [the `bulma-phlex-rails` gem](https://github.com/RockSolt/bulma-phlex-rails). It provides both the component extensions as well as JavaScript for the Dropdown, Navigation Bar, and Tabs components.

## Development

After checking out the repo, run `bundle install` to install dependencies. Then, run `bundle exec rake test` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

Use Appraisal to run the tests against both supported Phlex release lines (2.4 and 3.0):

```bash
bundle exec appraisal install
bundle exec appraisal rake test
```

To test a single release line, run `bundle exec appraisal phlex-2.4 rake test` or `bundle exec appraisal phlex-3.0 rake test`. CI tests both release lines on every Ruby version in the testing matrix.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).

### The `self.new` Pattern

Each component that defines `initialize` also defines a dummy `self.new` that does nothing but call `super`. This exists solely to support hover documentation in editors using [Ruby LSP](https://shopify.github.io/ruby-lsp/).

Phlex defines its own `self.new` on the base class (`Phlex::SGML`). Because Ruby LSP resolves hover documentation by walking the ancestor chain and stopping at the first definition it finds, it would otherwise show Phlex's generic comment for every component's `.new` call rather than the component's own parameter documentation. Defining a local `self.new` gives Ruby LSP a component-level entry point to attach comments to.

The `self.new` method must match the signature of `initialize` and be preceded by a comment documenting its parameters. A custom RuboCop cop (`RuboCop::Cop::BulmaPhlex::PhlexNewMethod`) enforces this convention.

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/RockSolt/bulma-phlex.

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Credits

This leverages the [Bulma CSS library](https://bulma.io/documentation/) and [Phlex](https://www.phlex.fun/) but is not endorsed or certified by either. We are fans of both and this makes using them together easier.
