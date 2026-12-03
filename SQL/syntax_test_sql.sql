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
--            ^^^ entity.name.struct.table
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^ - entity.name

create table some_schema.test2( id serial );
--^^^^ meta.create keyword.other.ddl
--     ^^^^^ meta.create keyword.other
--           ^^^^^^^^^^^^ - entity.name
--                      ^ punctuation.accessor.dot
--                       ^^^^^ entity.name.struct.table
--                            ^^^^^^^^^^^^^^ - entity.name

create table some_schema . test2 ( id serial );
--^^^^ meta.create keyword.other.ddl
--     ^^^^^ meta.create keyword.other
--           ^^^^^^^^^^^^^^ - entity.name
--                       ^ punctuation.accessor.dot
--                         ^^^^^ entity.name.struct.table
--                              ^^^^^^^^^^^^^^^ - entity.name

create table "testing123" (id integer);
--^^^^ meta.create keyword.other.ddl
--     ^^^^^ meta.create keyword.other
--           ^ - entity.name
--            ^^^^^^^^^^ entity.name.struct.table
--                      ^^^^^^^^^^^^^^^^ - entity.name

create table `dbo`."testing123" (id integer);
--^^^^ meta.create keyword.other.ddl
--     ^^^^^ meta.create keyword.other
--           ^^^^^^^ - entity.name
--                ^ punctuation.accessor.dot
--                  ^^^^^^^^^^ entity.name.struct.table
--                            ^^^^^^^^^^^^^^^^ - entity.name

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
--           ^^ - entity.name
--           ^^ keyword.operator.word.sql
--              ^^^^^^^^^^^ - entity.name

CREATE INDEX ON fancy_table USING gin (fancy_column gin_trgm_ops);
--     ^^^^^ keyword.other.sql
--           ^^ - entity.name
--           ^^ keyword.operator.word.sql

CREATE UNIQUE INDEX ON fancy_table(fancy_column,mycount) WHERE myflag IS NULL;
--     ^^^^^^^^^^^^ keyword.other.sql
--                  ^^ - entity.name
--                  ^^ keyword.operator.word.sql
--                     ^^^^^^^^^^^ - entity.name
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

BEGIN DEFERRED;
-- <- keyword.other.LUW.sql
--    ^^^^^^^^ keyword.other.LUW.sql

BEGIN IMMEDIATE;
-- <- keyword.other.LUW.sql
--    ^^^^^^^^^ keyword.other.LUW.sql

BEGIN EXCLUSIVE TRANSACTION;
-- <- keyword.other.LUW.sql
--    ^^^^^^^^^ keyword.other.LUW.sql
--              ^^^^^^^^^^^ keyword.other.LUW.sql

COMMIT TRANSACTION;
-- <- keyword.other.LUW.sql
--     ^^^^^^^^^^^ keyword.other.LUW.sql

ROLLBACK WORK;
-- <- keyword.other.LUW.sql
--       ^^^^ keyword.other.LUW.sql


CREATE TEMP TABLE temp_table (id INTEGER PRIMARY KEY AUTOINCREMENT);
--     ^^^^ keyword.other.sql
--          ^^^^^ keyword.other.sql
--                ^^^^^^^^^^ entity.name.struct.table.sql
--                                                   ^^^^^^^^^^^^^ storage.modifier.sql

CREATE VIRTUAL TABLE virtual_table USING fts5(data);
--     ^^^^^^^ keyword.other.sql
--             ^^^^^ keyword.other.sql
--                   ^^^^^^^^^^^^^ entity.name.struct.table.sql

CREATE TABLE typed (a BLOB, b FLOAT, c DOUBLE, d CLOB, e JSON, f INT2, g INT8, h MEDIUMINT, i ANY, j TINYINT);
--                    ^^^^ storage.type.sql
--                            ^^^^^ storage.type.sql
--                                     ^^^^^^ storage.type.sql
--                                               ^^^^ storage.type.sql
--                                                       ^^^^ storage.type.sql
--                                                               ^^^^ storage.type.sql
--                                                                       ^^^^ storage.type.sql
--                                                                               ^^^^^^^^^ storage.type.sql
--                                                                                            ^^^ storage.type.sql
--                                                                                                   ^^^^^^^ storage.type.sql

CREATE INDEX idx_name ON tbl (a);
--           ^^^^^^^^ entity.name.struct.index.sql
--                    ^^ keyword.operator.word.sql

CREATE VIEW v_name AS SELECT 1;
--          ^^^^^^ entity.name.struct.view.sql

DROP TABLE drop_me;
--         ^^^^^^^ - entity.name

ALTER TABLE alter_me RENAME TO new_me;
--          ^^^^^^^^ - entity.name
--                   ^^^^^^ keyword.other.rename.sql
--                          ^^ keyword.other.rename.sql

CREATE TABLE constraints (u TEXT UNIQUE, i INTEGER PRIMARY KEY AUTOINCREMENT);
--                               ^^^^^^ storage.modifier.sql
--                                                             ^^^^^^^^^^^^^ storage.modifier.sql

CREATE TABLE strict_tbl (x INT) STRICT;
--                              ^^^^^^ keyword.other.sql

CREATE TABLE without_rowid (x INT) WITHOUT ROWID;
--                                 ^^^^^^^ keyword.other.sql
--                                         ^^^^^ keyword.other.sql

CREATE TABLE generated (x INT GENERATED ALWAYS AS (1) STORED);
--                            ^^^^^^^^^ keyword.other.sql
--                                      ^^^^^^ keyword.other.sql
--                                             ^^ keyword.other.sql
--                                                    ^^^^^^ keyword.other.sql

CREATE TABLE defer_tbl (a INT DEFERRABLE INITIALLY DEFERRED);
--                            ^^^^^^^^^^ keyword.other.sql
--                                                 ^^^^^^^^ keyword.other.sql

CREATE TABLE fk_tbl (a INT REFERENCES p(a) ON DELETE NO ACTION);
--                                            ^^^^^^ storage.modifier.sql
--                                                   ^^ storage.modifier.sql
--                                                      ^^^^^^ storage.modifier.sql

CREATE TABLE coll_tbl (a TEXT COLLATE NOCASE);
--                            ^^^^^^^ keyword.other.sql

SELECT 0x1F, 1.5, .5, 1e3, X'5351';
--     ^^^^ constant.numeric.sql
--           ^^^ constant.numeric.sql
--            ^^ constant.numeric.sql
--                    ^^^ constant.numeric.sql
--                         ^ constant.other.blob.sql

INSERT OR REPLACE INTO t (a) VALUES (1) RETURNING a;
--^^^^^^ keyword.other.DML.sql
--        ^^^^^^^ keyword.other.DML.sql
--                ^^^^ keyword.other.DML.sql
--                                      ^^^^^^^^^ keyword.other.DML.sql

REPLACE INTO t (a) VALUES (1);
--^^^^^^^ keyword.other.DML.sql
--      ^^^^ keyword.other.DML.sql

INSERT INTO t (a) VALUES (1) ON CONFLICT (a) DO UPDATE SET a = excluded.a;
--                           ^^ keyword.operator.word.sql
--                              ^^^^^^^^ keyword.other.DML.sql
--                                           ^^ keyword.other.DML.sql
--                                              ^^^^^^ keyword.other.DML.sql
--                                                             ^^^^^^^^ keyword.other.DML.sql

WITH RECURSIVE c AS (SELECT 1) SELECT * FROM c;
-- <- keyword.other.DML.sql
--   ^^^^^^^^^ keyword.other.DML.sql

WITH c AS MATERIALIZED (SELECT 1) SELECT * FROM c;
--        ^^^^^^^^^^^^ keyword.other.DML.sql

SELECT a FROM x INTERSECT SELECT a FROM y;
--              ^^^^^^^^^ keyword.other.DML.sql

SELECT a FROM x EXCEPT SELECT a FROM y;
--              ^^^^^^ keyword.other.DML.sql

SELECT * FROM a FULL OUTER JOIN b ON a.id = b.id;
--              ^^^^ keyword.other.DML.sql
--                   ^^^^^ keyword.other.DML.sql
--                         ^^^^ keyword.other.DML.sql

SELECT * FROM t ORDER BY a DESC NULLS LAST LIMIT 1 OFFSET 2;
--                              ^^^^^ keyword.other.order.sql
--                                    ^^^^ keyword.other.order.sql
--                                                 ^^^^^^ keyword.other.DML.sql

SELECT * FROM t INDEXED BY idx;
--              ^^^^^^^ keyword.other.DML.sql
--                      ^^ keyword.other.DML.sql

SELECT * FROM t NOT INDEXED;
--              ^^^ keyword.other.DML.sql
--                  ^^^^^^^ keyword.other.DML.sql

SELECT COUNT(DISTINCT a) FROM t;
--           ^^^^^^^^ keyword.other.DML.sql

SELECT ALL a FROM t;
--     ^^^ keyword.other.DML.sql

SELECT * FROM t WHERE a GLOB 'x*';
--                      ^^^^ keyword.operator.logical.sql

SELECT * FROM t WHERE a ISNULL;
--                      ^^^^^^ keyword.operator.logical.sql

SELECT CAST(a AS INTEGER) FROM t;
--     ^^^^ support.function.sql

SELECT sum(a) OVER (PARTITION BY b ORDER BY c ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) FROM t;
--            ^^^^ keyword.other.window.sql
--                  ^^^^^^^^^ keyword.other.window.sql
--                                            ^^^^ keyword.other.window.sql
--                                                         ^^^^^^^^^ keyword.other.window.sql
--                                                                   ^^^^^^^^^ keyword.other.window.sql
--                                                                                 ^^^^^^^ keyword.other.window.sql

SELECT sum(a) FILTER (WHERE a > 0) OVER () FROM t;
--            ^^^^^^ keyword.other.window.sql

SELECT a, row_number() OVER win FROM t WINDOW win AS (ORDER BY a);
--                     ^^^^ keyword.other.window.sql
--                                     ^^^^^^ keyword.other.window.sql

SELECT COALESCE(a, 0), SUBSTR(b, 1, 2), JSON_EXTRACT(c, '$.x'), CAST(a AS TEXT) FROM t;
--     ^^^^^^^^ support.function.sql
--                     ^^^^^^ support.function.sql
--                                      ^^^^^^^^^^^^ support.function.json.sql
--                                                              ^^^^ support.function.sql

SAVEPOINT s;
-- <- keyword.other.LUW.sql

RELEASE SAVEPOINT s;
--^^^^^^^ keyword.other.LUW.sql
--      ^^^^^^^^^ keyword.other.LUW.sql

ROLLBACK TO SAVEPOINT s;
--^^^^^^^^ keyword.other.LUW.sql
--       ^^ keyword.other.LUW.sql
--          ^^^^^^^^^ keyword.other.LUW.sql

END TRANSACTION;
--^^^ keyword.other.LUW.sql
--  ^^^^^^^^^^^ keyword.other.LUW.sql

ATTACH DATABASE 'x.db' AS x;
--^^^^^^ keyword.other.sql
--     ^^^^^^^^ keyword.other.sql

DETACH DATABASE x;
--^^^^^^ keyword.other.sql
--     ^^^^^^^^ keyword.other.sql

VACUUM INTO 'x.db';
-- <- keyword.other.sql
--     ^^^^ keyword.other.DML.sql

ANALYZE;
-- <- keyword.other.sql

REINDEX;
-- <- keyword.other.sql

EXPLAIN QUERY PLAN SELECT 1;
--^^^^^^^ keyword.other.sql
--      ^^^^^ keyword.other.sql
--            ^^^^ keyword.other.sql

CREATE TRIGGER trg BEFORE INSERT ON tbl FOR EACH ROW WHEN NEW.a IS NULL BEGIN SELECT 1; END;
--             ^^^ entity.name.function.trigger.sql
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
--                    ^^ entity.name.struct.view.sql

CREATE TEMP TRIGGER tt BEFORE INSERT ON tbl BEGIN SELECT 1; END;
--     ^^^^ keyword.other.sql
--          ^^^^^^^ keyword.other.sql
--                  ^^ entity.name.function.trigger.sql
--                     ^^^^^^ keyword.other.sql

CREATE TABLE as_tbl AS SELECT 1;
--           ^^^^^^ entity.name.struct.table.sql

DROP INDEX idx;
--         ^^^ - entity.name

DROP VIEW v;
--        ^ - entity.name

DROP TRIGGER trg;
--           ^^^ - entity.name

ALTER TABLE ONLY t ADD COLUMN a INT;
--          ^^^^ keyword.other.sql
--               ^ - entity.name

CREATE TABLE gen_virt (x INT GENERATED ALWAYS AS (1) VIRTUAL);
--                                                   ^^^^^^^ keyword.other.sql

CREATE TABLE conf (a INT UNIQUE ON CONFLICT REPLACE);
--                       ^^^^^^ storage.modifier.sql
--                                 ^^^^^^^^ keyword.other.DML.sql
--                                          ^^^^^^^ keyword.other.conflict.sql

CREATE TRIGGER trg AFTER UPDATE OF a ON tbl BEGIN SELECT 1; END;
--                 ^^^^^ keyword.other.sql
--                       ^^^^^^ keyword.other.DML.sql
--                              ^^ keyword.other.DML.sql

SELECT * FROM t WHERE a = ? AND b = ?2;
--                        ^ variable.parameter.sql
--                                  ^^ variable.parameter.sql

SELECT :name, @name, $name FROM t;
--     ^^^^^ variable.parameter.sql
--            ^^^^^ variable.parameter.sql
--                   ^^^^^ variable.parameter.sql

SELECT a & b, a | b, a << 1, ~a, a ->> '$.x' FROM t;
--       ^ keyword.operator.bitwise.sql
--              ^ keyword.operator.bitwise.sql
--                     ^^ keyword.operator.bitwise.sql
--                           ^ keyword.operator.bitwise.sql
--                                 ^^^ keyword.operator.comparison.sql

SELECT sum(a) OVER (ORDER BY a ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE TIES) FROM t;
--                                                                              ^^^^^^^ keyword.other.window.sql
--                                                                                      ^^^^ keyword.other.window.sql

SELECT RAISE(IGNORE), REPLACE(a, 'x', 'y'), GROUP_CONCAT(a), LIKELIHOOD(a, 0.5) FROM t;
--     ^^^^^ support.function.sql
--                    ^^^^^^^ support.function.sql
--                                          ^^^^^^^^^^^^ support.function.sql
--                                                           ^^^^^^^^^^ support.function.sql

SELECT json_each(a), JSON_EXTRACT(b, '$.y') FROM t;
--     ^^^^^^^^^ support.function.json.sql
--                   ^^^^^^^^^^^^ support.function.json.sql

PRAGMA foreign_keys(off);
--                  ^^^ constant.language.boolean.sql

PRAGMA temp_store = MEMORY;
--     ^^^^^^^^^^ support.constant.pragma-name.sql
--                  ^^^^^^ constant.language.pragma-value.sql

PRAGMA locking_mode = EXCLUSIVE;
--                    ^^^^^^^^^ constant.language.pragma-value.sql

INSERT OR IGNORE INTO t (a) VALUES (1);
-- <- keyword.other.DML.sql
--        ^^^^^^ keyword.other.DML.sql


create table meta_scope_tbl (id int);
--           ^^^^^^^^^^^^^^ meta.create.sql entity.name.struct.table.sql

DROP TABLE meta_scope_drop;
--         ^^^^^^^^^^^^^^^ meta.drop.sql - entity.name

ALTER TABLE meta_scope_alter RENAME TO meta_scope_new;
--          ^^^^^^^^^^^^^^^^ meta.alter.sql - entity.name


DROP TABLE drop_cascade CASCADE;
--         ^^^^^^^^^^^^ - entity.name
--                      ^^^^^^^ keyword.other.cascade.sql

INSERT INTO t (a) VALUES (1) ON CONFLICT DO NOTHING;
--                           ^^ keyword.operator.word.sql
--                              ^^^^^^^^ keyword.other.DML.sql
--                                       ^^ keyword.other.DML.sql
--                                          ^^^^^^^ keyword.other.DML.sql


CREATE TRIGGER meta_trg BEFORE INSERT ON t BEGIN SELECT 1; SELECT 2; END;
--             ^^^^^^^^ meta.create.sql entity.name.function.trigger.sql
--                                               ^^^^^^ meta.create.sql keyword.other.DML.sql
--                                                                   ^^^ meta.create.sql keyword.other.DML.sql


CREATE TRIGGER meta_case BEFORE INSERT ON t BEGIN SELECT CASE WHEN NEW.a IS NULL THEN 1 ELSE 2 END; SELECT 3; END;
--                                                                                                  ^^^^^^ meta.create.sql keyword.other.DML.sql
--                                                                                                            ^^^ meta.create.sql keyword.other.DML.sql


-- Regression: DROP and ADD must match whole words.
DROP TABLESPACE ts;
--   ^^^^^^^^^^ keyword.other.sql
--              ^^ meta.drop.sql - entity.name

ALTER TABLE t DROP user_id;
--            ^^^^ keyword.other.drop.sql
--                 ^^^^^^^ - keyword - entity

ALTER TABLE t DROP type_code;
--                 ^^^^^^^^^ - keyword - entity

ALTER TABLE t ADD index_count INT;
--            ^^^ keyword.other.add.sql
--                ^^^^^^^^^^^ - keyword

ALTER TABLE t ADD columnist TEXT;
--                ^^^^^^^^^ - keyword

-- Regression: DROP inside ALTER must not leave meta.alter open.
ALTER TABLE t DROP INDEX i;
--            ^^^^ meta.alter.sql keyword.other.drop.sql
--                 ^^^^^ keyword.other.sql
SELECT 1;
-- <- - meta.alter - meta.drop

-- SQLite: the COLUMN keyword is optional.
ALTER TABLE t ADD c INT;
--            ^^^ keyword.other.add.sql
--                  ^^^ storage.type.sql

ALTER TABLE t DROP c;
--            ^^^^ keyword.other.drop.sql

ALTER TABLE t RENAME c TO d;
--            ^^^^^^ keyword.other.rename.sql
--                     ^^ keyword.other.rename.sql

ALTER TABLE t ALTER COLUMN c SET DEFAULT 0;
--            ^^^^^ meta.alter.sql keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.sql
--                               ^^^^^^^ storage.modifier.sql
SELECT 1;
-- <- - meta.alter

-- Regression: BEGIN only opens a body in CREATE TRIGGER.
CREATE TABLE ev (begin INT, finish INT);
SELECT 1;
-- <- - meta.create

CREATE TRIGGER trg_meta AFTER DELETE ON t BEGIN DELETE FROM u; END;
--                                        ^^^^^ meta.create.sql keyword.other.LUW.sql
--                                                             ^^^ meta.create.sql keyword.other.DML.sql
SELECT 1;
-- <- - meta.create

-- Regression: a missing semicolon must not leak into the next statement.
CREATE TABLE a (x INT)
CREATE TABLE b (x INT);
-- <- meta.create.sql keyword.other.ddl.sql
SELECT 1;
-- <- - meta.create

CREATE TABLE c (x INT)
GO
-- <- keyword.other.sql - meta.create
SELECT 1;
-- <- - meta.create

DROP TABLE d
ALTER TABLE e ADD f INT;
-- <- meta.alter.sql - meta.drop
SELECT 1;
-- <- - meta.alter - meta.drop

PRAGMA foreign_keys = ON
DELETE FROM t;
-- <- keyword.other.DML.sql - constant
--           ^ punctuation.terminator.statement.sql

PRAGMA foreign_keys = ON -- trailing comment
DELETE FROM t;
-- <- keyword.other.DML.sql - constant

-- Regression: backslash is literal in standard SQL and SQLite strings.
SELECT 'C:\', x FROM t;
--     ^^^^^ string.quoted.single.sql
--        ^ - constant.character.escape
--          ^ punctuation.separator.sequence.sql - string
--              ^^^^ keyword.other.DML.sql - string

-- MySQL-style escaped quote is still recognised.
SELECT 'it\'s' FROM t;
--        ^^ constant.character.escape.sql
--             ^^^^ keyword.other.DML.sql - string

-- PostgreSQL escape strings.
SELECT E'a\nb';
--     ^ storage.type.string.sql
--        ^^ string.quoted.single.sql constant.character.escape.sql
--            ^ punctuation.terminator.statement.sql - string

-- Regression: backticks are escaped by doubling, not backslash.
SELECT `a``b`, `c\` FROM t;
--       ^^ string.quoted.other.backtick.sql constant.character.escape.sql
--               ^ string.quoted.other.backtick.sql - constant
--                  ^^^^ keyword.other.DML.sql - string

-- Regression: "times" and "timestamps" are column names, not types.
SELECT times, timestamps FROM t;
--     ^^^^^ - storage.type
--            ^^^^^^^^^^ - storage.type

CREATE TABLE tz (a TIMESTAMPTZ, b TIMETZ(3), c TIME WITH TIME ZONE);
--                 ^^^^^^^^^^^ storage.type.sql
--                                ^^^^^^ storage.type.sql
--                                       ^ constant.numeric.sql
--                                             ^^^^^^^^^^^^^^^^^^^ storage.type.sql

-- Regression: CHARACTER(n) and the other SQLite affinity type names.
CREATE TABLE affinity (
    a CHARACTER(20),
--    ^^^^^^^^^ storage.type.sql
--              ^^ constant.numeric.sql
    b NCHAR(55),
--    ^^^^^ storage.type.sql
    c VARYING CHARACTER(255),
--    ^^^^^^^^^^^^^^^^^ storage.type.sql
    d NATIVE CHARACTER(70),
--    ^^^^^^^^^^^^^^^^ storage.type.sql
    e UNSIGNED BIG INT,
--    ^^^^^^^^ storage.modifier.sql
--             ^^^^^^^ storage.type.sql
    f DECIMAL(10, 5),
--    ^^^^^^^ storage.type.sql
--            ^^ constant.numeric.sql
--                ^ constant.numeric.sql
    g NUMERIC(10),
--    ^^^^^^^ storage.type.sql
--            ^^ constant.numeric.sql
    h UUID, i JSONB, j INTERVAL
--    ^^^^ storage.type.sql
--            ^^^^^ storage.type.sql
--                     ^^^^^^^^ storage.type.sql
);

-- Regression: doubled quote inside a LIKE pattern.
SELECT * FROM t WHERE a LIKE '%it''s%';
--                           ^^^^^^^^^ meta.string.like.sql string.quoted.single.sql
--                               ^^ constant.character.escape.sql
--                            ^ keyword.operator.wildcard.sql
--                                  ^ keyword.operator.wildcard.sql
--                                    ^ punctuation.terminator.statement.sql - string

-- SQLite functions that share a name with a type.
SELECT date('now'), time('now'), datetime('now'), char(65, 66), json('{}'), jsonb('{}');
--     ^^^^ support.function.sql
--                  ^^^^ support.function.sql
--                               ^^^^^^^^ support.function.sql
--                                                ^^^^ support.function.sql
--                                                              ^^^^ support.function.json.sql
--                                                                          ^^^^^ support.function.json.sql

CREATE TABLE ft (a CHAR(10), b TIME(3), c JSON);
--                 ^^^^ storage.type.sql
--                             ^^^^ storage.type.sql
--                                        ^^^^ storage.type.sql

-- Math, window and other functions.
SELECT ceil(a), log10(a), pi(), row_number() OVER (), lag(a) OVER (), if(a, 1, 2), unistr('x') FROM t;
--     ^^^^ support.function.sql
--              ^^^^^ support.function.sql
--                        ^^ support.function.sql
--                              ^^^^^^^^^^ support.function.sql
--                                                    ^^^ support.function.sql
--                                                                    ^^ support.function.sql
--                                                                                 ^^^^^^ support.function.sql
--                                           ^^^^ keyword.other.window.sql

SELECT lower(a), lower FROM t;
--     ^^^^^ support.function.string.sql
--               ^^^^^ - support

-- Bracketed identifiers.
CREATE TABLE [my table] ([my col] INT);
--            ^^^^^^^^ entity.name.struct.table.sql
--                       ^^^^^^^^ string.quoted.other.brackets.sql
--                                ^^^ storage.type.sql

SELECT [select], [a]]b] FROM [dbo].[t];
--     ^^^^^^^^ string.quoted.other.brackets.sql - keyword
--                 ^^ constant.character.escape.sql
--                      ^^^^ keyword.other.DML.sql

SELECT arr[1], arr[i], ARRAY[a, b] FROM t;
--        ^^^ - string
--                ^^^ - string
--                          ^^^^^^ - string

-- Conflict resolution words that are also LUW keywords.
CREATE TABLE c2 (a INT UNIQUE ON CONFLICT ROLLBACK);
--                            ^^ keyword.operator.word.sql
--                               ^^^^^^^^ keyword.other.DML.sql
--                                        ^^^^^^^^ keyword.other.conflict.sql

SELECT RAISE(ROLLBACK, 'x'), RAISE(ABORT, 'y');
--     ^^^^^ support.function.sql
--           ^^^^^^^^ keyword.other.conflict.sql
--                                 ^^^^^ keyword.other.conflict.sql

-- Asterisk: wildcard vs multiplication.
SELECT a * b, count(*), t.*, (2*3) FROM t;
--       ^ keyword.operator.arithmetic.sql
--                  ^ variable.language.wildcard.asterisk.sql
--                        ^ variable.language.wildcard.asterisk.sql
--                            ^^^ - variable.language.wildcard
--                             ^ keyword.operator.arithmetic.sql

SELECT *
--     ^ variable.language.wildcard.asterisk.sql
FROM t RETURNING *;
--               ^ variable.language.wildcard.asterisk.sql

-- Keywords that are also common column names only highlight in context.
SELECT filter, rows, range, groups, window, key, offset, release, strict, before FROM t;
--     ^^^^^^ - keyword
--             ^^^^ - keyword
--                   ^^^^^ - keyword
--                          ^^^^^^ - keyword
--                                  ^^^^^^ - keyword
--                                          ^^^ - storage
--                                               ^^^^^^ - keyword
--                                                       ^^^^^^^ - keyword
--                                                                ^^^^^^ - keyword
--                                                                        ^^^^^^ - keyword

SELECT sum(a) OVER (ORDER BY a RANGE BETWEEN 1 PRECEDING AND CURRENT ROW) FROM t;
--                             ^^^^^ keyword.other.window.sql

SELECT * FROM t ORDER BY a OFFSET 10 ROWS FETCH NEXT 5 ROWS ONLY;
--                         ^^^^^^ keyword.other.DML.sql
--                                   ^^^^ keyword.other.DML.sql
--                                                     ^^^^ keyword.other.DML.sql

RELEASE sp;
-- <- keyword.other.LUW.sql

BEGIN TRAN;
--    ^^^^ keyword.other.LUW.sql

CREATE TRIGGER t_stmt BEFORE TRUNCATE ON t FOR EACH STATEMENT EXECUTE FUNCTION f();
--                    ^^^^^^ keyword.other.sql
--                                         ^^^^^^^^^^^^^^^^^^ keyword.other.sql

-- Joins.
SELECT * FROM a NATURAL INNER JOIN b NATURAL CROSS JOIN c;
--              ^^^^^^^^^^^^^^^^^^ keyword.other.DML.sql
--                                   ^^^^^^^^^^^^^^^^^^ keyword.other.DML.sql

-- IF NOT EXISTS belongs to the CREATE statement.
CREATE TABLE IF NOT EXISTS m (x INT);
--           ^^^^^^^^^^^^^ meta.create.sql
--                         ^ meta.create.sql entity.name.struct.table.sql

DROP VIEW IF EXISTS mv;
--        ^^^^^^^^^ meta.drop.sql

-- ANY is a type in STRICT tables, an operator elsewhere.
SELECT * FROM t WHERE a = ANY(arr);
--                        ^^^ - storage.type

-- Numbers.
SELECT 1., 1_000, 0x1F_FF, 1.5e-3;
--     ^^ constant.numeric.sql
--         ^^^^^ constant.numeric.sql
--                ^^^^^^^ constant.numeric.sql
--                         ^^^^^^ constant.numeric.sql

-- Operators.
SELECT a == b, a != b;
--       ^^ keyword.operator.comparison.sql
--               ^^ keyword.operator.comparison.sql

-- Parameters and variables.
SELECT $1, @@ROWCOUNT, @local;
--     ^^ variable.parameter.sql
--         ^^^^^^^^^^ variable.language.sql
--                     ^^^^^^ variable.parameter.sql

-- MySQL column modifiers.
CREATE TABLE my (id INT UNSIGNED AUTO_INCREMENT, KEY (id));
--                      ^^^^^^^^ storage.modifier.sql
--                               ^^^^^^^^^^^^^^ storage.modifier.sql
--                                               ^^^ storage.modifier.sql

-- Authorization.
GRANT SELECT ON t TO u WITH GRANT OPTION;
-- <- keyword.other.authorization.sql
--                     ^^^^^^^^^^^^^^^^^ keyword.other.authorization.sql

-- PostgreSQL "#>" is an operator, not a MySQL comment.
SELECT a #> '{x}' FROM t;
--       ^^ - comment
--                ^^^^ keyword.other.DML.sql

SELECT 1; # MySQL comment
--        ^^^^^^^^^^^^^^^ comment.line.number-sign.sql

-- Whole-word ATTACH.
SELECT attachment FROM t;
--     ^^^^^^^^^^ - keyword

-- More CREATE/DROP object types.
CREATE MATERIALIZED VIEW mv AS SELECT 1;
--     ^^^^^^^^^^^^^^^^^ keyword.other.sql
--                       ^^ entity.name.struct.view.sql

CREATE UNIQUE NONCLUSTERED INDEX ix ON t (a);
--     ^^^^^^^^^^^^^^^^^^^^^^^^^ keyword.other.sql
--                               ^^ entity.name.struct.index.sql

DROP MATERIALIZED VIEW mv;
--   ^^^^^^^^^^^^^^^^^ keyword.other.sql
--                     ^^ - entity.name

CREATE TABLE sw (x INT) STRICT, WITHOUT ROWID;
--                      ^^^^^^ keyword.other.sql
--                              ^^^^^^^^^^^^^ keyword.other.sql

-- Backslash escapes (MySQL) are highlighted but only \' can hide a closing quote.
SELECT 'a\tb', 'C:\\', 'x' FROM t;
--       ^^ constant.character.escape.sql
--                ^^ constant.character.escape.sql
--                     ^^^ string.quoted.single.sql
--                         ^^^^ keyword.other.DML.sql - string
SELECT '\'' FROM t;
--      ^^ constant.character.escape.sql
--          ^^^^ keyword.other.DML.sql - string

-- Regression: quoted DDL names may contain doubled quotes.
CREATE TABLE "a""b" (x INT);
--            ^^^^ meta.toc-list.full-identifier.sql entity.name.struct.table.sql

CREATE TABLE `c``d`.[e]]f] (x INT);
--           ^^^^^^ - entity.name
--                 ^ punctuation.accessor.dot.sql
--                   ^^^^ entity.name.struct.table.sql

-- GLOB is an operator, glob(pattern, string) a function.
SELECT * FROM t WHERE a GLOB 'x*' AND glob('*.txt', b);
--                      ^^^^ keyword.operator.logical.sql
--                                    ^^^^ support.function.sql - keyword

-- sqlite_* and pragma_* functions.
SELECT sqlite_version(), sqlite_compileoption_used('X') FROM pragma_table_info('t');
--     ^^^^^^^^^^^^^^ support.function.sql
--                       ^^^^^^^^^^^^^^^^^^^^^^^^^ support.function.sql
--                                                           ^^^^^^^^^^^^^^^^^ support.function.sql

-- Concatenation.
SELECT a || b;
--       ^^ keyword.operator.concatenation.sql

-- COMMENT ON (PostgreSQL).
COMMENT ON TABLE t IS 'x';
-- <- keyword.other.object-comments.sql
--                 ^^ keyword.other.object-comments.sql
--                    ^^^ string.quoted.single.sql - keyword

-- Qualified wildcard followed by something other than a list separator.
SELECT t.* REPLACE (a AS b) FROM t;
--       ^ variable.language.wildcard.asterisk.sql

-- Conflict keywords outside their usual multi-word forms.
INSERT IGNORE t VALUES (1);
--     ^^^^^^ keyword.other.conflict.sql

CREATE TABLE cf (a INT UNIQUE ON CONFLICT
    ABORT);
--  ^^^^^ keyword.other.conflict.sql

-- Doubled quote in a PostgreSQL escape string.
SELECT E'it''s';
--         ^^ constant.character.escape.sql
--             ^ punctuation.terminator.statement.sql - string

-- CREATE with no object name.
CREATE TABLE (x INT);
--            ^ - entity.name
--              ^^^ meta.create.sql storage.type.sql

-- Trigger missing END, and trigger missing BEGIN: the next DDL statement closes it.
CREATE TRIGGER tr_no_end AFTER INSERT ON t BEGIN SELECT 1;
CREATE TABLE after_no_end (a INT);
-- <- meta.create.sql keyword.other.ddl.sql
--           ^^^^^^^^^^^^ entity.name.struct.table.sql
SELECT 1;
-- <- - meta.create

CREATE TRIGGER tr_no_begin AFTER INSERT ON t
CREATE TABLE after_no_begin (a INT);
--           ^^^^^^^^^^^^^^ entity.name.struct.table.sql
SELECT 1;
-- <- - meta.create

-- Nested CASE inside a trigger body.
CREATE TRIGGER tr_case AFTER INSERT ON t BEGIN SELECT CASE WHEN 1 THEN CASE 2 WHEN 2 THEN 3 END END; END;
--                                                                     ^^^^ keyword.other.DML.sql
--                                                                                          ^^^ keyword.other.DML.sql
--                                                                                              ^^^ keyword.other.DML.sql
--                                                                                                   ^^^ meta.create.sql keyword.other.DML.sql
SELECT 1;
-- <- - meta.create

-- ALTER missing its semicolon.
ALTER TABLE t ADD c INT
CREATE TABLE after_alter (a INT);
-- <- meta.create.sql - meta.alter
SELECT 1;
-- <- - meta.alter - meta.create

-- LIKE with a parameter instead of a string, and ESCAPE with a parameter.
SELECT * FROM t WHERE a LIKE ? AND b LIKE 'x' ESCAPE ?;
--                           ^ variable.parameter.sql
--                                        ^^^ meta.string.like.sql
--                                            ^^^^^^ keyword.operator.word.sql
--                                                   ^ variable.parameter.sql

-- Malformed: the escape character ends the pattern.
SELECT * FROM t WHERE a LIKE '%\' ESCAPE '\';
--                                ^^^^^^ keyword.operator.word.sql
--                                          ^ punctuation.terminator.statement.sql - string

-- Each kind of object a CREATE statement defines gets its own entity.name scope.
CREATE FUNCTION f() RETURNS INT AS 'SELECT 1';
--              ^ meta.create.sql entity.name.function.sql
CREATE OR REPLACE PROCEDURE p() AS 'x';
--                          ^ entity.name.function.sql
CREATE AGGREGATE agg (int) (sfunc = f, stype = int);
--               ^^^ entity.name.function.sql
CREATE TYPE mood AS ENUM ('sad', 'ok');
--          ^^^^ entity.name.type.sql
CREATE DOMAIN posint AS INT CHECK (VALUE > 0);
--            ^^^^^^ entity.name.type.sql
CREATE SCHEMA IF NOT EXISTS app;
--                          ^^^ entity.name.namespace.sql
CREATE DATABASE shop;
--              ^^^^ entity.name.namespace.sql
CREATE SEQUENCE seq START 1;
--              ^^^ entity.name.other.sql
CREATE EXTENSION pg_trgm;
--               ^^^^^^^ entity.name.other.sql
CREATE TABLESPACE fast LOCATION '/ssd';
--                ^^^^ entity.name.other.sql
CREATE UNLOGGED TABLE scratch (a INT);
--                    ^^^^^^^ entity.name.struct.table.sql
CREATE OR REPLACE VIEW main.recent AS SELECT 1;
--                     ^^^^ - entity.name
--                          ^^^^^^ entity.name.struct.view.sql
CREATE INDEX IF NOT EXISTS ix_a ON t (a);
--                         ^^^^ entity.name.struct.index.sql
--                                 ^ - entity.name

-- ALTER and DROP name an existing object: not a definition, but still read as a
-- name, so a name that is also a keyword or type is not colored as one.
DROP TABLE IF EXISTS date;
--                   ^^^^ meta.drop.sql - entity.name - storage
ALTER TABLE text RENAME TO body;
--          ^^^^ meta.alter.sql - entity.name - storage
DROP FUNCTION IF EXISTS main."my func";
--                           ^^^^^^^^^ - entity.name - string
DROP INDEX idx ON tbl;
--         ^^^ - entity.name
--             ^^ keyword.operator.word.sql

-- CONFLICT, NOTHING and EXCLUDED are keywords only inside an ON CONFLICT clause.
SELECT conflict, nothing, excluded FROM t;
--     ^^^^^^^^ - keyword
--               ^^^^^^^ - keyword
--                        ^^^^^^^^ - keyword

-- Constraint conflict resolution ends the clause; the definition continues.
CREATE TABLE cr (a INT PRIMARY KEY ON CONFLICT IGNORE, b INT NOT NULL ON CONFLICT FAIL, c INT);
--                                             ^^^^^^ keyword.other.conflict.sql
--                                                                                ^^^^ keyword.other.conflict.sql
--                                                                                        ^^^ storage.type.sql
--                                                                                            ^ meta.create.sql punctuation.terminator.statement.sql
SELECT 1;
-- <- - meta.create

-- Upsert with a target, a WHERE on the target, and parentheses in the update.
INSERT INTO t (a, b) VALUES (1, 2)
    ON CONFLICT (a) WHERE b > 0
--  ^^ keyword.operator.word.sql
--     ^^^^^^^^ keyword.other.DML.sql
--                  ^^^^^ keyword.other.DML.sql
    DO UPDATE SET b = (excluded.b + 1) WHERE t.b < excluded.b
--  ^^ keyword.other.DML.sql
--     ^^^^^^ keyword.other.DML.sql
--                     ^^^^^^^^ keyword.other.DML.sql
--                                                 ^^^^^^^^ keyword.other.DML.sql
    RETURNING b;
--  ^^^^^^^^^ keyword.other.DML.sql
SELECT excluded FROM t;
--     ^^^^^^^^ - keyword

-- SQLite allows several upsert clauses.
INSERT INTO t VALUES (1) ON CONFLICT (a) DO NOTHING ON CONFLICT DO UPDATE SET a = excluded.a;
--                                          ^^^^^^^ keyword.other.DML.sql
--                                                     ^^^^^^^^ keyword.other.DML.sql
--                                                                                ^^^^^^^^ keyword.other.DML.sql

-- PostgreSQL: ON CONFLICT ON CONSTRAINT, and an upsert inside a CTE.
WITH ins AS (INSERT INTO t VALUES (1) ON CONFLICT ON CONSTRAINT t_pkey DO NOTHING RETURNING *) SELECT * FROM ins;
--                                                   ^^^^^^^^^^ storage.modifier.sql
--                                                                        ^^^^^^^ keyword.other.DML.sql
--                                                                                          ^ variable.language.wildcard.asterisk.sql
--                                                                                             ^^^^^^ keyword.other.DML.sql

-- DO outside an upsert is still a keyword (MySQL WHILE ... DO, PostgreSQL DO blocks).
WHILE i < 10 DO SET i = i + 1; END WHILE;
--           ^^ keyword.other.DML.sql

-- A malformed or unterminated ON CONFLICT clause does not leak.
INSERT INTO t VALUES (1) ON CONFLICT DO;
--                                     ^ punctuation.terminator.statement.sql
INSERT INTO t VALUES (1) ON CONFLICT DO UPDATE SET a = 1
GO
-- <- keyword.other.sql
SELECT excluded FROM t;
--     ^^^^^^^^ - keyword
INSERT INTO t VALUES (1) ON CONFLICT DO UPDATE SET a = 1
CREATE TABLE after_upsert (a INT);
-- <- meta.create.sql keyword.other.ddl.sql
--           ^^^^^^^^^^^^ entity.name.struct.table.sql
SELECT excluded FROM t;
--     ^^^^^^^^ - keyword

-- Window definitions are their own context; frame keywords exist only inside.
SELECT sum(a) OVER (PARTITION BY (a + b) ORDER BY coalesce(c, 0) ROWS 2 PRECEDING) AS s, preceding FROM t;
--            ^^^^ keyword.other.window.sql - meta.group
--        ^ - meta.group
--                 ^ meta.group.window.sql punctuation.section.group.begin.sql
--                  ^^^^^^^^^^^^ meta.group.window.sql keyword.other.window.sql
--                                       ^^^^^^^^ meta.group.window.sql keyword.other.DML.sql
--                                                               ^^^^ keyword.other.window.sql
--                                                                      ^^^^^^^^^ keyword.other.window.sql
--                                                                               ^ meta.group.window.sql punctuation.section.group.end.sql
--                                                                                 ^^ keyword.operator.assignment.alias.sql - meta.group
--                                                                                       ^^^^^^^^^ - keyword

SELECT rank() OVER
    (ORDER BY a GROUPS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING EXCLUDE GROUP) FROM t;
--  ^ meta.group.window.sql punctuation.section.group.begin.sql
--              ^^^^^^ keyword.other.window.sql
--                             ^^^^^^^^^^^ keyword.other.window.sql
--                                             ^^^^^^^^^ keyword.other.window.sql
--                                                       ^^^^^^^^^ keyword.other.window.sql
--                                                                 ^^^^^^^^^^^^^ keyword.other.window.sql
--                                                                                ^^^^ keyword.other.DML.sql - meta.group

SELECT sum(a) OVER w1, avg(b) OVER w2 FROM t
WINDOW w1 AS (PARTITION BY a), w2 AS (w1 ORDER BY b RANGE UNBOUNDED PRECEDING);
-- <- keyword.other.window.sql
--        ^^ keyword.operator.assignment.alias.sql
--           ^ meta.group.window.sql
--                           ^ punctuation.separator.sequence.sql - meta.group
--                                ^^ keyword.operator.assignment.alias.sql
--                                                  ^^^^^ meta.group.window.sql keyword.other.window.sql
--                                                                            ^ punctuation.terminator.statement.sql - meta.group

-- Column names that are window keywords elsewhere.
SELECT over, unbounded, preceding, following, exclude, rows, range, groups, window FROM t;
--     ^^^^ - keyword
--           ^^^^^^^^^ - keyword
--                      ^^^^^^^^^ - keyword
--                                 ^^^^^^^^^ - keyword
--                                            ^^^^^^^ - keyword
--                                                     ^^^^ - keyword
--                                                           ^^^^^ - keyword
--                                                                  ^^^^^^ - keyword
--                                                                          ^^^^^^ - keyword

SELECT over FROM t;
--     ^^^^ - keyword

-- PARTITION BY also appears in table partitioning, where RANGE is not a frame.
CREATE TABLE m (d DATE) PARTITION BY RANGE (d);
--                      ^^^^^^^^^^^^ keyword.other.window.sql
--                                   ^^^^^ - keyword.other.window

SELECT * FROM t FETCH FIRST 1 ROW ONLY;
--                            ^^^ keyword.other.DML.sql

-- A window definition missing its ")" ends with the statement.
SELECT sum(a) OVER (PARTITION BY a;
SELECT preceding FROM t;
-- <- - meta.group
--     ^^^^^^^^^ - keyword
