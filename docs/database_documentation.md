# Database Documentation

## Qazaq Manufacturing — CASE 23

**Орындаған:** Рахим Алихан  
**Тексерген:** Зупар

## 1. Деректер базасы

- Database: manufacturing_management
- DBMS: PostgreSQL 17
- Schema: public
- Кестелер саны: 17
- Қосымша индекстер: 13
- SQL сұраныстары: 50

## 2. Кестелердің сипаттамасы

| № | Кесте | Қызметі |
|---|---|---|
| 1 | product_categories | Өнім категориялары |
| 2 | products | Өнімдер туралы ақпарат |
| 3 | suppliers | Жеткізушілер |
| 4 | materials | Шикізаттар |
| 5 | production_lines | Өндірістік желілер |
| 6 | employees | Қызметкерлер |
| 7 | production_orders | Өндірістік тапсырыстар |
| 8 | bills_of_materials | Өнім рецептурасы |
| 9 | warehouses | Қоймалар |
| 10 | material_usage | Шикізат шығыны |
| 11 | production_results | Өндіріс нәтижелері |
| 12 | quality_checks | Сапаны тексеру |
| 13 | defects | Өнім ақаулары |
| 14 | inventory | Қойма қалдықтары |
| 15 | stock_movements | Шикізат қозғалысы |
| 16 | purchase_orders | Сатып алу тапсырыстары |
| 17 | purchase_order_items | Сатып алу тапсырыстарының құрамы |

## 3. Кестелер арасындағы негізгі байланыстар

- product_categories → products
- suppliers → materials
- production_lines → employees
- products → production_orders
- products → bills_of_materials
- materials → bills_of_materials
- production_orders → material_usage
- production_orders → production_results
- production_results → quality_checks
- quality_checks → defects
- warehouses → inventory
- materials → inventory
- warehouses → stock_movements
- suppliers → purchase_orders
- purchase_orders → purchase_order_items

## 4. Деректердің тұтастығы

Деректердің дұрыстығын қамтамасыз ету үшін PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, CHECK және DEFAULT шектеулері қолданылды.

## 5. SQL операторлары

SELECT, WHERE, ORDER BY, GROUP BY, HAVING, COUNT, SUM, AVG, MIN, MAX, INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN, CASE, UPDATE, DELETE, WITH, BEGIN, ROLLBACK.

## 6. ERD диаграммасы

![ERD Diagram](erd.png)

## 7. Бизнес-талдау

- Өнімнің өзіндік құнын есептеу.
- Ақаулы өнімдердің пайызын анықтау.
- Шикізат қорының жеткіліктілігін талдау.
- Өндірістік желілердің тиімділігін бағалау.
- Жеткізушілер бойынша сатып алу шығындарын есептеу.

## 8. Жүйенің шектеулері

Деректер оқу мақсатында жасанды түрде құрастырылған. Қойма қалдықтары мен шикізат қозғалысының автоматты синхрондалуы әзірге енгізілмеген.

## 9. Қорытынды

Деректер базасы өндірістік кәсіпорынның негізгі ақпараттарын сақтауға, өңдеуге және SQL арқылы бизнес-талдау жүргізуге арналған.