*Use this section when writing the report and poster. The same text is saved as `anova_summary.md`, so it can be copied without the inline R code. The figure is saved as `images/anova_strike_type.png` for the report and `poster/images/anova_strike_type.png` for the poster. The RQ1 text now in `Template_Report.qmd` is the proposal's plan, written in the future tense; the Methods paragraph below describes what was actually done.*

**Bottom line.** Strike types differ in civilian harm mainly in *how often* a strike kills any civilians. Strikes whose platform the sources could not identify (air or drone) killed civilians in 1.8% of cases, compared with 12–28% for the other types. Evidence that *average* death tolls differ by strike type is not robust.

## Methods (for the report)

To compare civilian casualties across strike types, we analyzed the 397 strikes in Somalia and Yemen that the source records as confirmed U.S. strikes. Pakistan was excluded because its dataset does not record strike type. Strikes recorded only as possible U.S. strikes were also excluded, because confirmation status overlapped heavily with strike type: 107 of the 125 crewed airstrike records were unconfirmed. Using the first attack type listed for each strike, we grouped the roughly 50 recorded descriptions into four types: drone strikes, air or drone strikes with an unspecified platform, crewed air or missile strikes, and ground or joint operations. The response was the minimum reported number of civilians killed per strike. We fit the planned one-way ANOVA and checked its assumptions with residual plots, the Shapiro–Wilk test and Levene's test. Because the casualty counts were mostly zeros with a few very large values, we also used methods that do not assume normality or equal variances: Welch's ANOVA, the Kruskal–Wallis test, and permutation F tests with 5,000 shuffles of the strike-type labels, one of which shuffled labels only within each country. Pairwise differences were assessed with Wilcoxon rank-sum tests with Holm-adjusted p-values.

## Results (for the report)

For every strike type, the median strike reported no civilian deaths (@tbl-anova-strike, @fig-anova-strike). The share of strikes that killed at least one civilian ranged from 1.8% for air or drone strikes with an unspecified platform to 27.8% for crewed air or missile strikes. The ANOVA assumptions were not met: the residuals were strongly non-normal (Shapiro–Wilk W = 0.25, p < 0.001), and the largest group standard deviation was about 20 times the smallest. The planned ANOVA found a difference in mean civilian deaths across strike types, F(3, 393) = 9.67, p < 0.001, $\eta^2$ = 0.069, meaning strike type explained about 7% of the variation. Methods that do not rely on those assumptions agreed that strike types differ (Kruskal–Wallis $\chi^2$(3) = 30.35, p < 0.001; permutation test p = 0.002; within-country permutation test p = 0.004). However, Welch's ANOVA, which allows unequal variances, was not significant, F(3, 42.3) = 2.47, p = 0.075. In pairwise tests, strikes with an unspecified platform killed fewer civilians than each of the other three types (all Holm-adjusted p < 0.001), while drone strikes, crewed air or missile strikes, and ground or joint operations could not be distinguished from one another (smallest adjusted p = 0.129). The highest average, 3.67 civilians per crewed air or missile strike, came from only 18 strikes and was driven largely by the December 2009 strike in Al Majala, Yemen (44 civilians killed). Conclusions were unchanged when unconfirmed strikes were included (permutation test p = 0.021) and when that strike was removed (p = 0.008); the Kruskal–Wallis test gave p < 0.001 in both cases.

Strike type                     Strikes   Mean   Max   % killing 1+ civilian
-----------------------------  --------  -----  ----  ----------------------
Drone strike                        140   0.49    30                    12.1
Air or drone (unspecified)          219   0.06     7                     1.8
Crewed air or missile strike         18   3.67    44                    27.8
Ground or joint operation            20   1.95    25                    20.0

: Minimum reported civilians killed per strike by strike type (confirmed U.S. strikes, Somalia and Yemen). The median is 0 for every type. The last column is the share of strikes that killed at least one civilian. {#tbl-anova-strike}

![Minimum reported civilians killed per strike by strike type (confirmed U.S. strikes, Somalia and Yemen). Each dot is one strike; gold diamonds mark group means. The y-axis uses a log(1 + x) scale so that zeros stay visible.](images/anova_strike_type.png){#fig-anova-strike width="100%" fig-pos="H"}

## Interpretation and limitations (for the discussion)

Strike type is associated with civilian harm mainly through how often a strike kills any civilians, not through consistently larger death tolls. The higher averages for crewed air or missile strikes and ground operations rest on a few catastrophic events in small groups. Casualty counts are minimum reported estimates. Most strikes with an unspecified platform took place in Somalia, where few civilian deaths are reported, so differences in reporting between the two countries may contribute, even though the within-country test still found a difference. Two strike types have only about 20 strikes each, and grouping relied on the first attack type listed in each record.

## For the poster

**Methods bullets** (replace the planned RQ1 bullets):

- 397 confirmed U.S. strikes in Somalia and Yemen, grouped into 4 strike types; Pakistan excluded (no strike-type variable).
- Response: minimum reported civilians killed per strike.
- One-way ANOVA, plus Welch, Kruskal–Wallis and permutation tests, because the counts are mostly zeros with a few extreme values.

**Results bullets:**

- The median strike killed **0** reported civilians for every strike type.
- Strike types differ (Kruskal–Wallis p < 0.001; permutation p = 0.002), mainly in **how often** a strike kills any civilians: 1.8% (air or drone, unspecified) to 27.8% (crewed air or missile).
- Differences in **average** deaths are not robust (Welch p = 0.075) and are driven by a few catastrophic strikes.

**Figure** (replaces the `fig-strike` placeholder in `poster/group2_poster.qmd`):

~~~typst
#figure(
  image("images/anova_strike_type.png", width: 100%),
  kind: image,
  caption: [Minimum reported civilians killed per strike, by strike type.
    Gold diamonds mark group means.],
) <fig-strike>
~~~
