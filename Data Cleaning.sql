
use PortfolioProject;

select * from nashvillehousing;

--- Standarized Data format

select SaleDate, CONVERT(Date, SaleDate)
from nashvillehousing;

/* 

-- 1st method -- 

It is not changing the date format 

update nashvillehousing
set SaleDate = CONVERT(Date, SaleDate);

-- 2nd method -- 

-- add a new column
alter table nashvillehousing
add salesDateConverted Date;

-- update and add values in date format
update nashvillehousing
set salesDateConverted = CONVERT(Date, Saledate);

 */ 

 -- 3rd method -- 

ALTER TABLE nashvillehousing
ALTER COLUMN Saledate Date;

select * from nashvillehousing;


---------------------------------------------------------------------------------------

-- Populate Property Address data

select *
from nashvillehousing
where PropertyAddress is null;

select a.ParcelID, a.PropertyAddress,b.ParcelID, b.PropertyAddress,ISNULL(a.propertyaddress, b.propertyaddress)
from nashvillehousing a
join nashvillehousing b
	on a.ParcelID = b.ParcelID	AND a.[UniqueID ]<> b.[UniqueID ]
where a.propertyaddress is null;

-- Fill the null columns ( check for the addressess with same parcell IDs and fill in the address)
update a
set PropertyAddress = ISNULL(a.propertyaddress, b.propertyaddress)
from nashvillehousing a
join nashvillehousing b
	on a.ParcelID = b.ParcelID
	AND a.[UniqueID ]<> b.[UniqueID ]
where a.propertyaddress is null;

-- check whether the query execute properly
select *
from nashvillehousing
where PropertyAddress is null;

---------------------------------------------------------------------------------------------------

-- Breaking out address into individual columns ( address, city, state)

-- 1. For Property Address

-- values are seperated by a comma (delimiter)
select PropertyAddress
from nashvillehousing;

-- remove the commas / seperate the address
-- (-1) is used to stop having a comma at the end
-- (+1) is used to remove the comma from the beginning

select substring(PropertyAddress, 1, CHARINDEX(',', PropertyAddress) - 1) as address,
 substring(PropertyAddress, CHARINDEX(',', PropertyAddress) + 1, LEN(PropertyAddress)) as address
from NashvilleHousing;

-- Add new columns and update the table

alter table NashvilleHousing
add pAddress nvarchar(255);

alter table NashvilleHousing
add pCity nvarchar(255);

update NashvilleHousing
set pAddress = substring(PropertyAddress, 1, CHARINDEX(',', PropertyAddress) - 1) ;

update NashvilleHousing
set pCity =  substring(PropertyAddress, CHARINDEX(',', PropertyAddress) + 1, LEN(PropertyAddress));


-- 2. For Owner Address
 
select OwnerAddress
from nashvillehousing;

-- PARSENAME only responds to '.' (periods)

select 
PARSENAME (REPLACE(OwnerAddress,',','.'), 3), 
PARSENAME (REPLACE(OwnerAddress,',','.'), 2), 
PARSENAME (REPLACE(OwnerAddress,',','.'), 1)
from NashvilleHousing

-- add columns
alter table NashvilleHousing
add oAddress nvarchar(255);

alter table NashvilleHousing
add oCity nvarchar(255);

alter table NashvilleHousing
add oState nvarchar(255);

-- update columns
update NashvilleHousing
set oAddress = PARSENAME (REPLACE(OwnerAddress,',','.'), 3);

update NashvilleHousing
set oCity = PARSENAME (REPLACE(OwnerAddress,',','.'), 2);

update NashvilleHousing
set oState = PARSENAME (REPLACE(OwnerAddress,',','.'), 1);

select * from NashvilleHousing

-----------------------------------------------------------------------------------------------------------

-- Change Y and N to Yes and No in 'Sold as Vacant; field

-- check the DISTINCT values
select DISTINCT(SoldAsVacant), COUNT(SoldAsVacant)
from NashvilleHousing
group by SoldAsVacant
order by 2

-- change the values
select soldasvacant,
	case when soldasvacant = 'Y' THEN 'Yes'
		 when soldasvacant = 'N' THEN 'No'
		 ELSE SoldAsVacant
		 END
from NashvilleHousing

-- update
update NashvilleHousing
set SoldAsVacant = case when soldasvacant = 'Y' THEN 'Yes'
		 when soldasvacant = 'N' THEN 'No'
		 ELSE SoldAsVacant
		 END
		 

---------------------------------------------------------------------------------------------------

-- Remove duplicates

-- organize the rows with same values (duplicates) adjacantly 
-- use a CTE ( where clause don't work inside window functions)

-- CHECK 
with RowNumCTE AS (

select *, ROW_NUMBER() OVER (
		PARTITION BY ParcelID, PropertyAddress, SalePrice, SaleDate, LegalReference
		ORDER BY UniqueID 
	) row_num
from NashvilleHousing

)
select *
from RowNumCTE
where row_num > 1
Order by PropertyAddress;


-- DELETE
with RowNumCTE AS (

select *, ROW_NUMBER() OVER (
		PARTITION BY ParcelID, PropertyAddress, SalePrice, SaleDate, LegalReference
		ORDER BY UniqueID 
	) row_num
from NashvilleHousing

)
delete
from RowNumCTE
where row_num > 1



-------------------------------------------------------------------------------------
--- DELETE Unused Columns (Don't do this for raw data)

ALTER TABLE NashvilleHousing
DROP COLUMN OwnerAddress, PropertyAddress, TaxDistrict

