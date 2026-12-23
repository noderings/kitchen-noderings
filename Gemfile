# frozen_string_literal: true

source "https://rubygems.org"

gemspec

group :test do
  gem "rake"
  gem "rspec", "~> 3.13"
end

group :cookstyle do
  # Exact pin: each Cookstyle release locks one RuboCop version (9.0.0 uses RuboCop
  # 1.90.0, the pair Cinc/Chef Workstation 26 ships), and there is no Gemfile.lock.
  gem "cookstyle", "9.0.0"
end

group :docs do
  gem "yard"
end
