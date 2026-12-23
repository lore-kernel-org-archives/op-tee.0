Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215E8606A339
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 11:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=fNT57l/E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT2azQcP
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 668F450356
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 11:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1798024939;
	bh=ZFnCXdFni8Jfk1L6j/gvsm7EeBRmOVqg0RLDCfHQZ5U=;
	h=To:Subject:Date:CC:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From:Reply-To:From;
	b=fNT57l/Eey3Boymt/lKnrpABsDBfkPHdCZjg7F9x7+QHQrgHXUnh7t4E2whA6Mr2N
	 RAs/6Ril8T12WZuDKUaCwQonNA61F+VeWMIuQHZzR2HHEYDwkTdp+tht757UAR38AX
	 3LoIMMGmYUPC+5opqMbXp02nm5D407Xj2ponA9THZ0TQL0wFNgiUqYvMhADL4xY2pl
	 LRIVqyTPHkat+pUN+NDt87KFx5T0AwBwnIAmC4sCbMicnXvC7jUvMxOC4RZOb7eQ8N
	 qvcN0dYMekf8HTGhOS0vcAXPXcPGj7czYiHkiFw5/6CedPE3LScagLg0HYEVmbgg+R
	 dfZR0lwTB072g==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id A179440AB7
	for <op-tee@lists.trustedfirmware.org>; Wed, 23 Dec 2026 11:22:11 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT2azQcP;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 20A04609FC;
	Wed, 23 Dec 2026 11:22:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAD4C1F000D9;
	Wed, 23 Dec 2026 11:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024930;
	bh=IErD7/vQzsBPbBGKy6ge6w4bpz9nPJufGSDXf52rM6k=;
	h=From:To:Cc:Subject:Date;
	b=kT2azQcP5dWv96bwXAU/SU7YtEINO3ZTtrTR0O/Ft///KjB6HLOPzIQM7GRq8wqXO
	 tLQn9ewAwA6V9eCTnpEj8dfuXJy4XcucT6o76Syors258FOCUaYHC8T+sZFVX7eSjP
	 Xrh8OMz5HmgGSwgiUjLDoQBU5ik2UiXSgsysZYhHuFn7oXPqw+z8dDLw8Ord8pwRxf
	 1eotLdGcWCjsFikJWTswhXiEFCeVU0o/c8IHOoNSgxu1xWUSdA89DDmgS5BZm3La5l
	 30HbbjrEbjcBimpZ6PESd4y/HbIcXzF758PrNAJkL9Y6TAWYG6ZyMrEj9fV5wssmt7
	 VPGK9rtdNrIAw==
To: lee@kernel.org
Subject: [PATCH v2 00/10] tee: Fix validation, refcounting, and lifecycle issues
Date: Wed, 23 Dec 2026 11:20:27 +0000
Message-ID: <20261223112206.439748-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.00 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	NEURAL_HAM(-0.00)[-0.999];
	DNSWL_BLOCKED(0.00)[172.105.4.254:from];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,javigon.com,oss.qualcomm.com,ti.com,canonical.com,kernel.org,lists.trustedfirmware.org,gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: A179440AB7
X-Spamd-Bar: ------
Message-ID-Hash: PMRC27R6NLXAIHHVPAOGUBVLMMYKAEYQ
X-Message-ID-Hash: PMRC27R6NLXAIHHVPAOGUBVLMMYKAEYQ
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, =?UTF-8?q?Javier=20Gonz=C3=A1lez?= <javier@javigon.com>, Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, Andreas Dannenberg <dannenberg@ti.com>, Aristo Chen <aristo.chen@canonical.com>, Jens Wiklander <jenswi@kernel.org>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, Rodrigo Zaiden <rodrigoffzz@gmail.com>, Sumit Garg <sumit.garg@kernel.org>, Ulf Hansson <ulfh@kernel.org>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/PMRC27R6NLXAIHHVPAOGUBVLMMYKAEYQ/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Lee Jones via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Lee Jones <lee@kernel.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlc2UgaXNzdWVzIHdlcmUgcmVwb3J0ZWQgYnkgU2FzaGlrby4NCg0KVGhpcyBzZXJpZXMgcmVz
b2x2ZXMgdGVuIGlzc3VlcyBhY3Jvc3MgdGhlIFF1YWxjb21tIFRFRSwgT1AtVEVFLCBhbmQNCmNv
cmUgVEVFIGRyaXZlcnMgY292ZXJpbmcgaW5wdXQgcGFyYW1ldGVyIHZhbGlkYXRpb24sIG9iamVj
dCByZWZlcmVuY2UNCmxlYWtzLCBRVEVFIG1lc3NhZ2UgYnVmZmVyIGJvdW5kcyBjaGVja3MsIHBy
b2JlIHJlZ2lzdHJhdGlvbiBvcmRlcmluZywNCndvcmtxdWV1ZSBsaWZlY3ljbGUgdGVhcmRvd24s
IGR5bmFtaWMgcHJvdG1lbSBwb29sIHJlZmNvdW50aW5nLCBETUENCmFsbG9jYXRpb24gb3ZlcmZs
b3cgY2hlY2tzLCBhbmQgTlVMTCBzaGFyZWQtbWVtb3J5IGhhbmRsaW5nLg0KDQp2MSA9PiB2MjoN
CiAtIFJlYmFzZSBvbnRvIGxhdGVzdCBsaW51eC1uZXh0DQogLSBDb2xsZWN0IEFja2VkLWJ5IGFu
ZCBSZXZpZXdlZC1ieSB0YWdzIGZyb20gU3VtaXQgR2FyZyBvbiBwYXRjaGVzIDEsDQogICAyLCA1
LCBhbmQgNyAoZHJvcCB2MSBSZXZpZXdlZC1ieSBvbiBwYXRjaGVzIDQgYW5kIDggZm9sbG93aW5n
IHJld29yaykNCiAtIERyb3AgdjEgcGF0Y2ggOSAob3B0ZWVfbm90aWZfd2FpdCgpIGNsZWFudXAp
IHBlciBTdW1pdCBHYXJnDQogLSBxY29tdGVlIChwYXRjaCAzKTogZHJvcCB0aGUgcmVkdW5kYW50
IHFjb210ZWVfbXNnX2FyZ3MoKSBjaGVjaywNCiAgIHNuYXBzaG90IG1zZy0+Y291bnRzIGFuZCBz
aGFyZWQtbWVtb3J5IG9mZnNldC9zaXplL29iamVjdC1JRCBmaWVsZHMNCiAgIHdpdGggUkVBRF9P
TkNFKCksIGFuZCB2YWxpZGF0ZSBhc3luYyBidWZmZXIgb2Zmc2V0cywgb2JqZWN0IGNvdW50cywN
CiAgIGFuZCBjb25zdW1lZCBzaXplcyBpbiBxY29tdGVlX2dldF9hc3luY19idWZmZXIoKSwgYXN5
bmNfcmVsZWFzZSgpLA0KICAgYW5kIHFjb210ZWVfZmV0Y2hfYXN5bmNfcmVxcygpDQogLSBxY29t
dGVlIChwYXRjaCA0KTogc3luY2hyb25pc2UgZHJpdmVyIHRlYXJkb3duIGFnYWluc3QgcmFjaW5n
IHVzZXINCiAgIG9wZW5zIHdpdGggcWNvbXRlZS0+Y3R4X2xvY2svY2xvc2luZywgaG9sZCBhIHJl
ZmNvdW50IG9uIHFjb210ZWUtPmN0eA0KICAgYWNyb3NzIHVzZXIgY29udGV4dHMsIGRlc3Ryb3kg
cWNvbXRlZS0+d3EgYWZ0ZXIgdW5yZWdpc3RlciwgYW5kDQogICBkb2N1bWVudCB0aGUgbmV3IHN0
cnVjdCBmaWVsZHMgaW4ga2VybmVsLWRvYw0KIC0gb3B0ZWUgKHBhdGNoIDYpOiBtb3ZlIElOSVRf
V09SSygmb3B0ZWUtPnNjYW5fYnVzX3dvcmssIC4uLikgaW50bw0KICAgcHJvYmUgYmVmb3JlIHRl
ZV9kZXZpY2VfcmVnaXN0ZXIoKSBhbmQgY2FsbCBkaXNhYmxlX3dvcmtfc3luYygpIGF0DQogICB0
aGUgc3RhcnQgb2Ygb3B0ZWVfc21jX3JlbW92ZSgpIGFuZCBvcHRlZV9mZmFfcmVtb3ZlKCkgYmVm
b3JlIFNITQ0KICAgY2FjaGUgLyBhc3luYyBub3RpZmljYXRpb24gdGVhcmRvd24NCiAtIHRlZSAv
IG9wdGVlIChwYXRjaCA4KToga2VlcCBtaW5fc2l6ZSBhcyB1NjQgaW4gZ2V0X3Byb3RtZW1fY29u
ZmlnKCkNCiAgIGFuZCBvcHRlZV9wcm90bWVtX2FsbG9jX2R5bl9wb29sKCksIHZhbGlkYXRlIGFn
YWluc3QgemVybyBhbmQNCiAgIFNJWkVfTUFYIC0gKFBBR0VfU0laRSAtIDEpLCBhbmQgcm91bmQg
dXAgd2l0aCBESVZfUk9VTkRfVVAoKSBzbw0KICAgbm9uLXplcm8gc3ViLXBhZ2UgcmVxdWVzdHMg
c3VjY2VlZCBvbiAxNksvNjRLIHBhZ2Uga2VybmVscw0KIC0gdGVlIC8gb3B0ZWUgKHBhdGNoZXMg
OS0xMCk6IHNwbGl0IHRoZSBOVUxMIHRlZV9zaG0gZ3VhcmQgaW4NCiAgIHRlZV9zaG1fZ2V0X3Zh
KCkgYW5kIHRoZSBSUE1CIFJQQyBlcnJvci1jaGVjayBmaXggaW50byB0d28gc2VwYXJhdGUNCiAg
IGNvbW1pdHMgd2l0aCBkaXN0aW5jdCBGaXhlcyB0YWdzDQoNCkNjOiAiSmF2aWVyIEdvbnrDoWxl
eiIgPGphdmllckBqYXZpZ29uLmNvbT4NCkNjOiBBbWlycmV6YSBaYXJyYWJpIDxhbWlycmV6YS56
YXJyYWJpQG9zcy5xdWFsY29tbS5jb20+DQpDYzogQW5kcmVhcyBEYW5uZW5iZXJnIDxkYW5uZW5i
ZXJnQHRpLmNvbT4NCkNjOiBBcmlzdG8gQ2hlbiA8YXJpc3RvLmNoZW5AY2Fub25pY2FsLmNvbT4N
CkNjOiBKZW5zIFdpa2xhbmRlciA8amVuc3dpQGtlcm5lbC5vcmc+DQpDYzogbGludXgtYXJtLW1z
bUB2Z2VyLmtlcm5lbC5vcmcNCkNjOiBvcC10ZWVAbGlzdHMudHJ1c3RlZGZpcm13YXJlLm9yZw0K
Q2M6IFJvZHJpZ28gWmFpZGVuIDxyb2RyaWdvZmZ6ekBnbWFpbC5jb20+DQpDYzogU3VtaXQgR2Fy
ZyA8c3VtaXQuZ2FyZ0BrZXJuZWwub3JnPg0KQ2M6IFVsZiBIYW5zc29uIDx1bGZoQGtlcm5lbC5v
cmc+DQoNCkxlZSBKb25lcyAoMTApOg0KICB0ZWU6IHFjb210ZWU6IFZhbGlkYXRlIGFsbCBwYXJh
bWV0ZXJzIGZvciBURUVfT0JKUkVGX05VTEwgY3JlZGVudGlhbHMNCiAgdGVlOiBxY29tdGVlOiBS
ZWxlYXNlIGlucHV0IG9iamVjdHMgcmF0aGVyIHRoYW4gaW5wdXQgYnVmZmVycyBvbiBlcnJvcg0K
ICB0ZWU6IHFjb210ZWU6IFZhbGlkYXRlIFFURUUgbWVzc2FnZSBidWZmZXIgb2Zmc2V0cyBhbmQg
c2l6ZXMNCiAgdGVlOiBxY29tdGVlOiBEZWZlciB0ZWVfZGV2aWNlX3JlZ2lzdGVyKCkgdW50aWwg
cHJvYmUgaW5pdGlhbGlzYXRpb24NCiAgICBjb21wbGV0ZXMNCiAgdGVlOiBxY29tdGVlOiBSZWxl
YXNlIGNhbGxiYWNrIGlucHV0IG9iamVjdCByZWZlcmVuY2VzIG9uIGVhcmx5IGludm9rZQ0KICAg
IHZhbGlkYXRpb24gZXJyb3JzDQogIHRlZTogb3B0ZWU6IEluaXRpYWxpc2Ugc2Nhbl9idXNfd29y
ayBpbiBwcm9iZSBhbmQgY2FuY2VsIGl0IG9uIHJlbW92YWwNCiAgdGVlOiBvcHRlZTogU2VyaWFs
aXNlIGR5bmFtaWMgcHJvdG1lbSBwb29sIHRlYXJkb3duIHdpdGgNCiAgICByZWZjb3VudF9kZWNf
YW5kX211dGV4X2xvY2soKQ0KICB0ZWU6IFJlamVjdCB6ZXJvIG9yIG92ZXJmbG93aW5nIHBhZ2Vf
Y291bnQgaW4gdGVlX3NobV9hbGxvY19kbWFfbWVtKCkNCiAgdGVlOiBHdWFyZCBhZ2FpbnN0IE5V
TEwgc2htIGluIHRlZV9zaG1fZ2V0X3ZhKCkNCiAgdGVlOiBvcHRlZTogQ2hlY2sgdGVlX3NobV9n
ZXRfdmEoKSBlcnJvcnMgaW4NCiAgICBoYW5kbGVfcnBjX2Z1bmNfcnBtYl9mcmFtZXMoKQ0KDQog
ZHJpdmVycy90ZWUvb3B0ZWUvY29yZS5jICAgICAgICAgIHwgIDMgKy0NCiBkcml2ZXJzL3RlZS9v
cHRlZS9mZmFfYWJpLmMgICAgICAgfCAgNCArKw0KIGRyaXZlcnMvdGVlL29wdGVlL29wdGVlX3By
aXZhdGUuaCB8ICAxICsNCiBkcml2ZXJzL3RlZS9vcHRlZS9wcm90bWVtLmMgICAgICAgfCAyMyAr
KysrLS0tLQ0KIGRyaXZlcnMvdGVlL29wdGVlL3JwYy5jICAgICAgICAgICB8ICA0ICsrDQogZHJp
dmVycy90ZWUvb3B0ZWUvc21jX2FiaS5jICAgICAgIHwgIDQgKysNCiBkcml2ZXJzL3RlZS9xY29t
dGVlL2FzeW5jLmMgICAgICAgfCA3MSArKysrKysrKysrKysrKysrKysrLS0tLQ0KIGRyaXZlcnMv
dGVlL3Fjb210ZWUvY2FsbC5jICAgICAgICB8IDUyICsrKysrKysrKysrKystLS0tDQogZHJpdmVy
cy90ZWUvcWNvbXRlZS9jb3JlLmMgICAgICAgIHwgOTMgKysrKysrKysrKysrKysrKysrKysrKysr
LS0tLS0tLQ0KIGRyaXZlcnMvdGVlL3Fjb210ZWUvcWNvbXRlZS5oICAgICB8ICA4ICsrKw0KIGRy
aXZlcnMvdGVlL3RlZV9zaG0uYyAgICAgICAgICAgICB8IDE1ICsrKy0tDQogMTEgZmlsZXMgY2hh
bmdlZCwgMjE4IGluc2VydGlvbnMoKyksIDYwIGRlbGV0aW9ucygtKQ0KDQotLSANCjIuOTguMC5y
YzIuMzA3LmcyNDRiNTZkYmE4LWdvb2cNCg0K
