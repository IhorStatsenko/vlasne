/**
 * Stateless CORS Proxy for Vlasne (Власне²) — Cloudflare Worker
 * Target path in repository: infra/cors_proxy/worker.js
 *
 * Security & Privacy guarantees:
 * - Zero-Backend Privacy: never receives, logs, or stores user financial data or OAuth tokens.
 * - Strict URL allowlist: only public market/currency endpoints are reachable (prevents SSRF).
 * - Parameter validation: every query parameter is validated against strict regexes.
 * - Origin allowlist: restricts browser access to configured production and local dev origins.
 * - Edge caching: uses Cloudflare `caches.default` to respect upstream rate limits (e.g. Monobank 5 min).
 */

const ALLOWED_ORIGINS = [
  'https://vlasne.app',
  'https://www.vlasne.app',
];

const LOCALHOST_ORIGIN_REGEX = /^http:\/\/(localhost|127\.0\.0\.1)(:\d{1,5})?$/;

const SECURITY_HEADERS = {
  'X-Content-Type-Options': 'nosniff',
  'Referrer-Policy': 'no-referrer',
};

/**
 * Checks whether the request Origin is permitted.
 * Supports optional comma-separated `EXTRA_ALLOWED_ORIGINS` Worker env variable.
 */
function isOriginAllowed(origin, env) {
  if (!origin) return false;
  if (ALLOWED_ORIGINS.includes(origin)) return true;
  if (LOCALHOST_ORIGIN_REGEX.test(origin)) return true;

  if (env && typeof env.EXTRA_ALLOWED_ORIGINS === 'string') {
    const extras = env.EXTRA_ALLOWED_ORIGINS
      .split(',')
      .map((item) => item.trim())
      .filter(Boolean);
    if (extras.includes(origin)) return true;
  }
  return false;
}

function buildCorsHeaders(origin) {
  return {
    'Access-Control-Allow-Origin': origin,
    'Access-Control-Allow-Methods': 'GET, OPTIONS',
    'Access-Control-Allow-Headers': 'Content-Type, Accept',
    'Access-Control-Max-Age': '86400',
    'Vary': 'Origin',
    ...SECURITY_HEADERS,
  };
}

function jsonError(status, message, origin = null) {
  const headers = {
    'Content-Type': 'application/json; charset=utf-8',
    ...(origin ? buildCorsHeaders(origin) : SECURITY_HEADERS),
  };
  return new Response(JSON.stringify({ error: message }), { status, headers });
}

/**
 * Resolves an allowlisted upstream URL and cache TTL (in seconds) from query parameters.
 * Returns `{ url, ttl, canonicalQuery }` or `{ error }`.
 */
function resolveUpstreamTarget(searchParams) {
  const source = searchParams.get('source');
  if (!source) {
    return { error: 'Missing required query parameter: source' };
  }

  switch (source) {
    case 'nbu_rates': {
      const date = searchParams.get('date');
      const valcode = searchParams.get('valcode')?.toUpperCase();
      const params = new URLSearchParams({ json: '' });

      if (date !== null) {
        if (!/^\d{8}$/.test(date)) {
          return { error: 'Invalid date format. Expected YYYYMMDD.' };
        }
        params.set('date', date);
      }
      if (valcode !== undefined) {
        if (!/^[A-Z]{3}$/.test(valcode)) {
          return { error: 'Invalid valcode. Expected 3-letter ISO-4217 code.' };
        }
        params.set('valcode', valcode);
      }

      const queryString = params.toString().replace('json=', 'json');
      return {
        url: `https://bank.gov.ua/NBUStatService/v1/statdirectory/exchange?${queryString}`,
        ttl: 3600, // 1 hour
        canonicalQuery: `source=nbu_rates&${queryString}`,
      };
    }

    case 'nbu_ovdp': {
      return {
        url: 'https://bank.gov.ua/depo_securities?json',
        ttl: 86400, // 24 hours
        canonicalQuery: 'source=nbu_ovdp',
      };
    }

    case 'monobank': {
      return {
        url: 'https://api.monobank.ua/bank/currency',
        ttl: 300, // 5 minutes (Monobank rate limit: 1 req / 5 min)
        canonicalQuery: 'source=monobank',
      };
    }

    case 'privatbank': {
      const coursid = searchParams.get('coursid') ?? '11';
      if (!/^(5|11)$/.test(coursid)) {
        return { error: 'Invalid coursid. Allowed values: 5 (cash) or 11 (card/non-cash).' };
      }
      return {
        url: `https://api.privatbank.ua/p24api/pubinfo?json&exchange&coursid=${coursid}`,
        ttl: 300, // 5 minutes
        canonicalQuery: `source=privatbank&coursid=${coursid}`,
      };
    }

    case 'stock_quote': {
      const rawSymbol = searchParams.get('symbol');
      if (!rawSymbol) {
        return { error: 'Missing required query parameter: symbol' };
      }
      const symbol = rawSymbol.trim().toUpperCase();
      if (!/^[A-Z0-9.\-^=]{1,15}$/.test(symbol)) {
        return { error: 'Invalid stock ticker symbol.' };
      }
      return {
        url: `https://query1.finance.yahoo.com/v8/finance/chart/${encodeURIComponent(symbol)}?interval=1d&range=1d`,
        ttl: 300, // 5 minutes
        canonicalQuery: `source=stock_quote&symbol=${encodeURIComponent(symbol)}`,
      };
    }

    case 'crypto_quote': {
      const rawSymbol = searchParams.get('symbol');
      const rawIds = searchParams.get('ids');

      if (rawSymbol) {
        const symbol = rawSymbol.trim().toUpperCase();
        if (!/^[A-Z0-9]{2,20}$/.test(symbol)) {
          return { error: 'Invalid crypto trading pair symbol (expected e.g. BTCUSDT).' };
        }
        return {
          url: `https://api.binance.com/api/v3/ticker/price?symbol=${encodeURIComponent(symbol)}`,
          ttl: 60, // 1 minute
          canonicalQuery: `source=crypto_quote&symbol=${encodeURIComponent(symbol)}`,
        };
      }

      if (rawIds) {
        const ids = rawIds.trim().toLowerCase();
        const vs = (searchParams.get('vs_currencies') ?? 'usd').trim().toLowerCase();
        if (!/^[a-z0-9,\-]{1,100}$/.test(ids)) {
          return { error: 'Invalid CoinGecko ids parameter.' };
        }
        if (!/^[a-z]{3,5}$/.test(vs)) {
          return { error: 'Invalid vs_currencies parameter.' };
        }
        return {
          url: `https://api.coingecko.com/api/v3/simple/price?ids=${encodeURIComponent(ids)}&vs_currencies=${encodeURIComponent(vs)}`,
          ttl: 60, // 1 minute
          canonicalQuery: `source=crypto_quote&ids=${encodeURIComponent(ids)}&vs=${encodeURIComponent(vs)}`,
        };
      }

      return { error: 'Missing required parameter for crypto_quote: symbol or ids.' };
    }

    default:
      return { error: `Unsupported source: ${source}` };
  }
}

export default {
  async fetch(request, env, ctx) {
    const origin = request.headers.get('Origin');

    if (!isOriginAllowed(origin, env)) {
      return jsonError(403, 'Origin not allowed');
    }

    if (request.method === 'OPTIONS') {
      return new Response(null, {
        status: 204,
        headers: buildCorsHeaders(origin),
      });
    }

    if (request.method !== 'GET') {
      return jsonError(405, 'Method not allowed. Only GET and OPTIONS are supported.', origin);
    }

    const requestUrl = new URL(request.url);
    const target = resolveUpstreamTarget(requestUrl.searchParams);

    if (target.error) {
      return jsonError(400, target.error, origin);
    }

    const cache = caches.default;
    const cacheKeyUrl = new URL(requestUrl.origin);
    cacheKeyUrl.pathname = '/__cache';
    cacheKeyUrl.search = target.canonicalQuery;
    const cacheKey = new Request(cacheKeyUrl.toString(), { method: 'GET' });

    const cachedResponse = await cache.match(cacheKey);
    if (cachedResponse) {
      const headers = new Headers(cachedResponse.headers);
      const corsHeaders = buildCorsHeaders(origin);
      for (const [key, value] of Object.entries(corsHeaders)) {
        headers.set(key, value);
      }
      headers.set('X-Cache', 'HIT');
      return new Response(cachedResponse.body, {
        status: cachedResponse.status,
        headers,
      });
    }

    let upstreamResponse;
    try {
      // Forward only minimal anonymous headers; never pass cookies or authorization headers.
      upstreamResponse = await fetch(target.url, {
        method: 'GET',
        headers: {
          'Accept': 'application/json',
          'User-Agent': 'Vlasne-CORS-Proxy/1.0',
        },
      });
    } catch (_) {
      return jsonError(502, 'Upstream market API request failed.', origin);
    }

    const body = await upstreamResponse.arrayBuffer();
    const contentType = upstreamResponse.headers.get('Content-Type') || 'application/json; charset=utf-8';

    const responseHeaders = new Headers({
      'Content-Type': contentType,
      ...buildCorsHeaders(origin),
      'X-Cache': 'MISS',
    });

    if (upstreamResponse.ok) {
      const cacheHeaders = new Headers({
        'Content-Type': contentType,
        'Cache-Control': `public, max-age=${target.ttl}`,
        ...SECURITY_HEADERS,
      });
      const responseToCache = new Response(body, {
        status: upstreamResponse.status,
        headers: cacheHeaders,
      });
      ctx.waitUntil(cache.put(cacheKey, responseToCache));
      responseHeaders.set('Cache-Control', `public, max-age=${target.ttl}`);
    } else {
      responseHeaders.set('Cache-Control', 'no-store');
    }

    return new Response(body, {
      status: upstreamResponse.status,
      headers: responseHeaders,
    });
  },
};