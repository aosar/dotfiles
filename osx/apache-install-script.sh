#/bin/bash

# manual install script for everything needed to run soap
# run one at a time dont be running this whole ting at once

# 1 - install perl
# 2 - install cmpan
sudo curl -L https://cpanmin.us | perl - App::cpanminus
csrutil status
cpanm --local-lib=~/perl5 local::lib && eval $(perl -I ~/perl5/lib/perl5/ -Mlocal::lib)
# check
eval $(perl -I ~/perl5/lib/perl5/ -Mlocal::lib)

# use shell (?)
# i think this asks you to save the path to the bash profile
perl -MCPAN -e shell

# manually download httpd (for apache) and extract it
# (optional, prob run as root to avoid permissn issues)
# rtfd, if you care https://httpd.apache.org/docs/2.4/install.html
cd /opt
curl -O http://apache.mirror.anlx.net//httpd/httpd-2.4.63.tar.gz
tar -xvf httpd-2.4.63.tar.gz
# manually download apr and apr-util and extract them into the httpd/srclib folder
# https://apr.apache.org/download.cgi
curl -O https://downloads.apache.org//apr/apr-1.7.0.tar.gz
tar -xvf apr-1.7.0.tar.gz -C httpd-2.4.63/srclib/
curl -O https://downloads.apache.org//apr/apr-util-1.6.1.tar.gz
tar -xvf apr-util-1.6.1.tar.gz -C httpd-2.4.63/srclib/

# configure and install apache (make sure youre in the httpd folder)
# this shit will take a while. install with your trusty package manager if
# you dont want to deal with all this
./configure --prefix=/usr/local/apache2 --with-included-apr --enable-so # todo: use these if theres issues --enable-ssl --enable-rewrite
make
make install

# for testing, note if reading the docs that my prefix is /usr/local/apache2
# configure, if you want
# I edited the following:
# ServerName 127.0.0.1:3080
# Listen 3080
vim /usr/local/apache2/conf/httpd.conf
# run apache
/usr/local/apache2/bin/apachectl -k start

# fixes
vim /etc/apache2/httpd.conf
# Uncomment this (line 174)
# LoadModule cgi_module libexec/apache2/mod_cgi.so
# apply changes
apachectl restart

# changing from macos default to /var/www/
# modify DocumentRoot
# delete any alias code
# check files like extras/httpv-ssl or whatever (see debugger for more info)
# fix permissions
chown -R _www:_www /var/www



perl -MCPAN -e shell
>> install SOAP::Lite

# todo: use if issues // manually download pcre and extract it into the httpd folder


# test the install
#/usr/local/apache2/bin/apachectl start
httpd --version

# install soap lite

cpanm SOAP::Lite

