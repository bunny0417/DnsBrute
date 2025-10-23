#! /bin/bash

read -p "Domain:" Website
mkdir wordlists  &> /dev/null;
cd wordlists
rm -rf 2m-subdomains.txt
rm -rf resolvers.txt
wget  https://raw.githubusercontent.com/six2dez/resolvers_reconftw/main/resolvers.txt &> /dev/null;
wget  https://wordlists-cdn.assetnote.io/data/manual/2m-subdomains.txt &> /dev/null;
puredns bruteforce 2m-subdomains.txt --resolvers resolvers.txt $Website --trusted-only --rate-limit-trusted 100 | tee -o /home/bunny/$Website.txt
nuclei -l /home/bunny/$Website.txt
