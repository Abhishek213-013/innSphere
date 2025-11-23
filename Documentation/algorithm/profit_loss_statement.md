<?php
/* =================================================
    Profit & Loss Statement
====================================================*/ 

//------ totalRevenue ------


FUNCTION calculateProfitLoss(
    totalRevenue,
    costOfGoodsSold,
    operatingExpenses,
    depreciation,
    amortization,
    interestExpenses,
    otherIncome,
    otherExpenses,
    taxes
):

    // ------Validate inputs (ensure no null/negative errors where not logical) ------
    IF totalRevenue < 0 THEN
        RETURN "Error: Revenue cannot be negative"
    END IF

    // ------ Step 1: Calculate Gross Profit ------
    grossProfit = totalRevenue - costOfGoodsSold

    // ------ Step 2: Calculate EBITDA (Earnings Before Interest, Taxes, Depreciation, Amortization) ------
    EBITDA = grossProfit - operatingExpenses + otherIncome - otherExpenses

    // ------ Step 3: Subtract Depreciation & Amortization to get EBIT ------
    EBIT = EBITDA - depreciation - amortization

    // ------ Step 4: Subtract Interest Expenses ------
    profitBeforeTax = EBIT - interestExpenses

    // ------ Step 5: Subtract Taxes ------
    netProfit = profitBeforeTax - taxes

    // ------ Step 6: Calculate Key Margins ------
    grossMargin = (grossProfit / totalRevenue) * 100
    operatingMargin = (EBIT / totalRevenue) * 100
    netMargin = (netProfit / totalRevenue) * 100

    // ------ Step 7: Return detailed P&L breakdown ------
    RETURN {
        "Revenue": totalRevenue,
        "COGS": costOfGoodsSold,
        "Gross Profit": grossProfit,
        "Gross Margin %": grossMargin,
        "Operating Expenses": operatingExpenses,
        "EBITDA": EBITDA,
        "Depreciation": depreciation,
        "Amortization": amortization,
        "EBIT (Operating Profit)": EBIT,
        "Interest Expenses": interestExpenses,
        "Other Income": otherIncome,
        "Other Expenses": otherExpenses,
        "Profit Before Tax": profitBeforeTax,
        "Taxes": taxes,
        "Net Profit": netProfit,
        "Net Margin %": netMargin
    }
END FUNCTION
