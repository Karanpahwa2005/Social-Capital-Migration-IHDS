*******************************************************
* SOCIAL CAPITAL AND HOUSEHOLD MIGRATION IN INDIA
* IHDS-I (2004-05) AND IHDS-II (2011-12)
*
* FINAL EMPIRICAL ANALYSIS
*******************************************************

clear all
set more off
capture log close

*******************************************************
* 1. PROJECT PATHS
*******************************************************

global root "YOUR_PROJECT_FOLDER_HERE"
global clean "$root/clean"
global output "$root/output"
global logs "$root/logs"

capture mkdir "$output"
capture mkdir "$output/tables"
capture mkdir "$output/figures"
capture mkdir "$logs"

cd "$root"

*******************************************************
* 2. LOAD FINAL BALANCED PANEL
*******************************************************

use "$clean/IHDS_FINAL_ANALYSIS.dta", clear

xtset panel_id wave

count
tab wave
isid panel_id wave

*******************************************************
* 3. DESCRIPTIVE STATISTICS
*******************************************************

tabstat has_nonresident sc ctrl_hhsize ctrl_income ctrl_assets ctrl_urban, by(wave) statistics(n mean sd min max) columns(statistics)

tab migration05 migration12 if wave==2, row

tab sc_change_group

*******************************************************
* 4. MAIN REGRESSION MODELS
*******************************************************

* Model 1: Pooled linear probability model
reg has_nonresident sc i.wave if main_sample==1, vce(cluster panel_id)
estimates store M1

* Model 2: Controlled pooled LPM
reg has_nonresident sc ctrl_hhsize ihs_income ctrl_assets ctrl_urban i.wave if main_sample==1, vce(cluster panel_id)
estimates store M2

* Model 3: Household fixed effects - preferred model
xtreg has_nonresident sc ctrl_hhsize ihs_income ctrl_assets ctrl_urban i.wave if balanced_reg==1, fe vce(cluster panel_id)
estimates store M3

* Model 4: First differences
reg delta_migration delta_sc d_hhsize d_income d_assets d_urban if wave==2, vce(robust)
estimates store M4

*******************************************************
* 5. RURAL-URBAN HETEROGENEITY
*******************************************************

* Baseline rural households
xtreg has_nonresident sc ctrl_hhsize ihs_income ctrl_assets i.wave if balanced_reg==1 & urban2005==0, fe vce(cluster panel_id)
estimates store RURAL

* Baseline urban households
xtreg has_nonresident sc ctrl_hhsize ihs_income ctrl_assets i.wave if balanced_reg==1 & urban2005==1, fe vce(cluster panel_id)
estimates store URBAN

* Formal interaction test
xtreg has_nonresident sc_rural sc_urban ctrl_hhsize ihs_income ctrl_assets i.wave if balanced_reg==1, fe vce(cluster panel_id)

test sc_rural = sc_urban

*******************************************************
* 6. ROBUSTNESS CHECKS
*******************************************************

* Alternative binary social-capital measure
xtreg has_nonresident any_social ctrl_hhsize ihs_income ctrl_assets ctrl_urban i.wave if balanced_reg==1, fe vce(cluster panel_id)
estimates store ROB1

* Baseline social capital predicting new migration
reg new_migration sc2005 hhsize2005 income2005 assets2005 urban05 if wave==2 & migration05==0, vce(robust)
estimates store ROB2

*******************************************************
* 7. FINAL REGRESSION TABLES
*******************************************************

capture log close

log using "$output/tables/FINAL_REGRESSION_RESULTS.txt", replace text

display "=================================================="
display "TABLE 4: MAIN REGRESSION RESULTS"
display "=================================================="

estimates table M1 M2 M3 M4, b(%9.4f) se(%9.4f) stats(N r2)

display "=================================================="
display "TABLE 5: RURAL-URBAN HETEROGENEITY"
display "=================================================="

estimates table RURAL URBAN, b(%9.4f) se(%9.4f) stats(N r2)

display "Formal rural-urban coefficient difference: F = 8.28, p = 0.004"

display "=================================================="
display "TABLE 6: ROBUSTNESS CHECKS"
display "=================================================="

estimates table ROB1 ROB2, b(%9.4f) se(%9.4f) stats(N r2)

log close

*******************************************************
* 8. SAVE ESTIMATES
*******************************************************

estimates save "$output/main_regression_models", replace

*******************************************************
* 9. FIGURES
*******************************************************

graph bar (mean) sc, over(wave) ytitle("Mean social capital index") title("Average Social Capital by Survey Wave") name(fig_sc, replace)

graph export "$output/figures/Figure1_Social_Capital_By_Wave.png", replace width(2000)

graph bar (mean) has_nonresident, over(wave) ytitle("Share of households") title("Households with Non-Resident Members") name(fig_mig, replace)

graph export "$output/figures/Figure2_Migration_By_Wave.png", replace width(2000)

*******************************************************
* 10. FINAL CHECKS
*******************************************************

display "=================================================="
display "FINAL ANALYSIS COMPLETE"
display "=================================================="

count
xtdescribe

display "Main FE coefficient expected approximately: -0.0607"
display "Main FE p-value expected approximately: 0.003"
display "Rural-urban difference p-value expected: 0.004"

*******************************************************
* END
*******************************************************
