# Changelog

## [0.3.3](https://github.com/abinnovision/stillmap/compare/core-v0.3.2...core-v0.3.3) (2026-12-17)


### Bug Fixes

* **deps:** bump opentype.js from 2.0.0 to 2.0.1 in the production-dependencies group ([#104](https://github.com/abinnovision/stillmap/issues/104)) ([e1deb66](https://github.com/abinnovision/stillmap/commit/e1deb663fe8b0ae72b662f0e70a16dd03af338bb))
* **deps:** bump pbf from 5.1.2 to 5.2.0 in the production-dependencies group ([#89](https://github.com/abinnovision/stillmap/issues/89)) ([749e961](https://github.com/abinnovision/stillmap/commit/749e9610d48f30ae652f09551c2744c19fe4da91))
* **deps:** bump pbf from 5.2.0 to 5.2.1 in the production-dependencies group ([#96](https://github.com/abinnovision/stillmap/issues/96)) ([502db89](https://github.com/abinnovision/stillmap/commit/502db89b3d1c011d9ce65c8905e89384b8b09cda))

## [0.3.2](https://github.com/abinnovision/stillmap/compare/core-v0.3.1...core-v0.3.2) (2026-10-21)


### Performance Improvements

* **core:** rasterise PNGs off the main thread with a faster encoder ([#61](https://github.com/abinnovision/stillmap/issues/61)) ([8429184](https://github.com/abinnovision/stillmap/commit/842918451f6455405d27f186ad587b3ad00d3e34))
* **core:** speed up label annealing and path building ([#56](https://github.com/abinnovision/stillmap/issues/56)) ([c07d312](https://github.com/abinnovision/stillmap/commit/c07d312aaa4c33b54be510889aca47bd054bba61))

## [0.3.1](https://github.com/abinnovision/stillmap/compare/core-v0.3.0...core-v0.3.1) (2026-10-09)


### Features

* add Overlay component pinned to image corners ([#43](https://github.com/abinnovision/stillmap/issues/43)) ([1659c32](https://github.com/abinnovision/stillmap/commit/1659c32bbb49ceea76e603ff7cbe2b65168cf117))
* **react:** allow appending product attribution entries ([#44](https://github.com/abinnovision/stillmap/issues/44)) ([ccc9b33](https://github.com/abinnovision/stillmap/commit/ccc9b33c96ecd0c29726d6e5fc7290f5e55d9747))

## [0.3.0](https://github.com/abinnovision/stillmap/compare/core-v0.2.0...core-v0.3.0) (2026-10-09)


### ⚠ BREAKING CHANGES

* **labels:** metric-driven label placement with wrapping and annealing ([#14](https://github.com/abinnovision/stillmap/issues/14))

### Features

* add GeoJSON layers with below anchors and style slots ([#42](https://github.com/abinnovision/stillmap/issues/42)) ([5d486f9](https://github.com/abinnovision/stillmap/commit/5d486f92b594859f651aa2e4c1bd834817f2b085))
* **labels:** metric-driven label placement with wrapping and annealing ([#14](https://github.com/abinnovision/stillmap/issues/14)) ([0ea396d](https://github.com/abinnovision/stillmap/commit/0ea396d4cd1c0471e14b5204702823b2133f93c7))


### Bug Fixes

* **core:** read opentype.js metrics from its ESM build ([#16](https://github.com/abinnovision/stillmap/issues/16)) ([22b03ae](https://github.com/abinnovision/stillmap/commit/22b03ae931746c7829b5d15117fbb301df667496))

## [0.2.0](https://github.com/abinnovision/stillmap/compare/core-v0.1.0...core-v0.2.0) (2026-09-02)


### ⚠ BREAKING CHANGES

* **labels:** scope maxCount per element and make density zoom-aware ([#11](https://github.com/abinnovision/stillmap/issues/11))

### Features

* **labels:** scope maxCount per element and make density zoom-aware ([#11](https://github.com/abinnovision/stillmap/issues/11)) ([f7576de](https://github.com/abinnovision/stillmap/commit/f7576defa3f402f738641888adce7e94d18dce15))
* publish three map styles as @stillmap/styles ([#6](https://github.com/abinnovision/stillmap/issues/6)) ([80c4281](https://github.com/abinnovision/stillmap/commit/80c4281c9ef656f848d3c450ed83a1be4d5407b1))


### Bug Fixes

* make stillmap work in a bundled Next.js app ([#7](https://github.com/abinnovision/stillmap/issues/7)) ([a46a2a7](https://github.com/abinnovision/stillmap/commit/a46a2a743a232e8a0e7fbdc2bc868ac93c020566))

## 0.1.0 (2026-09-01)


### Features

* implement draft ([e3524ef](https://github.com/abinnovision/stillmap/commit/e3524ef9542d46e513cb1621ff5f5b412474578c))
* report the resolved viewport, and control markers and embedded fonts ([6f13921](https://github.com/abinnovision/stillmap/commit/6f13921bf46c6d2077d785e307d95810869ec4a1))


### Bug Fixes

* **deps:** bump the production-dependencies group with 2 updates ([#1](https://github.com/abinnovision/stillmap/issues/1)) ([0a7278e](https://github.com/abinnovision/stillmap/commit/0a7278e0aa43ab9672d440af688433006463ce0e))
* refuse to rasterise text with no font declared ([3ed22b8](https://github.com/abinnovision/stillmap/commit/3ed22b83e716f325b13224815f24739da6254ad2))
* update pdf import ([58ae10f](https://github.com/abinnovision/stillmap/commit/58ae10fa537f760d9ef4bacc297a86e83ec82e90))
