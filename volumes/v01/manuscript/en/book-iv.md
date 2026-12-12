# Book IV — Preservation and Substitution

First-pass manuscript; P026 retained unchanged. Technical source leads for GC and profiles require direct verification. Historical phrases are provisional. P032 synoptic plate and all Book IV historical illustrations pending.

## Proposition 25 — Of Werkes Had and Werkes to Be Had

*The descripcion of a werke is not the havynge therof.*

Let a fruyt A be sought. Yf A be duly had in the Store, it may serve according to its office. Yf A be not had, enquire whether it may be brought from another Store, or made according to a descripcion that may be performed.

But the name or marke of A alone bringeth not A into the Store. Yf neither a copye admitted nor a sufficient maner of makyng may be had, the seeking may come to nought.

Therfore distinguish the werke had, the werke that may yet be had, and the werke for whiche no such way is now knowen.

**Modern gloss:** A valid local object, an absent but potentially obtainable object, and an absent object without a known usable realization route are distinct states. A store path alone need not identify a buildable derivation. Availability depends on current store, inputs, configured substituters, and policy.

**Figure plan:** Three conditions of A: solid local object, outlined object with possible route, outlined object with blocked route.

Sources: N02, N03, N08.

## Proposition 26 — Of Werkes Made and Takynge in Stede

*A werke that is already made and may lawfully be had nedeth not to be made of newe.*

Let the fruyt appointed in a descripcion be sought in the Store. Yf it be there and be duly received, there is no nede of newe makyng.

And yf it be not there, but may be had from another Store whiche is admitted, let it be brought thens with the werkes requysyte by its tokens. It must be received according to the rules of testimony and examination.

Yf no such werke may be had, the maker may do the makyng according to the descripcion, yf the thynges requysyte and the instruments be had. Yet is it not sure in alle cases that either way shal suffice. In the figure folowyng these wayes lede unto the Store, and the failure of either is possible.

**Modern gloss:** Reuse a valid available output. When permitted and enabled, obtain the needed object and its reference closure from a configured substituter subject to acceptance policy. When no substitute can be obtained, building is a possible route if a suitable derivation, inputs, builder and configuration are available; failures can prevent realization. A request for an unknown path with no substitute and no derivation cannot generally be built. Do not suggest every failed download automatically falls back; trust exceptions and fallback policy belong to later discussion.

**Figure plan:** Conceptual alternatives, not exhaustive scheduler flowchart. Failed copying/building can also fail; annotate that fact rather than imply all failures route to build.

Sources: N02, N03, N05, N08.

## Proposition 27 — Of the Testimony of Distant Stores

*A werke brought from without must be received according to the ordynaunce of testimony.*

Let a werke be offered from a distant Store under a certeyn marke. Before its admission let the testimony appointed by the receiver be examined, and let the substaunce received be examined according to the measure requysyte.

Yf the testimony of him that setteth the seal be not admitted, the seal alone sufficeth not. And where another maner of examination is permitted by the ordynaunce, let that maner be distinguished from testimony by seal.

The admission of a werke after these rules is not a judgement that every office performed by it is good, nor that its maker hath wrought without fault.

**Modern gloss:** Nix substitution acceptance can depend on configured trusted keys, signatures, content-addressed status, and settings. Signature validation and content integrity do not prove software safety or reproducibility. The documented acceptance alternatives include a trusted signature, an explicitly trusted store, content-addressing, or disabled signature requirements; substituter authorization is separate. These are descriptions of policy, not recommendations to weaken checks.

**Figure plan:** Two offered works with different seals approaching acceptance boundary; distinct content-check route, conditional acceptance.

Sources: N08, N03.

## Proposition 28 — Of the Kepyng of Necessary Werkes

*The kepyng of one werke may require the kepyng of alle the werkes within its compasse.*

Let a token of kepyng be set upon A according to the ordynaunce of the Store. Let A have a token of B, and B a token of C.

In reckenyng what must abide by reason of this token of kepyng, begynne with A and folowe the tokens of the werkes. Thus ben A, B, and C reckened togeder. Yf another token of kepyng lede unto B, reckon B and C not twyes.

The first token of kepyng is to be distinguished from the tokens within the werkes, for therby is appointed where the reckenyng shal begynne.

**Modern gloss:** Garbage collection roots identify starting objects. The reference closure of live roots must be retained by normal garbage collection; additional retention settings and temporary roots can keep other objects alive. Root links are distinct from recorded store-object references.

**Figure plan:** Root symbol R points to A→B→C; optional second root toward B; D outside reachable set.

Sources: N03, N15.

## Proposition 29 — Of the Purgation of Werkes Unkept

*That whiche is not kept by the ordynaunce of preservation may be taken away from the Store.*

Let A be kept by a token of kepyng, and let it have a token of B. Let D be another werke, having no way unto it from any token of kepyng in this ensample.

Yf the ordynaunce appoint no other cause for the kepyng of D, thenne may D be taken away, whiles A and B abide. The taking away of D is not an alteration of the substaunce of A or B.

Yet that whiche seemeth unkept unto one man may be kept by a token whiche he hath not considered. Therfore the true reckenyng must be made according to the whole ordynaunce of the Store.

**Modern gloss:** Normal garbage collection can remove unreachable store objects, subject to all live roots, temporary roots, and retention policy. Unreachable does not imply immediate deletion. The example abstracts over special keep-outputs/keep-derivations settings. No destructive commands provided.

**Figure plan:** Before and after: rooted A→B retained, unrooted D absent after collection.

Sources: N03, N15.

## Proposition 30 — Of Former Ordynaunces Abiding

*By kepyng diverse former ordynaunces may diverse former werkes be preserved.*

Let a former ordynaunce appoint A for an office, and a later ordynaunce appoint B. Let A and B each have a token of C. Yf the tokens of kepyng appointed for either ordynaunce abide, thenne may A and B and their comyn werke C be kept.

The appointment of B for the present office doth not of itself require that A be taken away. Yet the former ordynaunce must be kept in such wise as the rules of preservation allow.

It sufficeth not for the kepyng of a werke that a man remember the olde name alone.

**Modern gloss:** Nix profile generations can retain references to earlier store outputs; retained generations may function as roots. The current generation and historical generations are distinct from the underlying store objects. Removing a generation can make objects eligible for collection if no other root retains them. NixOS-specific system administration deferred to Volume IV.

**Figure plan:** Former and current generation roots point to A and B, both reference C; roots distinct from store references.

Sources: N15, N16.

## Proposition 31 — Of the Retourne unto a Former Werke

*A former werke duly kept may serve agayne without newe makyng.*

Let A have served aforetyme in an office, and let B now serve therein. Yf A and the werkes within its compasse be yet duly had, and yf the ordynaunce of the office suffer the former appointment, A may serve agayne.

Yf A hath been taken away, it may be sought anew by the wayes declared afore. Yet it is not assured that a copye therof may be had, nor that another makyng shal give the very same fruyt.

Nor by retournyng unto A alone ben alle other thynges that were changed without the Store restored.

**Modern gloss:** A profile rollback can select an earlier retained generation without rebuilding its preserved closure. If the generation or objects are gone, recovery depends on available references, substitutes or reproducible builds. Selecting an earlier generation does not restore arbitrary mutable state, databases, or user files.

**Figure plan:** Present and former selector positions; retained A available; separate conditional recovery route if missing.

Sources: N02, N15, N16.

## Proposition 32 — Of the Whole Art in Breve

*The art here declared requireth that the descripcion, the makyng, the havynge, and the kepyng of a werke be distinguished.*

First consider the descripcion and the thynges requysyte. Consider next how the fruyt may be had, whether it be founde in the Store, brought from another Store by an admitted way, or made by a maker having sufficient instruments.

Whan the werke is had, consider its tokens and its compasse. By the tokens of kepyng may certain werkes abide, and others may be taken away according to the ordynaunce. The werkes kept may serve diverse offices and diverse tymes.

In alle these thynges let the accorde of a fruyt be examined by its appointed measure. Neither the constancy of a name, nor the fixyng of one copye, nor the admission of a werke, is alone a surety of alle the accorde desired.

Thus endeth this volume of the first groundes of the art; the particular maners of writing, makyng and ordering shal be declared in their owne places.

**Modern gloss:** Synthesis of distinct specification, realization, reference closure, retention, selection and reproducibility concepts. Closing formula is a provisional editorial choice. No new guarantee or scheduler sequence asserted. Later volumes remain parked.

**Figure plan:** Synoptic full-page plate: specification and possible realization routes, store-reference closure, roots, preservation/collection, reuse and comparison; no unconditional route.

Sources: N01, N02, N03, N08, N15.
