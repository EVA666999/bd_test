-- SQL запросы для интернет-магазина

-- 2.1. Получение информации о сумме товаров заказанных под каждого клиента
-- (Наименование клиента, сумма)
SELECT 
    c.name AS "Наименование клиента",
    COALESCE(SUM(o.total_amount), 0) AS "Сумма"
FROM clients c
LEFT JOIN orders o ON c.id = o.client_id
GROUP BY c.id, c.name
ORDER BY "Сумма" DESC;

-- 2.2. Найти количество дочерних элементов первого уровня вложенности 
-- для категорий номенклатуры
SELECT 
    parent.name AS "Категория",
    COUNT(child.id) AS "Количество дочерних элементов первого уровня"
FROM categories parent
LEFT JOIN categories child ON child.parent_id = parent.id
WHERE parent.parent_id IS NULL  -- Только корневые категории
GROUP BY parent.id, parent.name
ORDER BY parent.name;
