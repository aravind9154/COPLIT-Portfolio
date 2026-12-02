# Discovery and product strategy

## Market evidence
- [Baymard checkout research](https://baymard.com/blog/cart-abandonment-rate): the accessible 2026 article reports an average 70.22% cart abandonment across 50 studies, and 42% of surveyed US shoppers reporting browsing rather than purchase intent. Among remaining reported reasons, excessive additional costs (40%), slow delivery (20%), registration (18%) and complexity (17%) motivate investigation. These are survey findings, not merchant-specific conversion data.
- [WooCommerce accounts](https://woocommerce.com/document/configuring-woocommerce-settings/accounts-and-privacy/): configurable guest checkout, with account requirements for subscriptions.
- [Shopify shipping rates](https://help.shopify.com/en/manual/fulfillment/setup/shipping-rates/setting-up-shipping-rates): applicable shipping options appear after destination information.
- [Mastercard South Africa retail report](https://www.mastercard.com/news/media/kzon35if/online-retail-in-south-africa-2025-final-draft.pdf): checkout complexity and shipping fees are reported concerns in a different market; do not pool percentages across studies.

## Customer hypotheses
Budget-conscious shoppers want a predictable total; time-conscious shoppers want fewer steps; delivery-sensitive shoppers want credible arrival estimates; cautious first-time shoppers want understandable payment and return conditions. These are proto-personas, not interviewed participants.

Current illustrative journey: cart → account gate → address → late fee → payment → possible abandonment.
Proposed journey: cart estimate → guest or sign-in choice → destination and delivery → confirmed total → secure payment → confirmation.

## Options and trade-offs
| Option | Benefit | Constraint | Decision |
|---|---|---|---|
| Early price estimate | Predictability | Destination-dependent fees | MVP |
| Guest checkout | Less friction | Guest order access and privacy | MVP for eligible orders |
| Delivery estimate | Better expectations | Fulfillment data accuracy | MVP |
| Free shipping | Lower buyer cost | Margin exposure | Defer |
| More payment methods | More choice | Integration and compliance | Investigate |
| AI assistant | Possible guidance | Complexity without proven need | Exclude |

RICE = monthly eligible reach × impact × confidence / person-weeks. Inputs in model.html are explicitly illustrative, not survey-derived estimates. MoSCoW: must = guest choice, transparent totals, delivery, secure payment and validation; should = progress recovery, optional account after purchase; could = more payment methods; won't = AI assistant and loyalty redesign. Security and legal dependencies override numeric ranking.

## Discovery next steps
Request merchant funnel events; segment by device and customer status; interview eligible shoppers with consent; validate cost and registration hypotheses before committing engineering resources.