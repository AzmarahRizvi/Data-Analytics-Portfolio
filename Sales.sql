use `awesome chocolates`;

select * from sales
where GeoID = 'G4' AND Amount > 5000;

select * from geo;

select s.*, g.geo, g.region
from sales s
join geo g
on g.GeoID = s.GeoID
where g.geo = 'Canada';


select *
from sales
where boxes < 50;

select s.*, p.Product
from sales s
join products p
on s.PID = p.PID
where Product = 'White Choc';

select * from products;