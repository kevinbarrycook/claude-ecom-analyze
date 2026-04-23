# Ecommerce Schema Reference

JSON-LD patterns for the most valuable ecommerce schemas. Used when scoring schema signals in any audit and when generating fixes.

## Why schema matters for ecom specifically

Schema markup has always mattered for rich results in Google SERPs. In the AI era, it's become the primary way LLMs understand what a page is — because JSON-LD is easier to parse than DOM, and it's unambiguous.

Three schema gaps dominate ecommerce sites:
1. PDPs with no `Product` schema (or invalid `Product` schema that search engines reject)
2. Category pages with no `BreadcrumbList` or `CollectionPage`
3. Any page with a visible FAQ that has no `FAQPage` markup

Fixing these three gaps typically improves both Google rich-result eligibility and AI citation rate.

## Core patterns

### Product + Offer + AggregateRating + Review (PDP)

```json
{
  "@context": "https://schema.org/",
  "@type": "Product",
  "name": "Brooks Ghost 15 Men's Running Shoe",
  "image": [
    "https://example.com/images/ghost-15-1.jpg",
    "https://example.com/images/ghost-15-2.jpg"
  ],
  "description": "Neutral cushioned road running shoe with DNA Loft v2 foam...",
  "sku": "BRK-GHOST15-M-10",
  "mpn": "1103931D012",
  "gtin13": "0195394263756",
  "brand": {
    "@type": "Brand",
    "name": "Brooks"
  },
  "offers": {
    "@type": "Offer",
    "url": "https://example.com/products/brooks-ghost-15",
    "priceCurrency": "USD",
    "price": "139.95",
    "priceValidUntil": "2026-12-31",
    "availability": "https://schema.org/InStock",
    "itemCondition": "https://schema.org/NewCondition",
    "shippingDetails": {
      "@type": "OfferShippingDetails",
      "shippingRate": {
        "@type": "MonetaryAmount",
        "value": "0",
        "currency": "USD"
      },
      "shippingDestination": {
        "@type": "DefinedRegion",
        "addressCountry": "US"
      }
    }
  },
  "aggregateRating": {
    "@type": "AggregateRating",
    "ratingValue": "4.6",
    "reviewCount": "1247"
  },
  "review": [
    {
      "@type": "Review",
      "reviewRating": {
        "@type": "Rating",
        "ratingValue": "5"
      },
      "author": {
        "@type": "Person",
        "name": "Sarah K."
      },
      "reviewBody": "Best daily trainer I've owned..."
    }
  ]
}
```

**Required fields for Google rich results:** name, image, offers (with price, priceCurrency, availability), and either aggregateRating or review.

**Required for strong AI citation:** all of the above plus brand, sku, and a meaningful description.

### BreadcrumbList

```json
{
  "@context": "https://schema.org",
  "@type": "BreadcrumbList",
  "itemListElement": [
    {
      "@type": "ListItem",
      "position": 1,
      "name": "Home",
      "item": "https://example.com/"
    },
    {
      "@type": "ListItem",
      "position": 2,
      "name": "Running Shoes",
      "item": "https://example.com/running-shoes"
    },
    {
      "@type": "ListItem",
      "position": 3,
      "name": "Men's Running Shoes",
      "item": "https://example.com/running-shoes/mens"
    }
  ]
}
```

Every category, collection, and product page should have this.

### CollectionPage + ItemList (category / collection pages)

```json
{
  "@context": "https://schema.org",
  "@type": "CollectionPage",
  "name": "Men's Running Shoes",
  "description": "Shop men's running shoes from Brooks, Hoka, ASICS, Saucony and more.",
  "url": "https://example.com/running-shoes/mens",
  "mainEntity": {
    "@type": "ItemList",
    "numberOfItems": 87,
    "itemListElement": [
      {
        "@type": "ListItem",
        "position": 1,
        "url": "https://example.com/products/brooks-ghost-15"
      },
      {
        "@type": "ListItem",
        "position": 2,
        "url": "https://example.com/products/hoka-clifton-9"
      }
    ]
  }
}
```

### FAQPage

```json
{
  "@context": "https://schema.org",
  "@type": "FAQPage",
  "mainEntity": [
    {
      "@type": "Question",
      "name": "How long do running shoes last?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "Most running shoes last 300\u2013500 miles..."
      }
    },
    {
      "@type": "Question",
      "name": "Should running shoes be a size bigger?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "Yes, most runners size up a half to full size..."
      }
    }
  ]
}
```

Pair this with a visible FAQ block on the page — the visible content and the schema content must match.

### Article / BlogPosting

```json
{
  "@context": "https://schema.org",
  "@type": "BlogPosting",
  "headline": "How to Choose Running Shoes: A Complete Guide",
  "image": "https://example.com/images/choose-running-shoes.jpg",
  "author": {
    "@type": "Person",
    "name": "Kevin Kostakis",
    "url": "https://example.com/authors/kevin"
  },
  "publisher": {
    "@type": "Organization",
    "name": "Example Running",
    "logo": {
      "@type": "ImageObject",
      "url": "https://example.com/logo.png"
    }
  },
  "datePublished": "2026-01-15",
  "dateModified": "2026-04-01",
  "mainEntityOfPage": "https://example.com/blog/choose-running-shoes"
}
```

### Brand (brand landing pages)

```json
{
  "@context": "https://schema.org",
  "@type": "Brand",
  "name": "Hoka",
  "logo": "https://example.com/brands/hoka-logo.png",
  "url": "https://example.com/brands/hoka",
  "description": "Hoka is a French-American athletic footwear brand founded in 2009...",
  "sameAs": [
    "https://www.hoka.com",
    "https://en.wikipedia.org/wiki/Hoka",
    "https://www.instagram.com/hoka/"
  ]
}
```

`sameAs` is particularly important — it explicitly links the on-page entity to the brand's canonical identity on the web.

## Validation

Always validate schema before recommending it. Two tools:
- Google Rich Results Test: https://search.google.com/test/rich-results
- Schema.org validator: https://validator.schema.org/

Common breakage:
- Trailing commas in JSON (invalid JSON → schema ignored entirely)
- `priceValidUntil` in the past (Google throws a warning)
- `availability` using plain strings instead of schema.org URIs
- `aggregateRating` with reviewCount = 0 (will be rejected)
- Multiple conflicting Product blocks on a variant PDP

## When to recommend adding schema vs fixing existing

If a page has no schema at all in a critical category (PDP with no Product, category with no Breadcrumb/Collection): recommend adding.

If a page has schema but it's invalid or incomplete: fixing is higher-leverage than adding new types. Partial schema that search engines reject is worse than no schema because it's already shipped and someone thinks the job is done.
