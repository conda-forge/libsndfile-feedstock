# Security backports for libsndfile 1.2.2

libsndfile has not had a release since 1.2.2 (August 2023). These patches backport security
fixes that are merged on upstream `master` (https://github.com/libsndfile/libsndfile) to 1.2.2.

All patches except `0009` are the upstream commits exported unmodified with
`git format-patch` (the `From <sha>` line at the top of each file is the upstream commit).
`0009` is taken verbatim from Debian ([`CVE-2022-33065-9.patch`](https://salsa.debian.org/multimedia-team/libsndfile/-/blob/debian/1.2.2-4/debian/patches/CVE-2022-33065/CVE-2022-33065-9.patch)):
upstream 7156553 does not apply to 1.2.2 because it depends on an unrelated typo-fix
commit, and Debian's refresh changes exactly the same lines. Its `From` line is the
commit on the upstream PR #979 branch (6e162cb), which landed on `master` as 7156553.

Patches `0001`–`0016` are the same changes that Debian ships in libsndfile 1.2.2-4
([debian/patches](https://salsa.debian.org/multimedia-team/libsndfile/-/blob/debian/1.2.2-4/debian/patches)): the 13-patch series for CVE-2022-33065 (upstream PR #979, issue #833),
CVE-2024-50612 and CVE-2025-56226. `0017`–`0019` fix CVEs that Debian does not patch yet.

| Patch | CVE | Upstream commit (libsndfile master) | Upstream PR / issue | Also carried by |
|---|---|---|---|---|
| `0001-mat4-mat5-fix-int-overflow-in-dataend-calculation.patch` | CVE-2022-33065 | [`0754562e13`](https://github.com/libsndfile/libsndfile/commit/0754562e13d2e63a248a1c82f90b30bc0ffe307c) | #979 | Debian CVE-2022-33065-1.patch, Arch |
| `0002-au-avoid-int-overflow-while-calculating-data_end.patch` | CVE-2022-33065 | [`a5afea2e24`](https://github.com/libsndfile/libsndfile/commit/a5afea2e24080ddf5c7b8e26c29cdbd94ae8226b) | #979 | Debian CVE-2022-33065-2.patch |
| `0003-avr-fix-int-overflow-in-avr_read_header.patch` | CVE-2022-33065 | [`2f8eece78c`](https://github.com/libsndfile/libsndfile/commit/2f8eece78cc8b4dce6c95b3045867f0936714db8) | #979 | Debian CVE-2022-33065-3.patch |
| `0004-sds-fix-int-overflow-warning-in-sample-calculations.patch` | CVE-2022-33065 | [`2e9f71dd5d`](https://github.com/libsndfile/libsndfile/commit/2e9f71dd5d5c85b5bd4a0573d1fa05b5b89b33a7) | #979 | Debian CVE-2022-33065-4.patch |
| `0005-aiff-fix-int-overflow-when-counting-header-elements.patch` | CVE-2022-33065 | [`187451dbd3`](https://github.com/libsndfile/libsndfile/commit/187451dbd3c044f9a76b6c1d950d458de0103180) | #979 | Debian CVE-2022-33065-5.patch |
| `0006-ircam-fix-int-overflow-in-ircam_read_header.patch` | CVE-2022-33065 | [`5d53193005`](https://github.com/libsndfile/libsndfile/commit/5d5319300587e3d4a146332a2f48674ceb8a0257) | #979 | Debian CVE-2022-33065-6.patch |
| `0007-mat4-mat5-fix-int-overflow-when-calculating-blockwidth.patch` | CVE-2022-33065 | [`39f2a4ffe5`](https://github.com/libsndfile/libsndfile/commit/39f2a4ffe5ab77d1cadc2057c2db046a9a3d5d65) | #979 | Debian CVE-2022-33065-7.patch |
| `0008-common-fix-int-overflow-in-psf_binheader_readf.patch` | CVE-2022-33065 | [`6be8906740`](https://github.com/libsndfile/libsndfile/commit/6be8906740cdca067f12920bb4a63f728485aff0) | #979 | Debian CVE-2022-33065-8.patch |
| `0009-nms_adpcm-fix-int-overflow-in-signal-estimate.patch` | CVE-2022-33065 | [`7156553246`](https://github.com/libsndfile/libsndfile/commit/71565532463b22c24824101845a533a67bff4c9c) | #979 | Debian CVE-2022-33065-9.patch (file taken verbatim from Debian: upstream 7156553 refreshed for 1.2.2, same changed lines) |
| `0010-nms_adpcm-fix-int-overflow-in-sf.frames-calc.patch` | CVE-2022-33065 | [`3fb27a2c93`](https://github.com/libsndfile/libsndfile/commit/3fb27a2c93a11dd3321b0b13140d89ebb39060cb) | #979 | Debian CVE-2022-33065-10.patch |
| `0011-pcm-fix-int-overflow-in-pcm_init.patch` | CVE-2022-33065 | [`09f8f8d554`](https://github.com/libsndfile/libsndfile/commit/09f8f8d5544d98a5a2d28504c02314a2a816ac37) | #979 | Debian CVE-2022-33065-11.patch |
| `0012-rf64-fix-int-overflow-in-rf64_read_header.patch` | CVE-2022-33065 | [`4970402595`](https://github.com/libsndfile/libsndfile/commit/49704025956f03751d3436a0bb42287cd7f434b6) | #979 | Debian CVE-2022-33065-12.patch |
| `0013-ima_adpcm-fix-int-overflow-in-ima_reader_init.patch` | CVE-2022-33065 | [`9a829113c8`](https://github.com/libsndfile/libsndfile/commit/9a829113c88a51e57c1e46473e90609e4b7df151) | #979 | Debian CVE-2022-33065-13.patch, nixpkgs |
| `0014-ogg-better-error-checking-for-vorbis.patch` | CVE-2024-50612 | [`4755f5bd78`](https://github.com/libsndfile/libsndfile/commit/4755f5bd7854611d92ad0f1295587b439f9950ba) | #1045 | Debian 0039, Fedora, Alpine, nixpkgs |
| `0015-mpeg_l3_encode-fix-memory-leak-in-encoder-init.patch` | CVE-2025-56226 | [`d9a35ea0d5`](https://github.com/libsndfile/libsndfile/commit/d9a35ea0d5c64c19dd635ae578e0028df8f66d6a) | issue #1089 | Debian 0051 |
| `0016-sndfile-convert-fix-memory-leak.patch` | CVE-2025-56226 | [`68f6c16fe1`](https://github.com/libsndfile/libsndfile/commit/68f6c16fe1407eff4cdde158566694c3ed666c2f) | issue #1089 | Debian 0052 |
| `0017-ima_adpcm-fix-signed-integer-overflow-in-sf.frames.patch` | CVE-2026-37555 | [`3d63704f66`](https://github.com/libsndfile/libsndfile/commit/3d63704f6654e8bc02fd5b97c069e7fd6a44e44c) | #1123 | nixpkgs |
| `0018-ircam-use-psf_lrintf-when-reading-samplerate.patch` | CVE-2025-52194 | [`7ff854d1e0`](https://github.com/libsndfile/libsndfile/commit/7ff854d1e0bd9a751a9ff52ed980c62afced91fe) | issue #1082 | none found; the commit does not name the CVE, matched by file, function and description |
| `0019-mpeg-sanitize-float-double-input-to-LAME.patch` | CVE-2024-50613 | [`ecbccc2f23`](https://github.com/libsndfile/libsndfile/commit/ecbccc2f23de6cefd2d97842fc0333bb742a0625) | #1198 | none found |

The patches apply with no fuzz to the release tarball in this order, after
`disable_libs_private_pkgconfig.patch`.
