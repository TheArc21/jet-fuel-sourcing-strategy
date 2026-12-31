# Jet Fuel Sourcing Strategy

How should a large U.S. airline buy jet fuel? This project uses public government data to measure what airlines pay above the market price, how much price swings cost, and which regions have the least predictable supply. It ends with a sourcing recommendation and a sample request for proposal (RFP).

**Recommendation:** split supply between suppliers where the risk is highest, and price every contract as a public index plus a fixed amount per gallon.

![Price airlines paid compared with the Gulf Coast market price](images/price_gap.png)

## Findings

| Question | Result |
|----------|--------|
| What did major airlines pay above the Gulf Coast spot price in 2025? | $0.22 per gallon ($2.34 against $2.12) |
| What is each $0.10 per gallon worth in a year? | About $2.0 billion for major U.S. airlines together |
| How fast can prices move? | Spot prices rose 94% from January to May 2026 |
| What would a year at the forecast price cost? | About $81 billion, with a range of $63 to $100 billion (2025: $47 billion) |
| Which hub region has the least predictable supply? | The East Coast, with 10.3% weekly inventory variation. It also has five of the nine hubs studied |

Operating cost per seat-mile, Q2 2026 against Q2 2025: American +17.0%, Delta +21.2%, United +15.3%, Southwest +15.8%. This covers all operating costs, not only fuel.

## Files

| File | What it is |
|------|------------|
| `Jet_Fuel_Analysis.accdb` | Access database with four tables and three queries |
| `queries.sql` | The three queries as text |
| `Jet_Fuel_Model.xlsx` | Excel what-if table, price forecast, scenarios and supplier risk matrix |
| `docs/Jet_Fuel_RFP.pdf` | Sample RFP with a bid sheet and weighted scoring |
| `docs/Jet_Fuel_Strategy.pdf` | Five slides with the findings and the RFP-to-contract process |
| `data/jet_fuel_data.xlsx` | The four data tables, ready to import into Access |

![Steps from RFP to first delivery](images/process_map.png)

## Data

- **EIA:** U.S. Gulf Coast jet fuel [spot price](https://www.eia.gov/dnav/pet/hist/LeafHandler.ashx?n=PET&s=EER_EPJK_PF4_RGC_DPG&f=M), monthly, and [jet fuel stocks by region](https://www.eia.gov/dnav/pet/pet_stoc_wstk_a_epjk_sae_mbbl_w.htm), weekly
- **BTS:** jet fuel [cost](https://data.bts.gov/d/navd-gpqa) and [gallons](https://data.bts.gov/d/33xp-y9fx) for major carriers, yearly
- **DOT:** [Airline Quarterly Financial Review](https://data.transportation.gov/d/evch-7vws), operating expenses and seat-miles

Data was downloaded in December 2026.

## Limits

- The forecast covers December 2026 to May 2027. The yearly cost assumes those prices hold for a full year at 2025 volumes.
- The gap over spot includes transport, airport fueling fees, supplier margin and timing. The data does not split them.
- Risk scores combine measured inventory variation with a judgment about impact.
- RFP volumes, scoring weights, supplier limits and contract terms are assumptions. The RFP is a sample. It is not an active solicitation, and no airline issued or approved it.

I built the database, the Excel model and the risk matrix with help from Claude, which also drafted the queries, the RFP and the slides.
