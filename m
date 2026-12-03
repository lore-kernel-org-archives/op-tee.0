Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23813606A322
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 21:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=bIGSz44F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q3xlPRvM
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 6EC474551A
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 21:21:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796332883;
	bh=P0pcTvAwTG93of5U09l4tyHd4QvWxmdrqZDQZxiioCk=;
	h=Date:To:Subject:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=bIGSz44F8vESaTkY1nHa/Wvno346wZagleUN5qpbqcHhfdhq+l+HYSAvo0XSyXUDK
	 OKtBF1Gq59vilTRDhi3fnKmW52QAsssRh63/muER8qHNwVf9Or7pF9ujrRgbzgiEjr
	 uUcO6+wv6GPwMxul1MZZemqx6K3iZucuQ1PUbhndVIZHPv+YwpyjRdNQuLOI4RmW1E
	 VUI25bF0sU084K6qr60fuFveA4ffuZ5XJHz/QXZek+p52KBdsivu6mhrBPBw7iQSL+
	 Kq6c4GlVt94IzzU2NrRUSRFm55wY9FNejOJxzjP3LnxNCblUsBEskXhuhRsH44EXA+
	 gPHDprBNFVwEg==
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 89AF04446B
	for <op-tee@lists.trustedfirmware.org>; Thu,  3 Dec 2026 21:21:17 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q3xlPRvM;
	dkim-atps=neutral
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E8CD9C026C3;
	Thu,  3 Dec 2026 21:21:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2FAAA60767;
	Thu,  3 Dec 2026 21:21:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 045DE11EA18E7;
	Thu, 03 Dec 2026 22:20:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796332866; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qN4tCiJahs4KDw4yaCEmaU7ocjCmQGQZ4KORP0ohgfM=;
	b=q3xlPRvM4Fz2wVO9C7Mcvu7oJF9ymjNjHsy4qMEBJkM8NSvOM7a+nrv0tz+IaB+8rqiv2C
	sjsdMrfd3RQxxMqESG01pstraqlac7IzufUURLioevwM6tjTsjtZkYFd5G//dCsLb54IQQ
	zEVSuNgelKsQRpG4plIQw+fUjr0kFv+zFCuogk3e896ka4PNDtscUc3Oy3QjOfQJdk8Zzb
	0wn6YePEm3BilLlnKq80hdiRc/0QZS+BS9+7ilKU0K5GOaA6je18ekBtQpFgHY+JBlKS8P
	+02ko48axBbPVzsVE56BW3kKdnA+xihnrz4Zj41OK51nPrUSdPWN1qGiGl9CUg==
Date: Thu, 3 Dec 2026 22:20:27 +0100
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Subject: Re: [PATCH 04/14] clocksource/drivers, hotplug: Update name &
 callbacks to match their hotplug states
Message-ID: <20261203222027.2f964fe6@bootlin.com>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-4-32e62361ce1d@csail.mit.edu>
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu>
	<20261204-fix-cpuhp-state-names-v1-4-32e62361ce1d@csail.mit.edu>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Last-TLS-Session-Version: TLSv1.3
X-Rspamd-Action: no action
X-Spamd-Result: default: False [0.28 / 15.00];
	SUSPICIOUS_RECIPS(1.50)[];
	DMARC_POLICY_ALLOW(-0.50)[bootlin.com,reject];
	BAYES_HAM(-0.22)[72.15%];
	R_SPF_ALLOW(-0.20)[+ip4:185.171.202.116];
	R_DKIM_ALLOW(-0.20)[bootlin.com:s=dkim];
	MIME_GOOD(-0.10)[text/plain];
	NEURAL_HAM(-0.00)[-0.999];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MID_RHS_MATCH_FROM(0.00)[];
	HAS_ORG_HEADER(0.00)[];
	ASN(0.00)[asn:212815, ipnet:185.171.202.0/24, country:FR];
	RCVD_COUNT_THREE(0.00)[3];
	RCVD_TLS_ALL(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com,amd.com,xilinx.com,linuxfoundation.org,kernel.org,dabbelt.com,eecs.berkeley.edu,ghiti.fr,canonical.com,ventanamicro.com,microchip.com,cjdns.fr,foss.st.com,alliedtelesis.co.nz,gmx.de,svanheule.net,arm.com,brainfault.org,rivosinc.com,linaro.org,linux.intel.com,rendec.net,kroah.com,linux-foundation.org,windriver.com,infradead.org,redhat.com,google.com,intel.com,c-sky.com,linux.ibm.com,vger.kernel.org,lists.infradead.org,st-md-mailman.stormreply.com,lists.linaro.org,lists.trustedfirmware.org,linux.microsoft.com];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCPT_COUNT_GT_50(0.00)[81];
	DNSWL_BLOCKED(0.00)[212.83.139.233:received];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DKIM_TRACE(0.00)[bootlin.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 89AF04446B
X-Spamd-Bar: /
Message-ID-Hash: OAKCE3WBVWQOAP6TBYBMF6RP453CNUXD
X-Message-ID-Hash: OAKCE3WBVWQOAP6TBYBMF6RP453CNUXD
X-MailFrom: herve.codina@bootlin.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, Tejas Patel <tejas.patel@xilinx.com>, Rajan Vaja <rajan.vaja@xilinx.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, Chris Packham <chris.packham@alliedtelesis.co.nz>, Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, Lorenzo Pieralisi <lpieralisi@kernel.org>, S
 udeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, Christian Loehle <christian.loehle@arm.com>, Anup Patel <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJu?= =?UTF-8?B?IFTDtnBlbA==?= <bjorn@rivosinc.com>, Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Etienne Carriere <etienne.carriere@linaro.org>, Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@
 kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, coresight@lists.linaro.org, linux-leds@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Senga
 r <ssengar@linux.microsoft.com>, Thara Gopinath <tgopinath@linux.microsoft.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/OAKCE3WBVWQOAP6TBYBMF6RP453CNUXD/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Herve Codina via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Herve Codina <herve.codina@bootlin.com>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgU3JpdmF0c2EsDQoNCk9uIEZyaSwgMDQgRGVjIDIwMjYgMDA6NDY6MzYgKzA1MzANCiJTcml2
YXRzYSBTLiBCaGF0IChNaWNyb3NvZnQpIiA8c3JpdmF0c2FAY3NhaWwubWl0LmVkdT4gd3JvdGU6
DQoNCj4gVGhlIEVjb05ldCwgTlhQIFBJVCwgTlhQIFNUTSBhbmQgUmVuZXNhcyBSWi9OMSB0aW1l
ciBkcml2ZXJzIHJlZ2lzdGVyDQo+IENQVUhQX0FQX09OTElORV9EWU4gc3RhdGVzIGJ1dCBuYW1l
IHRoZW0gdXNpbmcgdGhlICc6c3RhcnRpbmcnIHN1ZmZpeC4NCj4gQ29udmVyc2VseSwgdGhlIFJl
YWx0ZWsgT3R0byB0aW1lciBsYWJlbHMNCj4gQ1BVSFBfQVBfUkVBTFRFS19USU1FUl9TVEFSVElO
RyB3aXRoIGFuICc6b25saW5lJyBzdWZmaXguDQo+IA0KPiBVc2UgJzpvbmxpbmUnIGZvciB0aGUg
T05MSU5FIHN0YXRlcyBhbmQgJzpzdGFydGluZycgZm9yIHRoZSBTVEFSVElORw0KPiBzdGF0ZSwg
YXMgZG9jdW1lbnRlZCBpbiBEb2N1bWVudGF0aW9uL2NvcmUtYXBpL2NwdV9ob3RwbHVnLnJzdC4g
VGhpcw0KPiBtYWtlcyB0aGUgaG90cGx1ZyBzdGF0ZSBuYW1lcyBkZXNjcmliZSB0aGUgYWN0dWFs
IGNhbGxiYWNrIGV4ZWN1dGlvbg0KPiBzZWN0aW9ucy4NCj4gDQo+IEFsc28sIHJlbmFtZSB0aGUg
cmVnaXN0ZXJlZCBDUFUgaG90cGx1ZyBzdGFydHVwIGFuZCB0ZWFyZG93biBjYWxsYmFja3MNCj4g
dG8gbWF0Y2ggdGhlIHN0YXRlcyB0aGF0IHRoZXkgYXJlIGFzc29jaWF0ZWQgd2l0aC4NCj4gDQo+
IE5vIGZ1bmN0aW9uYWwgY2hhbmdlIGludGVuZGVkLCBleGNlcHQgZm9yIHRoZSB1cGRhdGUgdG8g
dGhlIG5hbWUgc3RyaW5nLA0KPiB3aGljaCBnZXRzIHJlZmxlY3RlZCBpbiBzeXNmcyBvdXRwdXQg
YW5kIGluc3RydW1lbnRhdGlvbi4NCj4gDQo+IEZpeGVzOiAzYjRjMzNhYzg3ZDAgKCJjbG9ja3Nv
dXJjZS9kcml2ZXJzOiBBZGQgRWNvTmV0IFRpbWVyIEhQVCBkcml2ZXIiKQ0KPiBGaXhlczogYmVl
MzNmMjJkN2MzICgiY2xvY2tzb3VyY2UvZHJpdmVycy9ueHAtcGl0OiBBZGQgTlhQIEF1dG9tb3Rp
dmUgczMyZzIgLyBzMzJnMyBzdXBwb3J0IikNCj4gRml4ZXM6IGNlYzMyYWM3NTgyNyAoImNsb2Nr
c291cmNlL2RyaXZlcnMvbnhwLXRpbWVyOiBBZGQgdGhlIFN5c3RlbSBUaW1lciBNb2R1bGUgZm9y
IHRoZSBzMzJneCBwbGF0Zm9ybXMiKQ0KPiBGaXhlczogNGJkYzNlYWExMDJiICgiY2xvY2tzb3Vy
Y2UvZHJpdmVycy9yZWFsdGVrOiBBZGQgdGltZXIgZHJpdmVyIGZvciBydGwtb3R0byBwbGF0Zm9y
bXMiKQ0KPiBGaXhlczogNDM1MTY3YjRmMzAxICgiY2xvY2tzb3VyY2UvZHJpdmVyczogQWRkIHN1
cHBvcnQgZm9yIHRoZSBSZW5lc2FzIFJaL04xIHRpbWVycyIpDQo+IFNpZ25lZC1vZmYtYnk6IFNy
aXZhdHNhIFMuIEJoYXQgKE1pY3Jvc29mdCkgPHNyaXZhdHNhQGNzYWlsLm1pdC5lZHU+DQo+IC0t
LQ0KPiAgZHJpdmVycy9jbG9ja3NvdXJjZS90aW1lci1lY29uZXQtZW43NTEyMjEuYyB8ICA2ICsr
Ky0tLQ0KPiAgZHJpdmVycy9jbG9ja3NvdXJjZS90aW1lci1ueHAtcGl0LmMgICAgICAgICB8ICA2
ICsrKy0tLQ0KPiAgZHJpdmVycy9jbG9ja3NvdXJjZS90aW1lci1ueHAtc3RtLmMgICAgICAgICB8
ICA2ICsrKy0tLQ0KPiAgZHJpdmVycy9jbG9ja3NvdXJjZS90aW1lci1ydGwtb3R0by5jICAgICAg
ICB8ICAyICstDQo+ICBkcml2ZXJzL2Nsb2Nrc291cmNlL3RpbWVyLXJ6bjEuYyAgICAgICAgICAg
IHwgMTAgKysrKystLS0tLQ0KPiAgNSBmaWxlcyBjaGFuZ2VkLCAxNSBpbnNlcnRpb25zKCspLCAx
NSBkZWxldGlvbnMoLSkNCj4gDQoNCk1haW5seSBmb3IgdGltZXItcnoxIGJ1dCBhbHNvIGZvciBv
dGhlcnM6DQoNClJldmlld2VkLWJ5OiBIZXJ2ZSBDb2RpbmEgPGhlcnZlLmNvZGluYUBib290bGlu
LmNvbT4NCg0KQmVzdCByZWdhcmRzLA0KSGVydsOpDQo=
