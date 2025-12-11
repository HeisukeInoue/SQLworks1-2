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
