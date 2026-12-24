# Write your MySQL query statement below
with cnt as
(
    select count(id) as ecnt ,email from Person 
    group by email 
)
select email as Email
from cnt 
where ecnt>1;