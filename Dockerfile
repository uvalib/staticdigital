FROM ruby:3.4.13-alpine

# update packages
RUN apk upgrade --update && apk add build-base yaml-dev tzdata bash

# export port
EXPOSE 8080

# working directory
WORKDIR /usr/src/app

# copy Gemfile and install dependancies
COPY Gemfile* ./
ENV BUNDLE_WITHOUT="development:test"
RUN bundle install --jobs=4 && rm -rf /usr/local/bundle/cache

# copt application
COPY . .

# precompile the assets for production mode
RUN RAILS_ENV=production SECRET_KEY_BASE=x bundle exec rake assets:precompile

# run
CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0", "-p", "8080"]

#
# end of file
#
