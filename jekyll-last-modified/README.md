# Jekyll Last Modified

A Jekyll plugin to display the last modified date for posts and pages.

## Installation

Add this line to your Jekyll site's `Gemfile`:

```ruby
gem 'jekyll-last-modified'
```

And then execute:

    $ bundle

Or install it yourself as:

    $ gem install jekyll-last-modified

## Usage

In your templates, use the `last_modified_date` filter on any `Page` or `Document`:

```liquid
<!-- Returns the last modified time as a Time object -->
{{ page | last_modified_date }}

<!-- Returns the last modified time formatted as a string -->
{{ page | last_modified_date: "%Y-%m-%d" }}
```

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake spec` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and tags, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/brucestudios/jekyll-last-modified. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [Contributor Covenant](http://contributor-covenant.org) code of conduct.

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).