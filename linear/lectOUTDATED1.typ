#import "preamble.typ": *
#import "@preview/fletcher:0.6.0" as fletcher: diagram, node, edge
#show: setup
#let def = definition
#let prop = proposition
#let cor = corollary
#let ex = example
#let Span = math.op("Span")
#let vd = $vec(d_1, dov, d_n)$
#let vc = $vec(c_1, dov, c_n)$
#let dim = math.op("dim")
#let deg = math.op("deg")
// END preamble

== בסיס של מרחב וקטורי
#definition[
יהי $V$ מ"ו מעל $F$. סדרה $(v_1, doh, v_n)$ של וקטורים מ - $V$ נקראת *פורשת* כאשר $"Span"(v_1, doh, v_n) = V$.
סדרה $(v_1, doh, v_n)$ של וקטורים מ - $V$ נקראת *בלתי תלויה ליניארית* (בת"ל) כאשר היא לא ת"ל. סדרה $(v_1, doh, v_n)$ של וקטורים מ - $V$ נקראת בסיס ($"Basis"$) כאשר היא פורשת ובת"ל.
]
#proposition[
    יהי $v_1, doh, v_n in F^m$. נסמן ב - $A in M_(m times n) (F)$ את המטריצה כך שלכל $j in [n]$, העמודה ה - $j$ שלה היא $v_j$. אז $(v_1, doh, v_n)$ היא בסיס של $F^m$ אמ"ם לכל $b in F^m$, לממ"ל $A x = b$ *קיים* פתרון *יחיד*.
]
#proof[
    ($arrow.l.double$) יהי $b in F^m$. מאחר ש - $(v_1, doh, v_n)$ פורשת, מתקיים:
    $ b in F^m = "Span"(v_1, doh, v_n) $
    אז קיימים $d_1, doh, d_n in F$ כך ש:
    $ A vec(d_1, dov, d_n) = d_1 v_1 + doh + d_n v_n = b $
    כלומר $vec(d_1, dov, d_n)$ היא פתרון של $A x = b$. נניח כי $d, h in F^n$ הן פתרונות של של $A x = b$. אז $A(d-h) = A d - A h = b - b = vec(0,dov,0)$, כלומר $(d-h)$ הוא פתרון של $A x = vec(0, dov, 0)$. מאחר ש - $(v_1, doh, v_n)$ בת"ל, לממ"ל $A x = vec(0,dov,0)$ אין פתרונות לא טריוויאליים, ולכן $d-h = vec(0, dov, 0)$, ומכאן $d = h$.

    ($arrow.r.double$) נוכיח כי $(v_1, doh, v_n)$  פורשת.
    יהי $b in F^m$. אז לממ"ל $A x = b$ קיים פתרון, נסמנו ב - $d = vec(d_1, dov, d_n) in F^n$. אז:
    $ b = A vec(d_1, dov, d_n) = d_1 v_1 + doh + d_n v_n in "Span"(v_1, ..., v_n) $
    לכן $F^m subset.eq "Span"(v_1, ..., v_n)$, כלומר $(v_1, ..., v_n)$ פורשת.
    נוכיח כי $(v_1, ..., v_n)$ בת"ל. ניקח $b = vec(0, dov, 0) in F^m$. אז לממ"ל $A x = vec(0, dov, 0)$ קיים פתרון יחיד. מכאן $(v_1, ..., v_n)$ לא יכולה להיות ת"ל, כלומר $(v_1, ..., v_n)$ בת"ל.
]
#proposition[
    יהי $V$ מ"ו מעל $F$, $(v_1, ..., v_n)$ בסיס של $V$. אז לכל $v in V$ קיימת $vec(d_1, dov, d_n) in F^n$ יחידה כך ש - $v = d_1 v_1 + ... + d_n v_n$.
]
#proof[
    קיום: מאחר ש - $(v_1, ..., v_n)$ פורשת, מתקיים $v in F^m = "Span"(v_1, ..., v_n)$. לכן קיימים $d_1, ..., d_n in F$ כך ש - $v = d_1 v_1 + ... + d_n v_n$.

    יחידות: נניח בשלילה שה - #nv הזו אינה יחידה. אז קיימת #nv נוספת $vec(h_1, dov, h_n) in F^n$, כך ש - $v = h_1 v_1 + ... + h_n v_n$. לכן: $d_1 v_1 + ... + d_n v_n = h_1 v_1 + ... + h_n v_n$. מכאן $(d_1 - h_1) v_1 + ... + (d_n - h_n)v_n = 0_V$. מאחר ש - $(v_1, ..., v_n)$ בת"ל, מתקיים $d_1 - h_1 = d_n - h_n = 0$. מכאן $d_i = h_i$ לכל $i in [n]$, כלומר $vec(d_1, dov, d_n) = vec(h_1, dov, h_n)$.
]
#definition[
    יהי $V$ מ"ו מעל $F$, $cal(B)$ בסיס של $V$, ו - $v in V$. אז #nvof הקואורדינטות של $v$ ביחס ל - $cal(B)$ היא $[v]_cal(B) = vec(d_1, dov, d_n) in F^n$, כאשר מתקיים $v = d_1 v_1 + ... + v_n d_n$.
]
#corollary[
    במקרה בו $V= F^m$, $A in M_(m times n) (F)$, כך שלכל $j in [n]$ העמודה ה - $j$ של $A$ היא $v_j$, ה - #nv $[v]_cal(B)$ היא הפתרון היחיד של ממ"ל $A x = v$. 
]
#example[
    נסתכל על המקרה שבו $V = F^n$. אז $cal(E) = (e_1, ..., e_n)$ היא בסיס, כי היא פורשת ובת"ל. $cal(E)$ נקרא הבסיס הסטנדרטי של $F^n$.
]
#example[
    $ V = RR^2, quad cal(E) = (vec(1,0), vec(0,1)), quad v = vec(1,2) quad => [v]_cal(E) = vec(1,2) $
]
#property[
    יהי $cal(E)$ בסיס סטנדרטי של $F^n$, ו - $v in F^n$. אז $[v]_cal(E) = v$
]
#example[
    $ V = RR^2, quad cal(B) = (vec(0,1), vec(1,0)), quad v = vec(1,2) quad => [v]_cal(B) = vec(2,1) $
]
#property[
    יהי $V$ מ"ו מעל $F$, $cal(B)$ בסיס של $V$, $cal(C)$ סדרה שמתקבלת מ - $cal(B)$ ע"י שינוי סדר הוקטורים. אז $cal(C)$ גם בסיס, ולכל $v in V$ ה - #nv $[v]_cal(C)$ מתקבלת מ - $[v]_cal(B)$ ע"י שינוי סדר הקואורדינטות (למעשה, התמורה פה היא אותה תמורה שביצענו כדי לקבל את $cal(C)$ מלכתחילה).
]
#todo[
    לכתוב את השארית של השיעור הזה.
]
== משפט מרכזי
#theorem[
    יהי $V$ מ"ו מעל $F$. יהיו $(w_1, ..., w_n), (v_1, ..., v_m)$ שתי סדרות של וקטורים מ - $V$ כך ש - $w_j in Span(v_1, ..., v_m)$ לכל $j in [n]$. אם $m<n$, אז $(w_1, ..., w_n)$ ת"ל. 
] <central-theorem>

#proof[
    לכל $j in [n]$ קיימים $a_(1,j), ..., a_(m,j)$ כך ש - $w_j = a_(1,j)v_1 + ... + a_(m,j)v_m$. נגדיר:
    $ A = mat(
    a_(1,1), ..., a_(1,n);
    dov, , dov;
    a_(m,1), ..., a_(m,n)
    ) $
    נסתכל על המערכת $A x = vz$. בגלל שהממ"ל הומוגנית, ו - $n>m$, קיים לממ"ל פתרון $vz != vec(c_1, ..., c_n)in F^n$. אז:
    $ c_1 w_1 + c_2 w_2 + ... + c_n w_n = $
    $ = &c_1 a_(1,1)v_1 + c_1 a(2,1)v_2 + ... + c_1 a_(m,1) v_m +  $
    $ + &c_2 a_(1,2) v_1 + c_2 a_(2,2) v_2 + ... + c_2 a_(m,2) v_m + $
    $ + quad quad &dov $
    $ + & c_n a_(1,n) v_1 + c_n a_(2,n) v_2 + ... + c_n a_(m,n) v_m = $
    $ =& (a_(1,1) c_1 + a_(1,2) c_2 + a_(1,n) c_n) v_1 + $
    $ + &(a_(2,1) c_1 + a_(2,2) c_2 + ... + a(2,n) c_n) v_2 + $
    $ + quad quad &dov $
    $ + &(a_(m,1) c_1 + a_(m,2) c_2 + ... + a_(m,n) c_n) v_m $
    $ = 0 dot v_1 + 0 dot v_2 + ... + 0 dot v_m = 0_V $
    מאחר שלא כל אחד מ - $c_1, ..., c_n$ שווה $0$, $(w_1, ..., w_n)$ ת"ל.
]
#proposition[
    יהי $V$ מ"ו מעל $F$, ויהיו $(v_1, ..., v_m)$, $(w_1, ..., w_n)$ בסיסים של $V$. אז $n = m$.
]
#proof[
    נניח בשלילה כי $n != m$, וש בלי הגבלת הכלליות, $n>m$. אז לכל $j in [n]$ מתקיים ש - $w_j in V = Span(v_1, ..., v_m)$. אז לפי
    @central-theorem
    , $(w_1, ..., w_n)$ ת"ל. סתירה (לכך ש - $(w_1, ..., w_n)$ בסיס).
]
#def[
    אם למ"ו $V$ קיים בסיס, הוא ייקרא *מ"ו נוצר סופית (נ"ס)*.
]
#def[
    יהי $V$ מ"ו נ"ס מעל $F$. אז מספר הוקטורים בבסיס ככלשהו של $V$ נקרא *המימד* של $V$, ומסומן ב - $dim V$.
]
#env-list(title: "דוגמאות", numbered: true)[
    #example[
        $cal(E) = (e_1, ..., e_n)$
        בסיס של $F^n$. לכן $dim F^n = n$.
    ],
    
    
    #example[
        נסתכל על המרחב הווקטורי $M_(m times n)(F)$. עבור $j in [n]$, $i in [m]$. נגדיר:
        $ E_(i,j) = mat(#[todo-viz]) in M_(m times n)(F) $
        
        אז
        $(E_(1,1), ..., E_(1,n), E_(2,1), ..., E_(2,n), ..., E_(m,1), ..., E_(m,n))$
        בסיס של $M_(m times n)(F)$.
        #exercise[
            להוכיח את זה.
        ]
        לכן $dim M_(m times n) (F) = m n$.
    ]
]
#prop[
    מ"ו $F[x]$ אינו נ"ס.
]
#proof[
    נניח בשלילה כי $cal(B) = (p_1, ..., p_n)$ בסיס של $F[x]$. נסמן: $N = (deg p_1, ..., deg p_n)$. מאחר ש - $cal(B)$ פורשת, קיימים $c_1, ..., c_n in F$ כך ש - $x^(n+1) = c_1 p_1 + ... + c_n p_n$. אז: $N + 1 = deg x^(N+1) <= max(deg p_1,..., deg p_n) = N$. סתירה.
]
#prop[
    יהי $V$ מ"ו נ"ס מעל $F$ כך ש - $dim V = m$. תהי $(v_1, ..., v_n)$ סדרה של וקטורים מ - $V$. אז:
    + אם $n>m$, אז $(v_1, ..., v_n)$ ת"ל.
    + אם $m>n$, אז $(v_1, ..., v_n)$ אינה פורשת.
] <prop1-2610>
#proof[
    + קיים בסיס $(u_1, ..., u_m)$ של $V$. לכן  לכל $j in [n]$ מתקיים כי $v_j in V = Span(u_1, ..., u_m)$. אז לפי @central-theorem, $(v_1, ..., v_n)$ ת"ל.
    + קיים בסיס $(u_1, ..., u_m)$ של $V$. נניח בשלילה כי $(v_1, ..., v_n)$ פורשת. אז לכל $j in [m]$ מתקיים כי $u_j in V = Span(v_1, ..., v_n)$. אז לפי @central-theorem, $(u_1, ..., u_m)$ ת"ל - סתירה (עם כך ש - $(u_1, ..., u_m)$ בסיס).
]
#lemma[
    יהי $V$ מ"ו מעל $F$, ותהי $(v_1, ..., v_n)$ סדרה פורסת של וקטורים מ - $V$, כך ש - $v_n in Span(v_1, ..., v_(n-1))$. אז הסדרה $(v_1, ..., v_(n-1))$ גם כן פורשת.
] <lemma-1910>
#proof[
    נסמן $U = Span(v_1, ..., v_n)$. אז $U$ הוא תת-מרחב, $v_1, ..., v_(n-1), v_n in U$. לכן $V = Span(v_1, ..., v_n) subset.eq  U$. מכאן $V = U$.  
]
#prop[
    יהי $V$ מ"ו נ"ס מעל $F$ כך ש - $dim V = m$. תהי $(v_1, ..., v_m)$ סדרה פורשת של וקטורים מ - $V$. אז $V = (v_1, ..., v_m)$ בת"ל. 
]
#proof[
    נניח בשלילה ש - $(v_1, ..., v_m)$ ת"ל. אז קיים $i in [m]$ כך ש -
    $ v_i in Span(v_1, ..., v_(i-1), v_(i+1), ..., v_m) $
    נניח בלי הגבלת הכלליות ש - $i = m$, כלומר $v_m in Span(v_1, ..., v_(m-1))$. אז לפי @lemma-1910 הסדרה $(v_1, v_(m-1))$ פורשת. אבל בסדרה זו יש $m-1$ וקטורים, וגם $m-1 < m = dim V$. אז לפי הטענה הקודמת, $(v_1, ..., v_(m-1))$ אינה פורשת. סתירה.
]
#lemma[
    יהי $V$ מ"ו מעל $F$, ו -
    $(v_1, ..., v_n) $ סדרה בת"ל של וקטורים מ - $V$, ו - $v_(n+1) in V$ כך ש - $v_(n+1) cancel(in) Span(v_1, ..., v_n)$. אז $(v_1, ..., v_n, v_(n+1))$ גם בת"ל.
] <lemma1-2610>
#proof[
    נניח בשלילה כי הסדרה $(v_1, ..., v_n, v_(n+1))$ ת"ל. אז קיים $i in [n+1]$ כך ש - $v_i in Span(v_i, ..., v_(i-1))$.

    אם $i <= n$, אז $(v_1, ..., v_i)$ ת"ל סתירה לכך שהיא בת"ל (ושאם סדרה היא בת"ל, אז כל תת-סדרה שלה היא גם בת"ל).

    אם $i = n+1$, אז $v_(n+1) in Span(v_1, ..., v_n)$ - סתירה.
]
#proposition[
    יהי $V$ מ"ו נ"ס מעל $F$ כך ש - $dim V = m$. תהי $(v_1, ..., v_m)$ סדרה בת"ל של וקטורים מ - $V$. אז $(v_1, ..., v_m)$ פורשת.
]
#proof[
    נניח בשלילה כי $(v_1, ..., v_m)$ אינה פורשת. אז קיים $v_(m+1) in V$ כך ש - $v_(m+1) cancel(in) Span(v_1, ..., v_m)$. אז לפי @lemma1-2610 $(v_1, ..., v_(m+1))$ בת"ל. מאחר ש - $m+1>m$, אז לפי @prop1-2610, $(v_1, ..., v_(m+1))$ ת"ל - סתירה.
]
נסכם את הטענות האחרונות למשפט אחד סופי:
#theorem[
    יהי $V$ מ"ו נ"ס מעל $F$, $(v_1, ..., v_m)$ סדרה של וקטורים מ - $V$. אז אם כל 2 מהתכונות הבאות מתקיימת, גם השלישית מתקיימת:
    + $(v_1, ..., v_m)$ פורשת.
    + $(v_1, ..., v_m)$ בת"ל.
    + $dim V = m$
]
// TODO: Autocomplete for references
// TODO: Fix automatic language switch
#proposition[
    יהי $V$ מ"ו מעל $F$, ו -$(v_1, ..., v_n)$ סדרה פורשת של וקטורים מ - $V$. אז קיימת תת-סדרה $(v_i_1, ..., v_i_m)$ של $(v_1, ..., v_n)$, כש - $1 <= i < ... < i_m <= n$, אשר מהווה בסיס של $V$ (ובפרט, $V$ נ"ס).
]
#proof[
    אם $(v_1, ..., v_n)$ בת"ל, סיימנו. אחרת, קיים $i in [n]$ כך ש -
    $ v_i in Span(v_1, ..., v_(i-1), v_(i+1), ..., v_n) $
    (כלומר בפרוש של אותה סדרה, כשהוצאנו ממנה את $v_i$). אז לפי @lemma-1910, $(v_1, ..., v_(i-1), v_(i+1), ..., v_n)$ פורשת. אם היא גם בת"ל - סיימנו. אחרת נחזור על התהליך. בשלב כלשהו הסדרה תהיה בת"ל (כי כשנגיע לסדרה לריקה היא תהיה בת"ל). כלומר, מוציאים וקטור שהוא בפרוש של האחרים כל פעם, עד שהסדרה בת"ל.
]
// TODO: Fix quotation marks for hebrew acronyms
#proposition[
    יהי $V$ מ"ו נ"ס מעל $F$, ויהי $U$ תת-מרחב של $V$. תהי $(v_1, ..., v_n)$ סדרה בת"ל של וקטורים מ - $U$. אז קיימים $v_(n+1), ..., v_m in U$ כך ש - $(v_1, ..., v_n, ..., v_m)$ מהווה בסיס של $U$.
] <prop2-2610>
#proof[
    אם
    $ Span(v_1, ..., v_n) = U $
    סיימנו. אחרת, קיים $v_(n+1) in U$ כך ש - $v_(n+1) cancel(in) Span(v_1, ..., v_n)$. אז לפי @lemma1-2610, $(v_1, ..., v_n, v_(n+1))$ בת"ל. אם $Span(v_1, ..., v_(n+1)) = U$, סיימנו. אחרת, נחזור על התהליך. בשלב כלשהו נקבל סדרה בת"ל באורך $dim V$, ואז הפרוש שלה הוא $V$ אשר מכיל את $U$, כלומר היא פורשת את $U$. 
]
#env-list(numbered: true, title: "מסקנות")[
    #corollary[
        יהי $V$ מ"ו נ"ס מעל $F$. תהי $(v_1, ..., v_n)$ סדרה בת"ל של וקטורים מ - $V$. אז קיימים $v_(n+1),...,v_m in V$ כך ש - $(v_1, ..., v_n,..., v_m)$ מהווה בסיס של $V$.
    ],
    #corollary[
        יהי $V$ מ"ו נ"ס מעל $F$, ו - $U$ תת-מרחב של $V$. אז $U$ נ"ס.  
    ]
]
#proof[
    ניקח סדרה ריקה $()$ ב - $U$, ונפעיל עליה את @prop2-2610.
]
#proposition[
    יהי $V$ מ"ו נ"ס מעל $F$, $U$ תת-מרחב של $V$. אז:
    + $dim U <= dim V$
    + אם $dim U = dim V$, אז $U = V$.
]
#proof[
    + נניח בשלילה כי $dim U > dim V$. יהי $(v_1, ..., v_n)$ בסיס של $U$. מאחר ש - $n > dim V$, לפי @prop1-2610, $(v_1, ..., v_n)$ ת"ל. סתירה.
    + יהי $(v_1, ..., v_m)$ בסיס של $U$. אז $(v_1, ..., v_m)$ בת"ל, וגם $m = dim U = dim V$. לכן $(v_1, ..., v_m)$ פורשת את $V$, כלומר $U = Span(v_1, ..., v_m) = V$. 
]
== סכום קבוצות
#definition[
יהי $V$ מ"ו מעל $F$, ו - $S_1, S_2 subset.eq V$. נסמן:
$ S_1 + S_2 = {v_1 + v_2 whe v_1 in S_1, v_2 in S_2} $
]
#example[
    $ {1,2} + {3,4} = {4,5,6}, quad quad V = F = RR $
]
#corollary[
    יהי $V$ מ"ו מעל $F$, $S subset.eq V$, $v in V$. אז:
    $ {v} + S = {v+w whe w in S} $
]
#definition[
    יהי $V$ מ"ו מעל $F$, $U$ תת-מרחב של $V$, $v in V$. הקבוצה ${v} + U$ תיקרא *ישריה* #footnote[
        מבטאים את זה _איש-רי-יה_.
    ].
]
#informal[
    אם נדמיין את המרחב הוקטורי כמרחב דו-ממדי, ותת-מרחב כישר שעובר בראשית, אז ישריה תראה כמו הזזה של הדבר הזה.
    #todo[
        להוסיף ציור.
    ]
]
#proposition[
    תהי $A in mat(F)$, $b in F^m$, $v in F^n$, כך ש - $A v = b$. נסמן:
    $ U = {x in F^n whe A x = vz} $
    אז קבוצת הפתרונות של $A x = b$ היא ${v} + U$.
]

#proof[
    יהי $w in {v} + U$. אז קיים $u in U$ כך ש - $w = v + u$. לכן $A w = A(v + u) = A v + A u = b + vz = b$. לכן $w$ הוא פתרון של $A x = b$.

    יהי $w$ פתרון של $A x = b$. אז $A w = b$ וגם $A v = b$. מכאן:
    $ A(w-v) = A w -A v = b-b = vz $
    ולכן $w-v$ הוא פתרון של מערכת המשוואות ההומוגנית, לכן $w-v in U$. מכאן $w = v + (w - v) in {v} + U$.
]
#todo[
    להשלים את החצי הראשון של השיעור (תאריך: 11.2.26).
]
== סכום ישר
#definition[
    יהי $V$ מ"ו מעל $F$, ויהיו $U,W$ תת-מרחבים של $V$. אומרים כי $U$ ו - $W$ נמצאים ב - "*סכום ישר*", כאשר $U inter W = {0_V}$.
]
#proposition[
    יהי $V$ מ"ו מעל $F$, ויהיו $U,W$ תת-מרחבים של $V$. אז $U,W$ נמצאים בסכום ישר אמ"ם לכל $v in U+ W$ קיימים ויחידים #footnote[
        הם תמיד קיימים, הפואנטה היא היחידים.
    ] $w in W$, $u in U$, כך ש - $v = u + w$.
]
#proof[
    *$ arrow.double.l $*
    נתון כי $U inter W = {0_V}$. יהי $v in V$, $w_1 in w_2$, $u_1, u_2 in U$ כך ש:
    $ u_1 + w_1 = v = u_2 + w_2 $
    מכאן:
    $ U in.rev u_1 - u_2 = w_2 - w_1 in W  $
    מכאן:
    $ u_1 - u_2 = w_1 - w_2 in U inter W = {0_V} $
    * $ arrow.double.r $ *
    נניח בשלילה שקיים $0_V != v in U inter W$. אז $-v in U inter W$, ובפרט $v in U, -v in W$. אז $v + (-v) = 0_V = 0_V + 0_V$, בסתירה ליחידות ההצגה.    
]
#proposition[
    יהי $V$ מ"ו מעל $F$, ו - $U,W$ תתי-מרחבים נ"ס של $V$. אז $U,W$ נמצאים בסכום ישר אמ"ם $dim(U+W) = dim(U) + dim(W)$.
]
#proof[
    $U inter W = {0_V}$ אמ"ם $dim(U inter W) = 0$, אמ"ם:
    $ dim(U+W) - dim(U) - dim(W) = 0  $
    אמ"ם:
    $ dim(U+W) = dim(U) + dim(W) $
]
#proposition[
    יהי $V$ מ"ו נ"ס מעל $F$, $U$ תת-מרחב של $V$. אז קיים תת-מרחב $W$ של $V$ כך ש - $U,W$ נמצאים בסכום ישר, וגם $U+W = V$.
]
#proof[
    $U$ הוא נ"ס, ולכן קיים בסיס $(u_1, ..., u_k)$ של $U$.
    אז $(u_1, ..., u_k)$ בת"ל, ולכן קיימים $(w_1, ..., w_n)$ כך ש - $(u_1, ..., u_k, w_1, ..., w_n)$ הוא בסיס של $V$. נגדיר $W = Span(w_1,...,w_n)$. אז:
    $ U + W = Span({u_1, ..., u_k}) + Span({w_1, ..., w_n}) = V $
    בנוסף, $(w_1, ..., w_n)$ בת"ל, ולכן היא בסיס של $W$. מכאן:
    $ dim(U + W) = dim(V) = k + n = dim(U) + dim(V) $. לכן לפי הטענה הקודמת, $U$ ו - $W$ נמצאים בסכום ישר.
]
#todo[
    Make this a clickable reference. Also the table of contents clickable while I'm at it.
]
= העתקות ליניאריות
#definition[
    יהיו $V,W$ מ"ו מעל שדה $F$.

    פונקציה $T: V -> W$ נקראת *העתקה לינארית*#footnote[לפעמים נקראת גם *טרנספורמציה לינארית*.] (ה"ל) כאשר מתקיימים התנאים הבאים:
    + $ forall v_1, v_2 in V: quad T(v_1 + v_2) = T(v_1) + T(v_2) $
    + $ forall c in F, quad v in V: quad T(c v) = c T(v)  $
]
#env-list(title: "דוגמאות", numbered: true)[
    #example[
        יהיו $V,W$ מ"ו מעל $F$. נגדיר $T: V -> W $ ע"י $ T(v) = 0_W$ לכל $v in V$.
    ]]
[  #example[
        יהי $V$ מ"ו מעל $F$. נגדיר $T: V -> V$ ע"י $T(v) = v$ לכל $v in V$. נסמן: $T = id_V$
]]
[  #example[
        תהי $A in M_(m times n) (F)$. נגדיר $T_A : F^n -> F^m$ ע"י $T_A (v) = A v$ לכל $v in F^n$.
        #proof[
            נוכיח שהתנאי הראשון מתקיים:
            יהיו $v_1, v_2 in F^n$. אז:
            $ T_A (v_1 + v_2) = A (v_1 + v_2) = A v_1 + A v_2 = T(v_1) + T(v_2) $
        ]
        #proof[
            נוכיח שהתנאי השני מתקיים:
            יהי $v in F^n$, $c in F$. אז:
            $ T_A (c v) = A (c v) = c (A v) = c T_A (v) $
        ]
    ]
  ]
#env-list(title: "תכונות", numbered: true)[]
#todo[
    לסכם את השיעור הזה (12.11.26).
]
#proposition[
    יהי $T: V-> W$ איזומורפיזם. תהי $(v_1, ..., v_n)$ סדרה של וקטורים מ - $V$. אז:
    + אם $(v_1, ..., v_n)$ פורשת את $V$, אז $(T(v_1), ..., T(v_n))$ פורשת את $W$.
    + אם $(v_1, ..., v_n)$ בת"ל, אז $(T(v_1), ..., T(v_n))$ בת"ל.
    + אם $(v_1, ..., v_n)$ בסיס, אז $(T(v_1), ..., T(v_n))$ בסיס.
]
#let img = math.op("Im")
#proof[
    + מאחר ש - $T$ על, מתקיים כי $img(T) = W$. מאחר ש - $(v_1, ..., v_n)$ פורשת, מתקיים $Span(T(v_1), ..., T(v_n)) = img T = W$. לכן $(T(v_1), ..., T(v_n))$ פורשת.
    + נניח בשלילה כי $(T_1, ..., T_n)$ ת"ל. אז קיים $i in [n]$ כך ש - $T(v_i) in Span(T(v_1), ..., T(v_(i-1)))$. כלומר קיימים $c_1, ..., c_(i-1) in F$ כך ש - $ T(v_i) = c_1 T(v_1) + ... + c_(i_1) T(v_(i-1)) = T(c_1 v_1 + ... + c_(i-1) v_(i-1)) $ לכן $(v_1, ..., v_n)$ ת"ל - סתירה.
    + נובע משני החלקים הקודמים ישירות (כי בסיס הוא פשוט סדרה פורשת ובת"ל).
]
#corollary[
    כל הסעיפים של הטענה נכונים גם בכיוון ההפוך. 
]
#env-list(name: "תכונות", numbered: true)[
    #property[
        יהי $T: V -> W$ איזומורפיזם, תהי $S: W -> V$ ה"ל הופכית ל - $T$. אז $S$ איזומורפיזם.
    ]
    #property[
        יהיו $T: V -> W$, $S: U -> V$ איזומורפיזמים. אז $T compose S : U -> W$ גם איזומורפיזם.
    ]
]
#definition[
    יהיו $V,W$ מ"ו מעל $F$. אומרים כי $V$ ו - $W$ איזומורפיים כאשר קיים איזומורפיזם $T: V -> W$.
]
#proposition[
    איזומורפיות של מ"ו היא יחס שקילות על האוסף של כל המ"ו מעל $F$.
]
#let Id = math.op("Id")
#proof[
    + *רפלקסיביות:* $V$ איזומורפי ל - $V$, כי $Id_V: V -> V$ איזומורפיזם.
    + *סימטריות:* אם $V$ איזומורפי ל - $W$, אז קיים איזומורפיזם $T: V->W$, אז $T^(-1): W -> V$ איזומורפיזם. לכן, $W$ איזומורפי ל - $V$.
    + *טרנזיטיביות:* אם $U$ איזומורפי ל - $V$, ו - $V$ איזומורפי ל - $W$, אז קיימים איזומורפיזמים $T: V -> W$, $S: U -> V$. אז $T compose S: U -> W$ ולכן $U$ איזומורפי ל - $W$.
]
#example(title: "דוגמה מרכזית")[
    יהי $V$ מ"ו נ"ס מעל $F$. יהי $cal(B) = (v_1, ..., v_n)$ בסיס של $V$.

    נגדיר $omega_cal(B): V -> F^n$ ע"י $omega_cal(B) (v) = [v]_cal(B)$ לכל $v in V$. אז $omega_cal(B)$ איזומורפיזם.
]
#let cb = $cal(B)$
#proof[
    יהיו $u,v in V$. אז:
    $ omega_cal(B) (u+v) = [u+v]_cal(B) = [u]_cal(B) + [v]_cal(B) = omega_cal(B) (u) + omega_cal(B) (v) $
    יהיו $v in V$, $c in F$. אז:
    $ omega_cal(B) = [c v]_cal(B) = c [v]_cal(B) = c omega_cal(B) (v)$
    אז זוהי העתקה ליניארית. נוכיח שהיא איזומורפיזם:

    נגדיר $tau_cal(B): F^n -> V$ ע"י:
    $ forall vc in F^n: tau_cal(B) (vc) = c_1 v_1 + ... + c_n v_n $
    נראה כי הפונקציות $omega_cal(B)$ ו - $tau_cal(B)$ הופכיות זו לזו.

    יהי $v in V$, נסמן $omega_cal(B) (v) = vc$. אז: $ tau_cb (omega_cb (v)) = tau_cb vc = c_1 v_1 + ... + c_n + v_n = v $.
    יהי $vc in F^n$. אז $tau_cb cv = c_1 v_1 + ... + c_n v_n$. מכאן:
    $ omega_cb (tau_cb vc) = omega_cb (c_1 v_1 + ... + c_n v_n) = vc $
    לכן $tau_cb$ היא ה"ל הופכית ל - $omega_cb$.
]
#corollary[
    יהי $V$ מ"ו נ"ס מעל $F$, כך ש - $dim(V) = n$. אז $V$ איזומורפי ל - $F^n$.
]
#proposition[
    יהיו $V, W$ מ"ו נ"ס מעל $F$. אז $dim(V)  = dim(W)$ אמ"ם $V$ איזומורפי ל - $W$.
]
#proof[
    *$arrow.double.l$:* נסמן $n = dim(V)$. אז $V$ ו - $W$ איזומורפיים ל - $F^n$, ולכן הם איזומורפיים זה לזה.

    *$arrow.double.r$:* מאחר ש - $V$ איזומורפי ל - $W$, קיים איזומורפיזם $T: V -> W$. אז $T$ חח"ע ועל, ולכן $dim(V) = dim(W)$.
]
#theorem[
    יהיו $V,W$ מ"ו מעל $F$, יהי $(v_1,...,v_n)$ בסיס של $V$, ותהי $(w_1, ..., w_n)$ סדרה של וקטורים מ - $W$. אז קיימת ה"ל $T: V -> W$ יחידה כך ש:
    $ T(v_i) = w_i, quad quad forall i in [n] $
] <thm-transformations-basis>
#proof[
    *קיום:*

    יהי $v in V$. נסמן $[v]_cb = vc$. נגדיר:
    $ T(v) = c_1 w_1 + ... + c_n w_n $
    נראה כי $T$ היא ה"ל.

    יהיו $u,v in  V$. נסמן $[v]_cb = vd$, $[u]_cb = vc$. אז $[u+v]_cb = vec(c+d_1, dov, c_n + d_n)$, ומכאן:
    $ T(u+v) = (c_1 + d_1) w_1 + ... + (c_n + d_n) w_n = (c_1 w_1  + ... + c_n w_n) + (d_1 w_1 + ... + d_n w_n) = T(u) + T(v) $
    יהי $v in V$, $c in F$. נסמן: $[v]_cb = vc$. אז $[c v]_cb = vec(c c_1, dov, c c_n)$. מכאן:
    $ T(c v) = (c c_1) w_1 + ... + (c c_n) w_n = c(c_1 w_1 + ... + c_n w_n) = c T(v) $
    לכל $i in [n]$ מתקיים $[v_i]_cb = e_i$. לכן
    $ T(v_i) = 0 dot w_1 + ... + 1 dot w_i  + ... + 0 dot w_n = W_i $
    *יחידות:*

    נניח כי קיימת $T': V -> W$ ה"ל כך ש - $T'(v_i) = w_i$ לכל $i in [n]$. יהי $v in V$. נסמן $[v]_cb =  vc$. אז $v = c_1 v_1 + ... + c_n v_n$. לכן:
    $ T'(v) = c_1 T'(v_1) + ... + c_n T'(v_n) = c_1 w_1 + ... + c_n w_n $
    לפיכך, $T' = T$.
]
#proposition[
    תהי $T: F^n -> F^m$ ה"ל. אז קיימת מטריצה $A in M_(m times n) (F)$ כך ש - $T(v) = A v$ לכל $v in F^n$.
]
#proof[
    נגדיר $w_i = T(e_i)$ לכל $i in [n]$. נגדיר $A$ להיות מטריצה כך שהעמודה ה - $i$ שלה היא $w_i$.
    נגדיר $T_A: F^n -> F^m$ ע"י $T_A (v) =  A v$, לכל $v in F^n$. אז לכל $i in [n]$ מתקיים $T(e_i = w_i = A e_i = T_A (e_i))$. לכן לפי המשפט $T = T_A$.
]
== מטריצה של העתקה ליניארית
#definition[
    יהיו $V,W$ מ"ו נ"ס מעל $F$, $cal(B) = (v_1, ..., v_n)$, $cal(C) = (w_1, ..., w_n)$ בסיסים של $V$ ו - $W$ בהתאמה, ותהי $T: V -> W$ ה"ל. *המטריצה של $T$ ביחס לבסיסים $cal(B)$ ו - $cal(C)$* היא $[T]_cal(C) ^cal(B) in M_(m times n) (F)$, כך שלכל $j in [n]$, העמודה ה - $j$ של $[T]_cal(C) ^cal(B)$ היא $[T(v_j)]_cal(C)$, כלומר:
    $ [T]_cal(C) ^cal(B) = mat([T(v_1)]_cal(C), ..., [T(v_n)]_cal(C)) $
]
#example[
    תהי $A in M_(m times n) (F)$, $V = F^n$, $W = F^m$, $cal(B) = (e_1, ..., e_n)$, $cal(C) = (e_1, ..., e_m)$. $T_A : F^n -> F^m$ מוגדרת ע"י $T_A (v) = A v$ לכל $v in F^n$. לכל $j in [n]$, נסמן את העמודה ה - $j$ של $A$ ב - $C_j$. אז:
    $ [T_A]_cal(C) ^cal(B) = mat([T_A (e_1)]_cal(C), ..., [T_A (e_n)]_cal(C)) = $
    $ = mat([A e_1]_cal(C), ..., [A e_n]_cal(C)) = mat([C_1]_cal(C), ..., [c_n]_cal(C)) = mat(C_1, ..., C_n) = A $
]
#proposition[
    יהיו $V,W$ מ"ו נ"ס מעל $F$, $cal(B), cal(C)$ בסיסים של $V, W$ בהתאמה. $T, T' : V -> W$ ה"ל כך ש - $[T]_cal(C) ^cal^(B) = [T']_cal(C) ^cal(B)$. אז $T = T'$. 
]
#proof[
    נסמן $cal(B) = (v_1, ..., v_n)$. מאחר ש - $[T]_cal(C) ^cal(B) = [T']_cal(C) ^cal(B)$.
]
#todo[
    לגמור את ההוכחה הזו.
]
#proposition[
    יהיו $V,W$ מ"ו נ"ס מעל $F$, $cal(B), cal(C)$ בסיסים של $V, W$ בהתאמה, ותהי $A in M_(m times n) (F)$. אז קיימת ה"ל $T: V -> W$ כך ש - $[T]_cal(C) ^cal(B) = A$.
]
#proof[
    לכל $j in [n]$, נסמן את העמודה ה - $j$ של $A$ ב - $C_j in F^m$. אז קיים $w_j in W$ כך ש - $[w_j]_cal(C) = C_j$. נסמן $cal(B) = (v_1, ..., v_n)$. אז לפי @thm-transformations-basis, קיימת ה"ל $T: V -> W$ כך ש - $T(v_j) = w_j$ לכל $j in [n]$. אז:
    $ [T]_cal(C) ^cal(B) = ([T(v_1)]_cal(C), ..., [T(v_n)]_cal(C)) = $
    $ = ([w_1]_cal(C), ..., [w_n]_cal(C)) = (C_1, ..., C_n) = A $
]
#theorem[
    יהיו $V, W$ מ"ו נ"ס מעל $F$, ו - $cal(B), cal(C)$ בסיסים של $V,W$ בהתאמה, $T: V -> W$ ה"ל, $v in V$. אז $[T]_cal(C) ^cb [v]_cb = [T(v)]_cal(C)$.
]
#proof[
    נסמן $cal(B) = (v_1, ..., v_n)$, $[v]_cal(B) = vec(c_1, ..., c_n)$. אז $v = c_1 v_1 + ... + c_n v_n$. אז:
    $ [T(v)] = omega_cal(C) (T(v)) = (omega_cal(C) compose T) (v) = $
    $ (omega_cal(C) compose T) (c_1 v_1 + ... + c_n v_n) = $
    $ = c_1 (omega_cal(C) compose T) (v_1) + ... + c_n (omega_cal(C) compose T)(v_n) = $
    $ = c_1 omega_cal(C) (T(v_1)) + ... + c_n w_cal(C) (T(v_n)) = $
    $ = c_1 [T(v_1)]_cal(C) + ... + c_n [T(v_n)]_cal(C) = $
    $ = mat([T(v_1)]_cal(C),..., [T(v_n)]_cal(C) ) vc = [T]_cal(C) ^cal(B) [v]_cal(B) $
]
#informal[
    נסמן $A = [T]_cal(C) ^cal(B)$. ניתן לייצג את היחס בין כל הטרנספורמציות האלו בעזרת הדיאגרמה הבאה:
    #let hom = edge.with(in-math: true)
        
    #diagram(spacing: 30mm, $
        V edge(T, "->")
        edge("d", omega_cal(B), "->", shift: #3pt)
        edge("d", tau_cal(B), "<-", shift: #(-3pt), label-side: #right)
            & W
            edge("d", omega_cal(C), "->", shift: #(-3pt), label-side: #right)
            edge("d", tau_cal(B), "<-", shift: #3pt) \
            F^n edge(T_A, "->", label-side: #right) & F^m
    $)
]
#todo[
    לגמור את הדיאגרמה והחומר שאחריה.
]

=== דרגה של ה"ל

