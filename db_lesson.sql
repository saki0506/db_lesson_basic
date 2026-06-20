-- Q1 departmentsテーブルを作成
CREATE TABLE departments (
  department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(20) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Q2 peopleテーブルにdepartment_idカラムを追加（emailの後ろに）
ALTER TABLE people ADD COLUMN department_id INT UNSIGNED AFTER email;

-- Q2 補足: DESCの表示を問題文に合わせるための調整
ALTER TABLE people
  MODIFY person_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  MODIFY age TINYINT UNSIGNED,
  MODIFY created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  MODIFY updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP;

  -- Q3 departmentsに部署を5つ追加
INSERT INTO departments (name) VALUES
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

-- Q3 peopleに10人を追加（部署比率: 営業3 開発4 経理1 人事1 情シス1）
INSERT INTO people (name, email, department_id, age, gender) VALUES
('佐藤健太',   'sato@example.com',      1, 28, 1),
('田中美咲',   'tanaka@example.com',    1, 32, 2),
('山本翔',     'yamamoto@example.com',  1, 26, 1),
('鈴木一郎',   'suzuki1@example.com',   2, 35, 1),
('高橋彩',     'takahashi@example.com', 2, 29, 2),
('伊藤大輔',   'ito@example.com',       2, 41, 1),
('渡辺さくら', 'watanabe@example.com',  2, 24, 2),
('中村理恵',   'nakamura@example.com',  3, 38, 2),
('小林直樹',   'kobayashi@example.com', 4, 45, 1),
('加藤優子',   'kato@example.com',      5, 33, 2);

-- Q3 reportsに日報を10件追加（存在するperson_idに紐付け）
INSERT INTO reports (person_id, content) VALUES
(7,  '本日は新規開拓のため5社へ訪問しました。'),
(8,  '展示会の出展準備として資料をまとめました。'),
(9,  '受注後のフォローアップ電話を実施しました。'),
(10, '決済画面の表示崩れを修正しコミットしました。'),
(11, '次期リリースの仕様について議論を行いました。'),
(12, '本番環境へのデプロイ手順を整備しました。'),
(13, '単体テストのカバレッジを向上させました。'),
(14, '四半期の予算実績の差異を分析しました。'),
(15, '新入社員向けの研修日程を調整しました。'),
(16, '社内ネットワーク機器の入れ替えを行いました。');

-- Q4
UPDATE people SET department_id = 1 WHERE department_id IS NULL;

-- Q5 男性の名前と年齢を、年齢の降順で取得
SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;

-- Q6 上記SQLの説明:
-- people テーブルから、department_idカラムの値が1のレコードを取り出し、
-- それらの name・email・age カラムを、created_atカラムの昇順で並べて取得するSQL文。

-- Q7 20代の女性と40代の男性の名前一覧を取得
SELECT name FROM people
WHERE (gender = 2 AND age BETWEEN 20 AND 29)
   OR (gender = 1 AND age BETWEEN 40 AND 49);

-- Q8 営業部の人を年齢の昇順で取得
SELECT * FROM people WHERE department_id = 1 ORDER BY age ASC;

-- Q9 開発部の女性の平均年齢を取得（列名average_age）
SELECT AVG(age) AS average_age FROM people WHERE department_id = 2 AND gender = 2;

-- Q10 名前・部署名・日報内容を取得（日報なしの人は除く）
SELECT people.name, departments.name AS department_name, reports.content
FROM people
JOIN departments ON people.department_id = departments.department_id
JOIN reports ON people.person_id = reports.person_id;

-- Q11 日報を一つも提出していない人の名前一覧
SELECT people.name
FROM people
LEFT JOIN reports ON people.person_id = reports.person_id
WHERE reports.report_id IS NULL;