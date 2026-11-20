CREATE TABLE items (id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY, name text NOT NULL);
INSERT INTO items (name)
SELECT format('item-%s', n)
FROM generate_series(1, 50) AS t(n); 
/*generate_series(1, 50): fonction de postgres qui produit une table virtuelle de 50 lignes
t(n):donne des nom à cette table( nom_table(nom_colonne) )*/