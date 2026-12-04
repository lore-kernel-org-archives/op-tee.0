Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D275C606A31D
	for <op-tee@archiver.kernel.org>; Mon,  7 Dec 2026 08:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=gEmls3wj
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 2A52C50373
	for <op-tee@archiver.kernel.org>; Mon,  7 Dec 2026 08:07:45 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=fail reason="signature verification failed" (2048-bit key; unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=gEmls3wj;
	dkim-atps=neutral
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 3589544E04
	for <op-tee@lists.trustedfirmware.org>; Fri,  4 Dec 2026 18:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Id:List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=4J6kqaFQRAHDLxgBiDcQdHmxyz2IOS7NwYtIbrW4dmE=; t=1796407565;
	x=1797271565; b=gEmls3wjl+CuEr+nyHV3mNArlI6xPMSbq7i/7wd0n25MUK54o5ICB8bC4DJgF
	ZlMnRVNZTLqloYgGLvRVZjpywvG+xV/gj41OeiDkw9S9RKKMNU301QFT6pzgNe91slD8Wkx7bo/Ej
	4JDfAoEJP8D8tWAHdmDzpjPEpdDvkIZJTbTtF3goWZvgY3FYUVLdzlEUHuOm7qqdmRL3hUe2YpieK
	US0ZZIw4ss/WxuNAUA8vFBGKIWy4WCU3U1Tkpm9owBzoN13fL/WSozw9WYwIv/gC0xf+NANVOgbHj
	U4B4tVqTJEAN0waOWzwPmVMccz4rhxwfrgd4G3Pa2PfTAGnbxw==;
Received: from [49.207.236.45] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xZXew-006eMe-Q6;
	Fri, 04 Dec 2026 13:05:27 -0500
Date: Fri, 4 Dec 2026 23:35:05 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Subject: Re: [PATCH 05/14] cpuidle, cpu/hotplug: Update name & callbacks to
 match their hotplug states
Message-ID: <axMA0VpAjG0kCQnl@csail.mit.edu>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
 <20261204-fix-cpuhp-state-names-v1-5-32e62361ce1d@csail.mit.edu>
 <CAJZ5v0hSV4Pu8oopww_pvrfXLtBVmZvG1NS6+cTdXfgE76RgQw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: base64
In-Reply-To: <CAJZ5v0hSV4Pu8oopww_pvrfXLtBVmZvG1NS6+cTdXfgE76RgQw@mail.gmail.com>
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-3.30 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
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
	FREEMAIL_CC(0.00)[gmail.com,amd.com,xilinx.com,linuxfoundation.org,kernel.org,dabbelt.com,eecs.berkeley.edu,ghiti.fr,canonical.com,ventanamicro.com,microchip.com,cjdns.fr,foss.st.com,bootlin.com,alliedtelesis.co.nz,gmx.de,svanheule.net,arm.com,brainfault.org,rivosinc.com,linaro.org,linux.intel.com,rendec.net,kroah.com,linux-foundation.org,windriver.com,infradead.org,redhat.com,google.com,intel.com,c-sky.com,linux.ibm.com,vger.kernel.org,lists.infradead.org,st-md-mailman.stormreply.com,lists.linaro.org,lists.trustedfirmware.org,linux.microsoft.com];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_GT_50(0.00)[81];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DKIM_TRACE(0.00)[outgoing.csail.mit.edu:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 3589544E04
X-Spamd-Bar: ---
X-MailFrom: srivatsa@csail.mit.edu
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: FBTR3G5Y7LMXZ42EAMZFTUNXV5SW4QOP
X-Message-ID-Hash: FBTR3G5Y7LMXZ42EAMZFTUNXV5SW4QOP
X-Mailman-Approved-At: Mon, 07 Dec 2026 08:04:10 +0000
CC: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, Tejas Patel <tejas.patel@xilinx.com>, Rajan Vaja <rajan.vaja@xilinx.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, Chris Packham <chris.packham@alliedtelesis.co.nz>, Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, Lor
 enzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Christian Loehle <christian.loehle@arm.com>, Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>, =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Etienne Carriere <etienne.carriere@linaro.org>, Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, coresight@lists.linaro.org, linux-leds@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@li
 nux.microsoft.com>, Thara Gopinath <tgopinath@linux.microsoft.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/FBTR3G5Y7LMXZ42EAMZFTUNXV5SW4QOP/>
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

T24gRnJpLCBEZWMgMDQsIDIwMjYgYXQgMDE6Mzk6MzlQTSArMDEwMCwgUmFmYWVsIEouIFd5c29j
a2kgKEludGVsKSB3cm90ZToNCj4gT24gVGh1LCBEZWMgMywgMjAyNiBhdCA4OjE44oCvUE0gU3Jp
dmF0c2EgUy4gQmhhdCAoTWljcm9zb2Z0KQ0KPiA8c3JpdmF0c2FAY3NhaWwubWl0LmVkdT4gd3Jv
dGU6DQo+ID4NCj4gPiBUaGUgUFNDSSBhbmQgUklTQy1WIFNCSSBpZGxlIGRyaXZlcnMgcmVnaXN0
ZXIgdGhlaXIgaG90cGx1ZyBjYWxsYmFja3MgYXQNCj4gPiBDUFVIUF9BUF9DUFVfUE1fU1RBUlRJ
TkcsIGJ1dCBib3RoIHN0YXRlIG5hbWVzIGVuZCBpbiAnOm9ubGluZScuDQo+ID4gVGhpcyBzdGF0
ZSBiZWxvbmdzIHRvIHRoZSBTVEFSVElORyBzZWN0aW9uLCB3aG9zZSBjYWxsYmFja3MgcnVuIHdp
dGgNCj4gPiBpbnRlcnJ1cHRzIGRpc2FibGVkLCBub3QgdG8gdGhlIE9OTElORSBzZWN0aW9uLg0K
PiA+DQo+ID4gQ2hhbmdlIGJvdGggc3VmZml4ZXMgdG8gJzpzdGFydGluZycsIGZvbGxvd2luZyB0
aGUgbmFtaW5nIGNvbnZlbnRpb24NCj4gPiBkb2N1bWVudGVkIGluIERvY3VtZW50YXRpb24vY29y
ZS1hcGkvY3B1X2hvdHBsdWcucnN0Lg0KPiA+DQo+ID4gQWxzbywgcmVuYW1lIHRoZSByZWdpc3Rl
cmVkIENQVSBob3RwbHVnIHN0YXJ0dXAgYW5kIHRlYXJkb3duIGNhbGxiYWNrcw0KPiA+IHRvIG1h
dGNoIHRoZSBzdGF0ZXMgdGhhdCB0aGV5IGFyZSBhc3NvY2lhdGVkIHdpdGguDQo+ID4NCj4gPiBO
byBmdW5jdGlvbmFsIGNoYW5nZSBpbnRlbmRlZCwgZXhjZXB0IGZvciB0aGUgdXBkYXRlIHRvIHRo
ZSBuYW1lIHN0cmluZywNCj4gPiB3aGljaCBnZXRzIHJlZmxlY3RlZCBpbiBzeXNmcyBvdXRwdXQg
YW5kIGluc3RydW1lbnRhdGlvbi4NCj4gPg0KPiA+IEZpeGVzOiA5YzZjZWVjYjY1NDEgKCJjcHVp
ZGxlOiBwc2NpOiBTdXBwb3J0IENQVSBob3RwbHVnIGZvciB0aGUgaGllcmFyY2hpY2FsIG1vZGVs
IikNCj4gPiBGaXhlczogNmFiZjMyZjFkOWM1ICgiY3B1aWRsZTogQWRkIFJJU0MtViBTQkkgQ1BV
IGlkbGUgZHJpdmVyIikNCj4gDQo+IFRoZXNlIHR3byBkcml2ZXJzIGFyZSBtYWludGFpbmVkIGJ5
IGRpZmZlcmVudCBwZW9wbGUsIHNvIGl0IHdvdWxkIGJlDQo+IGdvb2QgdG8gc2VuZCBzZXBhcmF0
ZSBwYXRjaGVzIGZvciB0aGVtIHVubGVzcyB5b3Ugd2FudCB0aGUgc2VyaWVzIHRvDQo+IGJlIHJv
dXRlZCB0b2dldGhlci4NCj4gDQoNCkkgc2VlLCB0aGFuayB5b3UgZm9yIHRoZSBoZWFkcy11cCEg
SSdsbCBzcGxpdCB0aGVtIGludG8gc2VwYXJhdGUgcGF0Y2hlcyBmb3IgdjIuDQoNCkFzIGZvciBy
b3V0aW5nIHRoZSBwYXRjaGVzLCBJIGRvbid0IGhhdmUgYW55IHByZWZlcmVuY2UgYXMgc3VjaCAt
LSBhbGwgdGhlIHBhdGNoZXMNCmFyZSBpbmRlcGVuZGVudCwgc28gdGhleSBjYW4gZ28gdGhyb3Vn
aCBkaWZmZXJlbnQgdHJlZXMgd2l0aG91dCBpbnRyb2R1Y2luZyBhbnkNCmRlcGVuZGVuY2llcywg
aWYgdGhhdCdzIGNvbnZlbmllbnQuDQoNCk9yLCBAVGhvbWFzLCBpZiB5b3Ugd291bGQgbGlrZSB0
byB0YWtlIHRoZSBlbnRpcmUgc2VyaWVzIHRocm91Z2ggdGhlIHRpcCB0cmVlDQpjb25zaWRlcmlu
ZyB0aGVzZSBhcmUgY2hhbmdlcyByZWxhdGVkIHRvIENQVSBob3RwbHVnIGNhbGxzaXRlcywgdGhh
dCB3b3VsZCBiZQ0KZ3JlYXQgdG9vIChpLmUuLCBpZiB5b3UgYXJlIG9rIHdpdGggdGhlIGNoYW5n
ZXMgcHJvcG9zZWQsIG9mIGNvdXJzZSEgOi0pKS4NCg0KPiA+IFNpZ25lZC1vZmYtYnk6IFNyaXZh
dHNhIFMuIEJoYXQgKE1pY3Jvc29mdCkgPHNyaXZhdHNhQGNzYWlsLm1pdC5lZHU+DQo+ID4gLS0t
DQo+ID4gIGRyaXZlcnMvY3B1aWRsZS9jcHVpZGxlLXBzY2kuYyAgICAgIHwgMTAgKysrKystLS0t
LQ0KPiA+ICBkcml2ZXJzL2NwdWlkbGUvY3B1aWRsZS1yaXNjdi1zYmkuYyB8IDEwICsrKysrLS0t
LS0NCj4gPiAgMiBmaWxlcyBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspLCAxMCBkZWxldGlvbnMo
LSkNCj4gPg0KDQpSZWdhcmRzLA0KU3JpdmF0c2ENCg==
