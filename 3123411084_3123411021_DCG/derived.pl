:- encoding(utf8).

% ============================================================================
% TẬP DỮ LIỆU PHÁI SINH (derived.pl)
% 6 phép biến đổi (subst, neg, time, loc, dem, adjp) x 3 câu gốc khác nhau
% Tổng cộng: 18 bản ghi derived/5 (không dùng hai ví dụ s16_neg, s03_loc).
% ============================================================================

% ----------------------------------------------------------------------------
% 1. Phép biến đổi: subst (thay 1 từ cùng lớp trong entry/2, giữ unit_for/2)
%    Câu gốc đã dùng: s01, s04, s11
% ----------------------------------------------------------------------------

% s01_subst: Lan đang làm việc. (thay 'mỉm cười' -> 'làm việc', lớp intransitive)
derived('s01_subst',
        's01',
        subst,
        ['lan', 'đang', 'làm việc'],
        [s(np(pn('lan')),
           vp(advp(adv('đang')), v('làm việc')))]).

% s04_subst: Minh mượn hai quyển sách mới. (thay 'cuốn' -> 'quyển', thỏa unit_for('quyển', 'sách'))
derived('s04_subst',
        's04',
        subst,
        ['minh', 'mượn', 'hai', 'quyển', 'sách', 'mới'],
        [s(np(pn('minh')),
           vp(v('mượn'),
              np(det(cd('hai')),
                 np(np(un('quyển'), n('sách')),
                    adjp(adj('mới'))))))]).

% s11_subst: Hoa đang học ở lớp. (thay 'nhà' -> 'lớp', lớp place_noun; có 2 cây chuẩn)
derived('s11_subst',
        's11',
        subst,
        ['hoa', 'đang', 'học', 'ở', 'lớp'],
        [s(np(pn('hoa')),
           vp(advp(adv('đang')), v('học'), pp(p('ở'), np(n('lớp'))))),
         s(np(pn('hoa')),
           vp(advp(adv('đang')), v('học')),
           pp(p('ở'), np(n('lớp'))))]).

% ----------------------------------------------------------------------------
% 2. Phép biến đổi: neg (thêm neg('không'|'chưa') trước v(V) khi VP bắt đầu bằng v(V))
%    Câu gốc đã dùng: s10, s18, s19
% ----------------------------------------------------------------------------

% s10_neg: Hôm qua, Minh không mượn sách ở thư viện. (có 2 cây chuẩn)
derived('s10_neg',
        's10',
        neg,
        ['hôm qua', ',', 'minh', 'không', 'mượn', 'sách', 'ở', 'thư viện'],
        [s(advp_time('hôm qua'), ',',
           np(pn('minh')),
           vp(neg('không'), v('mượn'), np(n('sách')), pp(p('ở'), np(n('thư viện'))))),
         s(advp_time('hôm qua'), ',',
           np(pn('minh')),
           vp(neg('không'), v('mượn'), np(n('sách'))),
           pp(p('ở'), np(n('thư viện'))))]).

% s18_neg: An không tìm ba quyển sách cũ.
derived('s18_neg',
        's18',
        neg,
        ['an', 'không', 'tìm', 'ba', 'quyển', 'sách', 'cũ'],
        [s(np(pn('an')),
           vp(neg('không'), v('tìm'),
              np(det(cd('ba')),
                 np(np(un('quyển'), n('sách')),
                    adjp(adj('cũ'))))))]).

% s19_neg: Tuần trước, Minh chưa trả tạp chí.
derived('s19_neg',
        's19',
        neg,
        ['tuần trước', ',', 'minh', 'chưa', 'trả', 'tạp chí'],
        [s(advp_time('tuần trước'), ',',
           np(pn('minh')),
           vp(neg('chưa'), v('trả'), np(n('tạp chí'))))]).

% ----------------------------------------------------------------------------
% 3. Phép biến đổi: time (thêm advp_time(T), ',' vào đầu câu chưa có trạng ngữ thời gian)
%    Câu gốc đã dùng: s02, s05, s12
% ----------------------------------------------------------------------------

% s02_time: Sáng nay, các sinh viên đang làm bài.
derived('s02_time',
        's02',
        time,
        ['sáng nay', ',', 'các', 'sinh viên', 'đang', 'làm', 'bài'],
        [s(advp_time('sáng nay'), ',',
           np(det('các'), np(n('sinh viên'))),
           vp(advp(adv('đang')), v('làm'), np(n('bài'))))]).

% s05_time: Tối qua, Hoa đã trả sách.
derived('s05_time',
        's05',
        time,
        ['tối qua', ',', 'hoa', 'đã', 'trả', 'sách'],
        [s(advp_time('tối qua'), ',',
           np(pn('hoa')),
           vp(advp(adv('đã')), v('trả'), np(n('sách'))))]).

% s12_time: Hôm nay, các sinh viên đang đọc sách trong thư viện. (có 2 cây chuẩn)
derived('s12_time',
        's12',
        time,
        ['hôm nay', ',', 'các', 'sinh viên', 'đang', 'đọc', 'sách', 'trong', 'thư viện'],
        [s(advp_time('hôm nay'), ',',
           np(det('các'), np(n('sinh viên'))),
           vp(advp(adv('đang')), v('đọc'), np(n('sách')), pp(p('trong'), np(n('thư viện'))))),
         s(advp_time('hôm nay'), ',',
           np(det('các'), np(n('sinh viên'))),
           vp(advp(adv('đang')), v('đọc'), np(n('sách'))),
           pp(p('trong'), np(n('thư viện'))))]).

% ----------------------------------------------------------------------------
% 4. Phép biến đổi: loc (thêm cụm giới từ chỉ nơi chốn vào cuối câu -> luôn 2 cây chuẩn)
%    Câu gốc đã dùng: s02, s05, s13
% ----------------------------------------------------------------------------

% s02_loc: Các sinh viên đang làm bài trong lớp.
derived('s02_loc',
        's02',
        loc,
        ['các', 'sinh viên', 'đang', 'làm', 'bài', 'trong', 'lớp'],
        [s(np(det('các'), np(n('sinh viên'))),
           vp(advp(adv('đang')), v('làm'), np(n('bài')), pp(p('trong'), np(n('lớp'))))),
         s(np(det('các'), np(n('sinh viên'))),
           vp(advp(adv('đang')), v('làm'), np(n('bài'))),
           pp(p('trong'), np(n('lớp'))))]).

% s05_loc: Hoa đã trả sách tại thư viện.
derived('s05_loc',
        's05',
        loc,
        ['hoa', 'đã', 'trả', 'sách', 'tại', 'thư viện'],
        [s(np(pn('hoa')),
           vp(advp(adv('đã')), v('trả'), np(n('sách')), pp(p('tại'), np(n('thư viện'))))),
         s(np(pn('hoa')),
           vp(advp(adv('đã')), v('trả'), np(n('sách'))),
           pp(p('tại'), np(n('thư viện'))))]).

% s13_loc: Lan không đọc sách ở nhà.
derived('s13_loc',
        's13',
        loc,
        ['lan', 'không', 'đọc', 'sách', 'ở', 'nhà'],
        [s(np(pn('lan')),
           vp(neg('không'), v('đọc'), np(n('sách')), pp(p('ở'), np(n('nhà'))))),
         s(np(pn('lan')),
           vp(neg('không'), v('đọc'), np(n('sách'))),
           pp(p('ở'), np(n('nhà'))))]).

% ----------------------------------------------------------------------------
% 5. Phép biến đổi: dem (thêm chỉ định từ 'này'|'đó' vào cụm danh từ tân ngữ)
%    Câu gốc đã dùng: s02, s14, s20
% ----------------------------------------------------------------------------

% s02_dem: Các sinh viên đang làm bài này.
derived('s02_dem',
        's02',
        dem,
        ['các', 'sinh viên', 'đang', 'làm', 'bài', 'này'],
        [s(np(det('các'), np(n('sinh viên'))),
           vp(advp(adv('đang')), v('làm'), np(n('bài'), dem('này'))))]).

% s14_dem: Minh chưa trả sách đó.
derived('s14_dem',
        's14',
        dem,
        ['minh', 'chưa', 'trả', 'sách', 'đó'],
        [s(np(pn('minh')),
           vp(neg('chưa'), v('trả'), np(n('sách'), dem('đó'))))]).

% s20_dem: Nam không mượn tờ báo này.
derived('s20_dem',
        's20',
        dem,
        ['nam', 'không', 'mượn', 'tờ', 'báo', 'này'],
        [s(np(pn('nam')),
           vp(neg('không'), v('mượn'),
              np(np(un('tờ'), n('báo')), dem('này'))))]).

% ----------------------------------------------------------------------------
% 6. Phép biến đổi: adjp (thêm cụm tính từ vào cụm danh từ tân ngữ)
%    Câu gốc đã dùng: s15, s17, s19
% ----------------------------------------------------------------------------

% s15_adjp: Sinh viên này không nộp bài khó.
derived('s15_adjp',
        's15',
        adjp,
        ['sinh viên', 'này', 'không', 'nộp', 'bài', 'khó'],
        [s(np(n('sinh viên'), dem('này')),
           vp(neg('không'), v('nộp'),
              np(n('bài'), adjp(adj('khó')))))]).

% s17_adjp: Sinh viên này mượn một cuốn sách rất hay.
derived('s17_adjp',
        's17',
        adjp,
        ['sinh viên', 'này', 'mượn', 'một', 'cuốn', 'sách', 'rất', 'hay'],
        [s(np(n('sinh viên'), dem('này')),
           vp(v('mượn'),
              np(det(cd('một')),
                 np(np(un('cuốn'), n('sách')),
                    adjp(adv('rất'), adj('hay'))))))]).

% s19_adjp: Tuần trước, Minh trả tạp chí cũ.
derived('s19_adjp',
        's19',
        adjp,
        ['tuần trước', ',', 'minh', 'trả', 'tạp chí', 'cũ'],
        [s(advp_time('tuần trước'), ',',
           np(pn('minh')),
           vp(v('trả'), np(n('tạp chí'), adjp(adj('cũ')))))]).
