-- user postgres (DBA) / database dbmovie
select 
	current_user,
	current_database()
;

select * from person;  -- ERROR:  la relation « person » n'existe pas
select * from nsmovie.person; -- OK
show search_path; -- "$user", public


-- user/role : même concept
--  * "user" interactif : LOGIN
--  * "role" non interactif : NOLOGIN (default)
CREATE ROLE umatth WITH
	LOGIN
	PASSWORD 'password'
;

CREATE USER ujohn WITH
	LOGIN
	PASSWORD 'password'
;


CREATE ROLE rfan;

-- tables / vues du catalogue

-- toutes les bases
select * from pg_database; -- oid dbmovie "16458"
-- bases actives
select * from pg_database where not datistemplate;
-- bases templates
select * from pg_database where datistemplate;

-- all user/roles
select * from pg_roles;
-- "vrai" roles
select * from pg_roles where not rolcanlogin;
-- users interactifs
select * from pg_roles where rolcanlogin;
select * from pg_user;
select * from pg_shadow;  -- mots de passes gérés par la base en SCRAM-SHA-256 (avant MD5)
	-- NB: + authent tierce (ldap, kerberos, oauth, ...)
select * from pg_authid; -- oid umovie = "16391"

-- schemas (namespace)
select * from pg_namespace;

-- objets
select * from pg_tables;
select * from pg_tables where schemaname = 'nsmovie';
select * from pg_tables where  tableowner = 'umovie';

select * from pg_views;
select * from pg_views where schemaname = 'nsmovie';

select * from pg_indexes;
select * from pg_indexes where schemaname = 'nsmovie';

select * from pg_sequences;
select * from pg_sequences where schemaname = 'nsmovie';















