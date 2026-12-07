create table t1 (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(45) DEFAULT NULL,
  `last_name` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `dept` varchar(15) default null,
  `salary` int,
  PRIMARY KEY (`id`)
  );
  
  insert into t1 values
  (1,'a','A','a@A.com','X',1000),
  (2,'b','B','b@B.com','X',500),
  (3,'c','C','c@C.com','Y',1300),
  (4,'d','D','d@D.com','Z',1500),
  (5,'e','E','e@E.com','X',1600),
  (6,'f','F','f@F.com','Z',10200),
  (7,'g','G','g@G.com','Y',100),
  (8,'h','H','h@H.com','Z',104400);
  
  select * from t1 order by dept desc;
  select * from t1 order by dept;
  select max(salary), dept from t1 group by dept;
  
select * from (select * from t1 order by salary desc limit 2) as t2 order by salary limit 1;


select max(salary), t.dept from t1 t , (select max(salary) as sal, dept from t1 group by dept) t2
where t.salary<t2.sal && t.dept=t2.dept
group by dept;

select avg(salary), dept from t1 group by dept;
 