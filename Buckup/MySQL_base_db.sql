/*以下SQL課題1*/

/***SELECT文: 全データ取得**
問題: employeeテーブルの全データを取得するSQL文を書いてください。*/
SELECT * FROM employee;

/***特定の列を取得**
問題: employeeテーブルからnameとsal列のみを取得するSQL文を書いてください。*/
SELECT name, sal FROM employee;

/***WHERE句: 条件付き取得**
問題: employeeテーブルからsalが500,000以上のデータを取得してください。*/
SELECT * FROM employee WHERE sal > 500000;

/***ORDER BY句: 並び替え**
問題: employeeテーブルをsalの降順で並べ替えてください。*/
SELECT * FROM employee ORDER BY sal DESC;

/***INSERT文: データの追加**
問題: employeeテーブルに以下のデータを追加するSQL文を書いてください。*/
name	age	job	sal
佐藤	35	営業	550,000

/***UPDATE文: データの更新**
問題: employeeテーブルの松田さんの月給を1,000,000に更新するSQL文を書いてください。*/
UPDATE employee SET sal = 1000000 WHERE id = 1;

/***DELETE文: データの削除**
問題: employeeテーブルから北條さんのデータを削除するSQL文を書いてください。*/
DELETE FROM project WHERE employee_id = 3; /*まず外部キーを削除*/
DELETE FROM employee WHERE id = 3;

/***COUNT関数: データ件数の取得**
問題: employeeテーブルのデータ件数を取得してください。*/
SELECT COUNT(*) AS CountOfEmployeeData FROM employee;

/***DISTINCT: 重複の排除job**
問題: employeeテーブルのjob列に含まれる重複を排除して取得してください。*/
SELECT DISTINCT job FROM employee;

/***GROUP BY: データのグループ化**
問題: employeeテーブルをjobごとにグループ化し、各jobごとの社員数を取得してください。*/
SELECT job, COUNT(job) FROM employee GROUP BY job;


/*以下SQL課題2*/

/***HAVING: グループ条件**
問題: 各jobごとの社員数を取得し、社員数が2人以上のjobだけを表示してください。*/
SELECT job, COUNT(job) FROM employee GROUP BY job HAVING COUNT(job) >= 2;

/***INNER JOIN: テーブルの結合**
問題: employeeテーブルとdepartmentテーブルをdepartment_idで結合し、社員名と所属部署名を取得してください。*/
SELECT employee.name, department.department_name 
FROM employee 
INNER JOIN department ON employee.department_id = department.id;

/***LEFT JOIN: 左結合**
問題: employeeテーブルのすべての社員と、その部署を左結合で取得してください。*/
SELECT employee.name, department.department_name
FROM employee
LEFT JOIN department ON employee.department_id = department.id;

/***サブクエリ: 条件の入れ子**
問題: 月給が全社員の平均月給より高い社員を取得してください。*/
SELECT name
FROM employee
WHERE sal > (SELECT AVG(sal) FROM employee);

/***ORDER BYとLIMITの組み合わせ**
問題: employeeテーブルから月給の高い順に3人を取得してください。*/
SELECT name, sal 
FROM employee 
ORDER BY sal DESC LIMIT 3;

/***ウィンドウ関数: 行番号の付与**
問題: employeeテーブルに対し、salの降順で行番号を付与して表示してください。*/
SELECT name, sal, ROW_NUMBER() OVER(ORDER BY sal DESC) AS `rank` FROM employee;

/***トランザクション: データ操作**
問題: 以下の操作をトランザクションで管理してください。
- 社員山田の月給を50,000減額する。
- 社員鈴木の月給を50,000増額する。*/
START TRANSACTION;
UPDATE employee SET sal = sal - 50000 WHERE id = 2;
UPDATE employee SET sal = sal + 50000 WHERE id = 5;
COMMIT;

/***CASE文: 条件による値の変更**
問題: employeeテーブルのsalが600,000以上なら"高給", それ未満なら"普通"と表示してください。*/
SELECT name, 
CASE WHEN sal >= 600000 THEN '高給' ELSE '普通'
END AS result
FROM employee;

/***複雑なサブクエリ: 最大値の取得**
問題: 月給が各部署内で最大の社員を取得してください。*/
SELECT name, MAX(sal), department_id, 
FROM employee
GROUP BY department_id;

/***FULL OUTER JOIN: 全結合**
問題: employeeテーブルとdepartmentテーブルを全結合し、どちらかに存在しないデータをNULLで補完して取得してください。*/
SELECT employee.name, employee.department_id, department.department_name
FROM employee
RIGHT JOIN department ON employee.department_id = department.id;