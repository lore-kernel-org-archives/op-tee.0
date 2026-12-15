Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC99606A31D
	for <op-tee@archiver.kernel.org>; Thu, 17 Dec 2026 08:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=AKb6h0cj
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 01DEB50382
	for <op-tee@archiver.kernel.org>; Thu, 17 Dec 2026 08:21:44 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=fail reason="signature verification failed" (2048-bit key; unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=AKb6h0cj;
	dkim-atps=neutral
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 1CCA445515
	for <op-tee@lists.trustedfirmware.org>; Tue, 15 Dec 2026 10:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Id:List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=M+oe9aN4f/DOZgcyENj9Blc5mmv14Ggp/dNploSwhco=; t=1797331454;
	x=1798195454; b=AKb6h0cjaFDBllyFJypGwxlgRi0utide6uW+r2eNucg8/765bQCx6LCLecKF/
	+xK2v93r3H6mF9Q1lldlM689skT4ZKe2LrTldiQk+alvKrANzU1E7O8Afy/jGMbZfGtdELdFMTSNe
	nxIJ2CJmW/efHeHj+FplQvTltjoW0Zo0UgCaQsxUSRlr3tc7D5ACHFhE0cpEjDjeUM3e23qSS+i9L
	jkfkP1vy9uhbfV4qOB4X9IOdgHV/jR0BQF/GT2v6S9vDBPDZQzOtTMUHJezP1iPIzCt9foTPbCJ97
	8GjS8A9ile+LvbuFOd+Y8MdqwiY67yxH0Ud+K1mx1LZQXEbz/Q==;
Received: from [167.220.238.95] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xdPzk-009B4m-9W;
	Tue, 15 Dec 2026 05:42:56 -0500
Date: Tue, 15 Dec 2026 16:12:33 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Anup Patel <anup@brainfault.org>
Subject: Re: [PATCH v2 09/15] irqchip/riscv-aplic, hotplug: Update name &
 callbacks to match their hotplug states
Message-ID: <ayEZmfiNgTo7Fw7Z@csail.mit.edu>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
 <CAAhSdy3gnV=k0Q62r7cN-r32pkyZHujt-wMXyXH5pHkCnsFh+A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: base64
In-Reply-To: <CAAhSdy3gnV=k0Q62r7cN-r32pkyZHujt-wMXyXH5pHkCnsFh+A@mail.gmail.com>
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-3.30 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[mit.edu:dkim];
	DMARC_POLICY_ALLOW(-0.50)[mit.edu,none];
	R_SPF_ALLOW(-0.20)[+ip4:128.30.0.0/15];
	R_DKIM_ALLOW(-0.20)[outgoing.csail.mit.edu:s=test20231205];
	ONCE_RECEIVED(0.20)[];
	MIME_GOOD(-0.10)[text/plain];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:3, ipnet:128.30.0.0/15, country:US];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com,amd.com,linuxfoundation.org,kernel.org,dabbelt.com,eecs.berkeley.edu,ghiti.fr,canonical.com,ventanamicro.com,microchip.com,cjdns.fr,foss.st.com,bootlin.com,alliedtelesis.co.nz,gmx.de,svanheule.net,arm.com,rivosinc.com,linaro.org,linux.intel.com,rendec.net,kroah.com,linux-foundation.org,windriver.com,infradead.org,redhat.com,google.com,intel.com,c-sky.com,linux.ibm.com,vger.kernel.org,lists.infradead.org,st-md-mailman.stormreply.com,lists.linaro.org,lists.trustedfirmware.org,linux.microsoft.com];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_GT_50(0.00)[77];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DKIM_TRACE(0.00)[outgoing.csail.mit.edu:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 1CCA445515
X-Spamd-Bar: ---
X-MailFrom: srivatsa@csail.mit.edu
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: PZOZLVSIX7KIRRRF24GVJAMMPILVJJWA
X-Message-ID-Hash: PZOZLVSIX7KIRRRF24GVJAMMPILVJJWA
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:21:40 +0000
CC: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, Chris Packham <chris.packham@alliedtelesis.co.nz>, Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wyso
 cki" <rafael@kernel.org>, Christian Loehle <christian.loehle@arm.com>, Atish Patra <atishp@rivosinc.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>, =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@in
 tel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, coresight@lists.linaro.org, linux-leds@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, Thara Gopinath <tgopinath@linux.microsoft.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/PZOZLVSIX7KIRRRF24GVJAMMPILVJJWA/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW51cCwNCg0KT24gV2VkLCBEZWMgMDksIDIwMjYgYXQgMDU6MzQ6MTlQTSArMDUzMCwgQW51
cCBQYXRlbCB3cm90ZToNCj4gT24gVHVlLCBEZWMgOCwgMjAyNiBhdCAyOjAy4oCvUE0gU3JpdmF0
c2EgUy4gQmhhdCAoTWljcm9zb2Z0KQ0KPiA8c3JpdmF0c2FAY3NhaWwubWl0LmVkdT4gd3JvdGU6
DQo+ID4NCj4gPiBUaGUgQVBMSUMgZGlyZWN0LW1vZGUgZHJpdmVyIHJlZ2lzdGVycyBpdHMgQ1BV
IGhvdHBsdWcgY2FsbGJhY2tzIGF0DQo+ID4gQ1BVSFBfQVBfT05MSU5FX0RZTiwgYnV0IGxhYmVs
cyB0aGUgc3RhdGUgImlycWNoaXAvcmlzY3YvYXBsaWM6c3RhcnRpbmciLg0KPiA+IFRoaXMgaXMg
bWlzbGVhZGluZyBiZWNhdXNlIHRoZSAnc3RhcnRpbmcnIHN1ZmZpeCBkZW5vdGVzIHRoZSBlYXJs
aWVyLA0KPiA+IGludGVycnVwdHMtZGlzYWJsZWQgU1RBUlRJTkcgc2VjdGlvbiwgYW5kIG5vdCB0
aGUgT05MSU5FIHNlY3Rpb24uDQo+ID4NCj4gPiBSZW5hbWUgaXQgdG8gImlycWNoaXAvcmlzY3Yv
YXBsaWM6b25saW5lIiwgZm9sbG93aW5nIHRoZSBuYW1pbmcNCj4gPiBjb252ZW50aW9uIGRvY3Vt
ZW50ZWQgaW4gRG9jdW1lbnRhdGlvbi9jb3JlLWFwaS9jcHVfaG90cGx1Zy5yc3QuDQo+ID4NCj4g
PiBBbHNvLCByZW5hbWUgdGhlIHJlZ2lzdGVyZWQgQ1BVIGhvdHBsdWcgc3RhcnR1cCBhbmQgdGVh
cmRvd24gY2FsbGJhY2tzDQo+ID4gdG8gbWF0Y2ggdGhlIHN0YXRlcyB0aGF0IHRoZXkgYXJlIGFz
c29jaWF0ZWQgd2l0aC4NCj4gPg0KPiA+IE5vIGZ1bmN0aW9uYWwgY2hhbmdlIGludGVuZGVkLCBl
eGNlcHQgZm9yIHRoZSB1cGRhdGUgdG8gdGhlIG5hbWUgc3RyaW5nLA0KPiA+IHdoaWNoIGdldHMg
cmVmbGVjdGVkIGluIHN5c2ZzIG91dHB1dCBhbmQgaW5zdHJ1bWVudGF0aW9uLg0KPiA+DQo+ID4g
UmV2aWV3ZWQtYnk6IFByYXNhbm5hIEt1bWFyIFQgUyBNIDxwdHNtQGxpbnV4Lm1pY3Jvc29mdC5j
b20+DQo+ID4gU2lnbmVkLW9mZi1ieTogU3JpdmF0c2EgUy4gQmhhdCAoTWljcm9zb2Z0KSA8c3Jp
dmF0c2FAY3NhaWwubWl0LmVkdT4NCj4gDQo+IExHVE0uDQo+IA0KPiBSZXZpZXdlZC1ieTogQW51
cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4NCj4gDQoNClRoYW5rIHlvdSBmb3IgdGhlIHJl
dmlldyEgQnV0IFNhc2hpa28gZmxhZ2dlZCBhIGRpZmZlcmVudCBpc3N1ZSAoYW5kIHRydW5jYXRl
ZA0KdGhlIENDIGxpc3QgZm9yIHNvbWUgcmVhc29uLCB3aGljaCBpcyB3aHkgaXQgZGlkbid0IHJl
YWNoIHlvdSBhbmQgc2V2ZXJhbCBvdGhlcnMNCkNDJ2VkIGluIHRoaXMgcGF0Y2gpLg0KDQpUaGUg
QUkgcmV2aWV3IHBvaW50ZWQgb3V0IHRoYXQgdGhlcmUgaXMgYSByZWFsIHVuZGVybHlpbmcgb3Jk
ZXJpbmcgYnVnIGhlcmUgdGhhdA0KbmVlZHMgdG8gYmUgYWRkcmVzc2VkLCBhbmQgb25lIHdheSB0
byBkbyB0aGF0IGlzIHRvIGFsbG9jYXRlIGEgc3RhdGljIFNUQVJUSU5HDQpob3RwbHVnIHN0YXRl
IHNpbWlsYXIgdG8gaG93IGl0IGlzIGRvbmUgaW4gaXJxLXNpZml2ZS1wbGljLmMNCihDUFVIUF9B
UF9JUlFfU0lGSVZFX1BMSUNfU1RBUlRJTkcpDQoNClNhc2hpa28ncyByZXZpZXcgZmVlZGJhY2sg
aXMgcmVwcm9kdWNlZCBiZWxvdyBmb3IgY29udGV4dDoNCmh0dHBzOi8vbG9yZS5rZXJuZWwub3Jn
L2FsbC9zYXNoaWtvLW91dGJveC0yNTYwMDVAa2VybmVsLm9yZy8NCg0KPT09PQ0KDQpbU2V2ZXJp
dHk6IEhpZ2hdDQpTaG91bGQgdGhpcyBtb3ZlIHRoZSBBUExJQyBkaXJlY3QtbW9kZSBob3RwbHVn
IHJlZ2lzdHJhdGlvbiB0byBhIHN0YXRpYw0Kc3RhcnRpbmcgc3RhdGUgaW5zdGVhZCBvZiBrZWVw
aW5nIENQVUhQX0FQX09OTElORV9EWU4/DQoNCk9uIENQVSBvZmZsaW5lLCBDUFVIUF9BUF9PTkxJ
TkVfRFlOIHRlYXJkb3duIG1hc2tzIFJWX0lSUV9FWFQgdmlhDQpkaXNhYmxlX3BlcmNwdV9pcnEo
KSB3aGlsZSB0aGUgb3V0Z29pbmcgQ1BVIGlzIHN0aWxsIG9ubGluZSBhbmQgdGFyZ2V0ZWQgYnkN
CndpcmVkIEFQTElDIGludGVycnVwdHMuICBFeHRlcm5hbCBJUlFzIGFyZSBub3QgbWlncmF0ZWQg
b2ZmIHRoYXQgQ1BVIHVudGlsDQpDUFVIUF9URUFSRE9XTl9DUFUgLT4gX19jcHVfZGlzYWJsZSgp
IC0+IGlycV9taWdyYXRlX2FsbF9vZmZfdGhpc19jcHUoKS4NCg0KQWNyb3NzIGFsbCBpbnRlcnZl
bmluZyBvbmxpbmUgdGVhcmRvd24gc3RhdGVzLCB3aXJlZCBBUExJQyBpbnRlcnJ1cHRzIHJvdXRl
ZA0KdG8gdGhlIG91dGdvaW5nIENQVSBjYW5ub3QgYmUgZGVsaXZlcmVkLCByaXNraW5nIEkvTyBz
dGFsbHMgb3IgQ1BVIGhvdHBsdWcNCmRlYWRsb2Nrcy4NCg0KU3ltbWV0cmljYWxseSwgb24gQ1BV
IG9ubGluZSwgc21wX2NhbGxpbigpIG1hcmtzIHRoZSBDUFUgb25saW5lIGFuZA0KQ1BVSFBfQVBf
SVJRX0FGRklOSVRZX09OTElORSByZXN0b3JlcyBtYW5hZ2VkIGFmZmluaXRpZXMgYmVmb3JlDQpD
UFVIUF9BUF9PTkxJTkVfRFlOIHVubWFza3MgUlZfSVJRX0VYVCwgYWxsb3dpbmcgaW50ZXJydXB0
cyB0byBiZSByb3V0ZWQgdG8NCmEgQ1BVIHRoYXQgY2Fubm90IHlldCByZWNlaXZlIHRoZW0uDQoN
CktlZXBpbmcgQ1BVSFBfQVBfT05MSU5FX0RZTiBhbHNvIGNvbnN1bWVzIGEgc2xvdCBmcm9tIHRo
ZSBmaW5pdGUgZHluYW1pYw0Kc3RhdGUgcG9vbC4gIExpa2UgaXJxLXNpZml2ZS1wbGljLmMgKENQ
VUhQX0FQX0lSUV9TSUZJVkVfUExJQ19TVEFSVElORyksDQphZGRpbmcgYSBzdGF0aWMgQ1BVSFBf
QVBfSVJRX1JJU0NWX0FQTElDX1NUQVJUSU5HIHN0YXRlIHdvdWxkIGZpeCB0aGUNCmhvdHBsdWcg
b3JkZXJpbmcuDQoNCj09PT0NCg0KQXQgYSBoaWdoLWxldmVsIHRoaXMgZmVlZGJhY2sgbWFrZXMg
c2Vuc2UgdG8gbWUsIGJ1dCBJIGRvbid0IGtub3cgZW5vdWdoIGFib3V0DQpyaXNjdi9pcnEgaW50
ZXJuYWxzIHRvIGNyaXRpY2FsbHkgZXZhbHVhdGUgdGhlIGFsbGVnZWQgYnVnIGFuZCBmaXguIENh
biB5b3UNCnBsZWFzZSB0YWtlIGEgbG9vayBhbmQgc3VnZ2VzdCBob3cgdG8gcHJvY2VlZD8NCg0K
VGhhbmsgeW91IHZlcnkgbXVjaCENCg0KUmVnYXJkcywNClNyaXZhdHNhDQoNCj4gDQo+ID4gLS0t
DQo+ID4gIGRyaXZlcnMvaXJxY2hpcC9pcnEtcmlzY3YtYXBsaWMtZGlyZWN0LmMgfCAxMCArKysr
Ky0tLS0tDQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25z
KC0pDQo+ID4NCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9pcnFjaGlwL2lycS1yaXNjdi1hcGxp
Yy1kaXJlY3QuYyBiL2RyaXZlcnMvaXJxY2hpcC9pcnEtcmlzY3YtYXBsaWMtZGlyZWN0LmMNCj4g
PiBpbmRleCBiZmQxMWE4ODQzMTYuLjJiNThkYjQ1MjgyNCAxMDA2NDQNCj4gPiAtLS0gYS9kcml2
ZXJzL2lycWNoaXAvaXJxLXJpc2N2LWFwbGljLWRpcmVjdC5jDQo+ID4gKysrIGIvZHJpdmVycy9p
cnFjaGlwL2lycS1yaXNjdi1hcGxpYy1kaXJlY3QuYw0KPiA+IEBAIC0xODEsNyArMTgxLDcgQEAg
dm9pZCBhcGxpY19kaXJlY3RfcmVzdG9yZV9zdGF0ZXMoc3RydWN0IGFwbGljX3ByaXYgKnByaXYp
DQo+ID4gICAgICAgICAgICAgICAgIGFwbGljX2lkY19zZXRfZGVsaXZlcnkocGVyX2NwdV9wdHIo
JmFwbGljX2lkY3MsIGNwdSksIHRydWUpOw0KPiA+ICB9DQo+ID4NCj4gPiAtc3RhdGljIGludCBh
cGxpY19kaXJlY3RfZHlpbmdfY3B1KHVuc2lnbmVkIGludCBjcHUpDQo+ID4gK3N0YXRpYyBpbnQg
YXBsaWNfZGlyZWN0X2NwdV9vZmZsaW5lKHVuc2lnbmVkIGludCBjcHUpDQo+ID4gIHsNCj4gPiAg
ICAgICAgIGlmIChhcGxpY19kaXJlY3RfcGFyZW50X2lycSkNCj4gPiAgICAgICAgICAgICAgICAg
ZGlzYWJsZV9wZXJjcHVfaXJxKGFwbGljX2RpcmVjdF9wYXJlbnRfaXJxKTsNCj4gPiBAQCAtMTg5
LDcgKzE4OSw3IEBAIHN0YXRpYyBpbnQgYXBsaWNfZGlyZWN0X2R5aW5nX2NwdSh1bnNpZ25lZCBp
bnQgY3B1KQ0KPiA+ICAgICAgICAgcmV0dXJuIDA7DQo+ID4gIH0NCj4gPg0KPiA+IC1zdGF0aWMg
aW50IGFwbGljX2RpcmVjdF9zdGFydGluZ19jcHUodW5zaWduZWQgaW50IGNwdSkNCj4gPiArc3Rh
dGljIGludCBhcGxpY19kaXJlY3RfY3B1X29ubGluZSh1bnNpZ25lZCBpbnQgY3B1KQ0KPiA+ICB7
DQo+ID4gICAgICAgICBpZiAoYXBsaWNfZGlyZWN0X3BhcmVudF9pcnEpIHsNCj4gPiAgICAgICAg
ICAgICAgICAgZW5hYmxlX3BlcmNwdV9pcnEoYXBsaWNfZGlyZWN0X3BhcmVudF9pcnEsDQo+ID4g
QEAgLTMxNCw5ICszMTQsOSBAQCBpbnQgYXBsaWNfZGlyZWN0X3NldHVwKHN0cnVjdCBkZXZpY2Ug
KmRldiwgdm9pZCBfX2lvbWVtICpyZWdzKQ0KPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAq
IGludGVycnVwdCBvbiBhbGwgQ1BVcw0KPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAqLw0K
PiA+ICAgICAgICAgICAgICAgICAgICAgICAgIGNwdWhwX3NldHVwX3N0YXRlKENQVUhQX0FQX09O
TElORV9EWU4sDQo+ID4gLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ImlycWNoaXAvcmlzY3YvYXBsaWM6c3RhcnRpbmciLA0KPiA+IC0gICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIGFwbGljX2RpcmVjdF9zdGFydGluZ19jcHUsDQo+ID4gLSAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgYXBsaWNfZGlyZWN0X2R5aW5n
X2NwdSk7DQo+ID4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgImly
cWNoaXAvcmlzY3YvYXBsaWM6b25saW5lIiwNCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBhcGxpY19kaXJlY3RfY3B1X29ubGluZSwNCj4gPiArICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBhcGxpY19kaXJlY3RfY3B1X29mZmxpbmUp
Ow0KPiA+ICAgICAgICAgICAgICAgICB9DQo+ID4gICAgICAgICB9DQo+ID4NCj4gPg0KPiA+IC0t
DQo+ID4gMi40My4wDQo+ID4NCg==
