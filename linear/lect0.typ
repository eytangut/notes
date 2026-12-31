#import "preamble.typ": *

// =============================================================================
//  [AI] Extra helpers & AI-generated content wrapper
// =============================================================================
#let divider() = line(length: 100%, stroke: 0.5pt + gray)
#let img = math.op("Im")
#let ker = math.op("ker")
#let Id = math.op("Id")
#let rk = math.op("rk")
#let cb = $cal(B)$

#let ai(title: "השלמה (AI)", body) = block(
  width: 100%,
  breakable: true,
  above: 1em,
  below: 1em,
  stroke: 1.2pt + rgb("#6b4c9a"),
  radius: 4pt,
  fill: rgb("#faf8fd"),
  clip: true,
)[
  #block(
    width: 100%,
    sticky: true,
    fill: rgb("#efeaf7"),
    stroke: (bottom: 1pt + rgb("#6b4c9a")),
    inset: (x: 10pt, y: 6pt),
  )[
    #set align(right)
    #text(fill: rgb("#4a2d75"), weight: "bold")[#title]
  ]
  #block(
    width: 100%,
    breakable: true,
    inset: (x: 10pt, y: 8pt),
    body,
  )
]

#show: setup

// BEGIN content
#align(center + horizon)[
  #v(1fr)

  #text(size: 32pt, weight: "bold")[
    אלגברה ליניארית 1
  ]

  #v(2.5em)

  #line(length: 35%, stroke: 1pt + rgb("#4a7bd1"))

  #v(2em)

  #text(size: 14pt)[
    סיכומי הרצאות
  ]

  #v(1fr)

  #text(size: 12pt, fill: rgb("#666666"))[
    איתן גוטרייך
  ]

  #v(0.5em)

  #text(size: 10pt, fill: rgb("#888888"))[
    תשפ"ז
  ]

  #v(2em)
]
#pagebreak()
#outline()
#pagebreak()


= מערכות משוואות ליניאריות <chapter-1>
== פתיחה
מה זה בכלל אלגברה ליניארית?

*הנדסה אנליטית* - תיאור גיאומטריה בעזרת אלגברה ומספרים.

*אלגברה ליניארית* -  _אבסטרקציה_ של הנדסה אנליטית.

הנדסה אנליטית עובדת עם מערכת צירים, וגם בשביל להתחיל לעשות אלגברה ליניארית נצטרך להגדיר מערכת שנעבוד בה. אבל זו מערכת יותר כללית.
== $RR^n$
#definition[#nv][][
  יהי $n in NN$. "#nv" (מבוטא אנ-אי-יה, על משקל "שלישיה", "רביעיה") היא סדרה של $n$ מספרים ממשיים שרשומה בעמודה: $vec(x_1, dots.v, x_n)$, כאשר $x_1, dots.h, x_n in RR$.
]
#definition[$RR^n$][][
  הקבוצה של כל ה-#nvs מסומנת ב - $RR^n$, כלומר:
  $ RR^n = {vec(x_1, dots.v, x_n) | x_1, dots.h, x_n in RR} $
]
== חיבור וכפל בסקלר ב - $RR^n$
#definition[חיבור #nvs][][
  יהיו $vec(x_1, dots.v, x_n), vec(y_1, dots.v, y_n) in RR^n$. נגדיר את הפעולה "+" (חיבור):
  $
    vec(x_1, dov, x_n) + vec(y_1, dov, y_n) = vec(x_1 + y_1, dov, x_n + y_n) in Rn
  $
]
#definition[כפל #nvs בסקלר][][
  יהיו $vec(x_1, dov, x_n) in Rn$, $c in RR$.  נגדיר כפל בסקלר #footnote[מספר ממשי]:
  $ c vec(x_1, dov, x_n) = vec(c x_1, dov, c x_n) in Rn $
]
בשלב הזה, לא נגדיר שום סוג של כפל בין #nvs.

הערה לא פורמלית #footnote[באופן כללי זה מה שהקופסה הזו תייצג מעכשיו.]:
#informal[
  אנחנו יכולים להשתמש ב- #nvs כדי לייצג נקודות במרחב $n$-ממדי. זה נחמד, אבל אנחנו רוצים גם לדבר על צורות יותר מסובכות. אנחנו יכולים לייצג אותם בעזרת משוואות מסוגים שונים, כאשר המשוואה תייצג את הצורה שמורכבת מקבוצת כל ה- #nvs  שמהוות פתרון למשוואה.
]
#definition[משוואה ליניארית ב - $n$ נעלמים #footnote[מכאן ואילך, כל משוואה ליניארית היא ב - $n$ נעלמים, אלא אם כן ייאמר אחרת.]][][
  משוואה ליניארית היא משוואה מהצורה
  $ a_1x_1 + doh + a_n x_n = b $
  כאשר $a_1, ..., a_n, b in RR$, ו - $x_1, doh, x_n$ הם הנעלמים.
]
#definition[פתרונות של משוואה ליניארית][][
  #nv $vec(d_1, dov, d_n) in Rn$
  נקראת פתרון של המשוואה הליניארית $a_1x_1 + doh + a_n x_n = b$ כאשר מתקיים $a_1 d_1 + doh + a_n d_n = b$. *קבוצת הפתרונות* של המשוואה הליניארית היא:
  $ {vec(x_1, dov, x_n) in Rn mid(|) a_1 x_1 + doh + a_n x_n = b } $
]
#definition[הצגה פרמטרית של משוואה ליניארית][][
  הצגה פרמטרית של משוואה ליניארית היא הצגה (שקולה לזאת שאנחנו מכירים) לקבוצת הפתרונות של המשוואה הליניארית, מהצורה:
  $ {u_0 + t_1 u_1 + doh + t_k u_k whe t_1, doh, t_k in RR} $
  כאשר $u_0, u_1, doh, u_k in Rn$.
]
#informal[עכשיו שהגדרנו משוואות, ופתרונות שלהן, באמצעות קבוצה של #nvs, שמייצגות נקודות, נגדיר _מערכת משוואות_, שמייצגת _חיתוך_ בין צורות, בעזרת קבוצה של משוואות.]
#definition[מערכת משוואות ליניאריות][][
  מערכת של $m$ משוואות ליניאריות ב - $n$ נעלמים היא מערכת מהצורה:
  $
    cases(a_(1,1) x_1 + doh + a_(1,n) x_n = b_1, a_(2,1) x_1 + doh + a_(2,n) x_n = b_2, dov, a_(m,1)x_1 + doh + a_(m,n) x_n = b_m)
  $
]
#definition[פתרון של מערכת משוואות ליניאריות][][
  #nv $vec(d_1, dov, d_n) in Rn$
  נקראת פתרון של מערכת משוואות ליניארית כאשר היא מהווה פתרון של *כל אחת* ממשוואות המערכת.
]
עכשיו ננסה למצוא הצגה פרמטרית לפתרון של _מערכת_ משוואות ליניארית. זה יותר מסובך, אז קודם נלמד איך למצוא הצגות פרמטריות של פתרונות של מערכות משוואות ליניאריות במקרים שבהם קל לעשות את זה, ואז נלמד איך אפשר, בכל המקרים האחרים, לשנות את המערכת עד שנגיע למקרה הקל. אבל בגלל שנתעסק הרבה במערכות משוואות, קודם נגדיר דרך פחות מסורבלת לכתוב אותן.
#definition[מטריצה של מערכת משוואות ליניארית][][
  מטריצה של מערכת משוואות ליניארית היא:
  $
    mat(a_(1,1), a_(1,2), doh, a_(1,n); a_(2,1), a_(2,2), doh, a_(2,n); dov; a_(m,1), a_(m,2), doh, a_(m, n))
  $
]
#definition[ מטריצה מורחבת של מערכת משוואות ליניאריות][
  מטריצה *מורחבת* של מערכת משוואות ליניאריות היא:
  $
    mat(a_(1,1), a_(1,2), doh, a_(1,n), b_1; a_(2,1), a_(2,2), doh, a_(2,n), b_2; dov, dov, dov, dov, dov; a_(m,1), a_(m,2), doh, a_(m, n), b_m; augment: #4)
  $
]
מטריצה *מורחבת* של מערכת משוואות ליניאריות מכילה את כל המידע על המערכת, או במילים אחרות היא ייצוג שקול למערכת. עכשיו נראה לאילו פתרונות של מערכות משוואות ליניאריות קל לנו יותר למצוא פתרון, ע"י תנאים על המטריצה של המערכת.
#definition[איבר מוביל][
  האיבר המוביל בשורה של מטריצה הוא המספר השמאלי ביותר (כלומר בעל הערך הנמוך ביותר באינדקס השני שלו) אשר שונה מ - 0.
]
#definition[מטריצה מדורגת מצומצמת][
  מטריצה נקראת מדורגת מצומצמת כאשר היא מקיימת את התנאים הבאים:
  + האיבר המוביל בכל שורה (אם הוא קיים) שווה ל - 1.
  + כל מספר *בעמודה* של איבר מוביל של שורה כלשהי (חוץ ממנו בעצמו) שווה ל - 0.
  + אם בשורה כלשהי יש איבר מוביל, אז בשורה שמעליה גם יש איבר מוביל והוא נמצא בצד שמאל (כלומר בעל ערך נמוך יותר באינדקס השני שלו) מהאיבר המוביל של השורה המקורית.
] <reduced-ranked-matrix-definition>
לפתרונות של מערכות משוואות ליניאריות, שהייצוג שלהם כמטריצה מורחבת הוא מדורג מצומצם, יותר קל לנו למצוא הצגה פרמטרית.
#example[

  $
    mat(0, #hl(1), -2, 0, -1, 3; 0, 0, 0, #hl(1), 2, -1; 0, 0, 0, 0, 0, 0; augment: #5)
  $

]
נשים לב, שאם מטריצה מקיימת את שני התנאים הראשונים של מטריצה מדורגת-מצומצמת אבל לא את השלישי, ניתן ליצור מטריצה אחרת שכן מקיימת אותו על ידי שינוי סדר *בתוך שורות*. אם נעבור למה שהמטריצה מייצגת (כלומר מערכת משוואות ליניאריות), זה מקביל לשינוי סדר איברים *חיבוריים* בתוך הסכום שהם נמצאים בו (וזה תמיד מותר, מקומוטטיביות החיבור). \
אבל, כמובן, לפעמים קבוצת הפתרונות היא קבוצה ריקה. לדוגמא, אם נתונה מערכת משוואות ליניאריות כך שהמטריצה המורחבת שלה היא מדורגת מצומצמת, ובעמודה הימנית (כלומר כשהאינדקס השני הוא $m$) של המטריצה יש איבר מוביל, אז קבוצת הפתרונות של המערכת ריקה.
#definition[איברים חופשיים וקשורים][
  נניח כי נתונה ממ"ל #footnote[מערכת משוואות ליניארית] כך שהמטריצה המורחבת שלה היא מדורגת מצומצמת, ואין איברים מובילים בעמודה הימנית. נעלמים שמתאימים לעמודות המטריצה שמכילות איבר מוביל כלשהו נקראית *קשורים*. שאר הנעלמים נקראים *חופשיים*.
]
#example[נמיר את המטריצה מהדוגמא הקודמת למערכת משוואות:
  $ cases(x_2 - 2x_3 - x_4 = 3, x_4 + 2x_5 = -1, 0 = 0) $
  נשים לב שהנעלם $x_1$ לא מופיע במשוואות אך הוא עדיין נעלם, פשוט אין עליו תנאים. \
  קבוצת הפתרונות של המערכת היא:
  $
    { vec(x_1, x_2, x_3, x_4, x_5) in RR^5 mid(|) cases(x_2 - 2x_3 - x_5 = 3, x_4 + 2x_5 = -1) }
  $
  $
    = { vec(x_1, x_2, x_3, x_4, x_5) in RR^5 mid(|) cases(x_2 = 2x_3 + x_5 + 3, x_4 = -2x_5 - 1) }
  $
  $
    = { vec(x_1, 2x_3 + x_5 + 3, x_3, -2x_5 - 1, x_5) mid(|) x_1, x_3, x_5 in RR }
  $
  בפרמטריזציה נהוג לקרוא למשתנה $t$.
  $
    = { vec(t_1, 2t_2 + t_3 + 3, t_2, -2t_3 - 1, t_3) in RR^5 mid(|) t_1, t_2, t_3 in RR }
  $
  $
    = { vec(0, 3, 0, -1, 0) + t_1 vec(1, 0, 0, 0, 0) + t_2 vec(0, 2, 1, 0, 0) + t_3 vec(0, 1, 0, -2, 1) mid(|) t_1, t_2, t_3 in RR }
  $
]
באופן כללי, מספר הפרמטרים בפרמטריזציה של ממ"ל שווה למספר הנעלמים פחות מספר האיברים המובילים במטריצה (בהנחה שהיא מדורגת מצומצמת, וגם יש פתרון), אשר שווה למספר העמודות ללא איבר מוביל (במטריצה הלא-מורחבת). \
ספציפית, אם בכל עמודה של המטריצה (הלא-מורחבת) יש איבר מוביל, אז לממ"ל יש פתרון יחיד. אחרת לממ"ל יהיו אינסוף פתרונות.
#corollary[][
  אם נתונה ממ"ל כך שהמטריצה המורחבת שלה היא מדורגת מצומצמת, ובנוסף מספר המשוואות של המערכת קטן ממספר הנעלמים, אז קבוצת הפתרונות של הממ"ל היא ריקה או אינסופית.
] <corollary-infinite-or-empty-solutions>
#proof[
  אם יש איבר מוביל בעמודה הימנית של המטריצה, אז לממ"ל אין פתרונות. אחרת, מספר האיברים המוכלים במטריצה קטן או שווה למספר השורות, אשר קטן ממש ממספר הנעלמים. לכן יש עמודה במטריצה הלא-מורחבת של המערכת ללא איבר מוביל, ומכאן לממ"ל יש אינסוף פתרונות.
]
== פעולות שורה אלמנטריות
#notation[][
  תהי $M$ מטריצה בעלת $m$ שורות. לכל $i in [m]$ נסמן ב - $R_i$ את השורה ה - $i$.
]
#definition[פעולות שורה אלמנטריות (פש"א)][פעולות שואה אלמנטריות הן הפעולות הבאות:
  + כפל של השורה $R_i$ בסקלר $c in RR$. נסמן: $R_i -> c R_i$.
  + הוספת כפולה של שורה $R_i$ לשורה $R_j$, $i != j$. נסמן: $R_j -> R_j + c R_i$ ($c in RR$).
  + החלפת השורה $R_i$ עם השורה $R_j$ ($i != j$). נסמן: $R_i <-> R_j$.
]
#property[][
  לכל פש"א קיימת פש"א הופכית.
  #proof[
    תהי $epsilon$ פש"א.
    + אם $epsilon = quote R_i -> c R_i quote$, $c != 0$, אז הפש"א ההופכית היא $epsilon^(-1) = quote R_i -> 1/c R_i quote$ (מותר לעשות את זה כי $c != 0$).
    + אם $epsilon = quote R_j -> R_j + c R_i quote$, אז הפש"א ההופכית היא $epsilon^(-1) = quote R_j -> R_j - c R_i quote$.
    + אם $epsilon = quote R_i <-> R_j quote$, אז הפש"א ההופכית היא $epsilon^(-1) = epsilon = quote R_i <-> R_j quote$.
  ]
] <elementary-row-operation-inverse-property>

#definition[מטריצות שקולות שורה][
  תהיינה $A,B$ מטריצות בעלות $m$ שורות ו - $n$ עמודות. אומרים כי $B$ שקולת שורה ל - $A$ כאשר ניתן לקבל את $B$ מ - $A$ ע"י ביצוע סדרה של פש"א.
]
#property[
  שקילות שורה הוא יחס שקילות.
  #proof[
    + *רפלקסיביות:* $A$ שקולת שורה ל - $A$. נבצע את הפעולה $R_i -> 1 dot R_i$.
    + *סימטריות:* אם $B$ שקולת שורה ל - $A$, אז $A$ שקולת שורה ל - $B$. ע"פ @elementary-row-operation-inverse-property.
    + *טרנזיטיביות:* אם $C$ שקולת שורה ל - $B$, וגם $B$ שקולת שורה ל - $A$, אז $C$ שקולת שורה ל - $A$. נבצע קודם את סדרת הפעולות שמובילה מ - $A$ ל - $B$ (קיימת כי הן שקולות שורה), ואז מ - $B$ ל - $C$ (קיימות כי גם הן שקולות שורה), והגענו מ - $A$ ל - $C$.
  ]
]
#proposition[
  נתונות שתי ממ"ל בעלות $m$ משוואות ו - $n$ נעלמים. אם המטריצות המורחבות שלהן שקולות שורה, אז קבוצות הפתרונות שלהן זהות.
  #proof[
    נסמן את המטריצות המורחבות של הממ"ל הנתונות ב - $A, B$. מספיק להוכיח את הטענה במקרה שבו $B$ מתקבלת מ - $A$ ע"י ביצוע של פש"א אחת (כי אם יש כמה, מטרנזיטיביות, אפשר להפעיל את ההוכחה הזו על כל מטריצה אחרי כל צעד, והקבוצות של כולן זהות, אז גם הקבוצה של המטריצה הסופית זהה). נסמן את הפש"א הזו ב - $epsilon$.

    אם $epsilon = quote R_i <-> R_j quote$, ברור שהטענה נכונה (אין משמעות לשינוי סדר המשוואות).

    אם $epsilon = quote R_i -> c R_i quote$, נסמן $R_i = a_1, a_2, doh, a_n, b$. נראה כי קבוצת הפתרונות של הממ"ל עם מטריצה מורחבת $A$ מוכלת בקבוצת הפתרונות של הממ"ל עם מטריצה מורחבת $B$.

    יהי $vec(d_1, dov, d_n) in Rn$ פתרון של ממ"ל הראשונה. מאחר שכל המשוואות של ממ"ל השנייה זהות למשוואות של ממ"ל הראשונה חוץ מהמשוואה ה - $i$, $vec(d_1, dov, d_n)$ מהווה לכל הפחות פתרון של המשוואות _האלו_. המשוואה ה - $i$ של המערכת הראשונה היא: $a_1 x_1 + a_2 x_2 + doh + a_n x_n = b$. מאחר ש - $vec(d_1, dov, d_n)$ הוא פתרון של משוואה זו, מתקיים: $a_1 d_1 + doh + a_n d_n = b$. מכאן נובע כי $(c a_1) d_1 + doh + (c a_n) d_n = c b$, כלומר $vec(d_1, dov, d_n)$ הוא פתרון של המשוואה $(c a_1)x_1 + doh + (c a_n) x_n = c b$, שזו בדיוק המשוואה ה - $i$ בממ"ל השנייה. לפיכך $vec(d_1, dov, d_n)$ הוא פתרון של ממ"ל השנייה.

    מאחר שניתן לקבל את $A$ מ - $B$ ע"י ביצוע פעולה $epsilon = quote R_i -> 1/c R_i quote$, אז אותו הנימוק מוכיח כי קבוצת הפתרונות של ממ"ל השנייה מוכלת בקבוצת הפתרונות של ממ"ל השנייה, ולפיכך שתי קבוצות הפתרונות זהות.

    #exercise[
      הוכיחו את הטענה גם עבור הסוג הנותר של פש"א.
    ]
  ]
] <proposition-same-solutions-equivalent-matrices>

#proposition[][כל מטריצה היא שקולת שורה למטריצה מדורגת מצומצמת כלשהי.
    #proof[
        תהי $A$ מטריצה כלשהי. נשתמש באלגוריתם הבא:
        
        אם קיים איבר מוביל $a$ בשורה $R_1$, נבצע את הפעולה $R_1 -> 1/a R_1$. עכשיו מתקיים תנאי מספר 1 מ - @reduced-ranked-matrix-definition לגבי שורה 1. אם מתחת (או מעל, בהמשך) לאיבר $a$, בשורה $R_j$, מופיע איבר שונה מ - $0$, נסמן אותו ב - $b$, ונבצע את הפעולה $R_j -> R_j - b R_1$. עכשיו מתקיים תנאי מספר 2 מ - @reduced-ranked-matrix-definition על שורה 1. אחר כך נעשה את שתי הפעולות האלו על כל שורה עד $n$, לא רק על שורה 1, וכך נגיע למצב שתנאים 1,2 מ - @reduced-ranked-matrix-definition מתקיימים על כל המטריצה. נשאר לנו התנאי האחרון מ - @reduced-ranked-matrix-definition. כל פעם שהוא לא מתקיים עבור שורה $i$, נבצע את הפש"א $R_(i-1) <-> R_i$. אחרי מספר פעולות שורה כאלה, המטריצה תתמיין מחדש #footnote[בעצם, פשוט עשינו כאן bubble sort, רק לפי התאמה לתנאי, לא לפי סדר.] כך שהתנאי יתקיים.
        
    ]
    
        #informal[
            גם טענה יותר חזקה היא נכונה: כל מטריצה היא שקולת שורה למטריצה מדורגת מצומצמת *יחידה*, אבל לא נוכיח את הטענה הזו (כי ההוכחה מסורבלת) ולא נשתמש בה.
        ]
]
#example[
    $ mat(0, hl(2), 4, -2; 3, 2, -2, -5; 1, -1, -4, 1) ero(R_1 -> 1/2 R_1) mat(0, hl(1), 2, -1; 3, 2, -2, -5; 1, -1, -4, 1) ero(R_2 -> R_2 -2 R_1) $
    $ mat(0,1,2,-1;3,0,-6,-3;1,-1,-4,1) ero(R_3 -> R_3 + R_1) mat(0,1,2,-1; hl(3),0,-6,-3; 1, 0, -2, 0) ero(R_2 -> 1/3 R_2) $
    $ mat(0,1,2,-1; hl(1),0,-2,-1; 1,0,-2,0;) ero(R_3 -> R_3 - R_2) mat(0, 1, 2, -1; 1, 0 ,-2 ,-1; 0, 0, 0, hl(1)) ero(R_1 -> R_1 + R_3) $
    $ mat(0,1,2,0; 1,0,-2,-1; 0,0,0,1) ero(R_2 -> R_2 + R_3) mat(0,hl(1),2,0; hl(1),0,-2,0; 0,0,0,hl(1)) $
    $ ero(R_1 <-> R_2) #text(dir:ltr)[ #pavemat(
        fills: (
            "[0-0]": yellow.transparentize(50%),
            "[1-1]": yellow.transparentize(50%),
            "[2-3]": yellow.transparentize(50%)
        ),
        pave: (
            (path: "DSDDSD", from: (1,0), stroke: (paint: red, thickness: 1pt))
        )
    )[$mat(1,0,-2,0;0,1,-2,0;0,0,0,1)$] ] $
    
]
#definition[משוואה ליניארית הומוגנית][
    משוואה לינייארית $a_1 x_1 + doh + a_n x_n = b$ נקראת *הומוגנית* כאשר $b=0$.
]
#definition[ממ"ל הומוגנית][
    ממ"ל תיקרא *הומוגנית* כאשר כל אחת מהמשוואות שלה היא הומוגנית, כלומר העמודה הימנית ביותר במטריצה המורחבת של הממ"ל היא $vec(0,dov,0)$.
]
#property[
    ממ"ל ב - $n$ נעלמים היא הומוגנית אמ"מ ה - #nv $vec(0,dov,0) in Rn$ היא פתרון שלה.
]
#fact[
    תהיינה $A,B$ מטריצות שקולות שורה. אם העמודה ה - $j$ של $A$ היא $vec(0,dov, 0)$, אז גם העמודה ה - $j$ של $B$ היא $vec(0,dov,0)$.
]
#corollary[
    נתונה ממ"ל הומוגנית בעלת $m$ משוואות ב - $n$ נעלמים. אם $m<n$, אז למערכת יש אינסוף פתרונות, ובפרט יש לה פתרון שונה מ - $vec(0, dov, 0)$, כלומר פתרון לא טריוויאלי.
]
#proof[
    נסמן ב - $A$ את המטריצה המורחבת של הממ"ל, ונסמן ב - $B$ את המטריצה המדורגת מצומצמת ששקולת שורה ל - $A$. מאחר שהממ"ל היא הומוגנית, העמודה הימנית של $A$ היא $vec(0, dov ,0)$, ולכן גם העמודה הימנית של $B$ היא $vec(0, dov, 0)$. נתבונן בממ"ל עם מטריצה מורחבת $B$. אז לפי @corollary-infinite-or-empty-solutions, לממ"ל זו יש אינסוף פתרונות (כי יש לה לפחות פתרון אחד, שהוא $vec(0, dov, 0)$, ולפי הטענה אנחנו יודעים שיש 0 או אינסוף). אז לפי @proposition-same-solutions-equivalent-matrices, גם לממ"ל הנתונה יש אינסוף פתרונות.
]



== כפל מטריצות ב #nvs
#definition[
    נסמן את קבוצת המטריצות בעלות $m$ שורות ו - $n$ עמודות (על המספרים הממשיים) ב - $M_(m times n) (RR)$.
]
#definition[
        יהיו $C_1, ... C_n in RR^m$, ו - $d_1, ... d_n in RR$. *צירוף ליניארי* של $C_1, ..., C_n$ עם המקדמים $d_1, ..., d_n$ מוגדר להיות:
        $ sum_(i=1)^n d_i C_i = d_1 C_1 + ... + d_n C_n in RR^m $
]
#definition[
    תהי $ammnr$, ותהי $d in Rn$. לכל $i in [n]$, נסמן את העמודה ה - $i$ של המטריצה כ - $C_i$. בנוסף, נסמן $d = vec(d_1, dov, d_n)$. נגדיר את המכפלה:
    $ A d= d_1 C_1 + ... + d_n C_n in RR^m $
]
#example[
    $ A = mat(1,2,3;4,5,6) quad quad d = vec(7, 8, 9) $
    $ A d = 7 vec(1,4) + 8 vec(2,5) + 9 vec(3, 6) $
    $ = vec(7, 28) + vec(16, 40) + vec(27, 54) $
    $ = vec(50, 122) in RR^2 $
]
#corollary[
    יהיו $d = vec(d_1, dov, d_n)$, $A = mat(a_(1,1), ..., a_(1,n); dov, , dov; a_(m,1), ..., a_(m,n))$. אז הקואורדינטה ה - $i$ של $A d$ היא 
    $ d_1 a_(i,1) + ... + d_n a_(i, n) $
]
#corollary[
    נתונה ממ"ל:
    $ cases(
        a_(1,1) x_1 + ... + a_(1,n) x_n = b_1,
        space space space space space space space space space space space space space dov,
        a_(m, 1) x_1 + ... + a_(m,n) x_n = b_m
    ) $
    ותהי $d = vec(d_1, dov, d_m) in Rn$. אז $d$ מהווה פתרון של המערכת אמ"ם
    $ cases(
        a_(1,1) d_1 + ... + a_(1,n) d_n = b_1,
        dov,
        a_(m,1) d_1 + ... + a_(m,n) d_n = b_m
    ) $
    כלומר:
    $ vec(
        a_(1,1) d_1 + ... + a_(1,n) d_n,
        dov,
        a_(m,1) d_1 + ... + a_(m,n) d_n
    ) = vec(b_1, dov, b_n) $
    $ A d = vec(b_1, dov, b_n) = b $
    כאשר $A$ המטריצה הלא-מורחבת של הממ"ל, ו - $b$ היא העמודה הימנית במטריצה המורחבת של הממ"ל. לכן, ניתן לכתוב את הממ"ל בצורה הבאה:
    $ A x = b $
    כאשר $x = vec(x_1, dov, x_n)$. 
]
#property[][
  תהי $A in M_(m times n) (RR)$, $d = vec(0, dov, 0) in Rn$. אז $A d = vec(0, dov, 0) in RR^m$.
]
#proof[
  $A d = 0 dot C_1 + doh + 0 dot C_n = vec(0, dov, 0) + doh + vec(0, dov, 0) = vec(0, dov, 0)$
]
#property[][
  תהי $A in M_(m times n) (RR)$, $d, h in Rn$. אז $A(d + h) = A d + A h$.
]
#proof[
  נסמן $h = vec(h_1, dov, h_n)$, $d = vec(d_1, dov, d_n)$. אז $d+h = vec(d_1 + h_1, dov, d_n + h_n)$. מכאן:
  $ A(d+h) = (d_1 + h_1) C_1 + doh + (d_n + h_n) C_n = $
  $ d_1 C_1 + h_1 C_1 + doh + d_n C_n + h_n C_n = $
  $ = (d_1 C_1 + doh + d_n C_n) + (h_1 C_1 + doh + h_n C_n) = A d +A h $
]
#property[][
  תהי $ammnr$, $d in Rn$, $k in RR$. אז $A(k d) = k(A d)$.
]
#proof[
  נסמן $d = vec(d_1, dov, d_n)$. אז  $k d = vec(k d_1, dov, k d_n)$. מכאן:
  $ A(k d) = k d_1 C_1 + doh + k d_n C_n = k( d_1 C_1+ doh + d_n C_n) = k A d $
]
#corollary[][
  תהי $ammnr$. נתבונן בממ"ל *הומוגנית* $A x = vec(0, dov, 0)$. אז:
  + אם $d, h in Rn$ הם פתרונות של הממ"ל, אז גם $d+h$ הוא פתרון של אותה הממ"ל.
  + אם $d in Rn$ פתרון של המערכת, ו - $k in RR$, אז גם $k d$ הוא פתרון של המערכת.
]
#proof[
  $ A(d+h) = A d + A h = vec(0, dov, 0) + vec(0, dov, 0) = vz $
]
#proof[
  $ A (k d) = k (A d) = k vz = vz $
]
#corollary[
  תהי $ammnr$ כך שהשורה ה - $i$ של $A$ היא  $(0, doh, 0)$.  יהי $d in Rn$. אז הקואורדינטה ה - $i$ של $A d$ היא 0.
]

אנחנו כבר מכירים את #nvof האפסים (כלומר #vz ). נראה כמה #nvs דומות, גם חשובות, אבל לא *לגמרי* מאופסות.
#definition[$e_i$][
  יהיו $n in NN$, $i in [n]$. נסמן $e_i = vec(0, dov, 0, 1, 0, dov, 0) in Rn$, כאשר האיבר שאינו 0 הוא במקום ה - $i$.
]
#example[
  אם $n=3$, אז $e_1 = vec(1, 0, 0)$, $e_2 = vec(0, 1, 0)$, $e_z = vec(0, 0, 1)$.
]

#informal[
  אם נמשיך את האנלוגיה שלנו בין #nvs לנקודות:
  #cetz.canvas({
    import cetz.draw: *

    // Axes
    line((-0.3, 0), (2, 0), mark: (end: ">"))
    line((0, -0.3), (0, 2), mark: (end: ">"))

    // Points
    circle((1, 0), radius: 0.07, fill: blue, stroke: none)
    circle((0, 1), radius: 0.07, fill: blue, stroke: none)

    // Labels
    content((1, 0), $e_1$, anchor: "north", padding: 0.12)
    content((0, 1), $e_2$, anchor: "east", padding: 0.12)

    // Title
    content((0.85, 2), $n=2$, anchor: "south")
  })
]
#property[
  תהי $ammnr$. אז $A e_i = C_i$.
]
#proof[
  $A e_i = A vec(0, dov, 0, 1, 0, dov, 0) = 0 dot C_1 + doh + 0 dot C_(i-1) + 1 dot C_i + 0 dot C_(i + 1) + doh + 0 dot C_n = 1 dot C_i = C_i$
]
#definition[מטריצה ריבועית][
  מטריצה $ammnr$ נקראת "מטריצה ריבועית", אם $m=n$, כלומר כמות השורות שלה שווה לכמות העמודות שלה.
]
#definition[מטריצת היחידה][
  יהי $n in NN$. מטריצת היחידה בגודל $n$ היא $I_n in M_(n times m) (RR)$, כאשר העמודה ה - $i$ של $I_n$ היא $e_i$. כלומר.:
  $
    I_n = mat(1, 0, 0, doh, 0; 0, 1, 0, , 0; 0, 0, 1, , 0; dov, dov, dov, , ; 0, 0, 0, doh, 1)
  $
]
#property[][
  $I_n$ היא מדורגת מצומצמת.
]
#property[][
  תהי $d in Rn$. אז $I_n d = d$.
]
#proof[
  נסמן $d = vec(d_1, dov, d_n)$. אז:
  $
    I_n d = d_1 e_1 + d_2 e_2 + doh + d_n e_n = d_1 vec(1, 0, dov, 0) + d_2 vec(0, 1, dov, 0) + doh + d_n vec(0, 0, dov, 1) =
  $
  $
    = vec(d_1, 0, dov, 0) + vec(0, d_2, dov, 0) + doh + vec(0, 0, dov, d_n) = vec(d_1, d_2, dov, d_n) = d
  $
]

= דברים יותר אבסטרקטיים
== שדות
אנחנו לדבר על מספרים בתור מספרים ממשיים, טבעיים, מרוכבים, $p$-אדים, וכו', אבל אנחנו בעצם משתמשים במופעים שונים של אותו הדבר. אז אפשר לעשות אבסטרקציה לקונספט של *מערכת* מספרית. קוראים לזה שדה, ואנחנו נגדיר את המערכת הכללית הזאת עם 9 אקסיומות, שתקפות לכל מערכת מספרית, גם כאלו שאנחנו מכירים וגם כאלו שלא.
#definition[שדה][
  קבוצה $F$, ושתי פעולות בינאריות על הקבוצה (נקרא להן חיבור וכפל, ונסמן אותן בעזרת $+$, $dot$), ייקראו *שדה*, כאשר מתקיימות האקסיומות הבאות:
  #braced("אקסיומות \n חיבוריות", [
    #axiom[קומוטטיביות][$ forall a, b in F: a+ b = b + a $] <A1>
    #axiom[אסוציאטיביות][$ forall a,b,c in F: a + (b + c) = (a+b)+c $] <A2>
    #axiom[קיום זהות][$ exists 0_F in F forall a in F: a+ 0_F = a $] <A3>
    #axiom[קיום הופכי][$ forall a in F exists -a in F: a + (-a) = 0_F $] <A4>
  ])
  #braced("אקסיומות \n כפליות", [
    #axiom[קומוטטיביות][$ forall a,b in F: a dot b = b dot a $] <M1>
    #axiom[אסוציאטיביות][$
      forall a,b,c in F: a dot (b dot c) = (a dot b) dot c
    $] <M2>
    #axiom[קיום זהות][$ exists 1_F in F forall a in F: a dot 1_F = a $] <M3>
    #axiom[קיום הופכי][$
      forall a != 0_F in F exists a^(-1) in F: a dot a^(-1) = 1_F
    $] <M4>
  ])
  #braced("אקסיומה \n דיסטריביוטיבית", [
    #axiom[דיסטריביוטיביות][$
      forall a,b,c in F: a dot(b + c) = a dot b + a dot c
    $] <D1>
  ])

]
#example[
  דוגמאות לקבוצות שהן שדות (עם חיבור וכפל כמו שאנחנו מכירים אותם):
  + $RR$
  + $CC$
  + ${0,1} = F_2$ (חיבור וכפל מודולו 2)
  + $QQ$
]
#informal[ בכל מקום בפרק הזה, אלא אם כן יהיה ברור מההקשר אחרת, כשאני כותב מספר כמו
  $0$,
  או
  $1$,
  הכוונה היא ל - $0_bold(F)$, או $1_bold(F)$, וכו'.]
== תכונות של שדות
יהי $F$ שדה. מתקיימות התכונות הבאות:
#property[][
  אם $z in F$ כך ש - $a + z = a$ לכל $a in F$, אז $z = 0_F$.
  #proof[
    $
      z limits(=)_(#text(size: 0.7em)[@A3]) z+0 limits(=)_(#text(size: 0.7em)[@A1]) 0 + z limits(=)_(#text(size: 0.7em)[נתון]) 0
    $
  ]
] <fields-property-1>
#property[][
  אם $a,b in F$ כך ש - $a + b = 0$, אז $b = -a$.
  #proof[
    $
      b bcs(#[@A3]) b + 0 bcs(#[@A1]) 0 + b bcs(#[@A4]) (a + (- a)) + b bcs(#[@A1]) ((-a) + a) + b bcs(#[@A2]) - a + (a + b) \ bcs("נתון") (-a) + 0 bcs(#[@A3]) -a
    $
  ]
] <fields-property-2>
#property[][
  אם $a in F$ כך ש - $a + a = a$, אז $a = 0$.
  #proof[
    $
      a bcs(#[@A3]) a + 0 bcs(#[@A4]) a + (a + (-a)) bcs(#[@A2]) (a + a) + (- a) bcs("נתון") a + (-a) bcs(#[@A4]) 0
    $
  ]
  אם $a in F$ כך ש - $a + a = 0$, אז $a$ לא בהכרח שווה ל - 0. לדוגמא: $a = 1, F = ZZ_2$.
] <fields-property-3>
#property[][
  $a dot 0 = 0$,
  לכל $a in F$.
  #proof[
    $ a dot 0 + a dot 0 bcs(#[@D1]) a (0 + 0) bcs(#[@A3]) a dot 0 $
    אז לפי @fields-property-3 מתקיים $a dot 0 = 0$.
  ]
] <fields-property-4>
#property[][
  $a dot (-1) = -a$
  לכל $a in F$.
  #proof[
    $
      a + a dot(-1) bcs(#[@M3]) a dot 1 + a dot (-1) bcs(#[@D1]) a dot (1 + (-1)) bcs(#[@A4]) a dot 0 bcs(#[@fields-property-4]) 0
    $
    אז לפי @fields-property-2 מתקיים $a dot (-1) = -a$.
  ]
] <fields-property-5>
#property[][
  אם $e in F$ כך ש - $a dot e = a$ לכל $a in F$, אז $e = 1$.
  #proof[
    דומה להוכחה של @fields-property-1.
  ]
] <fields-property-6>
#property[][
  אם $a,b in F$ כך ש - $a dot b = 1$, אז $b = a^(-1)$.
  #proof[
    דומה להוכחה של @fields-property-2.
  ]
] <fields-property-7>
#property[][
  אם $a,b in F$ כך ש - $a dot b = 0$, אז $a = 0$ או $b = 0$.
  #proof[
    אם $b=0$ סיימנו. אחרת (@M4) קיים $b^(-1) in F$ כך ש - $b dot b^(-1)$. אז:
    $
      a bcs(#[@M3]) a dot 1 bcs(#[@M4]) a (b dot b^(-1)) bcs(#[@M2]) (a dot b) b^(-1) bcs("נתון") 0 dot b^(-1) bcs(#[@M1]) b^(-1) dot 0 bcs(#[@fields-property-4]) 0
    $
  ]
] <fields-property-8>
#informal[
  כל מה שלמדנו בפרק הראשון של הקורס (@chapter-1) יהיה תקף כאשר מחליפים את $RR$ בשדה כלשהו, חוץ מדבר אחד: בטענות בהן מדובר ב - "אינסוף פתרונות", צריך להחליף את הטענה הזו בטענה (החלשה יותר) לגבי "יותר מפתרון אחד".
]
== מרחבים ווקטוריים
#definition[מרחב וקטורי (מ"ו)][קבוצה $V$ נקראת מרחב וקטורי מעל $F$ כאשר
  ב - $V$ מוגדר חיבור ($+$) אשר לכל $u,v in V$ מתאים  $u+v in V$, וכפל בסקלר מ - $F$, אשר לכל $v in V$ ולכל $c in F$ מתאים $c v in V$ אשר מקיימים את האקסיומות הבאות:
  #axiom[
    $u + v = v + u$ לכל $u,v in V$.
  ] <vector-space-axiom-1>
  #axiom[
    $(u + v) + w = u + (v + w)$ לכל $u,v,w in V$.
  ] <vector-space-axiom-2>
  #axiom[
    קיים $0_V in V$ כך ש - $u + 0_V = u$ לכל $u in V$.
  ] <vector-space-axiom-3>
  #axiom[
    לכל $u in V$ קיים $-u in V$ כך ש - $u + (-u) = 0_V$.
  ] <vector-space-axiom-4>
  #axiom[
    $c (d u) = (c d) u$,
    לכל $u in V$, $c, d in F$.
  ] <vector-space-axiom-5>
  #axiom[
    $1_F u = u$, לכל $u in V$.
  ] <vector-space-axiom-6>
  #axiom[
    $c (u + v) = c u + c v$, לכל $u, v in V$, $c in F$.
  ] <vector-space-axiom-7>
  #axiom[
    $(c + d) u = c u+ d u$, לכל $u in V$, $c,d in F$.
  ] <vector-space-axiom-8>
]
#notation[
  לאיברים במרחב וקטורי, נקרא *וקטור*. לאיברים בשדה, נקרא *סקלר*.
]
#example(title: text[דוגמה: #nvs מעל $F$])[
  $ V = FF^n = {vec(x_1, dov, x_n) mid(|) x_1, doh, x_n in FF} $
  עם חיבור וכפל בסקלר "רגילים" (כמו שאנחנו מכירים אותם).
  #proof[
    נראה כי @vector-space-axiom-1 מתקיימת:

    יהיו $u, v in FF^n$. נסמן $v = vec(y_1, dov, y_n)$, $u = vec(y_1, dov, y_n)$.
    $
      u + v = vec(x_1, dov, x_n) + (y_1, dov, y_n) = vec(x_1 +y_1, dov, x_n + y_n) = vec(y_1 + x_1, dov, y_n + x_n) = vec(y_1, dov, y_n) + vec(x_1, dov, x_n) \ = v+u
    $
    בדומה ניתן להוכיח את שאר האקסיומות (הוכחות קלות ומשעממות).

  ]
]
#example(title: text[דוגמה: מטריצות מעל $F$])[
  יהיו $m, n in NN$.
  $
    M_(m times n) (F) = {mat(a_(1,1), doh, a_(1,n); dov, , dov; a_(m,1), doh, a_(m,n)) mid(|) forall j in [n], i in [n]: a_(i,j) in F}
  $
  נגדיר חיבור וכפל בסקלר ב - $M_(m times n)(F)$:
  $
    mat(a_(1,1), doh, a_(1,n); dov, , dov; a_(m,1), doh, a_(m,n)) + mat(b_(1,1), doh, b_(1,n); dov, , dov; b_(m,1), doh, b_(m,n)) = mat(a_(1,1) + b_(1,1), doh, a_(1,n) + b_(1,n); dov, , dov; a_(m,1) + b_(m,1), doh, a_(m,n) + b_(m,n))
  $
  $
    c mat(a_(1,1), doh, a_(1,n); dov, , dov; a_(m,1), doh, a_(m,n)) = mat(c a_(1,1), doh, c a_(1,n); dov, , dov; c a_(m,1), doh, c a_(m,n))
  $
  #proof[
    ניתן להראות שכל האקסיומות מתקיימות, אבל זה ממש קל וממש משעמם, אז לא נעשה את זה. אז זו הוכחה על ידי "קל לראות ש -".
  ]
]
#example(title: text[דוגמה: פולינומים מעל $F$])[
  $
    V = F[x] = {a_n x^n + doh + a_1 x + a_0 so n in NN_+ and a_n, doh, a_0 in F and a_n != 0 } union {0}
  $
  נגדיר חיבור ב - $F[x]$ באופן הבא:

  אם $g = b_m x^m + doh + b_0$, $f = a_n x^n + doh + a_0$, נסמן:
  $ k = max({t in NN_+ so t <= max(n, k) and (a_k + b_k != 0)}) $ ונגדיר:
  $ f+ g = (a_k + b_k)x^k + doh + (a_1, b_1)x + a_0 + b_0 $
  כאשר $a_i = 0$ עבור $i>n$, $b_j = 0$ עבור $j > m$.

  נגדיר כפל בסקלר ב - $F[x]$ באופן הבא:

  אם $f = a_n x^n + doh + a_0$, $c in F$, אז $c f = c a_n x^n + doh + c a_0$.
  #proof[
    ניתן להראות שכל האקסיומות מתקיימות, אבל זה ממש קל וממש משעמם, אז לא נעשה את זה. אז זו הוכחה על ידי "קל לראות ש -".
  ]
]
#example[
  $ V = F^NN = {(a_1, a_2, doh) so forall i in NN: a_i in F} $
  נגדיר חיבור וכפל בסקלר ב - $F^NN$ באופן הבא:
  $ (a_1, a_2, doh) + (b_1, b_2, doh) = (a_1 + b_1, a_2 + b_2, doh) $
  $ c (a_1, a_2, doh) = (c a_1, c a_2, doh) $
  #proof[
    ניתן להראות שכל האקסיומות מתקיימות, אבל זה ממש קל וממש משעמם, אז לא נעשה את זה. אז זו הוכחה על ידי "קל לראות ש -".
  ]
]
#example[
  $ V = {0_V} $
  הגדרת הפעולות טריוויאלית (כי אנחנו יודעים מראש מה התוצאה לכל פעולה שהיא).
  #proof[
    ניתן להראות שכל האקסיומות מתקיימות, אבל זה ממש קל וממש משעמם, אז לא נעשה את זה. אז זו הוכחה על ידי "קל לראות ש -".
  ]
]
== תכונות של מרחבים וקטוריים
יהי $V$ מ"ו מעל שדה $F$.
#property[
  אם $w in V$ כך ש - $u+w = u$ לכל $u in V$, אז $w = 0_V$.
]
#property[
  אם $u,v in V$ כך ש - $u + v = 0_V$, אז $v = -u$.
]
#property[
  $c 0_V = 0_V$
  לכל $c in F$.
]
#property[
  $0 u = 0_V$
  לכל $u in V$.
]
#property[
  $(-1) u = -u$
  לכל $u in V$.
]
#property[
  אם $c u = 0_V$, אז $c = 0$ או $u = 0_V$.
]
== תת-מרחבים
#definition[תת-מרחב וקטורי
  #footnote[
    בקיצור, פשוט תת-מרחב.
  ]
][
  יהי $V$ מ"ו מעל שדה $F$. תת-קבוצה $U$ של $V$ נקראת תת-מרחב
  אם מתקיימות התכונות הבאות #footnote[כלומר, כאשר מתקיים *באמצעות החיבור והמכפלה בסקלר שהוגדרו על $V$*, לא עבור פעולה חדשה כלשהי.]:
  #property[][
    $0_V in u$
  ] <subspace-property-1>
  #property[סגירות ביחס לחיבור][
    לכל $u,v in U$ מתקיים $u+v in U$.
  ] <subspace-property-2>
  #property[סגירות ביחס למכפלה בסקלר][
    לכל $c in F$, $u in U$, מתקיים $c u in U$.
  ] <subspace-property-3>
]
#property[
  אם $U$ הוא תת-מרחב של מ"ו $V$, אז $U$ בעצמו מ"ו מעל אותו השדה.
  #proof[
    בזכות @subspace-property-2, @subspace-property-3, האקסיומות @vector-space-axiom-1, @vector-space-axiom-2 @vector-space-axiom-5, @vector-space-axiom-6, @vector-space-axiom-7, @vector-space-axiom-8 מתקיימות באופi טריוויאלי. בזכות @subspace-property-1 גם אקסיומה @vector-space-axiom-3 מתקיימת. נשארה רק @vector-space-axiom-4.

    יהי $u in U$. אז בזכות @subspace-property-3 מתקיים $-u = (-1) u in U$. לכן אקסיומה @vector-space-axiom-4 מתקיימת.
  ]
]
#example(title: "דוגמה: תת-מרחבים טריוויאליים.")[
  יהי $V$ מ"ו כלשהו. אז $V$ הוא תת-מרחב של $V$, וגם ${0_V}$ הוא תת-מרחב של $V$.
]
#informal[
  בדוגמה הבאה, נוכל לחשוב על מערכת צירים דו-ממדית בתור המרחב הווקטורי, ועל ציר ה-$x$ בתור תת-מרחב (וזה לא קשור לדוגמה, אבל האמת שגם רק ראשית הצירים לבד היא תת-מרחב. כלומר כל כמות מימדים שמוכלת במרחב המקורי היא תת-מרחב).
  #let canvas = cetz.canvas
#let draw = cetz.draw

  #canvas(length: 1cm, {
    import draw: *

    // Colors
    let accent = rgb("#4a7bd1")
    let bg = rgb("#eef3fc")

    // Coordinate range
    let x-min = -4.5
    let x-max = 4.5
    let y-min = -2.8
    let y-max = 2.8

    // Very light background for the whole coordinate system
    rect(
      (x-min, y-min),
      (x-max, y-max),
      fill: bg,
      stroke: none,
      radius: 0.12,
    )

    // y-axis
    line(
      (0, y-min),
      (0, y-max),
      stroke: (paint: black, thickness: 1.1pt),
      mark: (
        end: (
          symbol: "stealth",
          fill: black,
        ),
      ),
    )

    // x-axis — prominently highlighted
    line(
      (x-min, 0),
      (x-max, 0),
      stroke: (
        paint: accent,
        thickness: 2.8pt,
      ),
      mark: (
        end: (
          symbol: "stealth",
          fill: accent,
        ),
      ),
    )

    // Origin halo
    circle(
      (0, 0),
      radius: 0.18,
      fill: bg,
      stroke: (paint: accent, thickness: 1.5pt),
    )

    // Origin point
    circle(
      (0, 0),
      radius: 0.055,
      fill: accent,
      stroke: none,
    )

    // x label
    content(
      (x-max - 0.15, 0),
      $x$,
      anchor: "north",
      fill: accent,
    )

    // y label
    content(
      (0, y-max + 0.05),
      $y$,
      anchor: "south",
    )

    // Origin label
    content(
      (0.25, -0.28),
      $0_V$,
      anchor: "north-west",
      fill: accent,
    )
  })
]
#example[
  ניקח את $V = F^2$, $U = {vec(x_1, x_2) in F^2 so x_2 = 0}$.
  #proof[
    נוכיח שכל אחת משלושת התכונות מתקיימות.
    + @subspace-property-1: $0_(F^2) = vec(0, 0) in U$.
    + @subspace-property-2:
    אם $u,v in U$, נסמן $u = vec(x_1, x_2)$, $v = vec(y_1, y_2)$, ואז $x_2 = y_2 = 0$. מכאן:
    $
      u+ v = vec(x_1, x_2) + vec(y_1, y_2) = vec(x_1 + y_1, x_2 + y_2) = vec(x_1 + y_1, 0 + 0) = vec(x_1 + y_1, 0) in U
    $
    3. @subspace-property-3: אם $u in U$, $c in F$, נסמן $u = vec(x_1, x_2)$, ואז $x_2 = 0$. מכאן:
    $
      c u = c vec(x_1, x_2) = vec(c x_1, c x_2) = vec(c x_1, 0 c) = vec(c x_1, 0) in U
    $
  ]
]
#informal[

  נשים לב, למרות שכל ציר בנפרד הוא תת-מרחב, שניהם ביחד אינם תת-מרחב: התכונה @subspace-property-2 לא מתקיימת, כי יש איברים בצירים שאפשר לחבר, והתוצאה לא נמצאת בצירים, כמו בתמונה הבאה.

  #let now = datetime.today()
  #let seed = now.year() * 10000 + now.month() * 100 + now.day()

  #cetz.canvas({
    import cetz.draw: *

    // ---------------------------------------------------------------
    // Colors
    // ---------------------------------------------------------------

    let accent = rgb("#4a7bd1")
    let background = rgb("#f4f7fd")
    let guide = rgb("#b9c9e8")

    // ---------------------------------------------------------------
    // Coordinate range
    // ---------------------------------------------------------------

    let x-min = -4.5
    let x-max = 4.5
    let y-min = -3.0
    let y-max = 3.0

    // ---------------------------------------------------------------
    // Random points
    // ---------------------------------------------------------------

    let rng = gen-rng-f(seed)

    // Keep both points comfortably away from the edges.
    // u lies on the x-axis, v lies on the y-axis.
    let (rng, values) = uniform-f(
      rng,
      low: 1,
      high: 2,
      size: 2,
    )

    let u = values.at(0)
    let v = values.at(1)

    // Point with x-coordinate u and y-coordinate v.
    let uv = (u, v)

    // ---------------------------------------------------------------
    // Background
    // ---------------------------------------------------------------

    rect(
      (x-min, y-min),
      (x-max, y-max),
      fill: background,
      stroke: none,
    )

    // ---------------------------------------------------------------
    // Axes
    // ---------------------------------------------------------------

    // x-axis
    line(
      (x-min, 0),
      (x-max, 0),
      stroke: (
        paint: accent,
        thickness: 2.8pt,
      ),
      mark: (
        end: (
          symbol: "stealth",
          fill: accent,
        ),
      ),
    )

    // y-axis
    line(
      (0, y-min),
      (0, y-max),
      stroke: (
        paint: accent,
        thickness: 2.8pt,
      ),
      mark: (
        end: (
          symbol: "stealth",
          fill: accent,
        ),
      ),
    )

    // ---------------------------------------------------------------
    // Projection lines
    // ---------------------------------------------------------------

    line(
      (u, 0),
      uv,
      stroke: (
        paint: guide,
        thickness: 1pt,
        dash: "dashed",
      ),
    )

    line(
      (0, v),
      uv,
      stroke: (
        paint: guide,
        thickness: 1pt,
        dash: "dashed",
      ),
    )

    // ---------------------------------------------------------------
    // Highlighted-point helper
    // ---------------------------------------------------------------

    let highlight-point(p) = {
      // Outer ring
      circle(
        p,
        radius: 0.20,
        fill: white,
        stroke: (
          paint: accent,
          thickness: 1.5pt,
        ),
      )

      // Center
      circle(
        p,
        radius: 0.06,
        fill: accent,
        stroke: none,
      )
    }

    // Origin
    highlight-point((0, 0))

    // u on x-axis
    highlight-point((u, 0))

    // v on y-axis
    highlight-point((0, v))

    // u + v = (u, v)
    highlight-point(uv)

    // ---------------------------------------------------------------
    // Labels
    // ---------------------------------------------------------------

    // Origin
    content(
      (0.25, -0.32),
      $0_V$,
      anchor: "north-west",
      fill: accent,
    )

    // u
    content(
      (u, -0.32),
      $u$,
      anchor: "north",
      fill: accent,
    )

    // v
    content(
      (-0.25, v),
      $v$,
      anchor: "east",
      fill: accent,
    )

    // u + v
    content(
      (u + 0.25, v + 0.22),
      $u + v$,
      anchor: "south-west",
      fill: accent,
    )

    // Axis labels
    content(
      (x-max + 0.12, 0),
      $x$,
      anchor: "west",
      fill: accent,
    )

    content(
      (0, y-max + 0.12),
      $y$,
      anchor: "south",
      fill: accent,
    )
  })
]

#ai[
  #definition[מעלה של פולינום][
    יהי $f(x) = a_0 + a_1 x + doh + a_n x^n in F[x]$ פולינום שונה מאפס, כך ש - $a_n != 0$. *המעלה* של $f$ מוגדרת להיות $deg(f) = n$ (החזקה הגבוהה ביותר של $x$ שהמקדם שלה שונה מאפס). לפולינום האפס מקובל לקבוע $deg(0) = -infinity$.
  ]
  #informal[
    בתמליל ההקלטה (הקלטה 4) המרצה דן במוסכמה למעלת פולינום האפס. כדאי לבדוק האם על הלוח סומן $-infinity$ או שהמעלה של $0$ הושארה בלתי מוגדרת.
  ]
  #notation[
    עבור $n in NN union {0}$, נסמן:
    $ F[x]_(<= n) = {f in F[x] whe f = 0 "או" deg(f) <= n} = {a_0 + a_1 x + doh + a_n x^n whe a_0, doh, a_n in F}. $
  ]
  #proposition[
    $F[x]_(<= n)$ הוא תת-מרחב של $F[x]$.
    #proof[
      נבדוק את שלוש תכונות תת-המרחב:
      + @subspace-property-1: לפי ההגדרה $0 in F[x]_(<= n)$.
      + @subspace-property-2: יהיו $f, g in F[x]_(<= n)$. נכתוב $f(x) = sum_(k=0)^n a_k x^k$ ו - $g(x) = sum_(k=0)^n b_k x^k$ (חלק מהמקדמים יכולים להיות אפס). אז:
        $ (f + g)(x) = sum_(k=0)^n (a_k + b_k) x^k in F[x]_(<= n). $
        (בפרט, אם $f + g != 0$, אז $deg(f + g) <= max(deg f, deg g) <= n$.)
      + @subspace-property-3: יהיו $c in F$ ו - $f in F[x]_(<= n)$. אז:
        $ (c f)(x) = sum_(k=0)^n (c a_k) x^k in F[x]_(<= n). $
    ]
  ]
  #example(title: "דוגמת נגד: פולינומים ממעלה מדויקת " + $n$)[
    עבור $n >= 1$, הקבוצה
    $ S = {f in F[x] whe f = 0 "או" deg(f) = n} $
    *אינה* תת-מרחב של $F[x]$ (לעומת זאת, עבור $n = 0$ מתקבל $F[x]_(<= 0)$, קבוצת הפולינומים הקבועים, שהיא כן תת-מרחב).
    #proof[
      ניקח $f(x) = x^n + 1$ ו - $g(x) = -x^n$. מתקיים $deg(f) = deg(g) = n$, ולכן $f, g in S$. אולם סכומם הוא $(f + g)(x) = 1$, ששונה מאפס ומעלתו $deg(1) = 0 != n$, ולכן $f + g cancel(in) S$. מכאן ש - $S$ אינה סגורה לחיבור.
    ]
    #informal[
      הדוגמה הספציפית של $f$ ו - $g$ על הלוח לא הייתה ברורה בתמליל ההקלטה; ניתן להשתמש גם בזוג $x^n + x$ ו - $-x^n$.
    ]
  ]
]


#corollary[
    תהי $A in M_(m times n) (F)$. נתבונן בממ"ל ההומוגנית $ (*) quad A x = vec(0, dov, 0) $
    אז קבוצת הפתרונות של $(*) $ היא תת-מרחב של $F^n$.
]

#ai[
  #proof[
    נסמן $U = {x in F^n whe A x = vz}$. נבדוק את שלוש תכונות תת-המרחב:
    + @subspace-property-1: $A vz = vz$, ולכן $vz in U$.
    + @subspace-property-2: יהיו $u, v in U$, כלומר $A u = vz$ ו - $A v = vz$. אז $A(u + v) = A u + A v = vz + vz = vz$, ולכן $u + v in U$.
    + @subspace-property-3: יהיו $c in F$ ו - $u in U$. אז $A(c u) = c(A u) = c vz = vz$, ולכן $c u in U$.
  ]
]

#proposition[
    יהי $V$ מ"ו מעל $F$. יהיו $U, W$ תת-מרחבים של $V$. אז $U inter V$ הוא גם תת-מרחב של $V$.
    #proof[
        נבדוק שכל התכונות של תת-מרחבים מתקיימות:
        - @subspace-property-1: $0_V in U and 0_V in W => 0_V in  U inter W$
        - ‏ @subspace-property-2: אם $u,v in U inter W$, אז $u, v in U$ וגם $u, v in W$, מכאן $u+v in U$ וגם $u + v in W$, ולכן $u + v in U inter W$.
        - ‏ @subspace-property-3 אם $v in U inter W$, $c in F$, אז $v in U$ וגם $v in W$, מכאן $c v in U$ וגם $c v in W$, לכן $c v in U inter W$.
    ]
]
#informal[
    כמו שראינו בפעם הקודמת שהיה ריבוע אפור כזה, איחוד של תת-מרחבים הוא לא בהכרח תת-מרחב.
]
#proposition[
    יהי $V$ מ"ו מעל $F$. $U$ תת-מרחב של $V$, $v_1, doh, v_n in U$, $c_1, doh, c_n in F$, אז $c_1 v_1 + doh + c_n v_n in U$.
    
    כלומר, כל צירוף ליניארי של #nvs מתת-המרחב וסקלרים מהשדה, הוא גם בתת-המרחב.
    #proof[
        בזכות @subspace-property-3 מתקיים $c_1 v_1, doh, c_n v_n in U$, ובזכות @subspace-property-2 מתקיים $c_1 v_1 + doh + c_n v_n in U$.
    ]
] <subspace-prop-linear-combination>
== פרוש
#definition[
    יהי $V$ מ"ו מעל $F$, $emptyset != S subset.eq V$. הפרוש של $S$ מוגדר ע"י:
$ "Span" S = { c_1 v_1 + doh + c_n v_n whe  n in NN, c_1, doh, c_n in F, v_1, doh, v_n in S } $
בנוסף נגדיר $"Span" emptyset = {0_V }$. 
]
#proposition[
    יהי $V$ מ"ו מעל $F$, $S subset.eq V $, אז $"Span" S$ הוא תת-מרחב של $V$. 
    #proof[
        אם $S = emptyset$, אז הכל ברור #footnote[#emoji.sparkles #emoji.sparkles #emoji.sparkles]. אז תהי $S != emptyset$. אז:
        + @subspace-property-1: קיים $v in S$. אז עבור $c = 0$ נקבל $0_V = 0 dot v = c v in "Span" S$. 
        + @subspace-property-2: יהיו $u,v in "Span" S$. אז קיימים $m in NN$, $c_1,doh, c_m in F$, $u_1, doh, u_m in S$, כך ש - $u = c_1 u_1 + doh + c_, u_,$. בנוסף קיימים $n in NN$, $d_1, doh d_n in F$, $v_1, doh, v_n in S$ כך ש - $v = d_1 v_1 + doh + d_n v_n$. מכאן $u + v = c_1 u_1 + doh + c_m u_m + d_1 v_1 + doh + d_n v_n in "Span" S$.
        + ‏@subspace-property-3: $u in "Span" S, c in F$. אז קיים $n in NN$, $c_1, doh, c_n in F$, $u_1, doh, u_n in S$, כך ש - $u = c_1 u_1 + doh + c_n u_n$. אז $c u = (c c_1) u_1 + doh + (c c_n) u_n in "Span"$.
        
    ]
]
#property[
    יהי $V$ מ"ו מעל $F$, $S subset.eq V$. אז $S subset.eq "Span" S$.
    #proof[
 יהי $v in S$. עבור $c = 1$ נקבל $v = 1v = c v in "Span" S$.
    ]
] <span-property-1>
#property[תכונה עיקרית של פרוש][
    יהי $V$ מ"ו מעל $F$, $S subset.eq V$. יהי $U$ תת-מרחב של $V$ כך ש - $S subset.eq U$. אז $"Span" S subset.eq U$. 
    #proof[
        יהי $u in "Span" S$. קיימים $n in NN$, $c_1, doh, c_n in F$, $v_1, doh, v_n in S$, כך ש - $u = c_1 v_1 + doh + c_n v_n$. מאחר ש - $S subset.eq U$ מתקיים $v_1, doh, v_n in U$. אז לפי @subspace-prop-linear-combination מתקיים $u = c_1 v_1 + doh + c_n v_n in U$.
    ]
] <span-property-2>
#informal[
    אם נסתכל על הפרוש כעל קבוצת נקודות, הוא פשוט המרחב הרב-ממדי שנוצר מכל הווקטורים בתת-המרחב ההווקטורי.
    #ai(title: "איור (AI)")[
    #align(center, box({
      set text(dir: ltr)
      cetz.canvas(length: 0.85cm, {
        import cetz.draw: *
        // Plane / shaded subspace spanned by v1, v2
        line((-2.2, -1.0), (2.4, -1.0), (3.1, 1.3), (-1.5, 1.3), close: true,
          fill: rgb("#efeaf7"), stroke: (paint: rgb("#6b4c9a"), thickness: 0.6pt, dash: "dashed"))
        // Origin
        circle((0, 0), radius: 0.08, fill: black)
        content((0, -0.35), [$0_V$])
        // Basis/spanning vectors
        line((0, 0), (1.8, 0.1), mark: (end: ">"), stroke: 1.4pt + rgb("#2a6f97"))
        content((1.95, -0.2), [$v_1$])
        line((0, 0), (0.8, 1.0), mark: (end: ">"), stroke: 1.4pt + rgb("#b5485d"))
        content((0.5, 1.15), [$v_2$])
        // Linear combination example
        line((0, 0), (2.2, 0.65), mark: (end: ">"), stroke: 1.1pt + rgb("#6b4c9a"))
        content((2.15, 0.95), [$c_1 v_1 + c_2 v_2$])
        content((-1.1, 0.95), [$Span(v_1, v_2)$])
      })
    }))
    ]
]
#property[
    יהי $V$ מ"ו מעל $F$, $S$ תת-מרחב של $V$. אז $"Span" S = S$.
    #proof[
        לפי @span-property-1, מתקיים $S subset.eq "Span" S$. נוכיח כי $"Span" S subset.eq S$. יהי $u in "Span" S$. אז קיימים $n in NN$, $c_1, doh, c_n in F$, $v_1, doh, v_n in S$ כך ש - $u = c_1 v_1 + doh c_n v_n$. מאחר ש - $S$ ,תת-מרחב, לפי @span-property-2 מתקיים $u = c_1 v_1 + doh + c_n v_n in S$.
    ]
    #proof[
        מאחר ש - $S$ הוא תת-מרחב וגם $S subset.eq S$, לפי @span-property-2 מתקיים $"Span" S subset.eq S$.
    ]
]
#property[
    יהי $V$ מ"ו מעך $F$, ותהיינה $S_1, S_2 subset.eq V$, כך ש - $S_1 subset.eq S_2$. אז $"Span" S_1 subset.eq "Span" S_2$.
    #proof[
        יהי $u in "Span" S_1$. אז קיים $n in NN$, $c_1, doh, c_n in F$, $v_1, doh, v_n in S_1$, כך ש - $u = c_1 v_1 + doh + c_n v_n$. מאחר ש - $S_1 subset.eq S_2$ מתקיים $v_1, doh, v_n in S_2$. מכאן $u = c_1 v_1 + doh + c_n v_n in "Span" S_2$.
    ]
    #proof[
        מתקיים $S_1 subset.eq S_2 subset.eq "Span" S_2$. בנוסף $"Span" S_2$ הוא תת-מרחב. אז לפי @span-property-2 מתקיים $"Span" S_1 subset.eq "Span" S_2$.
    ]
]
#proposition[
    יהי $V$ מ"ו מעל $F$, ויהיו $s_1, doh, s_k in V$ שונים זה מזה. נסמן $S = {s_1, doh, s_k}$. אז $"Span" S = {c_1 s_1 + doh + c_k s_k whe c_1 doh c_k in F }$.
    #proof[
        נסמן $U = {c_1 s_1 + doh + c_k s_k whe c_1, doh, c_k in F}$. אז $U subset.eq "Span" S$, כי לכל $u in U$ קיימים $c_1, doh, c_k in F$ כך ש - $u = c_1 s_1 + doh + c_k s_k$. מאחר ש - $s_1, doh, s_k in S$, מתקיים $u = c_1 s_1 + doh + c_k s_k in "Span" S$. כדי להוכיח ש - $"Span" S subset.eq U$, נוכיח כי $S subset.eq U$ וגם $U$ הוא תת-מרחב. לכל $i in [k]$ נגדיר $c_1 = doh = c_(i-1) 
        = c_(i+1) = doh = c_k = 0, c_i = 1$. אז $s_i = 1 dot s_i = c_1 s_1 + doh + c_k s_k in U$. לכן $S subset.eq  U$. נגדיר $c_1 = doh = c_k = 0$. אז $0_V = c_1 s_1 + doh + c_k s_k in U$. יהיו $u, v in U$. אז קיימים $c_1, doh, c_k, d_1, doh, d_k in F$ כך ש - $u = c_1 s_1 + doh + c_k s_k, v = d_1 s_1 + doh + d_k s_k$. אז $u + v = c_1 s_1 + doh + c_k s_k + d_1 s_1 + doh + d_k s_k = (c_1 + d_1) s_1 + doh + (c_k + d_k) s_k in U$. יהיו $u in U, c in F$. אז קיימים $c_1, doh, c_k in F$ כך ש - $u = c_1 s_1 + doh + c_k s_k$. אז $c u = c(c_1 s_1 + doh + c_k s_k) = (c c_1) s_1 + doh + (c c_k) s_k in U$. לפיכך $U$ הוא תת-מרחב. לכן לפי @span-property-2, מתקיים $"Span" S subset.eq U$.    ]
]
#definition[
    יהי $V$ מ"ו מעל $F$. סדרה באורך $k$ של וקטורים מ -$V$ היא סדרה מהצורה $(s_1, doh, s_k)$ כאשר $s_i in V$ לכל $i in [k]$.
]
#definition[
    יהי $V$ מ"ו מעל $F$, $(s_1, doh, s_k)$ סדרה של וקטורים מ - $V$. נגדיר $"Span" (s_1, doh, s_k) = "Span" {S_1, doh, S_k}$
]
#env-list(title: "דוגמאות", numbered: true, 
    example[
    יהי $V$ מ"ו מעל $F$, $v in V$. אז $"Span"(v) = {a v whe a in F}$.
    #ai(title: "איור (AI)")[
        #align(center, box({
          set text(dir: ltr)
          cetz.canvas(length: 0.85cm, {
            import cetz.draw: *
            // Axes
            line((-2.5, 0), (2.8, 0), mark: (end: ">"), stroke: 0.5pt + gray)
            line((0, -1.6), (0, 2.0), mark: (end: ">"), stroke: 0.5pt + gray)
            // Line Span(v)
            line((-2.2, -1.1), (2.6, 1.3), mark: (start: ">", end: ">"), stroke: 1.2pt + rgb("#6b4c9a"))
            // Vector v
            line((0, 0), (1.4, 0.7), mark: (end: ">"), stroke: 1.6pt + rgb("#2a6f97"))
            content((1.4, 0.35), [$v$])
            // Vector -v
            line((0, 0), (-1.4, -0.7), mark: (end: ">"), stroke: 1.1pt + rgb("#b5485d"))
            content((-1.3, -0.35), [$-v$])
            content((2.0, 1.45), [$Span(v) = {a v whe a in FF}$])
          })
        }))
        #informal[כל הווקטורים על הישר שעובר בראשית וב - $v$ הם תלויים ליניארית ב - $v$.]
        ]
    ],
    example[
        יהי $V = F^n$. אז:
        $ "Span"(e_1, e_2, doh, e_n) = F^n $
        #proof[
            יהי $vec(c_1, dov, c_n) in F^n$. אז:
            $ vec(c_1, dov, c_n) = c_1 e_1 + doh + c_n e_n in "Span" (e_1, doh, e_n) $
        ]
    ]
)
#divider()
#proposition[
    תהי $A in M_(m times n) (F)$. נסמן את העמודות של $A$ ב - $C_1, doh, C_n in F^m$. יהי $b in F^m$. אז לממ"ל $A x = b$ יש פתרון אמ"מ $b in "Span" (C_1, doh, C_n)$.
    #proof[
        $(⁦arrow.l.double⁩)$ יהי $d = vec(d_1, dov, d_n) in F^n$ פתרון של $A x = b$. אז $b = A d = d_1 C_1 + doh + d_n C_n in "Span"(C_1, doh, C_n)$.
        
         $(=>)$ מאחר ש - $b in "Span"(C_1, doh, C_n)$, קיים $d_1, doh, d_n in F$ כך ש - $b = d_1 C_1 + doh + d_n C_n = A vec(d_1, dov, d_n)$. לכן $vec(d_1, dov, d_n)$ הוא פתרון של ממ"ל $A x = b$. 
    ]
]
#proposition[
    יהי $C_1, doh, C_n in F^m$. נסמן ב - $A$ את המטריצה $m times n$ כך שהעמודה ה - $i$ שלה היא $C_i$. אז $"Span"(C_1, doh, C_n) = {b in F^m whe exists x in F^m: A x = b} $.
    #proof[
        $(subset.eq)$
        יהי $b in "Span"(C_1, doh, C_n)$. לכן לפי הטענה הקודמת, לממ"ל $A x = b$ קיים פתרון. 
        
        $(supset.eq)$
        יהי $b in F^m$ כך שלממ"ל $A x = b$ קיים פתרון. אז לפי הטענה הקודמת $b in "Span"(C_1, doh, C_n)$.
    ]
]


== תלות ליניארית
#ai[
  #informal[
    פרק זה חסר כולו ב - linear (3).pdf (בין סעיף 2.6 ל - 2.7), למרות שסעיפים 2.7 ו - 2.8 משתמשים במושג תלות ליניארית (ת"ל) ישירות. המקור הוא החלק הראשון של הקלטה 6.
  ]
  #definition[תלות ליניארית (ת"ל / בת"ל)][
    יהי $V$ מ"ו מעל $F$, ותהי $(v_1, doh, v_n)$ סדרה סופית של וקטורים ב - $V$ ($n >= 1$). נאמר שהסדרה *תלויה ליניארית* (בקיצור: *ת"ל*) אם קיים $i in [n]$ כך ש -
    $ v_i in Span(v_1, doh, v_(i-1), v_(i+1), doh, v_n). $
    (עבור $n = 1$, הסדרה $(v_1)$ ת"ל אמ"ם $v_1 in Span(emptyset) = {0_V}$, כלומר $v_1 = 0_V$.)
    אם הסדרה אינה ת"ל, נאמר שהיא *בלתי תלויה ליניארית* (בקיצור: *בת"ל*).
  ]
  #property[תכונות בסיסיות של תלות ליניארית][
    + *חזרה על וקטור:* אם קיימים $i != j$ כך ש - $v_i = v_j$, אז הסדרה ת"ל (כי $v_i = 1 dot v_j$).
    + *וקטור האפס:* אם קיים $i$ כך ש - $v_i = 0_V$, אז הסדרה ת"ל (כי $0_V$ בצירוף טריוויאלי של כל שאר הווקטורים).
    + *שינוי סדר:* שינוי סדר האיברים בסדרה אינו משנה את התלות הליניארית.
    + *תת-סדרה:* אם תת-סדרה של $(v_1, doh, v_n)$ היא ת"ל, אז גם הסדרה כולה ת"ל (ולחלופין: אם סדרה בת"ל, כל תת-סדרה שלה בת"ל).
  ]
  #theorem[אפיון שקול 1 — צירוף ליניארי לא טריוויאלי של האפס][
    הסדרה $(v_1, doh, v_n)$ ת"ל אמ"ם קיימים סקלרים $c_1, doh, c_n in F$, *לא כולם אפס*, כך ש -
    $ c_1 v_1 + c_2 v_2 + doh + c_n v_n = 0_V. $
  ] <ld-equiv-1>
  #proof[
    *$arrow.double.r$:* נניח שהסדרה ת"ל. אז קיים $i in [n]$ כך ש - $v_i = sum_(j != i) d_j v_j$ עבור $d_j in F$. נעביר אגף ונקבל:
    $ sum_(j != i) d_j v_j + (-1) dot v_i = 0_V. $
    בצירוף זה המקדם של $v_i$ הוא $-1 != 0$, ולכן לא כל המקדמים אפס.

    *$arrow.double.l$:* נניח שקיימים $c_1, doh, c_n in F$, לא כולם אפס, כך ש - $sum_(j=1)^n c_j v_j = 0_V$. נבחר $i in [n]$ כך ש - $c_i != 0$. כיוון ש - $F$ שדה, נכפיל ב - $c_i^(-1)$ ונבודד את $v_i$:
    $ v_i = sum_(j != i) (-c_i^(-1) c_j) v_j in Span(v_1, doh, v_(i-1), v_(i+1), doh, v_n). $
    לכן הסדרה ת"ל.
  ]
  #example[
    ב - $RR^2$, הסדרה $(vec(0,0), e_1, e_2)$ היא ת"ל (כבר כי היא מכילה את $0$, וגם כי $1 dot vec(0,0) + 0 dot e_1 + 0 dot e_2 = vec(0,0)$).
  ]
  #theorem[אפיון שקול 2 — תלות בקודמים][
    הסדרה $(v_1, doh, v_n)$ ת"ל אמ"ם קיים אינדקס $i in [n]$ כך ש -
    $ v_i in Span(v_1, doh, v_(i-1)). $
    (עבור $i = 1$, הכוונה ל - $v_1 in Span(emptyset) = {0_V}$.)
  ] <ld-equiv-2>
  #proof[
    *$arrow.double.l$:* אם $v_i in Span(v_1, doh, v_(i-1))$, אז בפרט $v_i in Span(v_1, doh, v_(i-1), v_(i+1), doh, v_n)$, ולכן הסדרה ת"ל.

    *$arrow.double.r$:* לפי @ld-equiv-1, קיימים $c_1, doh, c_n in F$, לא כולם אפס, כך ש - $sum_(j=1)^n c_j v_j = 0_V$. יהי $i = max{j in [n] whe c_j != 0}$. אז $c_1 v_1 + doh + c_i v_i = 0_V$ עם $c_i != 0$. אם $i = 1$ נקבל $v_1 = 0_V in Span(emptyset)$. אם $i > 1$ נבודד את $v_i$ ונקבל $v_i = sum_(j=1)^(i-1) (-c_i^(-1) c_j) v_j in Span(v_1, doh, v_(i-1))$.
  ]
  #env-list(title: "דוגמאות", numbered: true,
    example[הסדרה $(e_1, doh, e_n)$ ב - $F^n$ היא בת"ל, כי $sum_(j=1)^n c_j e_j = vec(c_1, dov, c_n) = vz => c_1 = doh = c_n = 0$.],
    example[סדרה באורך 1 $(v)$ ת"ל אמ"ם $v = 0_V$ (בת"ל אמ"ם $v != 0_V$).],
    example[אם $u, v != 0_V$, אז $(u, v)$ ת"ל אמ"ם קיים $c in F$ כך ש - $v = c u$ (גיאומטרית ב - $RR^2$ או $RR^3$: שני הווקטורים על אותו ישר העובר בראשית).],
    example[גיאומטרית ב - $RR^3$: שלושה וקטורים $(u, v, w)$ בת"ל אמ"ם אינם שוכבים על אותו מישור העובר בראשית.],
  )
  #theorem[קשר למערכות הומוגניות][
    תהי $A in M_(m times n)(F)$ עם עמודות $C_1, doh, C_n in F^m$. אזי:
    $ (C_1, doh, C_n) "ת\"ל ב-" F^m <=> "למערכת ההומוגנית " A x = vz " יש פתרון לא טריוויאלי." $
    (ולחלופין: $(C_1, doh, C_n)$ בת"ל אמ"ם ל - $A x = vz$ יש רק את הפתרון הטריוויאלי $x = vz$.)
  ]
  #proof[
    לכל $x = vec(x_1, dov, x_n) in F^n$ מתקיים $A x = x_1 C_1 + doh + x_n C_n$. לכן קיים $x != vz$ כך ש - $A x = vz$ אמ"ם קיים צירוף ליניארי לא טריוויאלי של העמודות השווה לאפס, כלומר (לפי @ld-equiv-1) אמ"ם $(C_1, doh, C_n)$ ת"ל.
  ]
]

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
#ai[
  #example[
    יהיו $V = RR^2$ והבסיס $cal(B) = (vec(1, 2), vec(0, 1))$. לכל $v = vec(a, b) in RR^2$, נחפש $c_1, c_2 in RR$ כך ש -
    $ c_1 vec(1, 2) + c_2 vec(0, 1) = vec(a, b) => cases(c_1 = a, 2c_1 + c_2 = b) => cases(c_1 = a, c_2 = b - 2a). $
    לכן $[v]_cal(B) = vec(a, b - 2a)$. בפרט, $[vec(1, 2)]_cal(B) = vec(1, 0) = e_1$ ו - $[vec(0, 1)]_cal(B) = vec(0, 1) = e_2$.
    #informal[
      הקלטה 7 אינה מציינת בבירור מה היה הווקטור הספציפי שהמרצה חישב על הלוח עבור הבסיס $((1,2), (0,1))$; כאן מובא החישוב הכללי לכל $v = (a, b)$.
    ]
  ]
  #proposition[
    יהי $V$ מ"ו מעל $F$ עם בסיס $cal(B) = (v_1, doh, v_n)$. אזי לכל $i in [n]$ מתקיים $[v_i]_cal(B) = e_i$.
    #proof[
      ניתן לכתוב $v_i = 0 dot v_1 + doh + 1 dot v_i + doh + 0 dot v_n$. מיחידות ההצגה לפי הבסיס $cal(B)$, וקטור הקואורדינטות הוא בדיוק $e_i$.
    ]
  ]
  #proposition[ליניאריות של וקטור הקואורדינטות][
    יהי $V$ מ"ו מעל $F$ עם בסיס $cal(B) = (v_1, doh, v_n)$. לכל $u, v in V$ ו - $c in F$:
    + $[u + v]_cal(B) = [u]_cal(B) + [v]_cal(B)$,
    + $[c v]_cal(B) = c [v]_cal(B)$.
    #proof[
      נסמן $[u]_cal(B) = vec(a_1, dov, a_n)$ ו - $[v]_cal(B) = vec(b_1, dov, b_n)$, כלומר $u = sum_(i=1)^n a_i v_i$ ו - $v = sum_(i=1)^n b_i v_i$.
      + מתקיים $u + v = sum_(i=1)^n (a_i + b_i) v_i$. מיחידות ההצגה לפי $cal(B)$,
        $ [u + v]_cal(B) = vec(a_1 + b_1, dov, a_n + b_n) = vec(a_1, dov, a_n) + vec(b_1, dov, b_n) = [u]_cal(B) + [v]_cal(B). $
      + מתקיים $c v = sum_(i=1)^n (c a_i) v_i$. מיחידות ההצגה לפי $cal(B)$,
        $ [c v]_cal(B) = vec(c a_1, dov, c a_n) = c vec(a_1, dov, a_n) = c [v]_cal(B). $
    ]
  ]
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
        $ E_(i,j) = mat(
          0, doh, 0, doh, 0;
          dov, , dov, , dov;
          0, doh, hl(1), doh, 0;
          dov, , dov, , dov;
          0, doh, 0, doh, 0;
        ) in M_(m times n)(F) quad ("כאשר " (E_(i,j))_(k,l) = cases(1 & "אם " (k,l) = (i,j), 0 & "אחרת")) $
        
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
    #ai(title: "איור (AI)")[
    #align(center, box({
      set text(dir: ltr)
      cetz.canvas(length: 0.85cm, {
        import cetz.draw: *
        // Axes
        line((-2.5, 0), (3.0, 0), mark: (end: ">"), stroke: 0.5pt + gray)
        line((0, -1.5), (0, 2.4), mark: (end: ">"), stroke: 0.5pt + gray)
        // Subspace U through origin
        line((-2.2, -0.88), (2.5, 1.0), mark: (start: ">", end: ">"), stroke: 1.4pt + rgb("#2a6f97"))
        content((2.6, 0.72), [$U$])
        // Shifted coset {v} + U
        line((-2.2, 0.32), (2.5, 2.2), mark: (start: ">", end: ">"), stroke: 1.4pt + rgb("#6b4c9a"))
        content((2.3, 2.48), [${v} + U$])
        // Shift vector v
        line((0, 0), (0.5, 1.4), mark: (end: ">"), stroke: 1.4pt + rgb("#b5485d"))
        content((0.8, 0.65), [$v$])
        circle((0.5, 1.4), radius: 0.08, fill: rgb("#b5485d"))
        circle((0, 0), radius: 0.07, fill: black)
      })
    }))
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
#ai[
  #example(title: "דוגמת נגד: " + $Span(S_1) + Span(S_2) != Span(S_1 + S_2)$)[
    ב - $RR^2$, נבחר $S_1 = {vec(1, 0)}$ ו - $S_2 = {vec(0, 1)}$. אז $S_1 + S_2 = {vec(1, 1)}$, ולכן $Span(S_1 + S_2) = Span(vec(1, 1))$ (ישר אחד). לעומת זאת, $Span(S_1) + Span(S_2) = RR^2$ (המישור כולו).
    #informal[
      הקלטה 14 כוללת דוגמת נגד לכך שסכום פרישות אינו שווה לפרישה של הסכום; הדוגמה הספציפית על הלוח לא הייתה ברורה בתמליל.
    ]
  ]
  #theorem[
    לכל שתי תת-קבוצות $S_1, S_2 subset.eq V$:
    $ Span(S_1) + Span(S_2) = Span(S_1 union S_2). $
  ] <span-sum-eq-union>
  #proof[
    *($subset.eq$):* יהי $v in Span(S_1) + Span(S_2)$. אז $v = v_1 + v_2$ עם $v_1 in Span(S_1)$ ו - $v_2 in Span(S_2)$. מאחר ש - $S_1, S_2 subset.eq S_1 union S_2$, ממונוטוניות הפרוש מתקיים $v_1, v_2 in Span(S_1 union S_2)$. כיוון ש - $Span(S_1 union S_2)$ תת-מרחב, $v = v_1 + v_2 in Span(S_1 union S_2)$.

    *($supset.eq$):* יהי $u in Span(S_1 union S_2)$. אז $u$ הוא צירוף ליניארי סופי של איברים מ - $S_1 union S_2$. נקבץ את המחוברים מאיברי $S_1$ ומאיברי $S_2$:
    $ u = underbrace(sum_(i=1)^k a_i s_i, u_1 in Span(S_1)) + underbrace(sum_(j=1)^l b_j t_j, u_2 in Span(S_2)) = u_1 + u_2 in Span(S_1) + Span(S_2). $
    (אם אחת הקבוצות אינה תורמת מחוברים, לוקחים את המחובר שלה להיות $0_V$, שתמיד שייך לפרוש.)
  ]
  #corollary[
    אם $U, W$ תתי-מרחבים של $V$, אז $U + W = Span(U union W)$, ולכן $U + W$ הוא תת-מרחב של $V$ (ולמעשה תת-המרחב הקטן ביותר המכיל את $U$ ואת $W$).
    #proof[
      מכיוון ש - $U, W$ תתי-מרחבים, $Span(U) = U$ ו - $Span(W) = W$. לפי @span-sum-eq-union, $U + W = Span(U) + Span(W) = Span(U union W)$, וכל $Span$ הוא תת-מרחב.
    ]
  ]
  #theorem[משפט המימדים 1][
    יהיו $U, W$ תתי-מרחבים נוצרים סופית של מ"ו $V$. אזי $U + W$ ו - $U inter W$ נ"ס, ומתקיים:
    $ dim(U + W) = dim U + dim W - dim(U inter W). $
  ] <dim-thm-1>
  #proof[
    החיתוך $U inter W$ הוא תת-מרחב של $U$ (שהוא נ"ס), ולכן $U inter W$ נ"ס. נסמן $k = dim(U inter W)$, $m = dim U$, $n = dim W$.
    יהי $(v_1, doh, v_k)$ בסיס של $U inter W$ (אם $k = 0$, נבחר סדרה ריקה).
    לפי @prop2-2610, נרחיב אותו לבסיס של $U$ ולבסיס של $W$:
    $ cal(B)_U = (v_1, doh, v_k, u_1, doh, u_(m-k)), quad quad cal(B)_W = (v_1, doh, v_k, w_1, doh, w_(n-k)). $
    נוכיח שהסדרה $cal(B) = (v_1, doh, v_k, u_1, doh, u_(m-k), w_1, doh, w_(n-k))$ (שאורכה $m + n - k$) היא בסיס של $U + W$:
    - *פורשת:* כל $z in U + W$ נכתב כ - $z = u + w$ עם $u in U subset.eq Span(cal(B)_U)$ ו - $w in W subset.eq Span(cal(B)_W)$, ולכן $z in Span(cal(B))$.
    - *בת"ל:* נניח ש -
      $ sum_(i=1)^k a_i v_i + sum_(j=1)^(m-k) b_j u_j + sum_(r=1)^(n-k) c_r w_r = 0_V. $
      נגדיר $x = sum_(r=1)^(n-k) c_r w_r = -sum_(i=1)^k a_i v_i - sum_(j=1)^(m-k) b_j u_j$. אז $x in W$ וגם $x in U$, ולכן $x in U inter W$. מכאן קיימים $d_1, doh, d_k in F$ כך ש - $x = sum_(i=1)^k d_i v_i$. נציב זאת בחלק של $W$:
      $ sum_(r=1)^(n-k) c_r w_r - sum_(i=1)^k d_i v_i = 0_V. $
      מאחר ש - $cal(B)_W$ בת"ל, נקבל $c_1 = doh = c_(n-k) = 0$. נציב במשוואה המקורית ונקבל $sum_(i=1)^k a_i v_i + sum_(j=1)^(m-k) b_j u_j = 0_V$. מאחר ש - $cal(B)_U$ בת"ל, נקבל שגם כל $a_i = 0$ וכל $b_j = 0$.

    לכן $cal(B)$ בסיס של $U + W$, ומכאן $dim(U + W) = m + n - k = dim U + dim W - dim(U inter W)$.
  ]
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
#ai[
  #informal[
    חלק זה מסכם את המשך הקלטה 15 ואת הקלטה 16 (תכונות ה"ל, תמונה וגרעין, חח"ע ועל, משפט המימדים 2, משפט 2 מתוך 3, הרכבה ואיזומורפיזם). ההרצאה שאחריו (טענות 0.4–0.7 ו - @thm-transformations-basis בהמשך הפרק) אינה נמצאת בתמלילי ההקלטות אך כבר מופיעה ב - PDF.
  ]
  #property[תכונות בסיסיות של העתקה ליניארית][
    תהי $T: V -> W$ ה"ל בין מ"ו מעל $F$. אזי:
    + $T(0_V) = 0_W$ (כי $T(0_V) = T(0 dot 0_V) = 0 dot T(0_V) = 0_W$).
    + לכל $v in V$, $T(-v) = -T(v)$ (כי $T(-v) = T((-1)v) = (-1)T(v) = -T(v)$).
    + לכל $v_1, doh, v_n in V$ ו - $c_1, doh, c_n in F$: $T(sum_(i=1)^n c_i v_i) = sum_(i=1)^n c_i T(v_i)$ (באינדוקציה על $n$).
  ]
  #definition[תמונה וגרעין][
    תהי $T: V -> W$ ה"ל.
    - *תמונת ההעתקה:* $img(T) = {T(v) whe v in V} subset.eq W$.
    - *גרעין ההעתקה:* $ker(T) = {v in V whe T(v) = 0_W} subset.eq V$.
  ]
  #proposition[
    $ker(T)$ הוא תת-מרחב של $V$, ו - $img(T)$ הוא תת-מרחב של $W$.
    #proof[
      *עבור $ker(T)$:*
      + $T(0_V) = 0_W => 0_V in ker(T)$.
      + אם $u, v in ker(T)$, אז $T(u + v) = T(u) + T(v) = 0_W + 0_W = 0_W => u + v in ker(T)$.
      + אם $c in F, u in ker(T)$, אז $T(c u) = c T(u) = c dot 0_W = 0_W => c u in ker(T)$.

      *עבור $img(T)$:*
      + $0_W = T(0_V) in img(T)$.
      + אם $w_1 = T(v_1), w_2 = T(v_2) in img(T)$, אז $w_1 + w_2 = T(v_1 + v_2) in img(T)$.
      + אם $c in F, w = T(v) in img(T)$, אז $c w = c T(v) = T(c v) in img(T)$.
    ]
  ]
  #env-list(title: "דוגמאות", numbered: true,
    example[העתקת האפס $T(v) = 0_W$: $ker(T) = V$, $img(T) = {0_W}$.],
    example[העתקת הזהות $id_V (v) = v$: $ker(id_V) = {0_V}$, $img(id_V) = V$.],
    example[$T_A : F^n -> F^m$ עבור $A in M_(m times n)(F)$: $ker(T_A) = {x in F^n whe A x = vz}$ ו - $img(T_A) = {b in F^m whe exists x in F^n: A x = b} = Span(C_1, doh, C_n)$.],
  )
  #theorem[אפיונים לחח"ע ולעל][
    תהי $T: V -> W$ ה"ל.
    + $T$ *על* אמ"ם $img(T) = W$.
    + $T$ *חח"ע* אמ"ם $ker(T) = {0_V}$.
  ] <inj-surj-criteria>
  #proof[
    סעיף (1) נכון לכל פונקציה. לסעיף (2):
    - *$arrow.double.r$:* נניח ש - $T$ חח"ע. אם $v in ker(T)$, אז $T(v) = 0_W = T(0_V)$, ומחח"ע נובע $v = 0_V$. לכן $ker(T) = {0_V}$.
    - *$arrow.double.l$:* נניח ש - $ker(T) = {0_V}$. אם $T(u) = T(v)$, אז $T(u - v) = T(u) - T(v) = 0_W$, ולכן $u - v in ker(T) = {0_V}$, כלומר $u = v$. מכאן ש - $T$ חח"ע.
  ]
  #proposition[
    אם $S subset.eq V$ פורשת את $V$, אז $img(T) = Span(T(S))$, כאשר $T(S) = {T(s) whe s in S}$.
    #proof[
      *($supset.eq$):* מתקיים $T(S) subset.eq img(T)$, וכיוון ש - $img(T)$ תת-מרחב, $Span(T(S)) subset.eq img(T)$.

      *($subset.eq$):* יהי $w in img(T)$, כך ש - $w = T(v)$ עבור $v in V = Span(S)$. נכתוב $v = sum_(i=1)^k c_i s_i$ עם $s_i in S, c_i in F$. אז $w = T(v) = sum_(i=1)^k c_i T(s_i) in Span(T(S))$.
    ]
  ] <im-span-prop>
  #theorem[משפט המימדים 2 (דרגה-גרעין)][
    תהי $T: V -> W$ ה"ל, ונניח ש - $V$ נ"ס. אזי גם $ker(T)$ וגם $img(T)$ נ"ס, ומתקיים:
    $ dim V = dim(ker T) + dim(img T). $
  ] <dim-thm-2>
  #proof[
    $ker(T)$ תת-מרחב של $V$ (נ"ס), ולכן נ"ס. נסמן $k = dim(ker T)$ ו - $n = dim V$. יהי $(v_1, doh, v_k)$ בסיס של $ker(T)$ (ריקה אם $k = 0$), ונרחיב אותו לבסיס של $V$:
    $ cal(B) = (v_1, doh, v_k, u_1, doh, u_(n-k)). $
    נוכיח ש - $cal(C) = (T(u_1), doh, T(u_(n-k)))$ היא בסיס של $img(T)$:
    - *פורשת:* לפי @im-span-prop, $img(T) = Span(T(v_1), doh, T(v_k), T(u_1), doh, T(u_(n-k)))$. מאחר ש - $T(v_1) = doh = T(v_k) = 0_W$, נקבל $img(T) = Span(T(u_1), doh, T(u_(n-k)))$.
    - *בת"ל:* נניח ש - $sum_(j=1)^(n-k) c_j T(u_j) = 0_W$. אז $T(sum_(j=1)^(n-k) c_j u_j) = 0_W$, ולכן $sum_(j=1)^(n-k) c_j u_j in ker(T)$. מכאן קיימים $a_1, doh, a_k in F$ כך ש -
      $ sum_(j=1)^(n-k) c_j u_j - sum_(i=1)^k a_i v_i = 0_V. $
      כיוון ש - $cal(B)$ בת"ל, כל המקדמים אפס, ובפרט $c_1 = doh = c_(n-k) = 0$.

    לכן $dim(img T) = n - k = dim V - dim(ker T)$.
  ]
  #corollary[
    יהיו $V, W$ מ"ו נ"ס ותהי $T: V -> W$ ה"ל:
    + אם $T$ חח"ע, אז $dim V <= dim W$.
    + אם $T$ על, אז $dim V >= dim W$.
    + אם $T$ חח"ע ועל, אז $dim V = dim W$.
  ]
  #theorem[משפט 2 מתוך 3 (להעתקות ליניאריות)][
    יהיו $V, W$ מ"ו נ"ס ותהי $T: V -> W$ ה"ל. אם שתיים מהטענות הבאות מתקיימות, גם השלישית מתקיימת:
    + $T$ חח"ע,
    + $T$ על,
    + $dim V = dim W$.
  ] <two-of-three-maps>
  #proof[
    - $(1)+(2) => (3)$: נובע מיידית מהמסקנה הקודמת.
    - $(1)+(3) => (2)$: מ - (1), $dim(ker T) = 0$, ולכן מ - @dim-thm-2 ומ - (3): $dim(img T) = dim V = dim W$. כיוון ש - $img(T)$ תת-מרחב של $W$, נקבל $img(T) = W$, כלומר $T$ על.
    - $(2)+(3) => (1)$: מ - (2), $dim(img T) = dim W$, ולכן מ - @dim-thm-2 ומ - (3): $dim(ker T) = dim V - dim W = 0$, כלומר $ker(T) = {0_V}$, ומכאן ש - $T$ חח"ע.
  ]
  #proposition[הרכבת ה"ל היא ה"ל][
    יהיו $S: U -> V$ ו - $T: V -> W$ ה"ל. אזי $T compose S : U -> W$ היא ה"ל.
    #proof[
      לכל $u_1, u_2 in U$ ו - $c in F$:
      $ (T compose S)(u_1 + u_2) = T(S(u_1) + S(u_2)) = T(S(u_1)) + T(S(u_2)) = (T compose S)(u_1) + (T compose S)(u_2), $
      $ (T compose S)(c u_1) = T(c S(u_1)) = c T(S(u_1)) = c (T compose S)(u_1). $
    ]
  ]
  #definition[איזומורפיזם][
    העתקה ליניארית $T: V -> W$ נקראת *איזומורפיזם* אם קיימת העתקה ליניארית $S: W -> V$ כך ש - $S compose T = id_V$ ו - $T compose S = id_W$.
  ]
  #theorem[
    ה"ל $T: V -> W$ היא איזומורפיזם אמ"ם היא *חח"ע ועל*.
    #proof[
      *$arrow.double.r$:* אם $T$ איזומורפיזם, היא פונקציה הפיכה ולכן חח"ע ועל.

      *$arrow.double.l$:* נניח ש - $T$ ליניארית, חח"ע ועל. אז קיימת הפונקציה ההופכית $T^(-1): W -> V$. נראה שהיא ליניארית:
      + יהיו $w_1, w_2 in W$, ונסמן $v_1 = T^(-1)(w_1), v_2 = T^(-1)(w_2)$. אז $T(v_1 + v_2) = w_1 + w_2$. נפעיל $T^(-1)$ על שני האגפים ונקבל $T^(-1)(w_1 + w_2) = v_1 + v_2 = T^(-1)(w_1) + T^(-1)(w_2)$.
      + יהיו $c in F, w in W$, ונסמן $v = T^(-1)(w)$. אז $T(c v) = c w$. נפעיל $T^(-1)$ ונקבל $T^(-1)(c w) = c v = c T^(-1)(w)$.
    ]
    #informal[
      בהקלטה 16 ההוכחה נקטעת ממש בסופה; ההמשך הושלם כאן במלואו.
    ]
  ]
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
    יהיו $V,W$ מ"ו נ"ס מעל $F$, $cal(B), cal(C)$ בסיסים של $V, W$ בהתאמה. $T, T' : V -> W$ ה"ל כך ש - $[T]_cal(C) ^cal(B) = [T']_cal(C) ^cal(B)$. אז $T = T'$. 
] <rep-mat-unique>
#proof[
    נסמן $cal(B) = (v_1, ..., v_n)$. מאחר ש - $[T]_cal(C) ^cal(B) = [T']_cal(C) ^cal(B)$.
]
#ai[
  #proof[
    *(השלמת ההוכחה)* נסמן $cal(B) = (v_1, doh, v_n)$. מאחר ש - $[T]_cal(C)^cal(B) = [T']_cal(C)^cal(B)$, העמודות של שתי המטריצות שוות, כלומר לכל $i in [n]$:
    $ [T(v_i)]_cal(C) = [T'(v_i)]_cal(C). $
    מיחידות ההצגה לפי הבסיס $cal(C)$ (מאחר ש - $omega_cal(C)$ חח"ע), מתקיים $T(v_i) = T'(v_i)$ לכל $i in [n]$. לפי @thm-transformations-basis (יחידות ה"ל הנקבעת על בסיס), נובע ש - $T = T'$.
  ]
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
        
    #align(center, box({
      set text(dir: ltr)
      diagram(
        spacing: (34mm, 24mm),
        node((0, 0), $V$),
        node((1, 0), $W$),
        node((0, 1), $F^n$),
        node((1, 1), $F^m$),
        edge((0, 0), (1, 0), "->", $T$),
        edge((0, 1), (1, 1), "->", $T_A$, label-side: right),
        edge((0, 0), (0, 1), "->", $omega_cal(B)$, shift: 6pt, label-side: right, label-sep: 4pt),
        edge((0, 1), (0, 0), "->", $tau_cal(B)$, shift: 6pt, label-side: left, label-sep: 4pt),
        edge((1, 0), (1, 1), "->", $omega_cal(C)$, shift: -6pt, label-side: left, label-sep: 4pt),
        edge((1, 1), (1, 0), "->", $tau_cal(C)$, shift: -6pt, label-side: right, label-sep: 4pt),
      )
    }))
]
#ai[
  #informal[
    מכאן ואילך (המשך סעיף 3.1 וסעיפים 3.2–3.5) משלים את החומר שאחרי סעיף 3.1 ב - PDF על בסיס הקלטות 19 (חלק ב'), 21, 22 ו - 24. (הקלטה 23 היא קטע אודיו פגום/לא קשור ואינה כלולה.)
  ]
  #proposition[הדיאגרמה הקומוטטיבית][
    יהיו $V, W$ מ"ו נ"ס עם בסיסים $cal(B)$ (באורך $n$) ו - $cal(C)$ (באורך $m$), תהי $T: V -> W$ ה"ל, ונסמן $A = [T]_cal(C)^cal(B) in M_(m times n)(F)$. אז מתקיים:
    + $omega_cal(C) compose T = T_A compose omega_cal(B)$,
    + $T = tau_cal(C) compose T_A compose omega_cal(B)$.
    #align(center, box({
      set text(dir: ltr)
      diagram(
        spacing: (34mm, 24mm),
        node((0, 0), $V$),
        node((1, 0), $W$),
        node((0, 1), $F^n$),
        node((1, 1), $F^m$),
        edge((0, 0), (1, 0), "->", $T$),
        edge((0, 1), (1, 1), "->", $T_A$, label-side: right),
        edge((0, 0), (0, 1), "->", $omega_cal(B)$, shift: 6pt, label-side: right, label-sep: 4pt),
        edge((0, 1), (0, 0), "->", $tau_cal(B)$, shift: 6pt, label-side: left, label-sep: 4pt),
        edge((1, 0), (1, 1), "->", $omega_cal(C)$, shift: -6pt, label-side: left, label-sep: 4pt),
        edge((1, 1), (1, 0), "->", $tau_cal(C)$, shift: -6pt, label-side: right, label-sep: 4pt),
      )
    }))
    #proof[
      + לכל $v in V$, לפי המשפט $[T(v)]_cal(C) = [T]_cal(C)^cal(B) [v]_cal(B)$:
        $ (omega_cal(C) compose T)(v) = [T(v)]_cal(C) = A [v]_cal(B) = T_A (omega_cal(B) (v)) = (T_A compose omega_cal(B))(v). $
      + נרכיב את (1) משמאל ב - $tau_cal(C) = omega_cal(C)^(-1)$ ונקבל $T = tau_cal(C) compose T_A compose omega_cal(B)$.
    ]
  ]
  #corollary[תרגום תכונות בין $T$ ל - $T_A$][
    - $omega_cal(B) (ker T) = ker T_A$ ו - $omega_cal(C) (img T) = img T_A$.
    - $T$ חח"ע $<=>$ $T_A$ חח"ע $<=>$ ל - $A x = vz$ רק הפתרון הטריוויאלי.
    - $T$ על $<=>$ $T_A$ על $<=>$ לכל $b in F^m$ קיים פתרון ל - $A x = b$.
    - בפרט, $dim(ker T) = dim(ker T_A)$ ו - $dim(img T) = dim(img T_A)$.
  ]
]

== כפל מטריצות
#ai[
  #definition[כפל מטריצות][
    יהיו $B in M_(k times m)(F)$ ו - $A in M_(m times n)(F)$ עם עמודות $C_1, doh, C_n in F^m$ של $A$. *המכפלה* $B A in M_(k times n)(F)$ מוגדרת להיות המטריצה שעמודותיה הן:
    $ B A = mat(B C_1, B C_2, doh, B C_n). $
  ]
  #theorem[
    עבור $B in M_(k times m)(F)$ ו - $A in M_(m times n)(F)$, מתקיים:
    $ T_(B A) = T_B compose T_A. $
  ] <matrix-mult-comp>
  #proof[
    נסמן $D = B A$. לכל $i in [n]$:
    $ T_D (e_i) = D e_i = B C_i = B (A e_i) = T_B (T_A (e_i)) = (T_B compose T_A)(e_i). $
    לפי @thm-transformations-basis, נובע $T_(B A) = T_B compose T_A$.
  ]
]

== תכונות כפל מטריצות, מטריצות ריבועיות והפיכות
#ai[
  #theorem[המטריצה המייצגת של הרכבה][
    יהיו $U, V, W$ מ"ו נ"ס עם בסיסים $cal(B), cal(C), cal(D)$ בהתאמה, ויהיו $S: U -> V$ ו - $T: V -> W$ ה"ל. אזי:
    $ [T compose S]_cal(D)^cal(B) = [T]_cal(D)^cal(C) dot [S]_cal(C)^cal(B). $
  ] <rep-mat-comp>
  #proof[
    נסמן $cal(B) = (u_1, doh, u_n)$. העמודה ה - $j$ של אגף שמאל היא $[(T compose S)(u_j)]_cal(D) = [T(S(u_j))]_cal(D)$.
    לפי הגדרת כפל מטריצות, העמודה ה - $j$ של אגף ימין היא $[T]_cal(D)^cal(C) [S(u_j)]_cal(C)$, שלפי משפט הכפל במטריצה מייצגת שווה בדיוק ל - $[T(S(u_j))]_cal(D)$. לכן כל העמודות שוות.
  ]
  #property[תכונות של כפל מטריצות][
    + *אי-קומוטטיביות:* באופן כללי $A B != B A$. לדוגמה, עבור $A = mat(0, 1; 0, 0)$ ו - $B = mat(0, 0; 0, 1)$ מתקיים $A B = mat(0, 1; 0, 0) != mat(0, 0; 0, 0) = B A$.
    + *אסוציאטיביות:* אם $C in M_(l times k)(F), B in M_(k times m)(F), A in M_(m times n)(F)$, אז $C(B A) = (C B)A$.
    + *מטריצת היחידה:* לכל $B in M_(k times m)(F)$ ו - $A in M_(m times n)(F)$ מתקיים $B I_m = B$ ו - $I_m A = A$.
    + *נוסחת האיבר:* עבור $B = (b_(i,k)) in M_(r times m)(F)$ ו - $A = (a_(k,j)) in M_(m times n)(F)$:
      $ (B A)_(i,j) = sum_(k=1)^m b_(i,k) a_(k,j). $
    + *שורת אפס ועמודת אפס:* עמודת אפס ה - $j$ ב - $A$ גוררת עמודת אפס ה - $j$ ב - $B A$ (כי $B vz = vz$); שורת אפס ה - $i$ ב - $B$ גוררת שורת אפס ה - $i$ ב - $B A$ (מנוסחת האיבר).
  ]
  #proof[
    *(הוכחת אסוציאטיביות):* לפי @matrix-mult-comp ואסוציאטיביות הרכבת פונקציות:
    $ T_(C(B A)) = T_C compose T_(B A) = T_C compose (T_B compose T_A) = (T_C compose T_B) compose T_A = T_(C B) compose T_A = T_((C B)A). $
    מאחר ש - $[T_M]_cal(E)^cal(E) = M$, נובע מ - @rep-mat-unique ש - $C(B A) = (C B)A$.
  ]
  #definition[הופכית הדדית][
    מטריצות ריבועיות $A, B in M_(n times n)(F)$ נקראות *הופכיות זו של זו* אם $A B = I_n$ וגם $B A = I_n$.
  ]
  #proposition[יחידות ההופכית][
    יהיו $A, B, C in M_(n times n)(F)$. אם $B A = I_n$ וגם $A C = I_n$, אז $B = C$.
    #proof[
      $ B = B I_n = B(A C) = (B A)C = I_n C = C. $
    ]
  ]
  #example[
    דוגמאות למטריצות שאינן הפיכות: מטריצת האפס $0_(n times n)$, כל מטריצה עם עמודת אפס (אז גם ל - $B A$ יש עמודת אפס ולכן $B A != I_n$), וכל מטריצה עם שורת אפס (אז גם ל - $A B$ יש שורת אפס ולכן $A B != I_n$).
  ]
]

== מטריצה הפיכה ומשפט השקילויות
#ai[
  #definition[מטריצה הפיכה][
    מטריצה $A in M_(n times n)(F)$ נקראת *הפיכה* אם קיימת $B in M_(n times n)(F)$ כך ש - $A B = B A = I_n$. המטריצה היחידה $B$ מסומנת $A^(-1)$ ונקראת *ההופכית* של $A$.
  ]
  #property[
    אם $A, B in M_(n times n)(F)$ הפיכות, אז $A B$ הפיכה ומתקיים $(A B)^(-1) = B^(-1) A^(-1)$.
    #proof[
      $(A B)(B^(-1) A^(-1)) = A(B B^(-1))A^(-1) = A I_n A^(-1) = I_n$, ובדומה $(B^(-1) A^(-1))(A B) = I_n$.
    ]
  ]
  #property[
    לכל מ"ו נ"ס $V$ עם בסיס $cal(B)$ באורך $n$, מתקיים $[id_V]_cal(B)^cal(B) = I_n$.
  ]
  #theorem[איזומורפיזם ומטריצה מייצגת הפיכה][
    יהיו $V, W$ מ"ו נ"ס עם בסיסים $cal(B), cal(C)$ בהתאמה, ותהי $T: V -> W$ ה"ל.
    + אם $T$ איזומורפיזם עם הופכית $S = T^(-1)$, אז $[T]_cal(C)^cal(B)$ ו - $[S]_cal(B)^cal(C)$ הופכיות זו של זו (ובפרט $[T^(-1)]_cal(B)^cal(C) = ([T]_cal(C)^cal(B))^(-1)$).
    + $T$ איזומורפיזם אמ"ם $[T]_cal(C)^cal(B)$ מטריצה הפיכה.
  ]
  #proof[
    + לפי @rep-mat-comp: $[S]_cal(B)^cal(C) [T]_cal(C)^cal(B) = [S compose T]_cal(B)^cal(B) = [id_V]_cal(B)^cal(B) = I_n$, ובדומה $[T]_cal(C)^cal(B) [S]_cal(B)^cal(C) = [id_W]_cal(C)^cal(C) = I_m$.
    + *($arrow.double.r$):* נובע מ - (1).
      *($arrow.double.l$):* נניח ש - $A = [T]_cal(C)^cal(B) in M_(n times n)(F)$ הפיכה עם הופכית $B = A^(-1)$. לפי טענת הקיום (הטענה שאחרי @rep-mat-unique), קיימת ה"ל $S: W -> V$ כך ש - $[S]_cal(B)^cal(C) = B$. אז $[S compose T]_cal(B)^cal(B) = B A = I_n = [id_V]_cal(B)^cal(B)$ ו - $[T compose S]_cal(C)^cal(C) = A B = I_n = [id_W]_cal(C)^cal(C)$. לפי @rep-mat-unique, $S compose T = id_V$ ו - $T compose S = id_W$, ולכן $T$ איזומורפיזם.
  ]
  #theorem[משפט השקילויות למטריצות הפיכות][
    עבור $A in M_(n times n)(F)$, התנאים הבאים שקולים:
    + $A$ הפיכה.
    + לכל $b in F^n$ למערכת $A x = b$ יש פתרון *יחיד* (והוא $x = A^(-1) b$).
    + למערכת ההומוגנית $A x = vz$ יש פתרון *יחיד* ($x = vz$).
    + לכל $b in F^n$ למערכת $A x = b$ *קיים* פתרון.
    + עמודות $A$ בת"ל ב - $F^n$.
    + עמודות $A$ פורשות את $F^n$.
    + עמודות $A$ הן בסיס של $F^n$.
  ] <invertible-equiv>
  #proof[
    נתבונן ב - $T_A : F^n -> F^n$, שמימד תחומה וטווחה שווים ($n$) והמטריצה המייצגת שלה לפי $cal(E)$ היא $A$.
    - $(1) <=> T_A$ איזומורפיזם $<=> T_A$ חח"ע ועל $<=> (2)$.
    - $(3) <=> ker(T_A) = {vz} <=> T_A$ חח"ע (לפי @inj-surj-criteria).
    - $(4) <=> img(T_A) = F^n <=> T_A$ על.
    - לפי @two-of-three-maps (כי $dim F^n = dim F^n$), מתקיים $(3) <=> (4) <=> (T_A " חח\"ע ועל") <=> (1)$.
    - $(5) <=> (3)$ ו - $(6) <=> (4)$ לפי האפיונים של ת"ל ושל $Span(C_1, doh, C_n)$, ו - $(7) <=> (5) and (6)$.
  ]
  #proposition[הפיכות מצד אחד מספיקה][
    יהיו $A, B in M_(n times n)(F)$. אם $B A = I_n$, אז $A B = I_n$ (ובפרט $A, B$ הפיכות).
    #proof[
      נראה של - $A x = vz$ יש פתרון יחיד: אם $A x = vz$, נכפיל משמאל ב - $B$ ונקבל $x = I_n x = (B A) x = B(A x) = B vz = vz$. לכן לפי @invertible-equiv, $A$ הפיכה. כעת נכפיל את $B A = I_n$ מימין ב - $A^(-1)$:
      $ B = B I_n = B(A A^(-1)) = (B A) A^(-1) = I_n A^(-1) = A^(-1), $
      ולכן $A B = A A^(-1) = I_n$.
    ]
    #informal[
      בהקלטה 22 ההוכחה נקטעת בתחילת השלב של "נראה של - $A x = vz$ יש פתרון יחיד"; ההמשך הושלם כאן במלואו.
    ]
  ]
]

== מטריצות אלמנטריות ואלגוריתם גאוס-ז'ורדן
#ai[
  תהי $epsilon$ פש"א על מטריצות בעלות $m$ שורות. נסמן ב - $epsilon(A)$ את המטריצה המתקבלת מהפעלת $epsilon$ על $A in M_(m times n)(F)$.
  #property[
    ההעתקה $T_epsilon : F^m -> F^m$ (הפעלת $epsilon$ על עמודות) היא ה"ל, והמטריצה המייצגת שלה לפי הבסיס הסטנדרטי היא $epsilon(I_m)$.
    #proof[
      בדיקה ישירה עבור כל שלושת סוגי הפש"א מראה ש - $epsilon(u + v) = epsilon(u) + epsilon(v)$ ו - $epsilon(c u) = c epsilon(u)$. לכן העמודה ה - $k$ של $[T_epsilon]_cal(E)^cal(E)$ היא $T_epsilon (e_k) = epsilon(e_k)$, שהיא בדיוק העמודה ה - $k$ של $epsilon(I_m)$.
    ]
  ]
  #definition[מטריצה אלמנטרית][
    מטריצה $E in M_(m times m)(F)$ נקראת *מטריצה אלמנטרית* אם קיימת פש"א $epsilon$ כך ש - $E = epsilon(I_m)$.
  ]
  #lemma[
    לכל פש"א $epsilon$ ולכל מטריצה $A in M_(m times n)(F)$:
    $ epsilon(A) = epsilon(I_m) dot A. $
  ] <elem-lemma>
  #proof[
    נסמן ב - $C_1, doh, C_n in F^m$ את עמודות $A$. העמודה ה - $j$ של $epsilon(A)$ היא $epsilon(C_j) = T_epsilon (C_j)$, והעמודה ה - $j$ של $epsilon(I_m) A$ היא $epsilon(I_m) C_j = T_epsilon (C_j)$. לכן המטריצות שוות.
  ]
  #proposition[
    + כל מטריצה אלמנטרית $E = epsilon(I_m)$ היא הפיכה, וההופכית שלה היא $E^(-1) = delta(I_m)$, כאשר $delta = epsilon^(-1)$ היא הפש"א ההופכית.
    + כל מכפלה סופית של מטריצות אלמנטריות היא הפיכה.
    #proof[
      מ - @elem-lemma: $delta(I_m) epsilon(I_m) = delta(epsilon(I_m)) = I_m$ ו - $epsilon(I_m) delta(I_m) = epsilon(delta(I_m)) = I_m$. סעיף (2) נובע מכך שמכפלה סופית של הפיכות היא הפיכה.
    ]
  ]
  #theorem[
    אם $A, B in M_(m times n)(F)$ שקולות שורה כך ש - $B = epsilon_k (doh epsilon_1 (A) doh)$, אז קיימת מטריצה הפיכה $P in M_(m times m)(F)$ כך ש - $B = P A$, ומתקיים $P = epsilon_k (doh epsilon_1 (I_m) doh)$ (הפעלת אותן פש"א באותו סדר על $I_m$).
    #proof[
      מ - @elem-lemma בהפעלה חוזרת:
      $ B = epsilon_k (I_m) doh epsilon_1 (I_m) A = P A. $
      כל גורם הוא מטריצה אלמנטרית ולכן $P$ הפיכה, ובנוסף $epsilon_k (doh epsilon_1 (I_m) doh) = epsilon_k (I_m) doh epsilon_1 (I_m) I_m = P$.
    ]
  ]
  #example(title: "דוגמה פתורה (גאוס-ז'ורדן, " + $3 times 2$ + ")")[
    נמצא $R$ מדורגת מצומצמת ו - $P$ הפיכה כך ש - $R = P A$ עבור $A = mat(1, 2; 2, 5; 3, 6)$:
    $ mat(1, 2, 1, 0, 0; 2, 5, 0, 1, 0; 3, 6, 0, 0, 1; augment: #2)
      ero(R_2 -> R_2 - 2R_1 \, space R_3 -> R_3 - 3R_1)
      mat(1, 2, 1, 0, 0; 0, 1, -2, 1, 0; 0, 0, -3, 0, 1; augment: #2)
      ero(R_1 -> R_1 - 2R_2)
      mat(1, 0, 5, -2, 0; 0, 1, -2, 1, 0; 0, 0, -3, 0, 1; augment: #2). $
    לכן $R = mat(1, 0; 0, 1; 0, 0)$ ו - $P = mat(5, -2, 0; -2, 1, 0; -3, 0, 1)$. בדיקה: $P A = R$.
    #informal[
      המטריצה הספציפית $3 times 2$ מהלוח בהקלטה 24 לא נשמעה במלואה; זוהי דוגמה מאומתת באותם מימדים המדגימה את אותה שיטה.
    ]
  ]
  #lemma[
    מטריצה ריבועית מדורגת מצומצמת $R in M_(m times m)(F)$ היא הפיכה אמ"ם $R = I_m$.
    #proof[
      אם $R = I_m$ היא הפיכה. אחרת, מאחר ש - $R$ ריבועית ומדורגת מצומצמת ושונה מ - $I_m$, יש בה פחות מ - $m$ איברים מובילים, ולכן השורה האחרונה שלה היא שורת אפס — ומכאן שאינה הפיכה.
    ]
  ]
  #theorem[אלגוריתם גאוס-ז'ורדן למציאת הופכית][
    תהי $A in M_(m times m)(F)$ ותהי $R$ מדורגת מצומצמת ששקולת שורה ל - $A$, עם $P$ הפיכה כך ש - $R = P A$. אזי:
    + $A$ הפיכה אמ"ם $R = I_m$.
    + אם $R = I_m$, אז $P = A^(-1)$.
    #proof[
      אם $A$ הפיכה, אז $R = P A$ הפיכה (מכפלת הפיכות), ולכן מהלמה $R = I_m$. הפוך: אם $R = I_m$, אז $P A = I_m$, ולכן $A$ הפיכה ו - $P = A^(-1)$.
    ]
  ]
  #theorem[פירוק לגורמים אלמנטריים][
    מטריצה ריבועית $A in M_(m times m)(F)$ הפיכה אמ"ם היא מכפלה סופית של מטריצות אלמנטריות.
    #proof[
      *$arrow.double.l$:* מכפלה סופית של מטריצות אלמנטריות הפיכה.
      *$arrow.double.r$:* אם $A$ הפיכה, מהמשפט הקודם קיימות מטריצות אלמנטריות $E_1, doh, E_k$ כך ש - $E_k doh E_1 A = I_m$. נכפיל משמאל ב - $E_1^(-1) doh E_k^(-1)$ ונקבל $A = E_1^(-1) doh E_k^(-1)$, מכפלה סופית של מטריצות אלמנטריות.
    ]
  ]
]


=== דרגה של ה"ל

#ai[
  #informal[
    חלק זה מסכם את ההרצאה על שחלוף מטריצות, מטריצות סימטריות, ודרגה של העתקה ליניארית ומטריצה (מתוך התמליל `GenerateSRT-5.ashx.txt`). הקלטות התרגול (`GenerateSRT-4.ashx.txt`) וסדנת הרגלי הלמידה (`GenerateSRT-6.ashx.txt`) לא נכללו מאחר שהסיכום מוקדש להרצאות בלבד.
  ]

  ==== שחלוף מטריצות ומטריצות סימטריות
  #definition[שחלוף של מטריצה][
    תהי $A = (a_(i,j)) in M_(m times n)(FF)$. *המטריצה המשוחלפת* של $A$, המסומנת $A^t in M_(n times m)(FF)$, מוגדרת ע"י החלפת שורות בעמודות:
    $ (A^t)_(i,j) = a_(j,i) quad forall i in [n], space j in [m]. $
  ]

  #property[
    לכל $A in M_(m times n)(FF)$ מתקיים $(A^t)^t = A$.
    #proof[
      המטריצות $(A^t)^t$ ו - $A$ שתיהן מסדר $m times n$, ולכל $i in [m], j in [n]$:
      $ ((A^t)^t)_(i,j) = (A^t)_(j,i) = a_(i,j). $
    ]
  ]

  #proposition[שחלוף של מכפלת מטריצות][
    תהיינה $B in M_(l times m)(FF)$ ו - $A in M_(m times n)(FF)$. אזי:
    $ (B A)^t = A^t B^t. $
  ] <transpose-prod>
  #proof[
    ראשית נבדוק גדלים: $B A in M_(l times n)(FF)$ ולכן $(B A)^t in M_(n times l)(FF)$. מצד שני $A^t in M_(n times m)(FF)$ ו - $B^t in M_(m times l)(FF)$, ולכן גם $A^t B^t in M_(n times l)(FF)$.
    כעת, לכל $i in [n]$ ו - $j in [l]$ מתקיים:
    $ ((B A)^t)_(i,j) = (B A)_(j,i) = sum_(k=1)^m B_(j,k) A_(k,i) = sum_(k=1)^m A_(k,i) B_(j,k) = sum_(k=1)^m (A^t)_(i,k) (B^t)_(k,j) = (A^t B^t)_(i,j). $
    מכיוון שכל הכניסות שוות, $(B A)^t = A^t B^t$.
  ]

  #corollary[שורות של מכפלת מטריצות][
    תהיינה $B in M_(l times m)(FF)$ ו - $A in M_(m times n)(FF)$. לכל $i in [l]$, נסמן ב - $R_i in M_(1 times m)(FF)$ את השורה ה - $i$ של $B$. אזי השורה ה - $i$ של $B A$ היא $R_i A$. בפרט, אם $R_i$ שורת אפסים אז גם השורה ה - $i$ של $B A$ היא שורת אפסים.
    #proof[
      השורה ה - $i$ של $B A$ (כמטריצת $1 times n$) שווה לשחלוף של העמודה ה - $i$ של $(B A)^t = A^t B^t$. העמודה ה - $i$ של $A^t B^t$ היא $A^t C_i$, כאשר $C_i = R_i^t$ היא העמודה ה - $i$ של $B^t$. לכן:
      $ (A^t R_i^t)^t = (R_i^t)^t (A^t)^t = R_i A. $
    ]
  ]

  #proposition[שחלוף של מטריצה הפיכה][
    תהי $A in M_(n times n)(FF)$ מטריצה הפיכה עם הפוכה $B = A^(-1)$. אזי $A^t$ הפיכה ומתקיים:
    $ (A^t)^(-1) = (A^(-1))^t = B^t. $
  ] <transpose-inv>
  #proof[
    לפי @transpose-prod:
    $ A^t B^t = (B A)^t = I_n^t = I_n, quad B^t A^t = (A B)^t = I_n^t = I_n. $
    לכן $B^t$ היא ההופכית של $A^t$.
  ]

  #definition[מטריצה סימטרית][
    מטריצה ריבועית $A in M_(n times n)(FF)$ נקראת *סימטרית* אם $A^t = A$.
  ]

  #proposition[הופכית של מטריצה סימטרית][
    אם $A in M_(n times n)(FF)$ סימטרית והפיכה, אז גם $A^(-1)$ סימטרית.
    #proof[
      נסמן $B = A^(-1)$. לפי @transpose-inv, $(A^t)^(-1) = B^t$. מאחר ש - $A$ סימטרית ($A^t = A$), נקבל:
      $ B^t = (A^t)^(-1) = A^(-1) = B. $
      לכן $B = A^(-1)$ סימטרית.
    ]
  ]

  #example(title: "מכפלת מטריצות סימטריות אינה בהכרח סימטרית")[
    המטריצות $A = mat(1, 0; 0, 2)$ ו - $B = mat(0, 1; 1, 0)$ שתיהן סימטריות, אולם:
    $ A B = mat(0, 1; 2, 0), $
    שאינה סימטרית (כי $(A B)_(1,2) = 1 != 2 = (A B)_(2,1)$).
  ]

  ==== תמונה, גרעין ודרגה של הרכבה
  #lemma[תמונה וגרעין של הרכבה][
    יהיו $U, V, W$ מ"ו מעל $FF$ (לא בהכרח נ"ס), ותהיינה $S: U -> V$ ו - $T: V -> W$ העתקות ליניאריות. אזי:
    + $img(T compose S) subset.eq img(T)$.
    + אם $S$ על, אז $img(T compose S) = img(T)$.
    + $ker(S) subset.eq ker(T compose S)$.
    + אם $T$ חח"ע, אז $ker(T compose S) = ker(S)$.
  ] <img-ker-comp>
  #proof[
    + יהי $w in img(T compose S)$. קיים $u in U$ כך ש - $w = T(S(u))$. נסמן $v = S(u) in V$, ואז $w = T(v) in img(T)$.
    + ההכלה $img(T compose S) subset.eq img(T)$ נתונה מסעיף 1. בכיוון ההפוך, יהי $w in img(T)$; קיים $v in V$ כך ש - $w = T(v)$. מאחר ש - $S$ על, קיים $u in U$ כך ש - $S(u) = v$, ולכן $w = T(S(u)) in img(T compose S)$.
    + יהי $u in ker(S)$, כלומר $S(u) = 0_V$. אז $(T compose S)(u) = T(S(u)) = T(0_V) = 0_W$, ולכן $u in ker(T compose S)$.
    + ההכלה $ker(S) subset.eq ker(T compose S)$ נתונה מסעיף 3. בכיוון ההפוך, יהי $u in ker(T compose S)$, כלומר $T(S(u)) = 0_W = T(0_V)$. מאחר ש - $T$ חח"ע, נובע ש - $S(u) = 0_V$, ולכן $u in ker(S)$.
  ]

  #definition[דרגה של העתקה ליניארית][
    יהיו $V, W$ מ"ו נ"ס מעל $FF$ ותהי $T: V -> W$ ה"ל. *הדרגה* של $T$ מוגדרת ע"י:
    $ rk(T) = dim(img(T)). $
  ]

  #proposition[דרגה של הרכבה][
    יהיו $U, V, W$ מ"ו נ"ס מעל $FF$, ותהיינה $S: U -> V$ ו - $T: V -> W$ ה"ל. אזי:
    + $rk(T compose S) <= rk(T)$.
    + אם $S$ על, אז $rk(T compose S) = rk(T)$.
    + $rk(T compose S) <= rk(S)$.
    + אם $T$ חח"ע, אז $rk(T compose S) = rk(S)$.
  ] <rk-comp>
  #proof[
    + לפי @img-ker-comp (1), $img(T compose S) subset.eq img(T)$, ולכן $rk(T compose S) = dim(img(T compose S)) <= dim(img(T)) = rk(T)$.
    + לפי @img-ker-comp (2), אם $S$ על אז $img(T compose S) = img(T)$, ולכן $rk(T compose S) = rk(T)$.
    + לפי @img-ker-comp (3), $ker(S) subset.eq ker(T compose S)$, ולכן $dim(ker(S)) <= dim(ker(T compose S))$. ממשפט המימדים השני (@dim-thm-2) המופעל על $S$ ועל $T compose S$ (ששניהם בעלי אותו תחום $U$):
      $ rk(T compose S) = dim(U) - dim(ker(T compose S)) <= dim(U) - dim(ker(S)) = rk(S). $
    + לפי @img-ker-comp (4), אם $T$ חח"ע אז $ker(T compose S) = ker(S)$, ולכן אי-השוויון בהוכחת סעיף 3 הופך לשוויון: $rk(T compose S) = rk(S)$.
  ]

  #corollary[
    בהנחות @rk-comp מתקיים $rk(T compose S) <= min(rk(T), rk(S))$.
  ]

  #corollary[שמירות דרגה בהרכבה עם איזומורפיזמים][
    יהיו $U, V, W, X$ מ"ו נ"ס מעל $FF$, תהי $T: V -> W$ ה"ל, ויהיו $S: U -> V$ ו - $Y: W -> X$ איזומורפיזמים. אזי:
    $ rk(Y compose T compose S) = rk(T). $
    #proof[
      מאחר ש - $Y$ חח"ע, לפי @rk-comp (4) מתקיים $rk(Y compose (T compose S)) = rk(T compose S)$. מאחר ש - $S$ על, לפי @rk-comp (2) מתקיים $rk(T compose S) = rk(T)$.
    ]
  ] <rk-iso-inv>

  ==== דרגה של מטריצה
  #definition[דרגה של מטריצה][
    תהי $A in M_(m times n)(FF)$ עם עמודות $C_1, doh, C_n in FF^m$. *הדרגה* של $A$ מוגדרת ע"י:
    $ rk(A) = dim(Span(C_1, doh, C_n)). $
  ]

  #proposition[
    לכל $A in M_(m times n)(FF)$ מתקיים $rk(T_A) = rk(A)$.
    #proof[
      נסמן את עמודות $A$ ב - $C_1, doh, C_n in FF^m$. לכל $j in [n]$ מתקיים $T_A (e_j) = A e_j = C_j$. מאחר ש - $(e_1, doh, e_n)$ בסיס של $FF^n$, לפי @im-span-prop:
      $ img(T_A) = Span(T_A (e_1), doh, T_A (e_n)) = Span(C_1, doh, C_n). $
      ולכן $rk(T_A) = dim(img(T_A)) = dim(Span(C_1, doh, C_n)) = rk(A)$.
    ]
  ] <rk-ta-eq-rk-a>

  #proposition[דרגה של ה"ל ושל מטריצה מייצגת][
    יהיו $V, W$ מ"ו נ"ס מעל $FF$ עם בסיסים $cal(B), cal(C)$ בהתאמה, ותהי $T: V -> W$ ה"ל. אזי:
    $ rk(T) = rk([T]_cal(C)^cal(B)). $
    #proof[
      נסמן $A = [T]_cal(C)^cal(B)$. מהדיאגרמה הקומוטטיבית, $T = tau_cal(C) compose T_A compose omega_cal(B)$. מאחר ש - $omega_cal(B)$ ו - $tau_cal(C)$ איזומורפיזמים, לפי @rk-iso-inv ו - @rk-ta-eq-rk-a:
      $ rk(T) = rk(tau_cal(C) compose T_A compose omega_cal(B)) = rk(T_A) = rk(A). $
    ]
  ]

  #proposition[שמירות דרגה בהכפלה במטריצות הפיכות][
    תהיינה $A in M_(m times m)(FF)$, $B in M_(l times m)(FF)$ ו - $C in M_(l times l)(FF)$ כך ש - $A$ ו - $C$ הפיכות. אזי:
    $ rk(C B A) = rk(B). $
    #proof[
      לפי @rk-ta-eq-rk-a ו - @matrix-mult-comp:
      $ rk(C B A) = rk(T_(C B A)) = rk(T_C compose T_B compose T_A). $
      מאחר ש - $A, C$ הפיכות, $T_A$ ו - $T_C$ איזומורפיזמים, ולכן לפי @rk-iso-inv מתקיים $rk(T_C compose T_B compose T_A) = rk(T_B) = rk(B)$.
    ]
  ]
]


    #proposition[
        תהיינה $A, B in M_(m times n) (FF)$ שקולות שורה. אז $rk(B) = rk(A)$ וגם $rk(B^t) = rk(A^t)$
    ]
#proof[
    קיימת $P in M_(m times m) (FF)$ הפיכה כך ש - $B = P A$. אז לפי הטענה הקודמת $rk(B) = rk(P A) = rk(A)$. בנוסף $P^t$ הפיכה ולכן:
    $ rk(B^t) = rk((P A)^t) = rk(A^t P^t) = rk(A^t) $
]
#proposition[
    תהי $R in M_(m times n) (FF)$ מדורגת-מצומצמת, בעלת $r$ איברים מובילים, המופיעים בעמודות $i_1 < i_2 < ... < i_r$. לכל $j in [n]$ נסמן ב - $C_j$ את העמודה ה - $j$ של $R$. אז $(e_1, ..., e_r) = (C_(i_1), ..., C_(i_r))$ מהווה בסיס של $Span(C_1, ..., C_n)$.
]
#proof[
    ברור כי $(e_1, ..., e_r)$ בת"ל וגם $Span(C_(i_1), ..., C_(i_r)) subset.eq Span(C_1, ..., C_n)$. ב - $(m-r)$ שורות התחתונות של $R$ אין איבר מוביל, ולכן הן שורות אפסים. לכל $j in [n]$ מתקיים כי $(m-r)$ הקואורדינטות האחרונות של $C_j$ הן אפסים. מכאן קיימים $a_1, ..., a_r in FF$ כך ש - $C_j = vec(a_1, dov, a_r, 0, dov, 0) = a_1 e_1 + ... + a_r e_r in Span(e_1, ..., e_r)$. לכן $Span(C_1, ..., C_n) subset.eq Span(e_1, ..., e_r) $.
]
#corollary[
    בהנחות הטענה, $rk(R) = r$.
]
#proposition[
    תהי $R in M_(m times n)(FF)$ מדורגת-מצומצמת בעלת $r$ איברים מובילים המופיעים בעמודות $i_1<...<i_r$. לכל $j in [m]$ נסמן ב - $D_j$ את העמודה ה - $j$ של $R^t$. אז $(D_1, ..., D_r)$ בסיס של $Span(D_1, ..., D_m)$.
]
#proof[
    אנחנו יודעים ש - $(m-r)$ השורות האחרונות של $R$ הן שורות האפסים. לכן $D_(r+1) = ... = D_m = vec(0,dov,0)$. לכן $Span(D_1, ..., D_r) = Span(D_1, ..., D_m)$. נתבונן בסדרה $(D_r, ..., D_1)$. לכל $k in [r]$ מתקיים $D_k cancel(in) Span(D_r, ..., D_(k+1))$, כי הקואורדינטה ה - $i_k$ של $D_k$ היא $1$, והקואורדינטה ה - $i_k$ של $D_r, ..., D_(k+1)$ היא $0$. לכן $(D_r,  ..., D_1)$ בת"ל, ולכן גם $(D_1, ..., D_r)$ בת"ל.
]
#corollary[
    בהנחות הטענה, $rk(R^t) = r$.   
]
#corollary[
    בהנחות הטענה, $rk(R^t) = rk(R)$
]
== משפט הדרגה (משפט המימדים השלישי)
#theorem[
    תהי $A in M_(m times n) (FF)$. אז $rk(A^t) = rk(A)$.
]
#proof[
    קיימת מטריצה מדורגת-מצומצמת $R in M_(m times n) (FF)$ אשר שקולת שורה ל - $A$. אז $rk(A^t) = rk(R^t) =rk(R) = rk(A)$.
]
== מטריצת מעבר בסיס
#definition[
    יהי $V$ מ"ו נ"ס מעל $F$. יהיו $cal(B), cal(C)$ בסיסים של $V$. אז המטריצה $[Id_V]_cal(C) ^cal(B)$ נקראת מטריצת מעבר בסיס מ - $cal(B)$ ל - $cal(C)$.
]
#informal[
    אם $cal(B) = (v_1, ..., v_n)$, אז לכל $j in [n]$ העמודה ה -$j$ של $[Id_V]_cal(C) ^cal(B)$ היא $[v_j]_cal(C) = [Id_V (v_j)]_cal(C)$. 
]
#ai[
  #informal[
    חלק זה משלים את יתרת ההרצאה מתוך התמליל `GenerateSRT-7.ashx.txt` (תכונות מטריצת מעבר בסיס, הטענה ההפוכה ודוגמת הנגד לשקילות שורה של משוחלפות).
  ]

  #remark[*דוגמת נגד: שקילות שורה אינה נשמרת בשחלוף.*
    אם $A, B in M_(m times n)(FF)$ שקולות שורה, מתקיים אמנם $rk(A^t) = rk(B^t)$, אך $A^t$ ו - $B^t$ *אינן* בהכרח שקולות שורה. לדוגמה:
    $ A = mat(1, 1; 1, 1) tilde.op mat(1, 1; 0, 0) = B. $
    לעומת זאת, המטריצות המשוחלפות הן:
    $ A^t = mat(1, 1; 1, 1), quad B^t = mat(1, 0; 1, 0). $
    העמודה השנייה של $B^t$ היא עמודת אפסים, ולכן לכל מטריצה $P in M_(2 times 2)(FF)$ העמודה השנייה של $P B^t$ נותרת אפסית ולא יכולה להשתוות לעמודה השנייה של $A^t$. לכן $A^t$ ו - $B^t$ אינן שקולות שורה.
  ]

  #property[תכונות מטריצת מעבר בסיס][
    יהי $V$ מ"ו נ"ס מעל $FF$ מממד $n$, ויהיו $cal(B), cal(C), cal(D)$ בסיסים של $V$. אזי:
    + *המרת קואורדינטות:* לכל $v in V$ מתקיים $[Id_V]_cal(C)^cal(B) [v]_cal(B) = [v]_cal(C)$.
    + *מעבר לבסיס הסטנדרטי:* אם $V = FF^n$, $cal(B) = (v_1, doh, v_n)$ בסיס של $FF^n$ ו - $cal(E)$ הבסיס הסטנדרטי, אז העמודה ה - $j$ של $[Id_(FF^n)]_cal(E)^cal(B)$ היא $v_j$ (לכל $j in [n]$).
    + *זהות:* $[Id_V]_cal(B)^cal(B) = I_n$.
    + *הרכבת מעברים:* $[Id_V]_cal(D)^cal(B) = [Id_V]_cal(D)^cal(C) [Id_V]_cal(C)^cal(B)$.
    + *הפיכות:* $[Id_V]_cal(C)^cal(B)$ ו - $[Id_V]_cal(B)^cal(C)$ הופכיות זו לזו, כלומר:
      $ ([Id_V]_cal(C)^cal(B))^(-1) = [Id_V]_cal(B)^cal(C). $
  ]
  #proof[
    + מהגדרת המטריצה המייצגת, $[Id_V]_cal(C)^cal(B) [v]_cal(B) = [Id_V (v)]_cal(C) = [v]_cal(C)$.
    + לכל $v in FF^n$ מתקיים $[v]_cal(E) = v$. לכן העמודה ה - $j$ של $[Id_(FF^n)]_cal(E)^cal(B)$ היא $[Id_(FF^n)(v_j)]_cal(E) = [v_j]_cal(E) = v_j$.
    + לכל $j in [n]$, העמודה ה - $j$ של $[Id_V]_cal(B)^cal(B)$ היא $[v_j]_cal(B) = e_j$, שהן בדיוק עמודות מטריצת היחידה $I_n$.
    + מאחר ש - $Id_V = Id_V compose Id_V$, לפי @rep-mat-comp:
      $ [Id_V]_cal(D)^cal(B) = [Id_V compose Id_V]_cal(D)^cal(B) = [Id_V]_cal(D)^cal(C) [Id_V]_cal(C)^cal(B). $
    + בהצבת $cal(D) = cal(B)$ בסעיף 4 ובשימוש בסעיף 3 נקבל $[Id_V]_cal(B)^cal(C) [Id_V]_cal(C)^cal(B) = [Id_V]_cal(B)^cal(B) = I_n$, ובאופן סימטרי $[Id_V]_cal(C)^cal(B) [Id_V]_cal(B)^cal(C) = I_n$.
  ]

  #corollary[
    כל מטריצת מעבר בסיס $[Id_V]_cal(C)^cal(B)$ היא הפיכה.
  ]

  #proposition[הטענה ההפוכה: כל מטריצה הפיכה היא מטריצת מעבר בסיס][
    יהי $V$ מ"ו נ"ס מעל $FF$ מממד $n$, יהי $cal(C) = (w_1, doh, w_n)$ בסיס של $V$, ותהי $P in M_(n times n)(FF)$ מטריצה הפיכה. אזי קיים בסיס $cal(B) = (v_1, doh, v_n)$ של $V$ כך ש - $[Id_V]_cal(C)^cal(B) = P$.
  ]
  #proof[
    לכל $j in [n]$, נסמן ב - $C_j in FF^n$ את העמודה ה - $j$ של $P$, ונגדיר $v_j = tau_cal(C)(C_j) in V$.
    מאחר ש - $P$ הפיכה, סדרת עמודותיה $(C_1, doh, C_n)$ היא בת"ל (לפי הקריטריונים להפיכות ב - @invertible-equiv). מאחר ש - $tau_cal(C): FF^n -> V$ היא איזומורפיזם, הפעלתה על סדרה בת"ל מחזירה סדרה בת"ל, ולכן $cal(B) = (v_1, doh, v_n)$ בת"ל ב - $V$.
    אורכה של הסדרה $cal(B)$ הוא $n = dim(V)$, ולכן לפי משפט 2 מתוך 3, $cal(B)$ הוא בסיס של $V$.
    לבסוף, לכל $j in [n]$, העמודה ה - $j$ של $[Id_V]_cal(C)^cal(B)$ היא:
    $ [v_j]_cal(C) = omega_cal(C)(v_j) = omega_cal(C)(tau_cal(C)(C_j)) = C_j, $
    כלומר בדיוק העמודה ה - $j$ של $P$. מכאן $[Id_V]_cal(C)^cal(B) = P$.
  ]
]
