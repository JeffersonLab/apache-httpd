FROM httpd:2.4

COPY container/httpd/index.html /usr/local/apache2/htdocs/index.html
COPY container/httpd/oidcdump.sh /usr/local/apache2/cgi-bin/oidcdump.sh
COPY container/httpd/server.crt /usr/local/apache2/conf/server.crt
COPY container/httpd/server.key /usr/local/apache2/conf/server.key

COPY container/httpd/custom.conf /usr/local/apache2/conf/custom.conf
COPY container/httpd/custom-ssl.conf /usr/local/apache2/conf/custom-ssl.conf

RUN echo && echo "# Custom Config " >> conf/httpd \
    && echo Include /usr/local/apache2/conf/custom.conf >> conf/httpd.conf \
    && apt update \
    && apt install -y libapache2-mod-auth-openidc \
    && rm -rf /var/lib/apt/lists/* \
    && chmod +x /usr/local/apache2/cgi-bin/oidcdump.sh


#RUN sed -i \
#		-e 's/^#\(Include .*httpd-ssl.conf\)/\1/' \
#		-e 's/^#\(LoadModule .*mod_ssl.so\)/\1/' \
#		-e 's/^#\(LoadModule .*mod_socache_shmcb.so\)/\1/' \
#		-e 's/^#\(LoadModule .*mod_cgid.so\)/\1/' \
#		-e 's|^#\(Include conf/extra/httpd-default.conf\)|\1\nInclude conf/test.conf|' \
#		conf/httpd.conf \
#    && grep -q '^LoadModule cgid_module' conf/httpd.conf \
#        || echo 'LoadModule cgid_module modules/mod_cgid.so' >> conf/httpd.conf \
#    && apt update \
#    && apt install -y libapache2-mod-auth-openidc \
#    && rm -rf /var/lib/apt/lists/* \
#    && chmod +x /usr/local/apache2/cgi-bin/oidcdump.sh
