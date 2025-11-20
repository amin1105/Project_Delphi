unit PROJECT_AKHIR_MUHAMMAD_AMIN_Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, jpeg;

type
  TForm1 = class(TForm)
    PaintBox1: TPaintBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;


var
  Form1: TForm1;
  CenterX, CenterY, R: Integer;
  Angle, i: Integer;
  Px, Py: array[0..2] of TPoint;


implementation


uses DateUtils;

{$R *.dfm}

procedure TForm1.BitBtn2Click(Sender: TObject);
begin
//exit
Close;
end;

procedure TForm1.BitBtn1Click(Sender: TObject);
begin
//image
With PaintBox1 do
begin



//penutup kepala
Canvas.Brush.Color := clnavy; // atau warna lainnya
Canvas.Polygon([
  Point(350,105), Point(372,105), Point(403,105), Point(427,105), Point(464,105),
  Point(483,105), Point(498,105), Point(517,105), Point(517,119), Point(498,118),
  Point(482,118), Point(466,118), Point(444,118), Point(431,119), Point(420,119),
  Point(402,120), Point(370,119), Point(349,117)
]);






Canvas.Polygon([
  Point(356,204), Point(368,205), Point(390,205), Point(404,205), Point(418,206),
  Point(435,205), Point(449,205), Point(460,205), Point(482,204), Point(499,204),
  Point(512,203), Point(523,203), Point(530,202), Point(539,200), Point(540,213),
  Point(525,215), Point(502,218), Point(476,220), Point(462,220), Point(448,221),
  Point(433,221), Point(413,222), Point(402,222), Point(386,221), Point(373,220),
  Point(364,218), Point(355,213)
]);

//bayangan rambut m
Canvas.Brush.Color:=clblack;
Canvas.Polygon([
  Point(380,62), Point(388,67), Point(401,78), Point(423,104), Point(429,99),
  Point(439,88), Point(448,79), Point(455,73), Point(463,65), Point(470,60),
  Point(475,59), Point(478,61), Point(480,70), Point(481,78), Point(483,89),
  Point(483,99), Point(483,104), Point(475,104), Point(462,104), Point(448,104),
  Point(385,104), Point(373,104), Point(374,92), Point(376,74)
]);
Canvas.Brush.Color:=clsilver;
Canvas.RoundRect(300,115,570,205,100,100);
Canvas.Pen.Width:=3 ;
Canvas.Polygon([point(367,163),point(582,161),point(582,165),point(367,167)]);

Canvas.Pen.Width:=0 ;

Canvas.Polygon([point(492,105),point(492,96),point(496,105)]);




//leher
canvas.Brush.color:=rgb(242,240,230);
Canvas.Polygon([Point(386, 397),Point(379, 404),Point(376, 414),Point(373, 421),Point(367, 438),Point(365, 451),Point(363, 466),Point(362, 482),Point(362, 503),Point(365, 518),Point(368, 534),Point(372, 543),
Point(380, 549),Point(389, 555),Point(400, 562),Point(418, 570),Point(438, 575),Point(452, 577),
Point(480, 580),Point(499, 575),Point(516, 569),Point(534, 561),Point(545, 555),Point(563, 545),Point(581, 531),Point(583, 516),
Point(584, 490),Point(586, 455),Point(586, 431),Point(586, 411),Point(585, 380),Point(386, 397)
]);

//baju abu abu
Canvas.Brush.Color := RGB(20, 20, 40);
Canvas.Polygon([
  Point(364, 436), Point(366, 448), Point(366, 460), Point(363, 476), Point(364, 488),
  Point(364, 506), Point(366, 517), Point(369, 530), Point(371, 541), Point(383, 552),
  Point(400, 561), Point(416, 568), Point(432, 574), Point(454, 578), Point(477, 579),
  Point(504, 574), Point(525, 567), Point(541, 559), Point(556, 551), Point(569, 541),
  Point(582, 531), Point(580, 560), Point(571, 567), Point(562, 573), Point(550, 578),
  Point(540, 583), Point(528, 588), Point(516, 591), Point(500, 595), Point(486, 596),
  Point(478, 597), Point(466, 597), Point(455, 597), Point(442, 595), Point(429, 593),
  Point(416, 590), Point(405, 587), Point(392, 582), Point(383, 578), Point(385, 588),
  Point(393, 608), Point(400, 623), Point(409, 640), Point(419, 660), Point(428, 678),
  Point(435, 683), Point(482, 683), Point(492, 671), Point(506, 658), Point(513, 651),
  Point(524, 637), Point(534, 626), Point(545, 614), Point(557, 598), Point(568, 585),
  Point(577, 574), Point(572, 606), Point(565, 650), Point(559, 676), Point(553, 698),
  Point(520, 698), Point(468, 699), Point(443, 699), Point(412, 698), Point(380, 698),
  Point(377, 679), Point(372, 651), Point(367, 625), Point(361, 594), Point(354, 570),
  Point(345, 535), Point(343, 515), Point(349, 495), Point(353, 476), Point(355, 468)
]);

//jubah kiri
Canvas.Brush.Color :=clmaroon;

Canvas.Polygon([
  Point(295,198), Point(279,205), Point(267,214), Point(252,224),
  Point(238,237), Point(224,249), Point(214,258), Point(205,268),
  Point(194,278), Point(184,288), Point(173,299), Point(160,313),
  Point(151,324), Point(143,333), Point(139,340), Point(147,363),
  Point(160,386), Point(173,408), Point(193,441), Point(197,448),
  Point(207,464), Point(220,480), Point(234,498), Point(249,514),
  Point(264,530), Point(279,546), Point(293,561), Point(307,577),
  Point(325,598), Point(343,627), Point(359,657), Point(366,674),
  Point(368,697), Point(379,697), Point(377,682), Point(374,660),
  Point(369,637), Point(365,617), Point(359,591), Point(354,568),
  Point(349,552), Point(343,528), Point(343,518), Point(347,502),
  Point(350,486), Point(354,470), Point(360,446), Point(368,432),
  Point(378,410), Point(387,397), Point(377,384), Point(370,367),
  Point(363,354), Point(351,339), Point(348,331), Point(308,223),
  Point(291,207)
]);



//telinga

canvas.Brush.color:=rgb(242,240,230);
Canvas.Polygon([point(629, 133),point(625,180),point(626,190),Point(640, 220),Point(640, 243),Point(631, 264),Point(617, 298)]);
 Canvas.polyline([point(625,204),point(630,215),point(632,217),point(633,222),point(634,227)
 ,point(633,238),point(631,244),point(626,236),point(624,234)]);
 Canvas.polyline([point(623,243),point(626,245),point(627,248),point(628,252),point(628,256)
 ,point(625,259),point(620,260)]);


//wajah
       canvas.Brush.color:=rgb(242,240,230);
Canvas.Polygon([
  Point(353,339), Point(361,352), Point(376,382), Point(382,390),
  Point(400,413), Point(409,424), Point(426,441), Point(445,450),
  Point(460,449), Point(478,445), Point(491,438), Point(502,433),
  Point(515,424), Point(525,416), Point(539,406), Point(542,385),
  Point(542,366), Point(545,335), Point(545,292), Point(545,260),
  Point(545,240), Point(544,223), Point(542,204), Point(525,207),
  Point(512,210), Point(491,212), Point(474,214), Point(452,215),
  Point(410,215), Point(372,214), Point(353,212), Point(351,259),
  Point(352,299), Point(351,323), Point(353,339)
]);

Canvas.Polygon([point(552,392),point(564,380),point(561,335)]);
Canvas.Polygon([point(600,376),point(637,361),point(610,331)]);

//garis kanan wajah
Canvas.Polyline([
  Point(457, 253), Point(455, 260), Point(457, 263), Point(461, 266),
  Point(464, 271), Point(473, 280), Point(481, 290), Point(498, 309),
  Point(514, 331), Point(522, 344), Point(528, 356)
]);
//garis kiri wajah
Canvas.Polyline([
  Point(410, 253), Point(408, 261), Point(403, 267), Point(398, 274),
  Point(394, 280), Point(390, 288), Point(385, 298), Point(382, 310),
  Point(380, 320), Point(376, 334), Point(376, 346)
]);

//garis alis kanan 
Canvas.Polyline([
  Point(440, 220), Point(441, 228), Point(445, 233), Point(450, 237)
]);

//hidung
Canvas.Polyline([
  Point(406, 223), Point(404, 229), Point(406, 240), Point(407, 246),
  Point(410, 253), Point(411, 262), Point(411, 269), Point(410, 281),
  Point(410, 293), Point(410, 304), Point(409, 315), Point(408, 323),
  Point(408, 332), Point(409, 338), Point(413, 343), Point(416, 348),
  Point(422, 355)
]);
Canvas.Arc(435, 343, 445, 356, 445, 346, 435, 346);;

// alis mata kiri

Canvas.Brush.Color:=clblack;
Canvas.Polygon([Point(354,218),Point(362,221),Point(362,226),Point(354,222)]);
Canvas.Polygon([
Point(366,222),Point(387,230),Point(402,236),
Point(403,243),Point(388,236),Point(378,232),Point(371,229),
Point(366,227)
]);


//kelopak mata kiri
Canvas.Polyline([
  Point(355, 235), Point(362, 234), Point(374, 233), Point(383, 233),
  Point(390, 237), Point(395, 242), Point(398, 246)
]);
Canvas.Polyline([
  Point(394, 248), Point(383, 248)
]);

//dagu
Canvas.Polyline([
  Point(462, 403), Point(427, 403)
]);



Canvas.Brush.Color:=clgray;
//rambut kiri
Canvas.Polygon([
Point(373, 0), Point(360, 8), Point(351, 15), Point(340, 24), Point(333, 32),
Point(327, 38),Point(315, 56), Point(309, 69), Point(303, 86), Point(300, 100), Point(296, 119),
Point(293, 140), Point(293, 159),Point(293, 179), Point(293, 199),Point(293, 240),Point(295, 259),Point(296, 287),Point(300, 320),
Point(315, 389),Point(303, 344),
Point(308, 367),Point(315, 375),Point(309, 346),Point(307, 324),
Point(306, 303),Point(306, 282),Point(307, 261),Point(310, 295),Point(311, 305),Point(312, 315),Point(314, 326),
Point(315, 335), Point(318, 350),Point(325, 375),Point(331, 399),Point(340, 420),Point(350, 446),
Point(359, 466),Point(359, 454),
Point(357, 438),Point(355, 419),Point(355, 401),Point(352, 377),Point(352, 329),Point(350, 301),Point(351, 286),
Point(350, 265),Point(355, 209),Point(356, 191),Point(357, 174),Point(357, 156),
Point(358, 136),Point(360, 200),Point(362, 220),Point(370, 271),Point(373, 278),Point(371, 259),Point(369, 245),Point(368, 233),
Point(367, 221),Point(366, 205),Point(366, 189),Point(367, 171),Point(367, 156),
Point(369, 139),Point(370, 121),Point(372, 108),Point(374, 97),Point(376, 83),Point(378, 72),
Point(380, 60),Point(389, 66),Point(398, 74),Point(406, 83),
Point(425, 105),Point(436, 91),Point(466, 65),
//rambut kanan
Point(475, 58),Point(478, 62),Point(480, 68),Point(481, 77),Point(483, 94),Point(484, 112),Point(484, 133),Point(483, 151),Point(483, 169),Point(483, 183),
Point(482, 199),Point(481, 214),Point(478, 233),
Point(482, 225),Point(483, 216),Point(485, 208),Point(486, 198),Point(487, 188),
Point(488, 177),Point(489, 165),Point(491, 152),Point(492, 143),Point(492, 129),Point(492, 119),
Point(493, 112),Point(493, 104),Point(492, 95),Point(495, 99),
Point(500, 110),Point(505, 128),Point(507, 139),Point(510, 155),Point(513, 165),Point(513, 181),
Point(515, 202),Point(516, 216),Point(516, 233),Point(517, 242),Point(516, 252),Point(516, 261),
Point(516, 269),Point(516, 283),Point(518, 278),Point(520, 270),
Point(520, 261),Point(521, 252),Point(521, 243),Point(521, 233),Point(523, 221),Point(524, 211),Point(525, 195),
Point(526, 175),Point(526, 147),Point(527, 129),Point(525, 111),Point(533, 133),Point(536, 151),Point(537, 162),Point(536, 178),Point(540, 197),Point(543, 215),Point(545, 236),Point(545, 259),
Point(546, 279),Point(547, 304),Point(546, 328),Point(543, 384),Point(541, 412),Point(538, 435),Point(534, 455),
Point(541, 438),Point(546, 419),Point(550, 400),Point(554, 370),Point(561, 335),
Point(563, 367),Point(562, 443),Point(561, 479),Point(560, 505),Point(559, 517),Point(564, 505),Point(567, 493),Point(570, 474),
Point(573, 460),Point(577, 447),Point(580, 425),Point(585, 396),Point(586, 381),Point(601, 375),Point(607, 350),Point(609, 338),
Point(615, 304),Point(624, 222),Point(626, 190),
//telinga
Point(629, 133),point(625,180),point(626,190),Point(640, 220),Point(640, 243),Point(631, 264),Point(617, 298)
//rambutkanan
,
Point(613, 316),Point(610, 330),Point(626, 349),Point(637, 360),Point(649, 354),Point(662, 347),Point(675, 341),Point(686, 334),
Point(673, 326),Point(671, 316),Point(668, 305),Point(664, 287),Point(661, 296),Point(660, 303),Point(664, 278),Point(665, 264),
Point(666, 245),Point(664, 148),Point(660, 90),Point(653, 74),Point(646, 60),Point(636, 43),Point(625, 28),Point(613, 15),Point(601, 5),Point(592, 0)

]);


//sharinggan

Canvas.Brush.Color :=clmaroon;
Canvas.Ellipse(486,230,516,255);




//mata kanan


Canvas.Polyline([
  Point(471, 239), Point(476, 235), Point(483, 231), Point(490, 229),
  Point(499, 226), Point(508, 225), Point(515, 224)
]);

// mata tertutup bgian kiri
Canvas.Brush.Color:=clblack;

Canvas.Polygon([
  Point(353,244), Point(366,250), Point(366,254), Point(362,253), Point(360,252),
  Point(356,250), Point(353,248)
]);
Canvas.Polygon([
  Point(370,251), Point(375,252), Point(381,252), Point(386,252), Point(392,252),
  Point(400,254), Point(398,255), Point(387,256), Point(384,257), Point(381,257),
  Point(375,256), Point(371,255)
]);

//mata kanan
Canvas.Polygon([ Point(523,225),
  Point(528,225),
  Point(534,226),
  Point(538,226),
  Point(543,224),
  Point(544,228),
  Point(541,232),
  Point(538,235),
  Point(535,241),
  Point(530,249),
  Point(529,252),
  Point(522,253),
  Point(525,250),
  Point(528,246),
  Point(531,242),
  Point(533,238),
  Point(534,235),
  Point(536,233),
  Point(536,230),
  Point(532,230),
  Point(523,230)
]);
//aliskanan
Canvas.Polygon([
  Point(445,234),
  Point(450,233),
  Point(460,230),
  Point(466,227),
  Point(472,223),
  Point(480,220),
  Point(480,223),
  Point(477,225),
  Point(475,226),
  Point(471,229),
  Point(467,230),
  Point(464,232),
  Point(461,234),
  Point(458,235),
  Point(454,237)
]);
Canvas.Polygon([
  Point(483,220),
  Point(499,213),
  Point(508,212),
  Point(505,214),
  Point(499,216),
  Point(494,219),
  Point(489,221),
  Point(484,223),
  Point(482,223)
]);
//mata kanan
Canvas.Polyline([Point(472,252),Point(477,242),Point(484,237),Point(490,234),
Point(496,231),Point(503,230),Point(510,228),Point(517,226)]);

Canvas.Polyline([Point(472,252),Point(476,253),Point(481,254),
Point(489,254),Point(497,254),Point(504,254),Point(510,254),Point(515,254)
]);



//jubahkiri


Canvas.Polygon([
  Point(196, 448), Point(181, 464), Point(188, 455), Point(172, 482), Point(176, 469),
  Point(160, 540), Point(157, 563), Point(156, 586), Point(155, 617), Point(155, 645),
  Point(152, 673), Point(148, 694), Point(369, 695), Point(367, 686), Point(364, 666),
  Point(352, 640), Point(336, 608), Point(313, 579), Point(290, 554), Point(269, 533),
  Point(243, 505), Point(217, 473), Point(208, 463)
]);

//jubah kanan
Canvas.Polygon([
  Point(570,696), Point(900,697), Point(899,476), Point(892,463),
  Point(881,448), Point(863,435), Point(846,427), Point(827,421),
  Point(809,415), Point(793,411), Point(780,400), Point(771,388),
  Point(778,365), Point(780,340), Point(782,310), Point(783,285),
  Point(784,252), Point(783,230), Point(774,250), Point(763,268),
  Point(744,288), Point(725,305), Point(704,321), Point(685,334),
  Point(664,346), Point(646,356), Point(630,364), Point(609,372),
  Point(609,381), Point(610,400), Point(610,420), Point(609,439),
  Point(606,456), Point(604,484), Point(603,510), Point(599,547),
  Point(596,579), Point(591,607), Point(584,642), Point(580,660),
  Point(573,682)
]);



//leherkanan

Canvas.Polyline([
  Point(368, 496), Point(373, 500), Point(379, 505), Point(386, 509),
  Point(393, 513), Point(400, 518), Point(426, 529), Point(439, 534),
  Point(447, 541)
]);
//leher kiri
Canvas.Polyline([
  Point(490, 545), Point(496, 539), Point(505, 534), Point(516, 531),
  Point(528, 527), Point(540, 523), Point(547, 520)
]);
//leher bawah dagu
Canvas.Polyline([
  Point(426, 442), Point(426, 451), Point(431, 456), Point(435, 463),
  Point(440, 469), Point(447, 477), Point(453, 485), Point(454, 492),
  Point(456, 502), Point(457, 511), Point(457, 518)
]);
//lambang konoha

  Canvas.Polyline([
  Point(442,135), Point(436,140), Point(431,143), Point(424,141), Point(417,139),
  Point(408,142), Point(402,147), Point(398,151), Point(396,157), Point(396,163),
  Point(393,168), Point(390,173), Point(390,180), Point(395,180), Point(400,180),
  Point(405,182), Point(410,184), Point(415,184), Point(421,183), Point(427,179),
  Point(431,175), Point(433,169), Point(432,161), Point(429,155), Point(424,151),
  Point(417,151), Point(412,155), Point(410,160), Point(410,166), Point(417,171),
  Point(417,166), Point(415,159), Point(419,156), Point(426,157), Point(428,163),
  Point(428,170), Point(425,174), Point(421,176), Point(417,178), Point(410,178),
  Point(406,174), Point(402,169), Point(400,162), Point(401,155), Point(406,150),
  Point(412,145), Point(417,144), Point(423,145), Point(429,147), Point(431,149),
  Point(436,145), Point(440,142), Point(445,138)
]);


//darah panjang

Canvas.Brush.Color:=clmaroon;
Canvas.Polygon([
  Point(392, 254), Point(396, 252), Point(401, 252), Point(403, 256), Point(400, 268),
  Point(399, 290), Point(397, 300), Point(396, 328), Point(398, 370), Point(398, 380),
  Point(399, 383), Point(396, 383), Point(396, 380), Point(395, 371), Point(394, 361),
  Point(393, 346), Point(392, 325), Point(393, 300), Point(395, 276), Point(396, 262)
]);
//darah pendek
Canvas.Polygon([
  Point(359, 253), Point(363, 254), Point(366, 255), Point(367, 260), Point(365, 266),
  Point(360, 282), Point(360, 290), Point(360, 300), Point(360, 308), Point(360, 315),
  Point(360, 320), Point(361, 328), Point(361, 334), Point(361, 340), Point(361, 353),
  Point(358, 344), Point(357, 342), Point(357, 336), Point(357, 330), Point(357, 322),
  Point(356, 314), Point(355, 307), Point(354, 299), Point(353, 286), Point(353, 274),
  Point(356, 266), Point(358, 258)
]);
//mulut
Canvas.Polygon([
  Point(419, 374), Point(424, 372), Point(427, 372), Point(433, 371), Point(440, 372),
  Point(446, 372), Point(452, 372), Point(458, 372), Point(463, 373), Point(468, 376),
  Point(473, 378), Point(478, 381), Point(482, 383), Point(481, 387), Point(472, 389),
  Point(462, 390), Point(450, 391), Point(439, 390), Point(429, 390), Point(420, 387),
  Point(419, 383), Point(420, 377)
]);
//gigi atas
Canvas.Brush.Color:=clwhite;
Canvas.Polygon([
 Point(419, 374), Point(424, 372), Point(427, 372), Point(433, 371), Point(440, 372),
 Point(446, 372), Point(452, 372), Point(458, 372), Point(463, 373) ,Point(475,378),Point(453,378),Point(441,378),Point(430,378),
  Point(422,378)
]);
//gigi bawah
Canvas.Polygon([point(419,382),point(422,382),point(424,384),point(430,385),point(437,385)
,Point(452,385),point(466,385),point(434,384),point(480,386),point(475,389),point(465,390)
,point(455,390),point(440,390),point(429,390),point(421,388),point(419,386)]);

Canvas.Brush.Color:=clmaroon;
Canvas.Polygon([
  Point(664,147), Point(670,148), Point(679,151), Point(689,155), Point(700,160),
  Point(710,164), Point(720,169), Point(733,175), Point(744,182), Point(757,190),
  Point(765,194), Point(769,198), Point(774,203), Point(777,208), Point(781,213),
  Point(782,218), Point(782,225), Point(781,235), Point(778,237), Point(776,250),
  Point(772,255), Point(768,265), Point(764,268), Point(757,273), Point(752,278),
  Point(744,290), Point(739,296), Point(732,300), Point(725,308), Point(719,313),
  Point(713,316), Point(707,320), Point(700,325), Point(696,328), Point(690,330),
  Point(685,334), Point(668,342), Point(670,328), Point(670,320), Point(670,314),
  Point(667,306), Point(665,298), Point(663,292), Point(663,278), Point(664,264),
  Point(665,243), Point(665,225), Point(665,194), Point(665,169), Point(663,154)
]);

      Canvas.Polygon([
  Point(588, 376), Point(610, 372), Point(609, 386), Point(610, 396), Point(610, 410),
  Point(610, 431), Point(606, 452), Point(606, 473), Point(606, 493), Point(602, 509),
  Point(600, 530), Point(598, 547), Point(597, 565), Point(595, 580), Point(591, 599),
  Point(589, 619), Point(586, 634), Point(584, 655), Point(575, 671), Point(569, 698),
  Point(554, 699), Point(556, 686), Point(560, 673), Point(563, 656), Point(566, 637),
  Point(571, 617), Point(574, 594), Point(578, 574), Point(581, 551), Point(583, 531),
  Point(584, 506), Point(586, 483), Point(586, 453), Point(587, 430), Point(586, 410),
  Point(586, 393)
]);

//mangekyou
Canvas.Pen.Width:=1;
Canvas.Brush.Color :=clblack;
Canvas.Polygon([
  Point(502,231), Point(502,231), Point(501,231), Point(501,232), Point(500,232), Point(500,233), Point(499,233),
  Point(499,234), Point(498,234), Point(498,235), Point(497,236), Point(497,237), Point(497,239), Point(497,240),
  Point(497,241), Point(497,241), Point(497,242), Point(497,243), Point(497,244), Point(496,245), Point(497,244),
  Point(496,246), Point(496,246), Point(495,247), Point(495,248), Point(494,248), Point(493,248), Point(492,248),
  Point(491,248), Point(490,248), Point(489,248), Point(489,248), Point(489,249), Point(489,250), Point(490,250),
  Point(491,250), Point(492,251), Point(493,251), Point(494,251), Point(495,251), Point(496,251), Point(498,250),
  Point(498,250), Point(499,250), Point(500,249), Point(501,249), Point(502,248), Point(503,248), Point(504,247),
  Point(505,247), Point(506,248), Point(507,249), Point(508,249), Point(509,250), Point(510,250), Point(511,250),
  Point(511,250), Point(511,250), Point(511,250), Point(511,250), Point(511,249), Point(511,248), Point(511,248),
  Point(511,247), Point(510,246), Point(510,245), Point(509,244), Point(508,244), Point(507,243), Point(506,242),
  Point(505,242), Point(505,241), Point(504,241), Point(503,240), Point(502,239), Point(502,239), Point(501,238),
  Point(501,237), Point(501,236), Point(501,235), Point(501,235), Point(502,234), Point(501,236), Point(501,237),
  Point(501,235), Point(502,233), Point(502,232), Point(503,232), Point(503,231), Point(503,231), Point(502,231),
  Point(503,231)
]);
Canvas.Brush.Color :=clmaroon;
Canvas.Ellipse(498,240,504,247);

//kalung leher
Canvas.Polyline([point(401,417),point(398,429),point(396,442),point(395,451),point(396,456),point(406,480)
,point(411,489),point(418,498),point(429,511),point(439,521),point(447,528),point(454,532),point(492,535),
point(507,526),point(529,514),point(548,502),point(559,494),point(569,483),point(573,479),point(578,474)]);
Canvas.Brush.Color:=clgray;
Canvas.Ellipse(392,460,410,476);
Canvas.Brush.Color:=clcream;
Canvas.Ellipse(396,462,405,473);
Canvas.Brush.Color:=clgray;
Canvas.Ellipse(460,524,486,545);
Canvas.Brush.Color:=clcream;
Canvas.Ellipse(466,528,480,541);



Canvas.Brush.Color := clgray;

Canvas.Ellipse(
  576, 460,
  587, 483
);


canvas.Brush.color:=rgb(242,240,230);
Canvas.Ellipse(
  578, 463,
  585, 480
);





    Canvas.Polygon([
      Point(382, 580),
      Point(400, 586),
      Point(421, 592),
      Point(443, 596),
      Point(466, 597),
      Point(493, 595),
      Point(517, 592),
      Point(541, 584),
      Point(561, 574),
      Point(580, 560),
      Point(576, 574),
      Point(569, 583),
      Point(561, 594),
      Point(551, 606),
      Point(540, 620),
      Point(530, 630),
      Point(518, 645),
      Point(509, 656),
      Point(499, 665),
      Point(489, 674),
      Point(481, 684),
      Point(469, 698),
      Point(460, 699),
      Point(441, 698),
      Point(437, 692),
      Point(431, 682),
      Point(421, 665),
      Point(413, 649),
      Point(404, 633),
      Point(396, 616),
      Point(391, 602),
      Point(386, 591) ]);

//detailbaju

Canvas.Polyline([Point(418, 654), Point(465, 697)]);
Canvas.Polyline([Point(393, 603), Point(428, 643), Point(445, 657), Point(460, 668),Point(480, 683)]);
Canvas.Polyline([Point(398, 583), Point(405, 591), Point(416, 605), Point(441, 630),Point(459, 644), Point(473, 656), Point(492, 669), Point(488, 666)]);
Canvas.Polyline([Point(428, 592), Point(453, 619), Point(469, 634), Point(484, 645),Point(500, 655), Point(505, 657)]);
Canvas.Polyline([Point(458, 595), Point(487, 618), Point(520, 640)]);
Canvas.Polyline([Point(486, 595), Point(499, 606), Point(513, 617), Point(533, 626)]);
Canvas.Polyline([Point(511, 592), Point(542, 615)]);
Canvas.Polyline([Point(534, 585), Point(554, 599)]);
Canvas.Polyline([Point(550, 577), Point(564, 585)]);
Canvas.Polyline([Point(564, 572), Point(572, 576)]);

Canvas.Polyline([Point(396,583), Point(389,588)]);
Canvas.Polyline([Point(410,587), Point(394,601)]);
Canvas.Polyline([Point(428,592), Point(401,616)]);
Canvas.Polyline([Point(448,596), Point(409,634)]);
Canvas.Polyline([Point(478,596), Point(420,652)]);
Canvas.Polyline([Point(512,592), Point(429,672)]);
Canvas.Polyline([Point(547,580), Point(441,688)]);
Canvas.Polyline([Point(531,627), Point(458,696)]);




//Huruf Itachi
Canvas.Polygon([
  Point(833, 101), Point(835, 103), Point(837, 106), Point(838, 109),
  Point(838, 115), Point(838, 184), Point(838, 189), Point(837, 192),
  Point(835, 194), Point(834, 196), Point(832, 197), Point(860, 197),
  Point(858, 195), Point(856, 191), Point(855, 188), Point(855, 180),
  Point(855, 114), Point(855, 109), Point(856, 106), Point(858, 103),
  Point(860, 101)
]);

Canvas.Polygon([
  Point(864, 101), Point(924, 101), Point(924, 122), Point(920, 118),
  Point(916, 115), Point(910, 114), Point(903, 115), Point(902, 188),
  Point(903, 191), Point(905, 193), Point(906, 195), Point(908, 197),
  Point(880, 197), Point(882, 194), Point(884, 190), Point(885, 185),
  Point(885, 115), Point(876, 114), Point(873, 115), Point(869, 117),
  Point(867, 119), Point(864, 122)
]);

Canvas.Polygon([
  Point(933, 101), Point(970, 101), Point(968, 101), Point(966, 108),
  Point(966, 112), Point(969, 124), Point(973, 139), Point(984, 190),
  Point(987, 193), Point(990, 198), Point(962, 198), Point(965, 198),
  Point(966, 188), Point(964, 182), Point(963, 175), Point(960, 176),
  Point(957, 177), Point(954, 177), Point(950, 177), Point(947, 176),
  Point(944, 176), Point(942, 175), Point(941, 178), Point(940, 181),
  Point(939, 186), Point(939, 189), Point(939, 192), Point(940, 193),
  Point(942, 198), Point(943, 198), Point(915, 198), Point(918, 194),
  Point(921, 191), Point(922, 187), Point(923, 183), Point(925, 177),
  Point(926, 173), Point(931, 150), Point(936, 126), Point(938, 115),
  Point(939, 110), Point(939, 107), Point(935, 102)
]);
Canvas.Polygon([
  Point(957, 62), Point(962, 65), Point(967, 67), Point(972, 67),
  Point(977, 63), Point(980, 60), Point(985, 57), Point(988, 57),
  Point(989, 52), Point(991, 46), Point(994, 44), Point(999, 41),
  Point(1003, 40), Point(1007, 40), Point(1009, 41), Point(1012, 37),
  Point(1016, 33), Point(1020, 31), Point(1025, 30), Point(1030, 30),
  Point(1036, 31), Point(1040, 33), Point(1044, 37), Point(1046, 41),
  Point(1048, 45), Point(1052, 46), Point(1057, 47), Point(1062, 51),
  Point(1067, 57), Point(1069, 63), Point(1065, 54), Point(1069, 67),
  Point(1069, 72), Point(1068, 77), Point(1066, 83), Point(1063, 86),
  Point(1060, 90), Point(1056, 91), Point(1051, 93), Point(1046, 93),
  Point(1044, 97), Point(1041, 100), Point(1037, 103), Point(1033, 105),
  Point(1030, 105), Point(1026, 105), Point(1021, 104), Point(1018, 103),
  Point(1015, 101), Point(1012, 99), Point(1010, 102), Point(1007, 103),
  Point(1001, 104), Point(995, 104), Point(989, 100), Point(986, 98),
  Point(983, 93), Point(977, 93), Point(971, 92), Point(965, 87),
  Point(961, 81), Point(959, 75), Point(957,67)
]);

Canvas.Polygon([
  Point(1019, 113),
  Point(1001, 113),
  Point(998, 115),
  Point(995, 116),
  Point(993, 119),
  Point(991, 122),
  Point(990, 126),
  Point(990, 140),
  Point(990, 170),
  Point(990, 178),
  Point(991, 182),
  Point(993, 188),
  Point(997, 192),
  Point(1001, 194),
  Point(1005, 196),
  Point(1010, 197),
  Point(1016, 197),
  Point(1050, 197),
  Point(1057, 193),
  Point(1057, 172),
  Point(1054, 174),
  Point(1052, 177),
  Point(1049, 179),
  Point(1046, 181),
  Point(1042, 183),
  Point(1038, 184),
  Point(1033, 184),
  Point(1015, 185),
  Point(1011, 183),
  Point(1008, 179),
  Point(1007, 174),
  Point(1007, 128),
  Point(1009, 122),
  Point(1013, 118)
]);
Canvas.Polygon([
  Point(1036, 115),
  Point(1038, 117),
  Point(1040, 120),
  Point(1040, 123),
  Point(1041, 127),
  Point(1052, 127),
  Point(1054, 129),
  Point(1056, 130),
  Point(1056, 108),
  Point(1054, 106),
  Point(1036, 115)
]);

Canvas.Polygon([
  Point(1064, 101),
  Point(1067, 104),
  Point(1070, 109),
  Point(1070, 190),
  Point(1063, 198),
  Point(1093, 198),
  Point(1091, 195),
  Point(1087, 189),
  Point(1087, 158),
  Point(1107, 158),
  Point(1107, 190),
  Point(1102, 197),
  Point(1129, 197),
  Point(1127, 195),
  Point(1123, 189),
  Point(1123, 111),
  Point(1128, 101),
  Point(1099, 101),
  Point(1103, 104),
  Point(1106, 108),
  Point(1107, 113),
  Point(1107, 143),
  Point(1087, 143),
  Point(1087, 110),
  Point(1089, 106),
  Point(1093, 101)
]);

Canvas.Polygon([
  Point(1136, 101),
  Point(1140, 105),
  Point(1141, 108),
  Point(1141, 188),
  Point(1140, 193),
  Point(1136, 197),
  Point(1164, 197),
  Point(1161, 194),
  Point(1159, 189),
  Point(1159, 110),
  Point(1161, 105),
  Point(1163, 101)
]);

Canvas.Polygon([
  Point(832, 206),
  Point(835, 210),
  Point(837, 214),
  Point(837, 274),
  Point(840, 280),
  Point(845, 284),
  Point(850, 287),
  Point(872, 287),
  Point(878, 285),
  Point(883, 281),
  Point(888, 274),
  Point(888, 214),
  Point(890, 210),
  Point(892, 206),
  Point(868, 206),
  Point(870, 210),
  Point(872, 213),
  Point(872, 269),
  Point(871, 272),
  Point(868, 274),
  Point(857, 274),
  Point(854, 272),
  Point(852, 269),
  Point(852, 215),
  Point(854, 210),
  Point(858, 206)
]);
Canvas.Polygon([
  Point(936, 225),
  Point(942, 225),
  Point(945, 228),
  Point(948, 230),
  Point(948, 206),
  Point(919, 205),
  Point(910, 207),
  Point(904, 210),
  Point(899, 215),
  Point(898, 220),
  Point(898, 273),
  Point(900, 280),
  Point(904, 283),
  Point(909, 286),
  Point(913, 286),
  Point(940, 286),
  Point(948, 280),
  Point(948, 266),
  Point(944, 269),
  Point(941, 272),
  Point(935, 274),
  Point(920, 275),
  Point(914, 272),
  Point(913, 268),
  Point(913, 226),
  Point(915, 221),
  Point(920, 218),
  Point(930, 218),
  Point(936, 220)
]);
Canvas.Polygon([
  Point(936, 225),
  Point(942, 225),
  Point(945, 228),
  Point(948, 230),
  Point(948, 206),
  Point(919, 205),
  Point(910, 207),
  Point(904, 210),
  Point(899, 215),
  Point(898, 220),
  Point(898, 273),
  Point(900, 280),
  Point(904, 283),
  Point(909, 286),
  Point(913, 286),
  Point(940, 286),
  Point(948, 280),
  Point(948, 266),
  Point(944, 269),
  Point(941, 272),
  Point(935, 274),
  Point(920, 275),
  Point(914, 272),
  Point(913, 268),
  Point(913, 226),
  Point(915, 221),
  Point(920, 218),
  Point(930, 218),
  Point(936, 220)
]);
Canvas.Polygon([
  Point(954, 206),
  Point(957, 209),
  Point(959, 213),
  Point(959, 277),
  Point(958, 282),
  Point(955, 286),
  Point(980, 286),
  Point(976, 282),
  Point(975, 278),
  Point(975, 252),
  Point(994, 252),
  Point(993, 278),
  Point(992, 281),
  Point(988, 286),
  Point(1013, 286),
  Point(1010, 282),
  Point(1008, 278),
  Point(1008, 215),
  Point(1010, 210),
  Point(1014, 206),
  Point(988, 206),
  Point(992, 210),
  Point(993, 213),
  Point(993, 239),
  Point(975, 239),
  Point(975, 214),
  Point(976, 210),
  Point(980, 206)
]);
Canvas.Polygon([
  Point(1019, 206),
  Point(1022, 209),
  Point(1024, 213),
  Point(1024, 277),
  Point(1023, 281),
  Point(1022, 284),
  Point(1020, 286),
  Point(1043, 286),
  Point(1040, 281),
  Point(1039, 277),
  Point(1039, 214),
  Point(1041, 210),
  Point(1044, 206)
]);
Canvas.Polygon([
  Point(1049, 206),
  Point(1052, 209),
  Point(1054, 213),
  Point(1054, 278),
  Point(1053, 283),
  Point(1050, 286),
  Point(1074, 286),
  Point(1072, 283),
  Point(1070, 279),
  Point(1070, 253),
  Point(1089, 253),
  Point(1089, 278),
  Point(1087, 283),
  Point(1084, 286),
  Point(1108, 286),
  Point(1106, 282),
  Point(1104, 278),
  Point(1104, 213),
  Point(1106, 209),
  Point(1109, 206),
  Point(1084, 206),
  Point(1087, 208),
  Point(1089, 212),
  Point(1089, 239),
  Point(1070, 239),
  Point(1069, 214),
  Point(1071, 210),
  Point(1074, 206)
]);

Canvas.Polygon([
  Point(1124, 206),
  Point(1127, 208),
  Point(1129, 212),
  Point(1129, 216),
  Point(1115, 276),
  Point(1113, 280),
  Point(1110, 286),
  Point(1133, 286),
  Point(1130, 283),
  Point(1129, 280),
  Point(1129, 277),
  Point(1132, 265),
  Point(1150, 265),
  Point(1152, 276),
  Point(1153, 279),
  Point(1152, 281),
  Point(1151, 283),
  Point(1148, 286),
  Point(1173, 286),
  Point(1171, 283),
  Point(1169, 281),
  Point(1167, 277),
  Point(1152, 216),
  Point(1152, 211),
  Point(1153, 208),
  Point(1155, 206)
]);





Canvas.Brush.Color:=clred;
// Gambar utama (koordinat dengan nilai negatif diubah menjadi positif)
Canvas.Polygon([
    Point(1031, 52), Point(1030, 50), Point(1030, 48), Point(1032, 47),
    Point(1033, 49), Point(1034, 52), Point(1033, 56), Point(1031, 59),
    Point(1029, 61), Point(1027, 63), Point(1023, 63), Point(1020, 63),
    Point(1015, 62), Point(1011, 59), Point(1009, 55), Point(1008, 51),
    Point(1008, 48), Point(1008, 44), Point(1006, 43), Point(1003, 43),
    Point(1000, 44), Point(997, 46), Point(994, 48), Point(993, 50),
    Point(992, 54), Point(992, 56), Point(992, 59), Point(990, 61),
    Point(988, 61), Point(985, 61), Point(982, 62), Point(980, 64),
    Point(978, 66), Point(976, 69), Point(974, 70), Point(971, 71),
    Point(968, 71), Point(965, 71), Point(963, 70), Point(961, 69),
    Point(962, 73), Point(963, 77), Point(965, 81), Point(967, 84),
    Point(969, 86), Point(972, 88), Point(976, 90), Point(980, 90),
    Point(983, 90), Point(983, 87), Point(984, 84), Point(986, 80),
    Point(990, 77), Point(994, 76), Point(998, 76), Point(1001, 78),
    Point(1003, 80), Point(1004, 82), Point(1004, 85), Point(1001, 85),
    Point(1000, 82), Point(998, 80), Point(995, 79), Point(992, 80),
    Point(989, 82), Point(987, 86), Point(987, 88), Point(987, 91),
    Point(988, 94), Point(990, 97), Point(993, 99), Point(996, 101),
    Point(999, 101), Point(1003, 101), Point(1006, 100), Point(1009, 98),
    Point(1012, 94), Point(1014, 95), Point(1016, 97), Point(1018, 99),
    Point(1020, 100), Point(1024, 101), Point(1028, 102), Point(1033, 101),
    Point(1038, 99), Point(1041, 96), Point(1042, 94), Point(1043, 92),
    Point(1041, 91), Point(1038, 89), Point(1037, 87), Point(1035, 84),
    Point(1035, 81), Point(1035, 79), Point(1036, 76), Point(1037, 74),
    Point(1038, 72), Point(1040, 71), Point(1042, 70), Point(1044, 69),
    Point(1046, 69), Point(1047, 70), Point(1048, 71), Point(1047, 72),
    Point(1047, 73), Point(1044, 73), Point(1041, 74), Point(1040, 76),
    Point(1039, 77), Point(1039, 79), Point(1039, 81), Point(1039, 83),
    Point(1040, 85), Point(1042, 87), Point(1044, 88), Point(1047, 89),
    Point(1050, 89), Point(1054, 89), Point(1057, 87), Point(1061, 83),
    Point(1063, 80), Point(1065, 77), Point(1066, 72), Point(1066, 67),
    Point(1065, 64), Point(1064, 61), Point(1063, 58), Point(1062, 56),
    Point(1060, 54), Point(1058, 52), Point(1054, 49), Point(1051, 49),
    Point(1047, 49), Point(1046, 49), Point(1044, 48), Point(1044, 45),
    Point(1044, 43), Point(1042, 41), Point(1040, 38), Point(1037, 36),
    Point(1035, 34), Point(1032, 34), Point(1028, 33), Point(1026, 33),
    Point(1024, 34), Point(1021, 34), Point(1018, 36), Point(1016, 37),
    Point(1015, 39), Point(1013, 41), Point(1011, 45), Point(1010, 48),
    Point(1011, 52), Point(1012, 55), Point(1014, 57), Point(1017, 59),
    Point(1020, 60), Point(1024, 60), Point(1027, 58), Point(1029, 56),
    Point(1030, 54), Point(1031, 52)
]);

Canvas.Brush.Color:=clblack;
Canvas.Polygon([Point(950,132,), Point(952,126), Point(954,132)]);
Canvas.Ellipse(936,133,971,170);

Canvas.Polygon([
  Point(1135,251),
  Point(1141,228),
  Point(1146,251)]);



Canvas.Brush.Color:=clred;
Canvas.Ellipse(940,137,967,166);


Canvas.Brush.Color:=clblack;
Canvas.Polygon([
  Point(954, 137),
  Point(953, 138),
  Point(951, 140),
  Point(949, 142),
  Point(948, 144),
  Point(947, 145),
  Point(946, 147),
  Point(945, 150),
  Point(945, 151),
  Point(945, 153),
  Point(945, 155),
  Point(945, 156),
  Point(944, 157),
  Point(943, 158),
  Point(942, 158),
  Point(940, 159),
  Point(939, 159),
  Point(939, 159),
  Point(937, 159),
  Point(936, 159),
  Point(937, 160),
  Point(938, 161),
  Point(940, 162),
  Point(940, 162),
  Point(941, 163),
  Point(943, 163),
  Point(946, 163),
  Point(948, 163),
  Point(950, 164),
  Point(952, 163),
  Point(954, 162),
  Point(956, 161),
  Point(957, 161),
  Point(958, 161),
  Point(960, 161),
  Point(961, 161),
  Point(963, 162),
  Point(963, 163),
  Point(964, 163),
  Point(965, 164),
  Point(966, 163),
  Point(966, 162),
  Point(966, 160),
  Point(965, 157),
  Point(964, 155),
  Point(963, 153),
  Point(961, 151),
  Point(959, 149),
  Point(958, 148),
  Point(955, 147),
  Point(955, 146),
  Point(954, 144),
  Point(954, 141),
  Point(955, 139),
  Point(955, 138),
  Point(956, 137)
]);


Canvas.Brush.Color:=clred;
Canvas.Ellipse(949, 151, 957, 157);

Canvas.Polygon([
    Point(1168, 297), Point(1163, 298), Point(1156, 299), Point(1149, 299),
    Point(1140, 301), Point(1119, 303), Point(1107, 304), Point(1095, 305),
    Point(1068, 306), Point(1050, 307), Point(1032, 308), Point(1018, 308),
    Point(1009, 309), Point(1002, 309), Point(989, 309), Point(978, 308),
    Point(963, 308), Point(951, 308), Point(952, 306), Point(949, 305),
    Point(947, 305), Point(946, 296), Point(946, 294), Point(942, 293),
    Point(941, 294), Point(941, 297), Point(940, 300), Point(940, 305),
    Point(940, 309), Point(935, 310), Point(928, 309), Point(919, 309),
    Point(909, 308), Point(900, 308), Point(889, 307), Point(876, 306),
    Point(851, 303), Point(839, 302), Point(828, 300), Point(831, 304),
    Point(839, 310), Point(843, 313), Point(849, 316), Point(854, 317),
    Point(860, 319), Point(864, 319), Point(870, 320), Point(882, 321),
    Point(895, 322), Point(912, 323), Point(921, 324), Point(930, 325),
    Point(936, 325), Point(939, 325), Point(939, 330), Point(941, 340),
    Point(945, 341), Point(946, 329), Point(952, 325), Point(960, 326),
    Point(969, 327), Point(978, 328), Point(991, 328), Point(1002, 329),
    Point(1014, 329), Point(1027, 329), Point(1042, 329), Point(1054, 328),
    Point(1068, 328), Point(1079, 327), Point(1097, 326), Point(1112, 324),
    Point(1125, 324), Point(1145, 321), Point(1160, 320), Point(1168, 318),
    Point(1172, 314)
  ]);












end;
end;

end.
