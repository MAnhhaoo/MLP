:- encoding(utf8).

% ============================================================================
% BỘ KIỂM THỬ CỦA NHÓM (tests.pl)
% Gồm: 3 câu mơ hồ (t04..t06) và 5 cặp chuỗi bị bác bỏ - câu đối chứng (t07..t16)
% Tổng cộng: 13 ca test_case/3 (không tính t01..t03 trong ví dụ của đề).
% ============================================================================

% ----------------------------------------------------------------------------
% PHẦN A: CÁC CÂU MƠ HỒ (kỳ vọng 2 cây: PP gắn vào VP hoặc gắn vào S)
% ----------------------------------------------------------------------------

% t04: Giảng viên đang làm việc tại thư viện. (H1 + H4)
test_case(t04,
          ['giảng viên', 'đang', 'làm việc', 'tại', 'thư viện'],
          [s(np(n('giảng viên')),
             vp(advp(adv('đang')), v('làm việc'), pp(p('tại'), np(n('thư viện'))))),
           s(np(n('giảng viên')),
             vp(advp(adv('đang')), v('làm việc')),
             pp(p('tại'), np(n('thư viện'))))]).

% t05: Tối qua, An không xem báo ở nhà. (H2 + H4 + H5)
test_case(t05,
          ['tối qua', ',', 'an', 'không', 'xem', 'báo', 'ở', 'nhà'],
          [s(advp_time('tối qua'), ',',
             np(pn('an')),
             vp(neg('không'), v('xem'), np(n('báo')), pp(p('ở'), np(n('nhà'))))),
           s(advp_time('tối qua'), ',',
             np(pn('an')),
             vp(neg('không'), v('xem'), np(n('báo'))),
             pp(p('ở'), np(n('nhà'))))]).

% t06: Anh thủ thư này rất thích đọc tạp chí trong thư viện. (H2 + H3 + H4)
test_case(t06,
          ['anh', 'thủ thư', 'này', 'rất', 'thích', 'đọc', 'tạp chí', 'trong', 'thư viện'],
          [s(np(n('anh'), np(n('thủ thư'), dem('này'))),
             vp(advp(adv('rất')), v('thích'),
                vp(v('đọc'), np(n('tạp chí'))),
                pp(p('trong'), np(n('thư viện'))))),
           s(np(n('anh'), np(n('thủ thư'), dem('này'))),
             vp(advp(adv('rất')), v('thích'),
                vp(v('đọc'), np(n('tạp chí')))),
             pp(p('trong'), np(n('thư viện'))))]).

% ----------------------------------------------------------------------------
% PHẦN B: CÁC CẶP TỐI THIỂU (chuỗi sai -> [], câu đối chứng đúng ngay sau đó)
% ----------------------------------------------------------------------------

% Cặp 1 (t07/t08): Kiểm tra ràng buộc danh từ đơn vị - danh từ chính (unit_for/2)
% t07: *An xem tờ tạp chí. (bị bác bỏ vì không có unit_for('tờ', 'tạp chí'))
test_case(t07, ['an', 'xem', 'tờ', 'tạp chí'], []).
% t08: An xem cuốn tạp chí. (câu đối chứng đúng, chỉ đổi 'tờ' -> 'cuốn')
test_case(t08,
          ['an', 'xem', 'cuốn', 'tạp chí'],
          [s(np(pn('an')),
             vp(v('xem'), np(un('cuốn'), n('tạp chí'))))]).

% Cặp 2 (t09/t10): Kiểm tra khung tiểu loại động từ (Subcat: transitive thiếu tân ngữ)
% t09: *Lan đang mượn. (bị bác bỏ vì 'mượn' chỉ là transitive, bắt buộc có NP tân ngữ)
test_case(t09, ['lan', 'đang', 'mượn'], []).
% t10: Lan đang nghỉ. (câu đối chứng đúng, đổi 'mượn' -> nội động từ 'nghỉ')
test_case(t10,
          ['lan', 'đang', 'nghỉ'],
          [s(np(pn('lan')),
             vp(advp(adv('đang')), v('nghỉ')))]).

% Cặp 3 (t11/t12): Kiểm tra tương hợp phó từ mức độ - động từ (AdvMode)
% t11: *Hoa rất mỉm cười. (bị bác bỏ vì 'rất' không đi trước nội động từ thường)
test_case(t11, ['hoa', 'rất', 'mỉm cười'], []).
% t12: Hoa đang mỉm cười. (câu đối chứng đúng, đổi 'rất' -> 'đang')
test_case(t12,
          ['hoa', 'đang', 'mỉm cười'],
          [s(np(pn('hoa')),
             vp(advp(adv('đang')), v('mỉm cười')))]).

% Cặp 4 (t13/t14): Kiểm tra lớp ngữ nghĩa danh từ sau danh từ xưng hô (Class = person)
% t13: *Anh sách đang nghỉ. (bị bác bỏ vì 'anh' chỉ đứng trước danh từ chỉ người)
test_case(t13, ['anh', 'sách', 'đang', 'nghỉ'], []).
% t14: Anh sinh viên đang nghỉ. (câu đối chứng đúng, đổi 'sách' -> 'sinh viên')
test_case(t14,
          ['anh', 'sinh viên', 'đang', 'nghỉ'],
          [s(np(n('anh'), np(n('sinh viên'))),
             vp(advp(adv('đang')), v('nghỉ')))]).

% Cặp 5 (t15/t16): Kiểm tra trật tự hậu bổ ngữ trong NP (ADJP phải đứng trước DEM)
% t15: *Nam đọc sách này mới. (bị bác bỏ vì chỉ định từ 'này' đứng trước tính từ 'mới')
test_case(t15, ['nam', 'đọc', 'sách', 'này', 'mới'], []).
% t16: Nam đọc sách mới này. (câu đối chứng đúng, đổi trật tự thành 'mới' 'này')
test_case(t16,
          ['nam', 'đọc', 'sách', 'mới', 'này'],
          [s(np(pn('nam')),
             vp(v('đọc'), np(n('sách'), adjp(adj('mới')), dem('này'))))]).
