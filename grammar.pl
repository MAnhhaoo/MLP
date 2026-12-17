:- encoding(utf8).
:- ensure_loaded(lexicon).

% ============================================================================
% 1. CẤP CÂU (S) - STT 1..4
% ============================================================================

% STT 1: S -> NP VP
s(s(NP, VP)) -->
    np(NP, _),
    vp(VP, allow_pp).

% STT 2: S -> NP VP PP (PP gắn ở mức S)
s(s(NP, VP, PP)) -->
    np(NP, _),
    vp(VP, no_pp),
    pp(PP).

% STT 3: S -> ADVP_TIME ',' NP VP
s(s(Time, ',', NP, VP)) -->
    advp_time(Time),
    [','],
    np(NP, _),
    vp(VP, allow_pp).

% STT 4: S -> ADVP_TIME ',' NP VP PP (PP gắn ở mức S)
s(s(Time, ',', NP, VP, PP)) -->
    advp_time(Time),
    [','],
    np(NP, _),
    vp(VP, no_pp),
    pp(PP).

% ============================================================================
% 2. CỤM ĐỘNG TỪ (VP), BỔ NGỮ VP, PHÓ TỪ & GIỚI TỪ - STT 5..26
%    Tham số phụ thứ 2 của vp//2: allow_pp / no_pp (tránh mơ hồ giả với S)
%    Tham số phụ của v//3: khung tiểu loại động từ + chế độ phó từ mức độ
% ============================================================================

% --- H1: Nội động từ (intransitive) ---
% STT 5: VP -> V
vp(vp(V), _) -->
    v(V, intransitive, _).

% STT 6: VP -> ADVP V
vp(vp(ADVP, V), _) -->
    advp(ADVP, AdvMode),
    v(V, intransitive, AdvMode).

% STT 7: VP -> NEG V
vp(vp(NEG, V), _) -->
    neg(NEG),
    v(V, intransitive, _).

% STT 8: VP -> V PP
vp(vp(V, PP), allow_pp) -->
    v(V, intransitive, _),
    pp(PP).

% STT 9: VP -> ADVP V PP
vp(vp(ADVP, V, PP), allow_pp) -->
    advp(ADVP, AdvMode),
    v(V, intransitive, AdvMode),
    pp(PP).

% STT 10: VP -> NEG V PP
vp(vp(NEG, V, PP), allow_pp) -->
    neg(NEG),
    v(V, intransitive, _),
    pp(PP).

% --- H2: Ngoại động từ có tân ngữ NP (transitive) ---
% STT 11: VP -> V NP
vp(vp(V, NP), _) -->
    v(V, transitive, _),
    np(NP, _).

% STT 12: VP -> ADVP V NP
vp(vp(ADVP, V, NP), _) -->
    advp(ADVP, AdvMode),
    v(V, transitive, AdvMode),
    np(NP, _).

% STT 13: VP -> NEG V NP
vp(vp(NEG, V, NP), _) -->
    neg(NEG),
    v(V, transitive, _),
    np(NP, _).

% STT 14: VP -> V NP PP
vp(vp(V, NP, PP), allow_pp) -->
    v(V, transitive, _),
    np(NP, _),
    pp(PP).

% STT 15: VP -> ADVP V NP PP
vp(vp(ADVP, V, NP, PP), allow_pp) -->
    advp(ADVP, AdvMode),
    v(V, transitive, AdvMode),
    np(NP, _),
    pp(PP).

% STT 16: VP -> NEG V NP PP
vp(vp(NEG, V, NP, PP), allow_pp) -->
    neg(NEG),
    v(V, transitive, _),
    np(NP, _),
    pp(PP).

% --- H2: Động từ nhận bổ ngữ VP ('thích' - vp_complement_verb) ---
% STT 17: VP -> V VP_COMP
vp(vp(V, VPComp), _) -->
    v(V, vp_complement_verb, _),
    vp_comp(VPComp).

% STT 18: VP -> ADVP V VP_COMP
vp(vp(ADVP, V, VPComp), _) -->
    advp(ADVP, AdvMode),
    v(V, vp_complement_verb, AdvMode),
    vp_comp(VPComp).

% STT 19: VP -> NEG V VP_COMP
vp(vp(NEG, V, VPComp), _) -->
    neg(NEG),
    v(V, vp_complement_verb, _),
    vp_comp(VPComp).

% STT 20: VP -> V VP_COMP PP
vp(vp(V, VPComp, PP), allow_pp) -->
    v(V, vp_complement_verb, _),
    vp_comp(VPComp),
    pp(PP).

% STT 21: VP -> ADVP V VP_COMP PP
vp(vp(ADVP, V, VPComp, PP), allow_pp) -->
    advp(ADVP, AdvMode),
    v(V, vp_complement_verb, AdvMode),
    vp_comp(VPComp),
    pp(PP).

% STT 22: VP -> NEG V VP_COMP PP
vp(vp(NEG, V, VPComp, PP), allow_pp) -->
    neg(NEG),
    v(V, vp_complement_verb, _),
    vp_comp(VPComp),
    pp(PP).

% --- Bổ ngữ VP không có phó từ và không phủ định ---
% STT 23: VP_COMP -> V
vp_comp(vp(V)) -->
    v(V, intransitive, _).

% STT 24: VP_COMP -> V NP
vp_comp(vp(V, NP)) -->
    v(V, transitive, _),
    np(NP, _).

% --- Cụm phó từ trước động từ (STT 25: ADVP -> ADV) ---
advp(advp(ADV), _) -->
    adv(ADV, aspect_adverb).
advp(advp(ADV), degree_or_aspect) -->
    adv(ADV, degree_adverb).

% --- Cụm giới từ chỉ nơi chốn (STT 26: PP -> P NP) ---
pp(pp(P, NP)) -->
    p(P),
    np(NP, place).

% ============================================================================
% 3. CỤM DANH TỪ (NP) & CỤM TÍNH TỪ (ADJP) - STT 27..42 (không đệ quy trái)
%    Tham số phụ thứ 2 của np//2, np_core//2, np_un//2: lớp danh từ
%    (person / object / place)
% ============================================================================

% STT 27: NP -> PN
np(np(PN), person) -->
    pn(PN).

% STT 28: NP -> DET NP_CORE
np(np(DET, Core), Class) -->
    det(DET),
    np_core(Core, Class).

% STT 29: NP -> N NP_CORE (danh từ xưng hô đứng trước cụm danh từ chỉ người)
np(np(Title, Core), person) -->
    n(Title, title),
    np_core(Core, person).

% STT 30: NP -> NP_CORE
np(Core, Class) -->
    np_core(Core, Class).

% STT 31 (DET -> CD) & STT 50 (DET -> determiner) đặt liền nhau tránh discontiguous
det(det(CD)) -->
    cd(CD).
det(det(D)) -->
    [D], { entry(D, determiner) }.

% --- Lõi cụm danh từ (NP_CORE) ---
% STT 32: NP_CORE -> N
np_core(np(N), Class) -->
    n(N, Class), { common_class(Class) }.

% STT 33: NP_CORE -> N ADJP
np_core(np(N, ADJP), Class) -->
    n(N, Class), { common_class(Class) },
    adjp(ADJP).

% STT 34: NP_CORE -> N DEM
np_core(np(N, DEM), Class) -->
    n(N, Class), { common_class(Class) },
    dem(DEM).

% STT 35: NP_CORE -> N ADJP DEM
np_core(np(N, ADJP, DEM), Class) -->
    n(N, Class), { common_class(Class) },
    adjp(ADJP),
    dem(DEM).

% STT 36: NP_CORE -> NP_UN
np_core(NPUn, Class) -->
    np_un(NPUn, Class).

% STT 37: NP_CORE -> NP_UN ADJP
np_core(np(NPUn, ADJP), Class) -->
    np_un(NPUn, Class),
    adjp(ADJP).

% STT 38: NP_CORE -> NP_UN DEM
np_core(np(NPUn, DEM), Class) -->
    np_un(NPUn, Class),
    dem(DEM).

% STT 39: NP_CORE -> NP_UN ADJP DEM
np_core(np(NPUn, ADJP, DEM), Class) -->
    np_un(NPUn, Class),
    adjp(ADJP),
    dem(DEM).

% STT 40: NP_UN -> UN N (kiểm tra ràng buộc unit_for/2)
np_un(np(un(U), n(N)), Class) -->
    un(un(U)),
    n(n(N), Class),
    { common_class(Class), unit_for(U, N) }.

% --- Cụm tính từ (ADJP) ---
% STT 41: ADJP -> ADJ
adjp(adjp(ADJ)) -->
    adj(ADJ).

% STT 42: ADJP -> ADV ADJ (chỉ nhận phó từ mức độ 'rất')
adjp(adjp(ADV, ADJ)) -->
    adv(ADV, degree_adverb),
    adj(ADJ).

% ============================================================================
% 4. LUẬT TỪ VỰNG - STT 43..54 (tra entry/2 từ lexicon.pl)
% ============================================================================

% STT 43: PN -> proper_name | pronoun
pn(pn(W)) --> [W], { entry(W, proper_name) }.
pn(pn(W)) --> [W], { entry(W, pronoun) }.

% STT 44: N -> person_noun | object_noun | place_noun | title_noun
n(n(W), person) --> [W], { entry(W, person_noun) }.
n(n(W), object) --> [W], { entry(W, object_noun) }.
n(n(W), place)  --> [W], { entry(W, place_noun) }.
n(n(W), title)  --> [W], { entry(W, title_noun) }.

% STT 45: UN -> unit_noun
un(un(W)) --> [W], { entry(W, unit_noun) }.

% STT 46: V -> intransitive | transitive | vp_complement_verb
v(v(W), intransitive, aspect_only) -->
    [W], { entry(W, intransitive) }.
v(v(W), transitive, AdvMode) -->
    [W], { entry(W, transitive), verb_adv_mode(W, AdvMode) }.
v(v(W), vp_complement_verb, degree_or_aspect) -->
    [W], { entry(W, vp_complement_verb) }.

% STT 47: ADV -> aspect_adverb | degree_adverb
adv(adv(W), aspect_adverb) --> [W], { entry(W, aspect_adverb) }.
adv(adv(W), degree_adverb) --> [W], { entry(W, degree_adverb) }.

% STT 48: NEG -> negation
neg(neg(W)) --> [W], { entry(W, negation) }.

% STT 49: ADJ -> adjective
adj(adj(W)) --> [W], { entry(W, adjective) }.

% (STT 50: det//1 đã được đặt liền cùng STT 31 ở trên)

% STT 51: CD -> cardinal
cd(cd(W)) --> [W], { entry(W, cardinal) }.

% STT 52: DEM -> demonstrative
dem(dem(W)) --> [W], { entry(W, demonstrative) }.

% STT 53: P -> preposition
p(p(W)) --> [W], { entry(W, preposition) }.

% STT 54: ADVP_TIME -> time_adverb
advp_time(advp_time(W)) --> [W], { entry(W, time_adverb) }.

% ============================================================================
% 5. VỊ TỪ PHỤ TRỢ CHO RÀNG BUỘC HỢP NHẤT
% ============================================================================

common_class(person).
common_class(object).
common_class(place).

verb_adv_mode('thích', degree_or_aspect).
verb_adv_mode(V, aspect_only) :- V \= 'thích'.
