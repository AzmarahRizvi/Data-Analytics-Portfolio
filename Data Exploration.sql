use PortfolioProject;

/*
select *
from PortfolioProject..CovidDeaths$;
*/

/*
select *
from PortfolioProject.dbo.CovidDeaths$;
*/


---- order by 3 & 4 column

select * 
from CovidDeaths$
where continent is not null    -- or else you get continent as your location. it may give data as a whole
order by 3,4;

select * from CovidVaccinations$
order by 3,4;

-- select data that we are going to be using 
select Location, date, total_cases, new_cases, total_deaths, population
from CovidDeaths$
where continent is not null 
order by 1, 2;

-- looking at total cases vs total deaths
-- shows likelihood of dying from covid in your country
select Location, date, total_cases, total_deaths, (total_deaths/ total_cases) * 100 as 'Death Percentage'
from CovidDeaths$
where location like '%lanka%' 
order by 1, 2

-- Total cases vs population
-- shows what percentage of population got covid
select Location, date, population, total_cases, (total_cases/ population) * 100 as 'covid Percentage'
from CovidDeaths$
where location like '%lanka%'
order by 1, 2;

-- countries with highest infection rate compared to population
select location, population, MAX(total_cases) as highestInfectionCount, max((total_cases/ population)) * 100 as 'covid Percentage'
from CovidDeaths$
where continent is not null 
group by location, population
order by 'covid Percentage' desc, 'highestInfectionCount' desc;

-- countries with highest death count per population
select Location, population, max(cast(total_deaths as int)) as 'TotalDeaths', max((cast(total_deaths as int))/ population) * 100 as 'Death Percentage'
from CovidDeaths$
where continent is not null 
group by Location,  population
order by 'Death Percentage' desc, 'TotalDeaths' desc;


-- break things down by continent
-- show the continents with highest death count per population


select continent, max(cast(total_deaths as int)) as 'TotalDeaths'
from CovidDeaths$
where continent is not null 
group by continent
order by 'TotalDeaths' desc;

/* This is more accurate 

select location, max(cast(total_deaths as int)) as 'TotalDeaths'
from CovidDeaths$
where continent is null 
group by location
order by 'TotalDeaths' desc; */

-- Global Numbers

select date, sum(new_cases) as total_cases, sum(cast(new_deaths as int)) as total_deaths, sum(cast(new_deaths as int))/ sum(new_cases) * 100 as 'Death Percentage'
from CovidDeaths$
where continent is not null 
group by date
order by 1,2 ;


select sum(new_cases) as total_cases, sum(cast(new_deaths as int)) as total_deaths, sum(cast(new_deaths as int))/ sum(new_cases) * 100 as 'Death Percentage'
from CovidDeaths$
where continent is not null;


-- total population vs vaccinations
-- cumulative sum of new vaccinations over time for each location in the result set.
-- (sum is calcualted for each partition)

select dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations,sum(convert(int, vac.new_vaccinations)) OVER (Partition by dea.location 
 order by dea.location, dea.date) as RollingPeopleVaccinated
from CovidDeaths$ dea
join CovidVaccinations$ vac
on dea.date = vac.date and dea.location = vac.location
where dea.continent is not null
order by 2,3;

-- use CTE
-- no of columns should be same
with PopVsVac (continent,location, date, population,new_vaccinations, RollingPeopleVaccinated)
as 
(
	select dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations,sum(convert(int, vac.new_vaccinations)) OVER (Partition by dea.location 
	 order by dea.location, dea.date) as RollingPeopleVaccinated
	from CovidDeaths$ dea
	join CovidVaccinations$ vac
	on dea.date = vac.date and dea.location = vac.location
	where dea.continent is not null 
)
Select * , (RollingPeopleVaccinated / population) * 100
From PopVsVac


-- use Temp Table

Drop Table if exists #PercentPopulationVaccinated;

create table #PercentPopulationVaccinated
(
continent nvarchar(255),
location nvarchar(255),
date datetime,
population numeric,
new_vaccinations numeric,
rollingPeoplevaccinated numeric
)


insert into #PercentPopulationVaccinated
select dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations,sum(convert(int, vac.new_vaccinations)) OVER (Partition by dea.location 
 order by dea.location, dea.date) as RollingPeopleVaccinated
from CovidDeaths$ dea
join CovidVaccinations$ vac
on dea.date = vac.date and dea.location = vac.location
where dea.continent is not null
order by 2,3;


select *, (RollingPeopleVaccinated/ Population) * 100
From  #PercentPopulationVaccinated;

-- use view
--- create view to use in later visualization

create view PercentPopulationVaccinated
as
select dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations,sum(convert(int, vac.new_vaccinations)) OVER (Partition by dea.location 
 order by dea.location, dea.date) as RollingPeopleVaccinated
from CovidDeaths$ dea
join CovidVaccinations$ vac
on dea.date = vac.date and dea.location = vac.location
where dea.continent is not null;

select *
from PercentPopulationVaccinated;