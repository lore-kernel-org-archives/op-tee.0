Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EE7606A32D
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 17:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sE7W745C
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id DB2484547C
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 17:47:08 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=fail reason="signature verification failed" (1024-bit key; unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sE7W745C;
	dkim-atps=neutral
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 8061F44EA1
	for <op-tee@lists.trustedfirmware.org>; Wed,  2 Dec 2026 16:47:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AAD3B62914;
	Wed,  2 Dec 2026 16:47:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42A281F0093B;
	Wed,  2 Dec 2026 16:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796230053;
	bh=pW3zjbmGXlzeMxGZpDFoTsqL/ZFwduuCstdLh41G944=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=sE7W745CVgPwUJstspQs7qODnN50kFcj+rjTLBAUGIDQZIdYhVrbKPqnF+n8nAji4
	 /xQpEFQMaWPRnqpHh2aXk6c1oID5+qgU86XKV37QsYZtqdu4Z+3yVfG/tBdxpi/hfr
	 f4u5Yr+bBjy30Bv8tZ5Ochlwv0wjTmZISXJzBLKg=
Date: Wed, 2 Dec 2026 08:47:30 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
Message-Id: <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
In-Reply-To: <axAEv-44Uw5tOsBE@gremlin>
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
	<20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
	<CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
	<axAEv-44Uw5tOsBE@gremlin>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-2.20 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	MV_CASE(0.50)[];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254];
	R_DKIM_ALLOW(-0.20)[linux-foundation.org:s=korg];
	RCVD_IN_DNSWL_MED(-0.20)[172.105.4.254:from];
	MIME_GOOD(-0.10)[text/plain];
	FREEMAIL_CC(0.00)[paul-moore.com,suse.com,kernel.org,epam.com,linux.ibm.com,gmail.com,ellerman.id.au,microsoft.com,redhat.com,linux.alibaba.com,linux.intel.com,alien8.de,zytor.com,jms.id.au,codeconstruct.com.au,aspeedtech.com,broadcom.com,arndb.de,linuxfoundation.org,infradead.org,lunn.ch,davemloft.net,lists.xenproject.org,vger.kernel.org,lists.ozlabs.org,lists.linux.dev,lists.infradead.org,lists.trustedfirmware.org,kvack.org];
	RCVD_TLS_LAST(0.00)[];
	DMARC_NA(0.00)[linux-foundation.org];
	DKIM_TRACE(0.00)[linux-foundation.org:+];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[netdev];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	ALIAS_RESOLVED(0.00)[];
	RCPT_COUNT_GT_50(0.00)[62];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 8061F44EA1
X-Spamd-Bar: --
X-MailFrom: akpm@linux-foundation.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: EWTAZBCJ4XOYRCHIA6SBUXLEOX5YQWQ5
X-Message-ID-Hash: EWTAZBCJ4XOYRCHIA6SBUXLEOX5YQWQ5
X-Mailman-Approved-At: Wed, 02 Dec 2026 17:47:05 +0000
CC: Paul Moore <paul@paul-moore.com>, Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, Eugenio =?UTF-8?B?UMOpcmV6?= <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, Stephen Smalley <stephen.smalley.work@gmail
 .com>, Ondrej =?UTF-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, linux-hyper
 v@vger.kernel.org, virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/EWTAZBCJ4XOYRCHIA6SBUXLEOX5YQWQ5/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyIERlYyAyMDI2IDExOjQ1OjQwICswMDAwICJMb3JlbnpvIFN0b2FrZXMgKEFSTSki
IDxsanNAa2VybmVsLm9yZz4gd3JvdGU6DQoNCj4gT24gVHVlLCBEZWMgMDEsIDIwMjYgYXQgMTA6
NTM6MThQTSAtMDUwMCwgUGF1bCBNb29yZSB3cm90ZToNCj4gPiBPbiBUdWUsIE5vdiAyNCwgMjAy
NiBhdCA5OjA04oCvQU0gTG9yZW56byBTdG9ha2VzIChBUk0pIDxsanNAa2VybmVsLm9yZz4gd3Jv
dGU6DQo+ID4gPg0KPiA+ID4gTW92ZSBmcm9tIHRoZSBkZXByZWNhdGVkIG1tYXAgaG9vayB0byB0
aGUgbmV3IG1tYXBfcHJlcGFyZSBob29rIGZvciB0aGUNCj4gPiA+IHBvbGljeSBhbmQgc3RhdHVz
IGZpbGVzLg0KPiA+ID4NCj4gPiA+IFRoZSBwb2xpY3kgZmlsZSBvbmx5IHNldHMgVk1BIGZsYWdz
IGFuZCBvcGVyYXRpb25zLiBUaGUgc3RhdHVzIGZpbGUgcmVtYXBzDQo+ID4gPiBhIHNpbmdsZSBw
YWdlLCBzbyB1c2UgdGhlIFBGTiByZW1hcCBtbWFwIGFjdGlvbiB0byBkbyBzby4NCj4gPiA+DQo+
ID4gPiBBY2tlZC1ieTogUGF1bCBNb29yZSA8cGF1bEBwYXVsLW1vb3JlLmNvbT4NCj4gPiA+IFNp
Z25lZC1vZmYtYnk6IExvcmVuem8gU3RvYWtlcyAoQVJNKSA8bGpzQGtlcm5lbC5vcmc+DQo+ID4g
PiAtLS0NCj4gPiA+ICBzZWN1cml0eS9zZWxpbnV4L3NlbGludXhmcy5jIHwgMjQgKysrKysrKysr
KystLS0tLS0tLS0tLS0tDQo+ID4gPiAgMSBmaWxlIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKyks
IDEzIGRlbGV0aW9ucygtKQ0KPiA+DQo+ID4gU2ltaWxhciB0byB0aGUgdm1hX2ZsYWdzX3QgcGF0
Y2gsIEkgZGlkbid0IHNlZSB0aGlzIGdldCBwaWNrZWQgdXAgc28gSQ0KPiA+IGp1c3QgbWVyZ2Vk
IGl0IGludG8gdGhlIHNlbGludXgvZGV2IGJyYW5jaC4gIElmIHlvdSBhcmUgbWVyZ2luZyB0aGlz
DQo+ID4gdmlhIGFub3RoZXIgcm91dGUgbGV0IG1lIGtub3cgc28gSSBjYW4gZHJvcCBpdC4NCj4g
DQo+IEFuZHJldydzIHRha2VuIGl0LCBidXQgSSBndWVzcyBzaW1pbGFyIHRvIHZtYV9mbGFnc190
IHN0dWZmIGhlIGNhbiBkcm9wIGl0IHNvDQo+IHlvdSBjYW4ga2VlcCB0aGlzIGluIHlvdXIgdHJl
ZT8NCj4gDQo+IEFuZHJldz8NCg0KWWVwLCBJJ3ZlIGRyb3BwZWQgInNlbGludXg6IGNvbnZlcnQg
Vk1BIGZsYWcgdGVzdHMgdG8gdXNlIHZtYV9mbGFnc190Ig0KYW5kICJzZWxpbnV4ZnM6IGNvbnZl
cnQgbW1hcCBob29rcyB0byBtbWFwX3ByZXBhcmUiICJiZWNhdXNlIGl0IHdhcw0KbWVyZ2VkIGlu
dG8gc2VsaW51eC9kZXYiLg0KDQotIGFzc3VtZXMgdGhhdCB0aGUgcGF0Y2hlcyB3ZXJlbid0IGRl
cGVuZGVudCBvbiBvdGhlciB0aGluZ3MgaW4gdGhhdA0KICBzZXJpZXMNCg0KLSBhc3N1bWVzIHRo
YXQgUGF1bCBkb2Vzbid0IGxvc2UgdGhlIHBhdGNoIDspIE5vdCBhIHZlcnkgdHJ1c3RpbmcNCiAg
c291bCwgc29ycnkuDQoNClRyYWRpdGlvbmFsbHkgd2hlbiB0aGlzIGhhcHBlbnMgSSBoYW5nIG9u
IHRvIHRoZSBtbS5naXQgY29weSB1bnRpbCBicm9vbmllDQpzYXlzICJkdXBsaWNhdGUhIiwganVz
dCB0byBtYWtlIHN1cmUgaXQncyBzYWZlLiAgSSdsbCBjb21lIHVwIHdpdGggYQ0KbGVzcyBkaXNy
dXB0aXZlIHdheSBvZiBkb2luZyB0aGlzIGNoZWNrLWl0LWRpZG50LWdldC1sb3N0IHRoaW5nLg0K
