-- SYNTAX TEST "Packages/SQL/SQL.sublime-syntax"

SELECT 'Foo Bar';
--     ^^^^^^^^^ string.quoted.single
--     ^ punctuation.definition.string.begin
--             ^ punctuation.definition.string.end
--              ^ punctuation.terminator.statement - string

SELECT 'Foo '' Bar';
--          ^^ constant.character.escape.sql

SELECT "My "" Crazy Column Name" FROM my_table;
--         ^^ constant.character.escape.sql

SELECT "My -- Crazy Column Name" FROM my_table;
--         ^^ - comment - punctuation

SELECT "My /* Crazy Column Name" FROM my_table;
--         ^^ - comment - punctuation


;CREATE TABLE foo (id INTEGER PRIMARY KEY);
 -- <- keyword.other.ddl
--^^^^^ keyword.other.ddl
--      ^^^^^ keyword.other
--            ^^^ entity.name.function
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^ - entity.name.function

create table some_schema.test2( id serial );
--^^^^ meta.create keyword.other.ddl
--     ^^^^^ meta.create keyword.other
--           ^^^^^^^^^^^^ - entity.name.function
--                      ^ punctuation.accessor.dot
--                       ^^^^^ entity.name.function
--                            ^^^^^^^^^^^^^^ - entity.name.function

create table some_schema . test2 ( id serial );
--^^^^ meta.create keyword.other.ddl
--     ^^^^^ meta.create keyword.other
--           ^^^^^^^^^^^^^^ - entity.name
--                       ^ punctuation.accessor.dot
--                         ^^^^^ entity.name.function
--                              ^^^^^^^^^^^^^^^ - entity.name.function

create table "testing123" (id integer);
--^^^^ meta.create keyword.other.ddl
--     ^^^^^ meta.create keyword.other
--           ^ - entity.name.function
--            ^^^^^^^^^^ entity.name.function
--                      ^^^^^^^^^^^^^^^^ - entity.name.function

create table `dbo`."testing123" (id integer);
--^^^^ meta.create keyword.other.ddl
--     ^^^^^ meta.create keyword.other
--           ^^^^^^^ - entity.name.function
--                ^ punctuation.accessor.dot
--                  ^^^^^^^^^^ entity.name.function
--                            ^^^^^^^^^^^^^^^^ - entity.name.function

create table IF NOT EXISTS `testing123` (
-- ^^^^^^^^^^^^^^^^^^^^^^^^ - meta.toc-list
--           ^^ keyword.control.flow
--              ^^^ keyword.operator.logical
--                  ^^^^^^ keyword.operator.logical
    `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
    `lastchanged` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
--                ^^^^^^^^^ storage.type.sql
--                                           ^^^^^^^^^^^^^^^^^ support.function.scalar.sql
--                                                             ^^^^^^^^^ storage.modifier.sql
    `col` bool DEFAULT FALSE,
--        ^^^^ storage.type.sql
--             ^^^^^^^ storage.modifier.sql
--                     ^^^^^ constant.language.boolean.sql
--                          ^ punctuation.separator.sequence
    `fkey` INT UNSIGNED NULL REFERENCES test2(id),
--                           ^^^^^^^^^^ storage.modifier.sql
    `version` tinytext DEFAULT NULL COMMENT 'important clarification',
--            ^^^^^^^^ storage.type.sql
    `percentage` float DEFAULT '0',
    UNIQUE KEY `testing123_search` (`col`, `version`),
--  ^^^^^^^^^^ storage.modifier.sql
    KEY `testing123_col` (`col`),
--  ^^^ storage.modifier.sql
    FULLTEXT KEY `testing123_version` (`version`)
) ENGINE=MyISAM AUTO_INCREMENT=42 DEFAULT CHARSET=utf8;

create table fancy_table (
    id SERIAL,
--     ^^^^^^ storage.type.sql
    foreign_id integer,
--             ^^^^^^^ storage.type.sql
    myflag boolean DEFAULT false,
--         ^^^^^^^ storage.type.sql
    mycount double  precision DEFAULT 1,
--          ^^^^^^^^^^^^^^^^^ storage.type.sql
    fancy_column character  varying(42) DEFAULT 'nice'::character varying,
--               ^^^^^^^^^^^^^^^^^^ storage.type.sql
    mytime timestamp(3) without time zone DEFAULT now(),
--                      ^^^^^^^^^^^^^^^^^ storage.type.sql
    mytime2 timestamp(3) without  time  zone DEFAULT '2008-01-18 00:00:00'::timestamp(3) without time zone,
--                       ^^^^^^^^^^^^^^^^^^^ storage.type.sql
    primary key (id),
--  ^^^^^^^^^^^ storage.modifier.sql
    UNIQUE (foreign_id),
    CONSTRAINT fancy_table_valid1 CHECK (id <> foreign_id)
--  ^^^^^^^^^^ storage.modifier.sql
--                                ^^^^^ storage.modifier.sql
);

CREATE INDEX ON fancy_table(mytime);
--     ^^^^^ keyword.other.sql
--           ^^ - entity.name.function.sql
--           ^^ keyword.operator.word.sql
--              ^^^^^^^^^^^ entity.name.function.sql

CREATE INDEX ON fancy_table USING gin (fancy_column gin_trgm_ops);
--     ^^^^^ keyword.other.sql
--           ^^ - entity.name.function.sql
--           ^^ keyword.operator.word.sql

CREATE UNIQUE INDEX ON fancy_table(fancy_column,mycount) WHERE myflag IS NULL;
--     ^^^^^^^^^^^^ keyword.other.sql
--                  ^^ - entity.name.function.sql
--                  ^^ keyword.operator.word.sql
--                     ^^^^^^^^^^^ entity.name.function.sql
--                                                       ^^^^^ keyword.other.DML.sql
--                                                                    ^^ keyword.operator.logical.sql
--                                                                       ^^^^ constant.language.null.sql

create fulltext index if not exists `myindex` ON mytable;
--     ^^^^^^^^^^^^^^ keyword.other.sql
--                                            ^^ keyword.operator.word.sql

CREATE INDEX IF NOT EXISTS index_photo_tag_rel_photoid ON photo_tag_rel(photoid);
--                                                     ^^ keyword.operator.word.sql

ALTER TABLE dbo.testing123 ADD COLUMN mycolumn longtext;
--                         ^^^ keyword.other.add.sql
--                             ^^^^^^ keyword.other.sql
--                                             ^^^^^^^^ storage.type.sql

ALTER TABLE testing123 CHANGE COLUMN mycolumn mycolumn ENUM('foo', 'bar');
--                                                     ^^^^ storage.type.sql

ALTER TABLE photos DROP COLUMN thumbnail;
--                 ^^^^ keyword.other.drop.sql
--                      ^^^^^^ keyword.other.sql

ALTER TABLE photos RENAME TO images;
--                 ^^^^^^ keyword.other.rename.sql
--                        ^^ keyword.other.rename.sql

ALTER TABLE photos RENAME COLUMN thumbnail TO image;
--                 ^^^^^^ keyword.other.rename.sql
--                        ^^^^^^ keyword.other.sql
--                                         ^^ keyword.other.rename.sql

ALTER TABLE photos RENAME COLUMN "old name" TO image;
--                 ^^^^^^ keyword.other.rename.sql
--                        ^^^^^^ keyword.other.sql
--                                          ^^ keyword.other.rename.sql

PRAGMA foreign_keys = on;
--                    ^^ constant.language.boolean.sql

PRAGMA foreign_keys = off;
--                    ^^^ constant.language.boolean.sql

PRAGMA legacy_alter_table = yes;
--                          ^^^ constant.language.boolean.sql

PRAGMA legacy_alter_table = no;
--                          ^^ constant.language.boolean.sql

SELECT * FROM a JOIN b ON a.id = b.id;
--                     ^^ keyword.operator.word.sql

DROP TABLE IF EXISTS testing123;
-- <- meta.drop.sql keyword.other.ddl.sql
--            ^^^^^^ keyword.operator.logical.sql

select *
from some_table
where exists(select * from other_table where id = some_table.id)
--    ^^^^^^ keyword.operator.logical

SELECT
(
SELECT CASE field
USING a
-- <- keyword.other.DML
    WHEN 1
    THEN -- comment's say that
--                    ^ comment.line.double-dash
        EXISTS(
        select 1)
    ELSE NULL
    END
) as result


/*
-- <- comment.block punctuation.definition.comment.begin
This is a
multiline comment
-- ^^^^^^^^^^^^^^^ source.sql comment.block.sql
*/
-- <- comment.block punctuation.definition.comment.end

/**
    *
--  ^ punctuation.definition.comment.sql
*/

select


   <=>  
-- ^^^ keyword.operator.comparison.sql

SELECT  *,
-- ^^^ keyword.other.DML.sql
--      ^ variable.language.wildcard.asterisk.sql
        f.id AS database_id
--           ^^ keyword.operator.assignment.alias.sql
FROM    foo
WHERE   f.a IS NULL
-- ^^ keyword.other.DML.sql
--          ^^ keyword.operator.logical.sql
--             ^^^^ constant.language.null.sql
        AND f.b IS NOT NULL
--      ^^^ keyword.operator.logical.sql
--              ^^ keyword.operator.logical.sql
--                 ^^^ keyword.operator.logical.sql
--                     ^^^^ constant.language.null.sql


SELECT columns FROM table WHERE
    column LIKE '%[[]SQL Server Driver]%'
--         ^^^^ keyword.operator.logical
--              ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.like string.quoted.single
--              ^ punctuation.definition.string.begin
--               ^ keyword.operator.wildcard
--                ^^^ meta.set.like
--                ^ keyword.control.set.begin
--                  ^ keyword.control.set.end
--                   ^^^^^^^^^^^^^^^^^^ - constant - keyword
--                                     ^ keyword.operator.wildcard
--                                      ^ punctuation.definition.string.end
--                                       ^^ - meta.string - string

SELECT columns FROM table WHERE
    column LIKE '%[SQL Server Driver]%'
--         ^^^^ keyword.operator.logical
--              ^^^^^^^^^^^^^^^^^^^^^^^ meta.string.like string.quoted.single
--              ^ punctuation.definition.string.begin
--               ^ keyword.operator.wildcard
--                ^^^^^^^^^^^^^^^^^^^ meta.set.like
--                ^ keyword.control.set.begin
--                                  ^ keyword.control.set.end
--                   ^^^^^^^^^^^^^^^ - constant - keyword
--                                   ^ keyword.operator.wildcard
--                                    ^ punctuation.definition.string.end
--                                     ^^ - meta.string - string

SELECT columns FROM table WHERE
    column LIKE '%[^a-f]%'
--         ^^^^ keyword.operator.logical
--              ^^^^^^^^^^ meta.string.like string.quoted.single
--              ^ punctuation.definition.string.begin
--               ^ keyword.operator.wildcard
--                ^^^^^^ meta.set.like
--                ^ keyword.control.set.begin
--                 ^ keyword.control.set.negation
--                   ^ constant.other.range
--                     ^ keyword.control.set.end
--                      ^ keyword.operator.wildcard
--                       ^ punctuation.definition.string.end
--                        ^^ - meta.string - string

SELECT columns FROM table WHERE
    column LIKE 'hello_world'
--         ^^^^ keyword.operator.logical
--              ^^^^^^^^^^^^ meta.string.like string.quoted.single
--              ^ punctuation.definition.string.begin
--                    ^ keyword.operator.wildcard
--                          ^ punctuation.definition.string.end
--                           ^^ - meta.string - string

SELECT columns FROM table WHERE
    column LIKE '%\[SQL Server Driver]^%\__' ESCAPE '\'
--         ^^^^ keyword.operator.logical
--               ^ keyword.operator.wildcard
--                ^^ constant.character.escape
--                                    ^ - constant
--                                     ^ keyword.operator.wildcard
--                                      ^^ constant.character.escape
--                                        ^ keyword.operator.wildcard
--                                           ^^^^^^ keyword.operator.word
--                                                  ^^^ string.quoted.single
--                                                  ^ punctuation.definition.string.begin
--                                                   ^ constant.character.escape
--                                                    ^ punctuation.definition.string.end

SELECT columns FROM table WHERE
    column LIKE '%\[SQL Server Driver]^%\__'
--         ^^^^ keyword.operator.logical
--               ^ keyword.operator.wildcard
--                ^^ constant.character.escape
--                                    ^ - constant
--                                     ^ keyword.operator.wildcard
--                                      ^^ constant.character.escape
--                                        ^ keyword.operator.wildcard
    ESCAPE '\'
--  ^^^^^^ keyword.operator.word
--         ^^^ string.quoted.single
--         ^ punctuation.definition.string.begin
--          ^ constant.character.escape
--           ^ punctuation.definition.string.end

SELECT columns FROM table WHERE
    column LIKE '%\^[SQL Server Driver]^%_^_' ESCAPE '^'
--         ^^^^ keyword.operator.logical
--               ^ keyword.operator.wildcard
--                ^ - constant
--                 ^^ constant.character.escape
--                                     ^^ constant.character.escape
--                                       ^ keyword.operator.wildcard
--                                        ^^ constant.character.escape
--                                            ^^^^^^ keyword.operator.word
--                                                   ^^^ string.quoted.single
--                                                   ^ punctuation.definition.string.begin
--                                                    ^ constant.character.escape
--                                                     ^ punctuation.definition.string.end

SELECT columns FROM table WHERE
    column LIKE '%\^[SQL Server Driver]^%_^_\_{{--' ESCAPE '{' -- uncatered for escape char, scope operators as though unescaped
--         ^^^^ keyword.operator.logical
--               ^ keyword.operator.wildcard
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - constant
--                  ^^^^^^^^^^^^^^^^^^^ meta.set.like
--                                     ^^^^^^^^^^^ - meta.set
--                                      ^^ keyword.operator.wildcard
--                                         ^ keyword.operator.wildcard
--                                           ^ keyword.operator.wildcard
--                                              ^^^^^^^^^^^^^^^ - comment
--                                                  ^^^^^^ keyword.operator.word
--                                                         ^^^ string.quoted.single
--                                                         ^ punctuation.definition.string.begin
--                                                          ^ constant.character.escape
--                                                           ^ punctuation.definition.string.end
--                                                             ^^ comment.line.double-dash punctuation.definition.comment





ROLLBACK WORK;
-- <- keyword.other.LUW.sql
--       ^^^^ keyword.other.LUW.sql



CREATE VIRTUAL TABLE virtual_table USING fts5(data);
--     ^^^^^^^ keyword.other.sql
--             ^^^^^ keyword.other.sql
--                   ^^^^^^^^^^^^^ entity.name.function.sql


CREATE INDEX idx_name ON tbl (a);
--           ^^^^^^^^ entity.name.function.sql
--                    ^^ keyword.operator.word.sql

CREATE VIEW v_name AS SELECT 1;
--          ^^^^^^ entity.name.function.sql

DROP TABLE drop_me;
--         ^^^^^^^ entity.name.function.sql

ALTER TABLE alter_me RENAME TO new_me;
--          ^^^^^^^^ entity.name.function.sql
--                   ^^^^^^ keyword.other.rename.sql
--                          ^^ keyword.other.rename.sql







































CREATE TRIGGER trg BEFORE INSERT ON tbl FOR EACH ROW WHEN NEW.a IS NULL BEGIN SELECT 1; END;
--             ^^^ entity.name.function.sql
--                 ^^^^^^ keyword.other.sql
--                   ^^^ keyword.other.sql
--                                          ^^^^ keyword.other.sql
--                                               ^^^ keyword.other.sql
--                                                                      ^^^^^ keyword.other.LUW.sql
--                                                                                      ^^^ keyword.other.DML.sql

PRAGMA foreign_keys(on);
--                  ^^ constant.language.boolean.sql

PRAGMA journal_mode = WAL;
--     ^^^^^^^^^^^^ support.constant.pragma-name.sql
--                    ^^^ constant.language.pragma-value.sql

PRAGMA main.user_version = 24;
--     ^^^^^^^^^^^^^^^^^ support.constant.pragma-name.sql
--                         ^^ constant.numeric.sql

PRAGMA synchronous = FULL;
--                   ^^^^ constant.language.pragma-value.sql

PRAGMA foreign_keys = true;
--                    ^^^^ constant.language.boolean.sql


CREATE TEMPORARY VIEW tv AS SELECT 1;
--     ^^^^^^^^^ keyword.other.sql
--               ^^^^ keyword.other.sql
--                    ^^ entity.name.function.sql

CREATE TEMP TRIGGER tt BEFORE INSERT ON tbl BEGIN SELECT 1; END;
--     ^^^^ keyword.other.sql
--          ^^^^^^^ keyword.other.sql
--                  ^^ entity.name.function.sql
--                     ^^^^^^ keyword.other.sql

CREATE TABLE as_tbl AS SELECT 1;
--           ^^^^^^ entity.name.function.sql

DROP INDEX idx;
--         ^^^ entity.name.function.sql

DROP VIEW v;
--        ^ entity.name.function.sql

DROP TRIGGER trg;
--           ^^^ entity.name.function.sql

ALTER TABLE ONLY t ADD COLUMN a INT;
--          ^^^^ keyword.other.sql
--               ^ entity.name.function.sql










PRAGMA foreign_keys(off);
--                  ^^^ constant.language.boolean.sql

PRAGMA temp_store = MEMORY;
--     ^^^^^^^^^^ support.constant.pragma-name.sql
--                  ^^^^^^ constant.language.pragma-value.sql

PRAGMA locking_mode = EXCLUSIVE;
--                    ^^^^^^^^^ constant.language.pragma-value.sql



create table meta_scope_tbl (id int);
--           ^^^^^^^^^^^^^^ meta.create.sql entity.name.function.sql

DROP TABLE meta_scope_drop;
--         ^^^^^^^^^^^^^^^ meta.drop.sql entity.name.function.sql

ALTER TABLE meta_scope_alter RENAME TO meta_scope_new;
--          ^^^^^^^^^^^^^^^^ meta.alter.sql entity.name.function.sql


DROP TABLE drop_cascade CASCADE;
--         ^^^^^^^^^^^^ entity.name.function.sql
--                      ^^^^^^^ keyword.other.cascade.sql



CREATE TRIGGER meta_trg BEFORE INSERT ON t BEGIN SELECT 1; SELECT 2; END;
--             ^^^^^^^^ meta.create.sql entity.name.function.sql
--                                               ^^^^^^ meta.create.sql keyword.other.DML.sql
--                                                                   ^^^ meta.create.sql keyword.other.DML.sql


CREATE TRIGGER meta_case BEFORE INSERT ON t BEGIN SELECT CASE WHEN NEW.a IS NULL THEN 1 ELSE 2 END; SELECT 3; END;
--                                                                                                  ^^^^^^ meta.create.sql keyword.other.DML.sql
--                                                                                                            ^^^ meta.create.sql keyword.other.DML.sql
