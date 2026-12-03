# Sync salesforce dealer data

[![Deploy](https://www.herokucdn.com/deploy/button.svg)](https://heroku.com/deploy) [![CI](https://github.com/tonyvince/syncforce/actions/workflows/ci.yml/badge.svg)](https://github.com/tonyvince/syncforce/actions/workflows/ci.yml)

This application syncs data from salesforce to the database and display the data in a map

![intro](syncforce.png)

### Tech
  - Backend
    - Ruby 4.0
    - Rails 8.1
    - [Delayed Job](https://rubydoc.info/gems/delayed_job/2.1.4/frames)
  - Frontend
    - Hotwire (Turbo, Stimulus) with import maps and Propshaft: no Node build step
    - [Google GeoChart](https://developers.google.com/chart/interactive/docs/gallery/geochart)
    - [Milligram](https://milligram.io/)
  - Database
    - sqlite3
  - Testing
    - Capybara
    - Rspec

### Run tests
  ```sh
  $ bundle exec rspec
  ```

### Lint and security checks
The same checks run in CI (Rails 8.1 defaults):
  ```sh
  $ bin/rubocop          # style (rubocop-rails-omakase); add -a to autocorrect
  $ bin/brakeman         # static security analysis
  $ bin/bundler-audit    # gems with known vulnerabilities
  $ bin/importmap audit  # JavaScript pins with known vulnerabilities
  ```

### Installation and development setup
Make sure you have the Ruby version in `.ruby-version` before installation (no Node needed)

```sh
$ git clone git@github.com:tonyvince/syncforce.git
$ cd syncforce
```
Install dependencies..
```sh
$ bundle install
$ rails db:create db:migrate
```
Add app configuration in `config/application.yml`
```YML
development:
  sf_host: test.salesforce.com
  sf_username: john@doe.com
  sf_password: abcd
  sf_client_id: abcd.efg.i
  sf_client_secret: scrt
  maps_api_key: YOUR_MAPS_API_KEY
```
Start background job worker...
```sh
$ rails jobs:work
```
Start server..

```sh
$ bin/dev
```
### Todos

 - [] Add map interactions (Stimulus)

License
----

MIT
