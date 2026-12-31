-- Microsoft Access queries. Access does not accept comments,
-- so paste one query at a time without the lines that start with "--".

-- 1. Premium_By_Year
-- What major airlines paid per gallon, the average Gulf Coast spot price, and the gap.
SELECT b.FuelYear,
       Round(b.MajorCost / b.MajorGallons, 4) AS AirlinePrice,
       Round(s.SpotAverage, 4) AS SpotAvg,
       Round(b.MajorCost / b.MajorGallons - s.SpotAverage, 4) AS Premium
FROM BTS_Fuel AS b
INNER JOIN (SELECT Year(SpotMonth) AS SpotYear, Avg(SpotPrice) AS SpotAverage
            FROM EIA_Spot GROUP BY Year(SpotMonth)) AS s
ON b.FuelYear = s.SpotYear
ORDER BY b.FuelYear;

-- 2. Cost_Per_Seat_Mile
-- Operating cost per scheduled seat-mile, in cents, by quarter and airline.
TRANSFORM Round(Sum(OperatingExpenses) / Sum(SeatMiles) * 100, 2) AS Cents
SELECT ReportYear, ReportQuarter
FROM DOT_QFR
GROUP BY ReportYear, ReportQuarter
PIVOT Carrier;

-- 3. Change_vs_Last_Year
-- Q2 2026 against Q2 2025. The table is joined to itself so both quarters share a row.
SELECT n.Carrier,
       Round(p.OperatingExpenses / p.SeatMiles * 100, 2) AS Q2_2025,
       Round(n.OperatingExpenses / n.SeatMiles * 100, 2) AS Q2_2026,
       Round(((n.OperatingExpenses / n.SeatMiles) / (p.OperatingExpenses / p.SeatMiles) - 1) * 100, 1) AS PercentChange
FROM DOT_QFR AS n
INNER JOIN DOT_QFR AS p ON n.Carrier = p.Carrier
WHERE n.ReportYear = 2026 AND n.ReportQuarter = 2
  AND p.ReportYear = 2025 AND p.ReportQuarter = 2
ORDER BY n.Carrier;
