********************************************************************************
**# Bookmark #2
* // 1983-84
********************************************************************************
clear
set more off
* 1) read the fixed‐width file directly into these 8 vars:
infix ///
    str6  Migrating_From_Cty    1-12   ///  State code of flow
    str20  Migrating_To_Cty    6-26   ///  County code of flow
    str2 Migrating_To_St   27-28 ///  County name of flow
    long  returns   30-39 ///  Number of returns in migration flow
	long  pct_returns   41-48 ///  Number of returns in migration flow
    float exemptions_1983     56-65 ///  % of Year-1 migration based on exemptions
    float pct_exemptions_1983     67-73 ///  % of Year-1 migration based on exemptions
    float exemptions_1984     74-90 ///  % of Year-1 migration based on exemptions
	float pct_exemptions_1984   91-97   ///  % of Year-1 migration based on exemptions
  using "$path\1984\Outflow.Y8384", clear

* 2) read the fixed‐width file directly into these 8 vars:
replace Migrating_From_Cty = "" if pct_returns!=100
gen Migrating_From_St = Migrating_To_St if pct_returns==100, before(Migrating_From_Cty)
*
label var returns "Approximates no.of migrating HHs"
label var exemptions_1983 "Approximates no.of migrating Individuals"
label var exemptions_1984 "Approximates no.of migrating Individuals"

*
replace Migrating_To_Cty  =upper(Migrating_To_Cty )
replace Migrating_To_St = upper(Migrating_To_St)
replace Migrating_From_Cty  =upper(Migrating_From_Cty )
replace Migrating_From_St = upper(Migrating_From_St)
*
replace Migrating_To_Cty = subinstr(Migrating_To_Cty, ".", "", .)
replace Migrating_To_St = subinstr(Migrating_To_St, ".", "", .)
replace Migrating_From_Cty = subinstr(Migrating_From_Cty, ".", "", .)
replace Migrating_From_St = subinstr(Migrating_From_St, ".", "", .)
*
replace Migrating_From_Cty = Migrating_From_Cty[_n-1] if Migrating_From_Cty == ""
replace Migrating_From_St = Migrating_From_St[_n-1] if Migrating_From_St == ""
*
drop if pct_returns==100 // This is aggregate flows. We need to keep county to county flows
drop if missing(Migrating_To_St) | Migrating_To_Cty=="FOREIGN"
*
****************
*6) Merge
merge m:m Migrating_From_Cty Migrating_From_St using "$path2/CountyCode_Working2.dta"
keep if _merge==3
drop _merge
*
keep Migrating_From* pct* exemptions* Migrating_To_Cty Migrating_To_St
drop Migrating_From_StFips Migrating_From_CtyFips
*
merge m:m Migrating_To_Cty Migrating_To_St using "$path2/CountyCode_Working2.dta"
keep if _merge==3
drop _merge
*
keep Migrating_From* pct* exemptions* Migrating_To_Cty Migrating_To_St Migrating_To_Fips
drop Migrating_From_StFips Migrating_From_CtyFips
*****************
// Gen Year
g year =1984
*
local vars "Migrating_From_Fips Migrating_To_Fips"
foreach x of local vars{
	destring `x', force replace
}
******************
// Ordering Data
*
*
order year Migrating_From_Fips Migrating_From_St Migrating_From_Cty ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty  
sort Migrating_From_Fips year
** 6) save
save "$path3/1984-SpecificOutflow.dta", replace
********************************************************************************
**# Bookmark #2
* // 1984-85
********************************************************************************
clear
set more off
* 1) read the fixed‐width file directly into these 8 vars:
infix ///
    str6  Migrating_From_Cty    1-12   ///  State code of flow
    str20  Migrating_To_Cty    6-26   ///  County code of flow
    str2 Migrating_To_St   27-28 ///  County name of flow
    long  returns   30-39 ///  Number of returns in migration flow
	long  pct_returns   41-48 ///  Number of returns in migration flow
    float exemptions_1984     56-65 ///  % of Year-1 migration based on exemptions
    float pct_exemptions_1984     67-73 ///  % of Year-1 migration based on exemptions
    float exemptions_1985     74-90 ///  % of Year-1 migration based on exemptions
	float pct_exemptions_1985   91-97   ///  % of Year-1 migration based on exemptions
  using "$path\1985\Outflow.Y8485", clear

* 2) read the fixed‐width file directly into these 8 vars:
replace Migrating_From_Cty = "" if Migrating_From_Cty=="County"
replace Migrating_From_Cty = "" if pct_returns!=.
gen Migrating_From_St = Migrating_To_St if pct_returns==., before(Migrating_From_Cty)
replace Migrating_From_St = "" if Migrating_From_St=="."
*
label var returns "Approximates no.of migrating HHs"
label var exemptions_1984 "Approximates no.of migrating Individuals"
label var exemptions_1985 "Approximates no.of migrating Individuals"

*
replace Migrating_To_Cty  =upper(Migrating_To_Cty )
replace Migrating_To_St = upper(Migrating_To_St)
replace Migrating_From_Cty  =upper(Migrating_From_Cty )
replace Migrating_From_St = upper(Migrating_From_St)
*
replace Migrating_To_Cty = subinstr(Migrating_To_Cty, ".", "", .)
replace Migrating_To_St = subinstr(Migrating_To_St, ".", "", .)
replace Migrating_From_Cty = subinstr(Migrating_From_Cty, ".", "", .)
replace Migrating_From_St = subinstr(Migrating_From_St, ".", "", .)
*
replace Migrating_From_Cty = Migrating_From_Cty[_n-1] if Migrating_From_Cty == ""
replace Migrating_From_St = Migrating_From_St[_n-1] if Migrating_From_St == ""
*
drop if pct_returns==. // This is aggregate flows. We need to keep county to county flows
drop if missing(Migrating_To_St) | Migrating_To_Cty=="FOREIGN"
*
****************
*6) Merge
merge m:m Migrating_From_Cty Migrating_From_St using "$path2/CountyCode_Working2.dta"
keep if _merge==3
drop _merge
*
drop Migrating_From_StFips Migrating_From_CtyFips
*
merge m:m Migrating_To_Cty Migrating_To_St using "$path2/CountyCode_Working2.dta"
keep if _merge==3
drop _merge
*
keep Migrating_From* pct* exemptions* Migrating_To_Cty Migrating_To_St Migrating_To_Fips
drop Migrating_From_StFips Migrating_From_CtyFips
*****************
// Gen Year
g year =1985
*
local vars "Migrating_From_Fips Migrating_To_Fips exemptions_1984 exemptions_1985"
foreach x of local vars{
	destring `x', force replace
}
******************
// Ordering Data
*
order year Migrating_From_Fips Migrating_From_St Migrating_From_Cty ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty 
*
sort Migrating_From_Fips year
** 6) save
save "$path3/1985-SpecificOutflow.dta", replace


********************************************************************************
**# Bookmark #3
* //1986-88
********************************************************************************
clear
set more off

** Loop over years 1986 to 1988 **
forvalues y = 1986/1988 {
    * Calculate previous year and last two digits for file naming
    local y_minus_1 = `y' - 1
    local yy = string(mod(`y_minus_1', 100), "%02.0f")  // e.g., "85" for 1985 when y=1986
    local zz = string(mod(`y', 100), "%02.0f")          // e.g., "86" for 1986
    
    * 1) Read the fixed-width file with dynamic variable names
    infix ///
        str6  Migrating_From_Cty    10-28   ///  State code of flow
        str20 Migrating_To_Cty      10-28   ///  County code of flow
        str2  Migrating_To_St       35-37   ///  State post office abbreviation
        long  returns               43-49   ///  Number of returns in migration flow
        long  pct_returns           50-55   ///  Number of returns in migration flow
        float exemptions_`y_minus_1' 60-66   ///  % of Year-1 migration based on exemptions
        float pct_exemptions_`y_minus_1' 67-73 ///  % of Year-1 migration based on exemptions
        float exemptions_`y'        77-83   ///  % of Year-2 migration based on exemptions
        float pct_exemptions_`y'    84-89   ///  % of Year-2 migration based on exemptions
      using "$path/`y'/Outflow.Y`yy'`zz'", clear
    
    * 2) Clean and label data
    gen del = substr(Migrating_From_Cty, 1, 1)
    replace Migrating_From_Cty = "" if pct_returns != . | del == "0"
    gen Migrating_From_St = Migrating_To_St if pct_returns == ., before(Migrating_From_Cty)
    drop del
    
    * Label variables dynamically
    label var returns "Approximates no.of migrating HHs"
    label var exemptions_`y_minus_1' "Approximates no.of individuals migrating into the county"
    label var exemptions_`y' "Approximates no.of individuals migrating into the county"
    
    * Convert to uppercase and clean strings
    replace Migrating_To_Cty = upper(Migrating_To_Cty)
    replace Migrating_To_St = upper(Migrating_To_St)
    replace Migrating_From_Cty = upper(Migrating_From_Cty)
    replace Migrating_From_St = upper(Migrating_From_St)
    
    replace Migrating_To_Cty = subinstr(Migrating_To_Cty, ".", "", .)
    replace Migrating_To_St = subinstr(Migrating_To_St, ".", "", .)
    replace Migrating_From_Cty = subinstr(Migrating_From_Cty, ".", "", .)
    replace Migrating_From_St = subinstr(Migrating_From_St, ".", "", .)
    
    replace Migrating_From_Cty = Migrating_From_Cty[_n-1] if Migrating_From_Cty == ""
    replace Migrating_From_St = Migrating_From_St[_n-1] if Migrating_From_St == ""
    
    * 3) Drop aggregate flows and missing data
    drop if pct_returns == . // Keep only county-to-county flows
    drop if missing(Migrating_To_St) | Migrating_To_Cty == "FOREIGN"
    
    * 4) Merge with county codes
    merge m:m Migrating_From_Cty Migrating_From_St using "$path2/CountyCode_Working2.dta"
    keep if _merge == 3
    drop _merge
    
    keep Migrating_From* pct* exemptions* Migrating_To_Cty Migrating_To_St
    drop Migrating_From_StFips Migrating_From_CtyFips
    
    merge m:m Migrating_To_Cty Migrating_To_St using "$path2/CountyCode_Working2.dta"
    keep if _merge == 3
    drop _merge
    
    keep Migrating_From* pct* exemptions* Migrating_To_Cty Migrating_To_St Migrating_To_Fips
    drop Migrating_From_StFips Migrating_From_CtyFips
    
    * 5) Generate year and destring FIPS codes
    gen year = `y'
    local vars "Migrating_From_Fips Migrating_To_Fips"
    foreach x of local vars {
        destring `x', force replace
    }
    
    * 6) Order and sort data
    order year Migrating_From_Fips Migrating_From_St Migrating_From_Cty ///
          Migrating_To_Fips Migrating_To_St Migrating_To_Cty
    sort Migrating_From_Fips year
    
    * 7) Save the dataset
    save "$path3/`y'-SpecificOutflow.dta", replace
}

********************************************************************************
**# Bookmark #3
* //1989-90
********************************************************************************
forvalues y = 1989/1990 {
    clear
    set more off
    
    * Compute the file name based on the year
    local prev_year = `y' - 1
    local file_name = "Outflow.Y" + substr(string(`prev_year'),3,2) + substr(string(`y'),3,2)
    
    * 1) Read the fixed-width file directly into these 8 variables
    infix ///
        str6  Migrating_From_Cty    10-30  /// State code of flow
        str20 Migrating_To_Cty     10-30  /// County code of flow
        str2  Migrating_To_St      35-37  /// County name of flow
        long  returns             37-46  /// Number of returns in migration flow
        float pct_returns         47-53  /// Percent of migration based on returns
        long  exemptions          54-63  /// Number of exemptions for year `y'
        float pct_exempt          64-70  /// % of migration based on exemptions
        using "$path\\`y'\\`file_name'", clear
    
    * 2) Additional data processing steps
    g del = substr(Migrating_From_Cty,1,1)
    replace Migrating_From_Cty = "" if pct_returns!=. | del=="0"
    gen Migrating_From_St = Migrating_To_St if pct_returns==., before(Migrating_From_Cty)
    
    * Label variables dynamically
    label var returns "Approximates no.of migrating HHs"
    label var exemptions "Approximates no.of individuals migrating into the county"
    
    * Standardize string variables to uppercase
    replace Migrating_To_Cty  = upper(Migrating_To_Cty)
    replace Migrating_To_St   = upper(Migrating_To_St)
    replace Migrating_From_Cty = upper(Migrating_From_Cty)
    replace Migrating_From_St  = upper(Migrating_From_St)
    
    * Remove periods from string variables
    replace Migrating_To_Cty  = subinstr(Migrating_To_Cty, ".", "", .)
    replace Migrating_To_St   = subinstr(Migrating_To_St, ".", "", .)
    replace Migrating_From_Cty = subinstr(Migrating_From_Cty, ".", "", .)
    replace Migrating_From_St  = subinstr(Migrating_From_St, ".", "", .)
    
    * Fill in missing values for Migrating_From_Cty and Migrating_From_St
    replace Migrating_From_Cty = Migrating_From_Cty[_n-1] if Migrating_From_Cty == ""
    replace Migrating_From_St  = Migrating_From_St[_n-1] if Migrating_From_St == ""
    
    * Drop aggregate flows and invalid observations
    drop if pct_returns==. // Keep only county-to-county flows
    drop if missing(Migrating_To_St) | Migrating_To_Cty=="FOREIGN"
    
    * Merge with county code data for Migrating_From
    merge m:m Migrating_From_Cty Migrating_From_St using "$path2/CountyCode_Working2.dta"
    keep if _merge==3
    drop _merge
    
    * Keep relevant variables, drop unnecessary FIPS codes if present
    keep Migrating_From* pct* exemptions* Migrating_To_Cty Migrating_To_St
    capture drop Migrating_From_StFips Migrating_From_CtyFips
    
    * Merge with county code data for Migrating_To
    merge m:m Migrating_To_Cty Migrating_To_St using "$path2/CountyCode_Working2.dta"
    keep if _merge==3
    drop _merge
    
    * Keep relevant variables, including Migrating_To_Fips
    keep Migrating_From* pct* exemptions* Migrating_To_Cty Migrating_To_St Migrating_To_Fips
    capture drop Migrating_From_StFips Migrating_From_CtyFips
    
    * Generate the year variable
    g year = `y'
    
    * Destring FIPS codes
    local vars "Migrating_From_Fips Migrating_To_Fips"
    foreach x of local vars {
        destring `x', force replace
    }
    
    * Order and sort the data
    order year Migrating_From_Fips Migrating_From_St Migrating_From_Cty ///
          Migrating_To_Fips Migrating_To_St Migrating_To_Cty
    sort Migrating_From_Fips year
    
    * Save the processed data
    save "$path3/`y'-SpecificOutflow.dta", replace
}

********************************************************************************
**# Bookmark #3
* //1991-92
********************************************************************************
// Loop over years 1991 to 1992
clear
set more off
*
forvalues Y = 1991/1992 {
local Yprev = `Y' - 1
local fprev = substr(string(`Yprev'), 3, 2)
local fcur  = substr(string(`Y'), 3, 2)
* 1) Read fixed-width outflow file for given year
infix ///
str6  Migrating_From_CtyFips  1-7   ///
str6  Migrating_From_Cty 10-30  ///
str20 Migrating_To_Cty   10-30  ///
str6  Migrating_To_CtyFips 1-9   ///
str35 Delete 18-33  ///
str2  Migrating_To_St 35-37  ///
long  returns 37-46  ///
float pct_returns   47-53  ///
long  exemptions 54-63  ///
float pct_exemptions 64-70  ///
using "$path\\`Y'\\Outflow.Y`fprev'`fcur'", clear
* 2) Drop header rows
drop if _n < 3
* 3) Clean incoming/outgoing county names
local ctyvars "Migrating_From_Cty Migrating_To_Cty"
foreach x of local ctyvars {
replace `x' = subinstr(`x', "Total Migrati", "", .)
}
*
local fvars "Migrating_From_Cty Migrating_From_CtyFips"
foreach x of local fvars {
replace `x' = "" if pct_returns != . | Delete != "Total Migration"
replace `x' = subinstr(`x', " ", "", .)
replace `x' = subinstr(`x', "TotalMigrat", "", .)
}
*
replace Migrating_To_CtyFips = subinstr(Migrating_To_CtyFips, " ", "", .)
gen Migrating_From_St = Migrating_To_St if pct_returns == ., before(Migrating_From_Cty)
* 4) Label variables
label var returns "Approximates no.of migrating HHs"
label var exemptions  "Approximates no.of individuals migrating out of the county"
* 5) Clean all string vars
local svars "Migrating_From_St Migrating_From_Cty Migrating_To_Cty Migrating_To_St"
foreach x of local svars {
replace `x' = upper(`x')
replace `x' = subinstr(`x', ".", "", .)
}
* 6) Fill down missing values
local fillvars "Migrating_From_CtyFips Migrating_From_Cty Migrating_From_St"
foreach x of local fillvars {
replace `x' = `x'[_n-1] if `x' == ""
}
* 7) Trim spaces
local trimvars "Migrating_From_CtyFips Migrating_To_CtyFips"
foreach x of local trimvars {
replace `x' = strtrim(ustrregexra(`x', "\s+", " "))
}
* 8) Drop non-county rows
drop if pct_returns == .
drop if missing(Migrating_To_St) | Migrating_To_Cty == "FOREIGN"
*-------------
gen match_var = strtrim(Migrating_From_Cty) + "_" + strtrim(Migrating_From_St)
merge m:m match_var using "$path2/CountyCode_Working3.dta"
keep if _merge == 3
drop _merge
* Keep & rename relevant
keep Migrating_From* pct* exemptions* Migrating_To_Cty Migrating_To_St
drop Migrating_From_StFips Migrating_From_CtyFips
*-------------
gen match_var = strtrim(Migrating_To_Cty) + "_" + strtrim(Migrating_To_St)
merge m:m match_var using "$path2/CountyCode_Working3.dta"
keep if _merge == 3
drop _merge
* Finalize
keep Migrating_From* pct* exemptions* Migrating_To_Cty Migrating_To_St Migrating_To_Fips
drop Migrating_From_StFips Migrating_From_CtyFips
gen year = `Y'
* Clean FIPS
local vars "Migrating_From_Fips Migrating_To_Fips"
foreach x of local vars {
destring `x', force replace
}
* Order and save
order year Migrating_From_Fips Migrating_From_St Migrating_From_Cty ///
   Migrating_To_Fips Migrating_To_St Migrating_To_Cty
sort Migrating_From_Fips year

save "$path3/`Y'-SpecificOutflow.dta", replace
}
********************************************************************************
**# Bookmark #3
* //1993-1998
********************************************************************************
clear all
// Define macros (adjust paths as needed)
forvalues j = 1993/2003 {
// Process each weekly file
forvalues i = 1/52 {
// Construct and check file path
local filepath = "$path/`j'/Outflow/`i'.xls"
capture confirm file "`filepath'"
if _rc != 0 {
display "File not found: `filepath'"
continue
}
// Import Excel file
import excel "`filepath'",   clear
// Rename columns with error handling
capture ren A Migrating_From_StFips
capture ren B Migrating_From_CtyFips
capture ren C Migrating_To_StFips
capture ren D Migrating_To_CtyFips
capture ren E Migrating_From_St
capture ren F Delete
capture ren G returns
capture ren H exemptions
capture ren I adjusted_gross_income
// Clean data
drop if _n < 8
//
drop if Migrating_To_StFips=="00"
g year = `j'
//
*
replace Migrating_From_St = upper(Migrating_From_St)
g Migrating_From_Fips = strtrim(Migrating_From_StFips) + strtrim( Migrating_From_CtyFips)
g Migrating_To_Fips = strtrim(Migrating_To_StFips) + strtrim( Migrating_To_CtyFips)
//

// Save processed file
save "$path/`j'/Outflow/`i'.dta", replace
}
// Combine all weekly files for the year
use "$path/`j'/Outflow/1.dta", clear
*
forvalues i = 2/52 {
append using "$path/`j'/Outflow/`i'.dta", force
}
//
// Save the combined dataset
save "$path3/`j'-Outflow.dta", replace
}
********************************************
**# Bookmark #3
// 1993
********************************************
forvalues j=1993/1993{
use "$path3//`j'-Outflow.dta", clear
*
order year Migrating_From_Fips Migrating_From_StFips Migrating_From_CtyFips ///
Migrating_To_Fips Migrating_To_StFips Migrating_To_CtyFips
*
*
local vars "returns exemptions adjusted_gross_income"
foreach x of local vars{
destring `x', force replace
}
*
* Merge with county code data for Migrating_From
merge m:m Migrating_From_Fips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
order year Migrating_From_St Migrating_From_Cty ///
Migrating_From_Fips Migrating_From_StFips Migrating_From_CtyFips ///
Migrating_To_Fips Migrating_To_StFips Migrating_To_CtyFips ///
returns exemptions adjusted_gross_income
*
keep year Migrating_From_St Migrating_From_Cty ///
Migrating_From_Fips Migrating_To_Fips  ///
returns exemptions adjusted_gross_income
**
* Merge with county code data for Migrating_From
merge m:m Migrating_To_Fips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
*
keep year Migrating_From_St Migrating_From_Cty ///
Migrating_From_Fips Migrating_To_Fips  ///
Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
order year Migrating_From_Fips Migrating_From_St Migrating_From_Cty ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
* Label variables dynamically
label var returns "Approximates no.of migrating HHs"
label var exemptions "Approximates no.of individuals migrating into the county"
*
sort Migrating_From_Fips year
********
save "$path3//`j'-SpecificOutflow.dta", replace	
}

********************************************
**# Bookmark #2
// 1994
********************************************
use "$path3//1994-Outflow.dta", clear
*
order year Migrating_From_Fips Migrating_From_StFips Migrating_From_CtyFips ///
Migrating_To_Fips Migrating_To_StFips Migrating_To_CtyFips
*
*
local vars "returns exemptions adjusted_gross_income Migrating_To_StFips Migrating_To_CtyFips Migrating_From_StFips Migrating_From_CtyFips"
foreach x of local vars{
destring `x', force replace
}
*
* Merge with county code data for Migrating_From
merge m:m Migrating_From_StFips Migrating_From_CtyFips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
order year Migrating_From_St Migrating_From_Cty ///
Migrating_From_Fips Migrating_From_StFips Migrating_From_CtyFips ///
Migrating_To_Fips Migrating_To_StFips Migrating_To_CtyFips ///
returns exemptions adjusted_gross_income
*
replace Migrating_From_Fips = FIPS
replace Migrating_From_St = State_abb
*
keep year Migrating_From_St Migrating_From_Cty Migrating_From_Fips ///
Migrating_From_StFips Migrating_From_CtyFips Migrating_To_Fips ///
Migrating_To_StFips Migrating_To_CtyFips ///
returns exemptions adjusted_gross_income
**

* Merge with county code data for Migrating_From
merge m:m Migrating_To_StFips Migrating_To_CtyFips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
*
replace Migrating_To_Fips = FIPS
replace Migrating_To_St = State_abb
*
keep year Migrating_From_St Migrating_From_Cty Migrating_From_Fips ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
order year Migrating_From_Fips Migrating_From_St Migrating_From_Cty ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
* Label variables dynamically
label var returns "Approximates no.of migrating HHs"
label var exemptions "Approximates no.of individuals migrating into the county"
*
sort Migrating_From_Fips year
*********************
save "$path3//1994-SpecificOutflow.dta", replace


********************************************
**# Bookmark #1
// 1995-1998
********************************************
forvalues j=1995/1998{
use "$path3//`j'-Outflow.dta", clear
// Clean data
drop if _n < 2
*
order year Migrating_From_Fips Migrating_From_StFips Migrating_From_CtyFips ///
Migrating_To_Fips Migrating_To_StFips Migrating_To_CtyFips
*
*
local vars "returns exemptions adjusted_gross_income Migrating_To_StFips Migrating_To_CtyFips Migrating_From_StFips Migrating_From_CtyFips"
foreach x of local vars{
destring `x', force replace
}
*
* Merge with county code data for Migrating_From
merge m:m Migrating_From_StFips Migrating_From_CtyFips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
order year Migrating_From_St Migrating_From_Cty ///
Migrating_From_Fips Migrating_From_StFips Migrating_From_CtyFips ///
Migrating_To_Fips Migrating_To_StFips Migrating_To_CtyFips ///
returns exemptions adjusted_gross_income
*
replace Migrating_From_Fips = FIPS
replace Migrating_From_St = State_abb
*
keep year Migrating_From_St Migrating_From_Cty Migrating_From_Fips ///
Migrating_From_StFips Migrating_From_CtyFips Migrating_To_Fips ///
Migrating_To_StFips Migrating_To_CtyFips ///
returns exemptions adjusted_gross_income
**

* Merge with county code data for Migrating_From
merge m:m Migrating_To_StFips Migrating_To_CtyFips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
*
replace Migrating_To_Fips = FIPS
replace Migrating_To_St = State_abb
*
keep year Migrating_From_St Migrating_From_Cty Migrating_From_Fips ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
order year Migrating_From_Fips Migrating_From_St Migrating_From_Cty ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
* Label variables dynamically
label var returns "Approximates no.of migrating HHs"
label var exemptions "Approximates no.of individuals migrating into the county"
*
sort Migrating_From_Fips year
**************************************
save "$path3//`j'-SpecificOutflow.dta", replace	
}

********************************************************************************
**# Bookmark #3
* //1999-2003
********************************************************************************

clear all
// Define macros (adjust paths as needed)
forvalues j = 1999/2002 {
// Process each weekly file
forvalues i = 1/44 {
// Construct and check file path
local filepath = "$path/`j'/Outflow/`i'.xls"
capture confirm file "`filepath'"
if _rc != 0 {
display "File not found: `filepath'"
continue
}
// Import Excel file
import excel "`filepath'",  clear
// Rename columns with error handling
capture ren A Migrating_To_StFips
capture ren B Migrating_To_CtyFips
capture ren C Migrating_From_StFips
capture ren D Migrating_From_CtyFips
capture ren G returns
capture ren H exemptions
capture ren I adjusted_gross_income
// Clean data
drop if _n < 9
drop if strpos(F, "Tot Mig-US & For") > 0
*
replace Migrating_From_St = upper(Migrating_From_St)
g Migrating_From_Fips = strtrim(Migrating_From_StFips) + strtrim( Migrating_From_CtyFips)
g Migrating_To_Fips = strtrim(Migrating_To_StFips) + strtrim( Migrating_To_CtyFips)
*
g year=`j'
*
order year Migrating_From_Fips Migrating_From_StFips Migrating_From_CtyFips ///
Migrating_To_Fips Migrating_To_StFips Migrating_To_CtyFips
*
*
local vars "returns exemptions adjusted_gross_income Migrating_To_StFips Migrating_To_CtyFips Migrating_From_StFips Migrating_From_CtyFips"
foreach x of local vars{
destring `x', force replace
}
*
* Merge with county code data for Migrating_From
merge m:m Migrating_From_StFips Migrating_From_CtyFips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
order year Migrating_From_St Migrating_From_Cty ///
Migrating_From_Fips Migrating_From_StFips Migrating_From_CtyFips ///
Migrating_To_Fips Migrating_To_StFips Migrating_To_CtyFips ///
returns exemptions adjusted_gross_income
*
replace Migrating_From_Fips = FIPS
replace Migrating_From_St = State_abb
*
keep year Migrating_From_St Migrating_From_Cty Migrating_From_Fips ///
Migrating_From_StFips Migrating_From_CtyFips Migrating_To_Fips ///
Migrating_To_StFips Migrating_To_CtyFips ///
returns exemptions adjusted_gross_income
**

* Merge with county code data for Migrating_From
merge m:m Migrating_To_StFips Migrating_To_CtyFips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
*
replace Migrating_To_Fips = FIPS
replace Migrating_To_St = State_abb
*
keep year Migrating_From_St Migrating_From_Cty Migrating_From_Fips ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
order year Migrating_From_Fips Migrating_From_St Migrating_From_Cty ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
* Label variables dynamically
label var returns "Approximates no.of migrating HHs"
label var exemptions "Approximates no.of individuals migrating into the county"
*
sort Migrating_From_Fips year
// Save processed file
save "$path/`j'/Outflow/`i'.dta", replace
}
******************************************************
forvalues i = 46/52 {
// Construct and check file path
local filepath = "$path/`j'/Outflow/`i'.xls"
capture confirm file "`filepath'"
if _rc != 0 {
display "File not found: `filepath'"
continue
}
// Import Excel file
import excel "`filepath'",  clear
// Rename columns with error handling
capture ren A Migrating_To_StFips
capture ren B Migrating_To_CtyFips
capture ren C Migrating_From_StFips
capture ren D Migrating_From_CtyFips
capture ren G returns
capture ren H exemptions
capture ren I adjusted_gross_income
// Clean data
drop if _n < 9
drop if strpos(F, "Tot Mig-US & For") > 0
*
g year=`j'
*
replace Migrating_From_St = upper(Migrating_From_St)
g Migrating_From_Fips = strtrim(Migrating_From_StFips) + strtrim( Migrating_From_CtyFips)
g Migrating_To_Fips = strtrim(Migrating_To_StFips) + strtrim( Migrating_To_CtyFips)
*
order year Migrating_From_Fips Migrating_From_StFips Migrating_From_CtyFips ///
Migrating_To_Fips Migrating_To_StFips Migrating_To_CtyFips
*
*
local vars "returns exemptions adjusted_gross_income Migrating_To_StFips Migrating_To_CtyFips Migrating_From_StFips Migrating_From_CtyFips"
foreach x of local vars{
destring `x', force replace
}
*
* Merge with county code data for Migrating_From
merge m:m Migrating_From_StFips Migrating_From_CtyFips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
order year Migrating_From_St Migrating_From_Cty ///
Migrating_From_Fips Migrating_From_StFips Migrating_From_CtyFips ///
Migrating_To_Fips Migrating_To_StFips Migrating_To_CtyFips ///
returns exemptions adjusted_gross_income
*
replace Migrating_From_Fips = FIPS
replace Migrating_From_St = State_abb
*
keep year Migrating_From_St Migrating_From_Cty Migrating_From_Fips ///
Migrating_From_StFips Migrating_From_CtyFips Migrating_To_Fips ///
Migrating_To_StFips Migrating_To_CtyFips ///
returns exemptions adjusted_gross_income
**

* Merge with county code data for Migrating_From
merge m:m Migrating_To_StFips Migrating_To_CtyFips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
*
replace Migrating_To_Fips = FIPS
replace Migrating_To_St = State_abb
*
keep year Migrating_From_St Migrating_From_Cty Migrating_From_Fips ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
order year Migrating_From_Fips Migrating_From_St Migrating_From_Cty ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
* Label variables dynamically
label var returns "Approximates no.of migrating HHs"
label var exemptions "Approximates no.of individuals migrating into the county"
*
sort Migrating_From_Fips year
// Save processed file
save "$path/`j'/Outflow/`i'.dta", replace
}
**********************************************************
// Combine all weekly files for the year
use "$path/`j'/Outflow/1.dta", clear
*
forvalues i = 2/44 {
append using "$path/`j'/Outflow/`i'.dta", force
}
forvalues i = 46/52 {
append using "$path/`j'/Outflow/`i'.dta", force
}
//
sort Migrating_From_Fips year
//
drop if Migrating_From_Fips==Migrating_To_Fips
// Save the combined dataset
save "$path3/`j'-SpecificOutflow.dta", replace
}

********************************************************************************
**# Bookmark #3
* //2003-2004
********************************************************************************

clear all
// Define macros (adjust paths as needed)
forvalues j = 2003/2004 {
// Process each weekly file
forvalues i = 1/51 {
// Construct and check file path
local filepath = "$path/`j'/Outflow/`i'.xls"
capture confirm file "`filepath'"
if _rc != 0 {
display "File not found: `filepath'"
continue
}
// Import Excel file
import excel "`filepath'",  clear
// Rename columns with error handling
capture ren A Migrating_From_StFips
capture ren B Migrating_From_CtyFips
capture ren C Migrating_To_StFips
capture ren D Migrating_To_CtyFips
capture ren G returns
capture ren H exemptions
capture ren I adjusted_gross_income
// Clean data
drop if _n < 9
drop if strpos(F, "Tot Mig-US & For") > 0
*
replace Migrating_From_St = upper(Migrating_From_St)
g Migrating_From_Fips = strtrim(Migrating_From_StFips) + strtrim( Migrating_From_CtyFips)
g Migrating_To_Fips = strtrim(Migrating_To_StFips) + strtrim( Migrating_To_CtyFips)
*
g year=`j'
*
order year Migrating_From_Fips Migrating_From_StFips Migrating_From_CtyFips ///
Migrating_To_Fips Migrating_To_StFips Migrating_To_CtyFips
*
*
local vars "returns exemptions adjusted_gross_income Migrating_To_StFips Migrating_To_CtyFips Migrating_From_StFips Migrating_From_CtyFips"
foreach x of local vars{
destring `x', force replace
}
*
* Merge with county code data for Migrating_From
merge m:m Migrating_From_StFips Migrating_From_CtyFips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
order year Migrating_From_St Migrating_From_Cty ///
Migrating_From_Fips Migrating_From_StFips Migrating_From_CtyFips ///
Migrating_To_Fips Migrating_To_StFips Migrating_To_CtyFips ///
returns exemptions adjusted_gross_income
*
replace Migrating_From_Fips = FIPS
replace Migrating_From_St = State_abb
*
keep year Migrating_From_St Migrating_From_Cty Migrating_From_Fips ///
Migrating_From_StFips Migrating_From_CtyFips Migrating_To_Fips ///
Migrating_To_StFips Migrating_To_CtyFips ///
returns exemptions adjusted_gross_income
**

* Merge with county code data for Migrating_From
merge m:m Migrating_To_StFips Migrating_To_CtyFips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
*
replace Migrating_To_Fips = FIPS
replace Migrating_To_St = State_abb
*
keep year Migrating_From_St Migrating_From_Cty Migrating_From_Fips ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
order year Migrating_From_Fips Migrating_From_St Migrating_From_Cty ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
* Label variables dynamically
label var returns "Approximates no.of migrating HHs"
label var exemptions "Approximates no.of individuals migrating into the county"
*
sort Migrating_From_Fips year
// Save processed file
save "$path/`j'/Outflow/`i'.dta", replace
}
// Combine all weekly files for the year
use "$path/`j'/Outflow/1.dta", clear
*
forvalues i = 2/51 {
append using "$path/`j'/Outflow/`i'.dta", force
}
//
sort Migrating_From_Fips year
drop if Migrating_From_Fips==Migrating_To_Fips
// Save the combined dataset
save "$path3/`j'-SpecificOutflow.dta", replace
}

********************************************************************************
**# Bookmark #3
* //2005-2011
********************************************************************************

clear all
// Define macros (adjust paths as needed)
forvalues j = 2005/2011 {
*
infix ///
str2  Migrating_From_StFips    1-3   ///
str3  Migrating_From_CtyFips   4-7   ///
str2  Migrating_To_StFips  8-10   ///
str3  Migrating_To_CtyFips 11-14 ///
str35 state 18-49  ///
float returns 51-59 ///
float exemptions     60-70 ///
float adjusted_gross_income  71-82 ///
using "$path\\`j'\Outflow.dat", clear
*
drop if strpos(state, "Total") > 0 | strpos(state, "Tot Mig") > 0 | ///
strpos(state, "Non-Migrants") > 0 | strpos(state, "Other Flows") > 0 | ///
strpos(state, "Foreign") > 0 
*
replace Migrating_From_St = upper(Migrating_From_St)
g Migrating_From_Fips = strtrim(Migrating_From_StFips) + strtrim( Migrating_From_CtyFips)
g Migrating_To_Fips = strtrim(Migrating_To_StFips) + strtrim( Migrating_To_CtyFips)
*
local vars "Migrating_To_StFips Migrating_To_CtyFips Migrating_From_StFips Migrating_From_CtyFips returns exemptions adjusted_gross_income"
foreach x of local vars{
	destring `x', force replace
}
*
*
g year=`j'
*
order year Migrating_From_Fips Migrating_From_StFips Migrating_From_CtyFips ///
Migrating_To_Fips Migrating_To_StFips Migrating_To_CtyFips
*
*
local vars "returns exemptions adjusted_gross_income Migrating_To_StFips Migrating_To_CtyFips Migrating_From_StFips Migrating_From_CtyFips"
foreach x of local vars{
destring `x', force replace
}
*
* Merge with county code data for Migrating_From
merge m:m Migrating_From_StFips Migrating_From_CtyFips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
order year Migrating_From_St Migrating_From_Cty ///
Migrating_From_Fips Migrating_From_StFips Migrating_From_CtyFips ///
Migrating_To_Fips Migrating_To_StFips Migrating_To_CtyFips ///
returns exemptions adjusted_gross_income
*
replace Migrating_From_Fips = FIPS
replace Migrating_From_St = State_abb
*
keep year Migrating_From_St Migrating_From_Cty Migrating_From_Fips ///
Migrating_From_StFips Migrating_From_CtyFips Migrating_To_Fips ///
Migrating_To_StFips Migrating_To_CtyFips ///
returns exemptions adjusted_gross_income
**

* Merge with county code data for Migrating_From
merge m:m Migrating_To_StFips Migrating_To_CtyFips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
*
replace Migrating_To_Fips = FIPS
replace Migrating_To_St = State_abb
*
keep year Migrating_From_St Migrating_From_Cty Migrating_From_Fips ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
order year Migrating_From_Fips Migrating_From_St Migrating_From_Cty ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
* Label variables dynamically
label var returns "Approximates no.of migrating HHs"
label var exemptions "Approximates no.of individuals migrating into the county"
*
drop if Migrating_From_Fips==Migrating_To_Fips
sort Migrating_From_Fips year
// Save processed file
save "$path3/`j'-SpecificOutflow.dta", replace
}

********************************************************************************
**# Bookmark #3
* //2011-2022
********************************************************************************
forvalues j=2012/2022{
//
import delimited "$path\\`j'\Outflow.csv",  clear
// Rename columns with error handling
ren y2_statefips Migrating_From_StFips
ren y2_countyfips Migrating_From_CtyFips
ren y1_statefips Migrating_To_StFips
ren y1_countyfips Migrating_To_CtyFips
ren y2_state Migrating_From_St
ren y2_countyname state 
ren n1 returns
ren n2 exemptions
ren agi adjusted_gross_income
*
drop if strpos(state, "Total") > 0 | strpos(state, "Tot Mig") > 0 | ///
strpos(state, "Non-migrants") > 0 | strpos(state, "Other flows") > 0 | ///
strpos(state, "Foreign") > 0 
*
g year=`j'
*
*
* Merge with county code data for Migrating_From
merge m:m Migrating_From_StFips Migrating_From_CtyFips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
order year Migrating_From_St Migrating_From_Cty ///
Migrating_From_Fips Migrating_From_StFips Migrating_From_CtyFips ///
Migrating_To_Fips Migrating_To_StFips Migrating_To_CtyFips ///
returns exemptions adjusted_gross_income
*
replace Migrating_From_Fips = FIPS
replace Migrating_From_St = State_abb
*
keep year Migrating_From_St Migrating_From_Cty Migrating_From_Fips ///
Migrating_From_StFips Migrating_From_CtyFips Migrating_To_Fips ///
Migrating_To_StFips Migrating_To_CtyFips ///
returns exemptions adjusted_gross_income
**

* Merge with county code data for Migrating_From
merge m:m Migrating_To_StFips Migrating_To_CtyFips using "$path2/CountyCode_Working4.dta", force
keep if _merge==3
drop _merge
*
*
replace Migrating_To_Fips = FIPS
replace Migrating_To_St = State_abb
*
keep year Migrating_From_St Migrating_From_Cty Migrating_From_Fips ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
order year Migrating_From_Fips Migrating_From_St Migrating_From_Cty ///
Migrating_To_Fips Migrating_To_St Migrating_To_Cty ///
returns exemptions adjusted_gross_income
*
* Label variables dynamically
label var returns "Approximates no.of migrating HHs"
label var exemptions "Approximates no.of individuals migrating into the county"
*
drop if Migrating_From_Fips==Migrating_To_Fips
sort Migrating_From_Fips year
// Save processed file
save "$path3/`j'-SpecificOutflow.dta", replace
}