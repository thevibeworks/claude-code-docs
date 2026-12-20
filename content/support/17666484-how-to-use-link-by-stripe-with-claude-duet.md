# How to use Link by Stripe with Claude Duet

Connect Link, Stripe's digital wallet, to Claude Duet so it can pay for purchases you approve.

Link is available in Claude Duet on Pro, Max, and Ultra plans in the US, Brazil, Canada, Japan, Mexico, and Singapore. It isn't available in Claude, Cowork, or Claude Code for now.

Link is separate from the Stripe connector, which lets Claude work in your Stripe account. You can use either one without the other.

## What you can do

- **Approve every purchase.** Claude Duet is designed to ask you before each purchase and not submit the Link payment until you approve the maximum amount. When you approve, Link may place a temporary authorization on your selected payment method. The final charge is completed only if the merchant completes the purchase.

- **Pay with a one-time card.** Each purchase uses a one-time card that works once, up to the amount you approved.

## How to connect

Link isn't listed in the connectors directory. You connect it in Claude Duet.

1. In Claude Duet, select the **Plugins** icon next to your account. If you don't see it, select your account, then select **Connections** or **Plugins**.

2. Scroll to the bottom, select **Payments**, then select **Link**.

3. Sign in to your Link account and approve access.

Claude Duet also suggests connecting Link when you ask for something that needs a payment.

Claude Duet can see the last four digits of your saved payment methods and your billing address. It doesn't have access to your full card or bank account numbers.

## How to pay with Link

1. Ask Claude Duet for what you need, like "Reorder ink for the office printer."

2. Claude Duet finds the item and asks you to approve the purchase.

3. Create or sign in to your Link account using the Link mobile app or app.link.com, then approve your Spend Request.

4. Claude Duet pays with a one-time card limited to the amount you approved.

## Current limitations

- Link is available only in Claude Duet, on Pro, Max, and Ultra plans in the US, Brazil, Canada, Japan, Mexico, and Singapore.

- Link supports purchases in the currencies listed in the FAQ below.

- Claude Duet can't pay with Link until you approve the amount in the Link app.

- A business may decline or block checkout after you approve the Spend Request.

- A failed purchase may temporarily appear as pending on the selected funding method.

- Claude Duet can’t make recurring payments with Link.

- Some sites can block Claude Duet from paying. If that happens, you may need to finish the purchase yourself.

---

## Frequently asked questions

### Can Claude Duet buy something without asking me?

Claude Duet is designed to ask before each purchase, and it can't pay with Link until you approve the amount in the Link app.

### Why can't I find Link in the connectors directory?

Link is built into Claude Duet, so you connect it there.

### Is Link the same as the Stripe connector?

No. The Stripe connector lets Claude work in your Stripe account, for example to check for unpaid invoices. Link pays for purchases. You connect them separately.

### Who do I contact about a charge, a refund, or a problem with a purchase?

- Contact the store for order status, delivery, cancellations, returns, damaged or incorrect products, and product refunds.

- Contact **[Link Support](https://support.link.com/topics/link-agent-wallet)** for Link account problems, approval problems, payment-method issues, duplicate or incorrect payment amounts, an unrecognized Link payment, or a payment authorization that remains pending after a failed purchase.

- Contact **[our Support team](https://support.claude.com/en/articles/9015913-how-to-get-support)** if Claude Duet selected a different product, store, quantity, or option than you requested, or if Claude Duet itself didn't work correctly. You can tell Claude Duet what happened directly in the chat and it will pass your report to our team.

- If you don't recognize a purchase, deny any pending approval requests, disconnect Link from Claude Duet, and contact Link Support promptly.

### How do I disconnect Link?

1. In Claude Duet, select the **Plugins** icon next to your account. If you don't see it, select your account, then select **Connections** or **Plugins**.

2. Select "Payments," then choose "Link."

3. Select "Disconnect."

### Which currencies can I use with Link?

Link supports purchases in these currencies: Albanian Lek (ALL), Algerian Dinar (DZD), Angolan Kwanza (AOA), Argentine Peso (ARS), Armenian Dram (AMD), Aruban Florin (AWG), Australian Dollar (AUD), Azerbaijani Manat (AZN), Bahamian Dollar (BSD), Bahraini Dinar (BHD), Bangladeshi Taka (BDT), Barbadian Dollar (BBD), Belize Dollar (BZD), Bermudian Dollar (BMD), Bolivian Boliviano (BOB), Bosnia-Herzegovina Convertible Mark (BAM), Botswanan Pula (BWP), Brazilian Real (BRL), British Pound (GBP), Brunei Dollar (BND), Burundian Franc (BIF), Cambodian Riel (KHR), Canadian Dollar (CAD), Cape Verdean Escudo (CVE), Caribbean Guilder (XCG), Cayman Islands Dollar (KYD), Central African CFA Franc (XAF), CFP Franc (XPF), Chilean Peso (CLP), Chinese Yuan (CNY), Colombian Peso (COP), Comorian Franc (KMF), Congolese Franc (CDF), Costa Rican Colón (CRC), Czech Koruna (CZK), Danish Krone (DKK), Djiboutian Franc (DJF), Dominican Peso (DOP), East Caribbean Dollar (XCD), Egyptian Pound (EGP), Ethiopian Birr (ETB), Euro (EUR), Falkland Islands Pound (FKP), Fijian Dollar (FJD), Gambian Dalasi (GMD), Georgian Lari (GEL), Gibraltar Pound (GIP), Guatemalan Quetzal (GTQ), Guinean Franc (GNF), Guyanese Dollar (GYD), Haitian Gourde (HTG), Honduran Lempira (HNL), Hong Kong Dollar (HKD), Hungarian Forint (HUF), Indian Rupee (INR), Indonesian Rupiah (IDR), Israeli New Shekel (ILS), Jamaican Dollar (JMD), Japanese Yen (JPY), Jordanian Dinar (JOD), Kazakhstani Tenge (KZT), Kenyan Shilling (KES), Kuwaiti Dinar (KWD), Kyrgyz Som (KGS), Laotian Kip (LAK), Lebanese Pound (LBP), Lesotho Loti (LSL), Liberian Dollar (LRD), Macanese Pataca (MOP), Macedonian Denar (MKD), Malagasy Ariary (MGA), Malawian Kwacha (MWK), Malaysian Ringgit (MYR), Maldivian Rufiyaa (MVR), Mauritian Rupee (MUR), Mexican Peso (MXN), Moldovan Leu (MDL), Mongolian Tugrik (MNT), Moroccan Dirham (MAD), Mozambican Metical (MZN), Namibian Dollar (NAD), Nepalese Rupee (NPR), New Taiwan Dollar (TWD), New Zealand Dollar (NZD), Nicaraguan Córdoba (NIO), Nigerian Naira (NGN), Norwegian Krone (NOK), Omani Rial (OMR), Pakistani Rupee (PKR), Panamanian Balboa (PAB), Papua New Guinean Kina (PGK), Paraguayan Guarani (PYG), Peruvian Sol (PEN), Philippine Peso (PHP), Polish Zloty (PLN), Qatari Riyal (QAR), Romanian Leu (RON), Rwandan Franc (RWF), Samoan Tala (WST), Saudi Riyal (SAR), Serbian Dinar (RSD), Seychellois Rupee (SCR), Sierra Leonean Leone (SLE), Singapore Dollar (SGD), Solomon Islands Dollar (SBD), Somali Shilling (SOS), South African Rand (ZAR), South Korean Won (KRW), Sri Lankan Rupee (LKR), St. Helena Pound (SHP), Surinamese Dollar (SRD), Swazi Lilangeni (SZL), Swedish Krona (SEK), Swiss Franc (CHF), Tajikistani Somoni (TJS), Tanzanian Shilling (TZS), Thai Baht (THB), Tongan Paʻanga (TOP), Trinidad & Tobago Dollar (TTD), Tunisian Dinar (TND), Turkish Lira (TRY), Ukrainian Hryvnia (UAH), United Arab Emirates Dirham (AED), Uruguayan Peso (UYU), US Dollar (USD), Uzbekistani Som (UZS), Vanuatu Vatu (VUV), Vietnamese Dong (VND), West African CFA Franc (XOF), and Zambian Kwacha (ZMW).