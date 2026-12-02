Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB45606A682
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 11:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=F4DFXr3F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkfWhxQP
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 023894551C
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 11:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796211963;
	bh=y2xr9UqFwxB3tpyyRVyMEmSqiEF7+5ViTxrQ738miGo=;
	h=Date:To:Subject:References:In-Reply-To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=F4DFXr3Fe4P4dHWNscNWbEVsdGRFycf0Vi0foXjm7w3Q2g3VGr+rMSjf3Ntao5BXO
	 ZlJm+UJUluTDTVXWAj0DuaJBpojRxqVWStsXFQdMxdDTRyZLJGYmNJWRjTsX/pxPZV
	 JYmAnRd+uUkEPjkjlCcpf2/5PNGnuNgZiojGzOnItweEkIs9szABbtBXLV82hegOq1
	 hkEmnE58ROfrGJ8mE05Uss/tRhEu44nAcEnW/GNTdvllNRNpeQzlLC7Vn04JsViJJn
	 HKUdIbhViNFGNPnCN8SfiJJ4gKDr/ivNin9QLfkBFWQBjwSn5FFQe8zc8RT/rFO4Z6
	 AChv0tK1/fV6Q==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 1761A43E40
	for <op-tee@lists.trustedfirmware.org>; Wed,  2 Dec 2026 11:45:57 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkfWhxQP;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 767CF6277C;
	Wed,  2 Dec 2026 11:45:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29FB61F00896;
	Wed,  2 Dec 2026 11:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211956;
	bh=3kKyelT8Iic+USmLCpYxXUQohpsnv6YY9rRcpMnNsPw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fkfWhxQP0yio8lCunj1VLXR76A2hmLCicueloO37EzysdCZEjHhdgXcFuFlD/qwDJ
	 GkCR/+RgjJS0Sw8QX4uvwN9jwYmDGL4hKXnKfmDPCSYlqawYF+2XBW3U/MzvPvJxCo
	 hJYCQuDR4+LwlKWIdFpFaxgRX82Nklmuj26/wTZW8DF1IEvy53ldipB0QuXXLDzPlJ
	 7+9oVS7tSmHqMuf2D/mL2WWlgNIecEYTxR8OMYh7CnuVxyFYaBPNlALODHdiyHqKNb
	 4fY/1lRdJ8iM/9Cs14xbFrfil1NAymzT54Ee0EHFvbn0L+xAMJH1N/iJVA9oJxzuNU
	 AVT9VC5FZAS0w==
Date: Wed, 2 Dec 2026 11:45:40 +0000
To: Paul Moore <paul@paul-moore.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
Message-ID: <axAEv-44Uw5tOsBE@gremlin>
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
 <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
 <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: base64
In-Reply-To: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-5.70 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	RCVD_IN_DNSWL_MED(-0.20)[172.105.4.254:from];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254];
	MIME_GOOD(-0.10)[text/plain];
	FREEMAIL_CC(0.00)[linux-foundation.org,suse.com,kernel.org,epam.com,linux.ibm.com,gmail.com,ellerman.id.au,microsoft.com,redhat.com,linux.alibaba.com,linux.intel.com,alien8.de,zytor.com,jms.id.au,codeconstruct.com.au,aspeedtech.com,broadcom.com,arndb.de,linuxfoundation.org,infradead.org,lunn.ch,davemloft.net,lists.xenproject.org,vger.kernel.org,lists.ozlabs.org,lists.linux.dev,lists.infradead.org,lists.trustedfirmware.org,kvack.org];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	ARC_NA(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+];
	MISSING_XM_UA(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_GT_50(0.00)[62];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	TAGGED_RCPT(0.00)[netdev];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 1761A43E40
X-Spamd-Bar: -----
Message-ID-Hash: 45IEOEN6JOMXZM2CORXPP5WVNAURQQZM
X-Message-ID-Hash: 45IEOEN6JOMXZM2CORXPP5WVNAURQQZM
X-MailFrom: ljs@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, Stephen Smalley <stephen.smalley.w
 ork@gmail.com>, Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, li
 nux-hyperv@vger.kernel.org, virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/45IEOEN6JOMXZM2CORXPP5WVNAURQQZM/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: "Lorenzo Stoakes (ARM) via OP-TEE" <op-tee@lists.trustedfirmware.org>
Reply-To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMDEsIDIwMjYgYXQgMTA6NTM6MThQTSAtMDUwMCwgUGF1bCBNb29yZSB3cm90
ZToNCj4gT24gVHVlLCBOb3YgMjQsIDIwMjYgYXQgOTowNOKAr0FNIExvcmVuem8gU3RvYWtlcyAo
QVJNKSA8bGpzQGtlcm5lbC5vcmc+IHdyb3RlOg0KPiA+DQo+ID4gTW92ZSBmcm9tIHRoZSBkZXBy
ZWNhdGVkIG1tYXAgaG9vayB0byB0aGUgbmV3IG1tYXBfcHJlcGFyZSBob29rIGZvciB0aGUNCj4g
PiBwb2xpY3kgYW5kIHN0YXR1cyBmaWxlcy4NCj4gPg0KPiA+IFRoZSBwb2xpY3kgZmlsZSBvbmx5
IHNldHMgVk1BIGZsYWdzIGFuZCBvcGVyYXRpb25zLiBUaGUgc3RhdHVzIGZpbGUgcmVtYXBzDQo+
ID4gYSBzaW5nbGUgcGFnZSwgc28gdXNlIHRoZSBQRk4gcmVtYXAgbW1hcCBhY3Rpb24gdG8gZG8g
c28uDQo+ID4NCj4gPiBBY2tlZC1ieTogUGF1bCBNb29yZSA8cGF1bEBwYXVsLW1vb3JlLmNvbT4N
Cj4gPiBTaWduZWQtb2ZmLWJ5OiBMb3JlbnpvIFN0b2FrZXMgKEFSTSkgPGxqc0BrZXJuZWwub3Jn
Pg0KPiA+IC0tLQ0KPiA+ICBzZWN1cml0eS9zZWxpbnV4L3NlbGludXhmcy5jIHwgMjQgKysrKysr
KysrKystLS0tLS0tLS0tLS0tDQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCsp
LCAxMyBkZWxldGlvbnMoLSkNCj4NCj4gU2ltaWxhciB0byB0aGUgdm1hX2ZsYWdzX3QgcGF0Y2gs
IEkgZGlkbid0IHNlZSB0aGlzIGdldCBwaWNrZWQgdXAgc28gSQ0KPiBqdXN0IG1lcmdlZCBpdCBp
bnRvIHRoZSBzZWxpbnV4L2RldiBicmFuY2guICBJZiB5b3UgYXJlIG1lcmdpbmcgdGhpcw0KPiB2
aWEgYW5vdGhlciByb3V0ZSBsZXQgbWUga25vdyBzbyBJIGNhbiBkcm9wIGl0Lg0KDQpBbmRyZXcn
cyB0YWtlbiBpdCwgYnV0IEkgZ3Vlc3Mgc2ltaWxhciB0byB2bWFfZmxhZ3NfdCBzdHVmZiBoZSBj
YW4gZHJvcCBpdCBzbw0KeW91IGNhbiBrZWVwIHRoaXMgaW4geW91ciB0cmVlPw0KDQpBbmRyZXc/
DQoNCi0tDQpDaGVlcnMsIExvcmVuem8NCg==
