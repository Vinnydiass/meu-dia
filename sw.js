// Busca na rede primeiro (atualizações aparecem logo); usa a cópia salva se estiver sem internet.
self.addEventListener('fetch', e => {
  const url = new URL(e.request.url);
  if (e.request.method !== 'GET' || (url.origin !== location.origin && url.host !== 'cdn.jsdelivr.net')) return;
  e.respondWith(fetch(e.request).then(r => {
    const copia = r.clone();
    if (r.ok) caches.open('meudia').then(c => c.put(e.request, copia));
    return r;
  }).catch(() => caches.match(e.request)));
});
