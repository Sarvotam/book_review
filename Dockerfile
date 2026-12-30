# Development image. Rails 5.0 needs an old Ruby; 2.4 is the version it was built for.
FROM node:16-buster-slim AS node

FROM ruby:2.4-buster

# JavaScript runtime for CoffeeScript / Uglifier / Autoprefixer. Copied in because
# Debian buster's own packages are archived. ImageMagick (Paperclip) and the
# SQLite headers already ship with the full ruby image.
COPY --from=node /usr/local/bin/node /usr/local/bin/node

ENV LANG=C.UTF-8 \
    DISABLE_SPRING=1 \
    RAILS_IN_DOCKER=1 \
    BUNDLE_WITHOUT=production \
    BUNDLE_FROZEN=true \
    BUNDLE_BUILD__NOKOGIRI=--use-system-libraries

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN MAKE="make -j$(nproc)" bundle install --jobs "$(nproc)" --retry 3

COPY . .

EXPOSE 3000
ENTRYPOINT ["sh", "/app/docker-entrypoint.sh"]
CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0", "-p", "3000"]
