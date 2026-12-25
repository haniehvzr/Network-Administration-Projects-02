# CDN and Caching

## 1. What is CDN?

CDN stands for Content Delivery Network.

A CDN is a network of servers located in different geographical locations. It delivers website content such as images, videos, CSS, JavaScript and other files to users.

The main purpose of a CDN is to improve website speed, reduce server load and provide better performance.

## 2. How CDN Reduces Latency

CDN reduces latency by storing copies of website content on servers located closer to users.

When a user requests a website, the CDN can deliver cached content from a nearby server instead of requesting it from the main server.

This reduces the distance that data travels and decreases response time.

## 3. Origin Server vs Edge Server

### Origin Server

The Origin Server is the main server where the original website content and application are hosted.

It processes requests and provides the original content.

### Edge Server

The Edge Server is a server located closer to users.

It stores cached copies of website content and delivers them to users.

### Main Differences

- Origin Server stores the original website content.
- Edge Server stores cached copies of content.
- Origin Server is the main source of data.
- Edge Server delivers content closer to users.

## 4. Testing CDN with curl

Command:

```bash
curl -I https://www.cloudflare.com
```

The `-I` option displays HTTP response headers.

### Actual Output Analysis

The following headers were received:

```text
HTTP/2 200
server: cloudflare
cache-control: no-store
cf-ray: a6f0c2274a1fd0dc-SOF
content-type: text/html; charset=utf-8
```

### Header Explanation

- `HTTP/2 200`: The HTTP request was successful.
- `server: cloudflare`: Indicates that the response was handled through Cloudflare infrastructure.
- `cf-ray`: A Cloudflare-specific request identifier. The suffix `SOF` identifies the Cloudflare data center code.
- `cache-control: no-store`: Indicates that this response should not be stored in caches.
- `content-type`: Shows that the response contains HTML content.

The `server` and `cf-ray` headers provide evidence of Cloudflare usage. However, `no-store` means this particular response is not intended to be cached.

## Conclusion

CDN improves website performance by delivering content from servers closer to users. It reduces latency, decreases the load on the Origin Server and improves the user experience.
