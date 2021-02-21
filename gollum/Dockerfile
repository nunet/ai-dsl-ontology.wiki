FROM ruby:2.7
# install system dependencies
RUN apt-get -y update && apt-get -y install libicu-dev cmake git && rm -rf /var/lib/apt/lists/*

# localize to user kabir
RUN useradd -m kabir
RUN mkdir -p /home/kabir/.ssh
RUN chown -R kabir:kabir /home/kabir/.ssh
USER kabir


# install gollum
RUN gem install github-linguist
RUN gem install gollum
RUN gem install org-ruby  # optional


# configure git
RUN git config --global user.name "kabir"
RUN git config --global user.email "vveitas@gmail.com" # an e-mail on the github

WORKDIR /wiki
ENTRYPOINT ["gollum", "--port", "2000"]
EXPOSE 80