'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "bb7d1171e3017681c1bf99c998678251",
"assets/AssetManifest.bin.json": "dca695b77dfd557928861ebbb2683c75",
"assets/assets/fonts/Adelia.otf": "80a3142b86fb075d6d18af9cc9080c25",
"assets/assets/images/bubur_ayam.jpg": "3e76518622dcc1ff55b27ad6fb7f1d4c",
"assets/assets/images/cianjur_hero.jpg": "52b713d923f650de8edacd7933b8637d",
"assets/assets/images/dodol.jpg": "6b6872159509640752d361392b270beb",
"assets/assets/images/food_bg.png": "5f50af9fc00bb8cf545a82a5e4bd39c0",
"assets/assets/images/geco.jpg": "cc7d8c3d5a1894333f5505d5b0e62018",
"assets/assets/images/ikan_bakar.jpg": "b535fc206c97a8e550462b87a9c90cb9",
"assets/assets/images/ikan_masak_tauco.png": "7953a4fe7382e5547b20faa42a2187d9",
"assets/assets/images/keripik_singkong.png": "1c896af6d54253b561856f7ee17bd448",
"assets/assets/images/kue_ali.jpg": "6381ebc22ff12f7c9b773e61ae8196a8",
"assets/assets/images/kupat_tahu.jpeg": "448460688281f2831d21a3bc93ab9493",
"assets/assets/images/laksa.jpg": "a3e3f0cf463daadf4a6f5c6046df65db",
"assets/assets/images/manisan.jpeg": "e2ed38ee9c216efa7add400e2c1e07de",
"assets/assets/images/mie_ayam_coet.jpg": "921b2f6fe0dd6f6b1e7f458a95488a24",
"assets/assets/images/mochi.jpg": "8cb0ab84d4c51296793625bf0ffed710",
"assets/assets/images/nasi_liwet.jpg": "efb4d72aed0c5599c4c7f8a5f5c80282",
"assets/assets/images/opak.jpg": "7a3d7e4238e696b5faad8c9ac9073aec",
"assets/assets/images/pepes_ikan_mas.jpg": "895ef3a909097cb6b61349cd1bb366a3",
"assets/assets/images/pesmol.jpg": "e1c3a47a9ff4f6a33257e50d2afd990e",
"assets/assets/images/putu_mayang.jpg": "f594607654b58669e2a0b0ccddec4f9e",
"assets/assets/images/rengginang.jpg": "9b979cad2c6fb1122609e4274aa45be5",
"assets/assets/images/roti_tan_keng_cu.jpg": "c5acf8a2ec58ff98f0f4cb4a382b3d3c",
"assets/assets/images/sale_pisang.jpg": "8213582265da13176738cae6378e418a",
"assets/assets/images/sambel_hejo.jpg": "18ac503aa1cc18be0cdc81f0a513434d",
"assets/assets/images/sate_maranggi.jpg": "e2b1d041b19295466d4ba8ece93c5089",
"assets/assets/images/sayur_tauco.jpg": "40f5ccbd54e3a9c5ee4223d6ec50bf43",
"assets/assets/images/tahu_tauco.jpg": "b6c71273b11d49b903f2697c25cc6dfd",
"assets/FontManifest.json": "3d55d1c9b9deb745ca5ba6b5c2304951",
"assets/fonts/MaterialIcons-Regular.otf": "4220ec64ab3e694af9ed67450f4ed968",
"assets/NOTICES": "99d5ed17a27635c193a2ec93286cd990",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/shaders/stretch_effect.frag": "40d68efbbf360632f614c731219e95f0",
"canvaskit/canvaskit.js": "8331fe38e66b3a898c4f37648aaf7ee2",
"canvaskit/canvaskit.js.symbols": "a3c9f77715b642d0437d9c275caba91e",
"canvaskit/canvaskit.wasm": "9b6a7830bf26959b200594729d73538e",
"canvaskit/chromium/canvaskit.js": "a80c765aaa8af8645c9fb1aae53f9abf",
"canvaskit/chromium/canvaskit.js.symbols": "e2d09f0e434bc118bf67dae526737d07",
"canvaskit/chromium/canvaskit.wasm": "a726e3f75a84fcdf495a15817c63a35d",
"canvaskit/skwasm.js": "8060d46e9a4901ca9991edd3a26be4f0",
"canvaskit/skwasm.js.symbols": "3a4aadf4e8141f284bd524976b1d6bdc",
"canvaskit/skwasm.wasm": "7e5f3afdd3b0747a1fd4517cea239898",
"canvaskit/skwasm_heavy.js": "740d43a6b8240ef9e23eed8c48840da4",
"canvaskit/skwasm_heavy.js.symbols": "0755b4fb399918388d71b59ad390b055",
"canvaskit/skwasm_heavy.wasm": "b0be7910760d205ea4e011458df6ee01",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter.js": "24bc71911b75b5f8135c949e27a2984e",
"flutter_bootstrap.js": "2ef9f9036d7b801f64046463b578c067",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "6b192319e3a02dbe37c9b1c760abfb9d",
"/": "6b192319e3a02dbe37c9b1c760abfb9d",
"main.dart.js": "0e58c697236d8dae68db4eecc5ac41c2",
"manifest.json": "0809e8edf14a6b0e410733eba05ca889",
"version.json": "23ccce9ce60896523f64fdc1bb7d1afb"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
