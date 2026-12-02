Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04755606A680
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 21:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=rdd7vh4z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PS+4WfHU
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 5B13E45543
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 21:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796245577;
	bh=en54r94+6nZfQI7AVDolTUbrizEsSRG5jGF5DdaArag=;
	h=Date:To:Subject:References:In-Reply-To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=rdd7vh4zs0tECpj7earDuywlhJ0qp5/dyzjZ2BxuK91wU/aMbMl5gTY8pFr3FqtF4
	 4iyrBvoqG6Na3ZvKcdJK+iGfe9G6MJ98Xn4lK2Pb4LjXAeqYwXBlHSX2OoqWFi+yru
	 +q1N8kFeIgVnqjP2HCGIUKU3d2jeP6Zd2ADJu5XKCSrrO2NL9YS4okB/7pmQ9sacG2
	 5neLqLnSAivwACFL3H5iBjfCLCL6O5kcGGUtaseYJz4f7Hvm36IrjSATDMjbYIBYjv
	 5E04lkSK5Xja0Wdjof/NbFzPCpcLf6Dy48IGf3U+FPIFbX00JdzBR03alg/NbFWwzZ
	 IdWOrfF9AilEA==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 5E1DC4547C
	for <op-tee@lists.trustedfirmware.org>; Wed,  2 Dec 2026 21:06:12 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PS+4WfHU;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD01261B1C;
	Wed,  2 Dec 2026 21:06:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42EDD1F0089C;
	Wed,  2 Dec 2026 21:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796245571;
	bh=kZMAtHrdfjezJivrZLICUFsmHkXfik2AMEUuuPfiWDE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PS+4WfHUp8ljOXns8PqbGCG5n1Fn9HD7kETdXjFgh1D0uf8O+rV4HPaP//EQwil2f
	 bNvwVXKTtY5ZKNsNROHupHrZxIO2wKK13gWDYM1d8fE6+nBd+o3tvNB2HH/pNTyd/t
	 Hpc9zoUeKIHN2Z4J3XS7/7M+YVcyNc1MbHd2+v+0EGKOt2JDY8Rm7glri44aJAyauQ
	 1K3K1zR1eVxow1bUjzGN90RYnPtU+B2lT5zETITx3BGABidi3da3LedHUT25LJMfq0
	 vuyvLvykftM1gUyl/qtGI4tXpaRi//I4y25x9zMxF9TwI8sXueo0KD1qt66zaVL6Aw
	 89Fhua5zosOhQ==
Date: Wed, 2 Dec 2026 21:05:53 +0000
To: Paul Moore <paul@paul-moore.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
Message-ID: <axCIH8JzS6jRtFtg@gremlin>
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
 <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
 <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
 <axAEv-44Uw5tOsBE@gremlin>
 <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
 <CAHC9VhQGnnoik9ZvD4mVcuvwCXg0pz-FCzP46Ado6bwoO3-i6g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: base64
In-Reply-To: <CAHC9VhQGnnoik9ZvD4mVcuvwCXg0pz-FCzP46Ado6bwoO3-i6g@mail.gmail.com>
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
	ARC_NA(0.00)[];
	FREEMAIL_CC(0.00)[linux-foundation.org,suse.com,kernel.org,epam.com,linux.ibm.com,gmail.com,ellerman.id.au,microsoft.com,redhat.com,linux.alibaba.com,linux.intel.com,alien8.de,zytor.com,jms.id.au,codeconstruct.com.au,aspeedtech.com,broadcom.com,arndb.de,linuxfoundation.org,infradead.org,lunn.ch,davemloft.net,lists.xenproject.org,vger.kernel.org,lists.ozlabs.org,lists.linux.dev,lists.infradead.org,lists.trustedfirmware.org,kvack.org];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+];
	MISSING_XM_UA(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCPT_COUNT_GT_50(0.00)[62];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[netdev];
	FROM_HAS_DN(0.00)[]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 5E1DC4547C
X-Spamd-Bar: -----
Message-ID-Hash: HNEBS7ML6AGCXJZZONS2KK72LGWDAUKB
X-Message-ID-Hash: HNEBS7ML6AGCXJZZONS2KK72LGWDAUKB
X-MailFrom: ljs@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, Stephen Smalley <stephen.smalley.w
 ork@gmail.com>, Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, li
 nux-hyperv@vger.kernel.org, virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/HNEBS7ML6AGCXJZZONS2KK72LGWDAUKB/>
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

T24gV2VkLCBEZWMgMDIsIDIwMjYgYXQgMDQ6MDQ6MThQTSAtMDUwMCwgUGF1bCBNb29yZSB3cm90
ZToNCj4gT24gV2VkLCBEZWMgMiwgMjAyNiBhdCAxMTo0N+KAr0FNIEFuZHJldyBNb3J0b24gPGFr
cG1AbGludXgtZm91bmRhdGlvbi5vcmc+IHdyb3RlOg0KPiA+IE9uIFdlZCwgMiBEZWMgMjAyNiAx
MTo0NTo0MCArMDAwMCAiTG9yZW56byBTdG9ha2VzIChBUk0pIiA8bGpzQGtlcm5lbC5vcmc+IHdy
b3RlOg0KPiA+ID4gT24gVHVlLCBEZWMgMDEsIDIwMjYgYXQgMTA6NTM6MThQTSAtMDUwMCwgUGF1
bCBNb29yZSB3cm90ZToNCj4gPiA+ID4gT24gVHVlLCBOb3YgMjQsIDIwMjYgYXQgOTowNOKAr0FN
IExvcmVuem8gU3RvYWtlcyAoQVJNKSA8bGpzQGtlcm5lbC5vcmc+IHdyb3RlOg0KPiA+ID4gPiA+
DQo+ID4gPiA+ID4gTW92ZSBmcm9tIHRoZSBkZXByZWNhdGVkIG1tYXAgaG9vayB0byB0aGUgbmV3
IG1tYXBfcHJlcGFyZSBob29rIGZvciB0aGUNCj4gPiA+ID4gPiBwb2xpY3kgYW5kIHN0YXR1cyBm
aWxlcy4NCj4gPiA+ID4gPg0KPiA+ID4gPiA+IFRoZSBwb2xpY3kgZmlsZSBvbmx5IHNldHMgVk1B
IGZsYWdzIGFuZCBvcGVyYXRpb25zLiBUaGUgc3RhdHVzIGZpbGUgcmVtYXBzDQo+ID4gPiA+ID4g
YSBzaW5nbGUgcGFnZSwgc28gdXNlIHRoZSBQRk4gcmVtYXAgbW1hcCBhY3Rpb24gdG8gZG8gc28u
DQo+ID4gPiA+ID4NCj4gPiA+ID4gPiBBY2tlZC1ieTogUGF1bCBNb29yZSA8cGF1bEBwYXVsLW1v
b3JlLmNvbT4NCj4gPiA+ID4gPiBTaWduZWQtb2ZmLWJ5OiBMb3JlbnpvIFN0b2FrZXMgKEFSTSkg
PGxqc0BrZXJuZWwub3JnPg0KPiA+ID4gPiA+IC0tLQ0KPiA+ID4gPiA+ICBzZWN1cml0eS9zZWxp
bnV4L3NlbGludXhmcy5jIHwgMjQgKysrKysrKysrKystLS0tLS0tLS0tLS0tDQo+ID4gPiA+ID4g
IDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCAxMyBkZWxldGlvbnMoLSkNCj4gPiA+
ID4NCj4gPiA+ID4gU2ltaWxhciB0byB0aGUgdm1hX2ZsYWdzX3QgcGF0Y2gsIEkgZGlkbid0IHNl
ZSB0aGlzIGdldCBwaWNrZWQgdXAgc28gSQ0KPiA+ID4gPiBqdXN0IG1lcmdlZCBpdCBpbnRvIHRo
ZSBzZWxpbnV4L2RldiBicmFuY2guICBJZiB5b3UgYXJlIG1lcmdpbmcgdGhpcw0KPiA+ID4gPiB2
aWEgYW5vdGhlciByb3V0ZSBsZXQgbWUga25vdyBzbyBJIGNhbiBkcm9wIGl0Lg0KPiA+ID4NCj4g
PiA+IEFuZHJldydzIHRha2VuIGl0LCBidXQgSSBndWVzcyBzaW1pbGFyIHRvIHZtYV9mbGFnc190
IHN0dWZmIGhlIGNhbiBkcm9wIGl0IHNvDQo+ID4gPiB5b3UgY2FuIGtlZXAgdGhpcyBpbiB5b3Vy
IHRyZWU/DQo+ID4gPg0KPiA+ID4gQW5kcmV3Pw0KPiA+DQo+ID4gWWVwLCBJJ3ZlIGRyb3BwZWQg
InNlbGludXg6IGNvbnZlcnQgVk1BIGZsYWcgdGVzdHMgdG8gdXNlIHZtYV9mbGFnc190Ig0KPiA+
IGFuZCAic2VsaW51eGZzOiBjb252ZXJ0IG1tYXAgaG9va3MgdG8gbW1hcF9wcmVwYXJlIiAiYmVj
YXVzZSBpdCB3YXMNCj4gPiBtZXJnZWQgaW50byBzZWxpbnV4L2RldiIuDQo+ID4NCj4gPiAtIGFz
c3VtZXMgdGhhdCB0aGUgcGF0Y2hlcyB3ZXJlbid0IGRlcGVuZGVudCBvbiBvdGhlciB0aGluZ3Mg
aW4gdGhhdA0KPiA+ICAgc2VyaWVzDQo+ID4NCj4gPiAtIGFzc3VtZXMgdGhhdCBQYXVsIGRvZXNu
J3QgbG9zZSB0aGUgcGF0Y2ggOykgTm90IGEgdmVyeSB0cnVzdGluZw0KPiA+ICAgc291bCwgc29y
cnkuDQo+ID4NCj4gPiBUcmFkaXRpb25hbGx5IHdoZW4gdGhpcyBoYXBwZW5zIEkgaGFuZyBvbiB0
byB0aGUgbW0uZ2l0IGNvcHkgdW50aWwgYnJvb25pZQ0KPiA+IHNheXMgImR1cGxpY2F0ZSEiLCBq
dXN0IHRvIG1ha2Ugc3VyZSBpdCdzIHNhZmUuICBJJ2xsIGNvbWUgdXAgd2l0aCBhDQo+ID4gbGVz
cyBkaXNydXB0aXZlIHdheSBvZiBkb2luZyB0aGlzIGNoZWNrLWl0LWRpZG50LWdldC1sb3N0IHRo
aW5nLg0KPg0KPiBJJ20gc3VyZSBBbmRyZXcgc2VudCBhbiBlbWFpbCB3aGVuIGhlIG1lcmdlZCB0
aGUgcGF0Y2hlcyBpbnRvIGhpcw0KPiB0cmVlLCBidXQgSSBkaWRuJ3Qgc2VlIGFueSBjb21tZW50
cyBpbiB0aGUgcGF0Y2h3b3JrIHNlcmllcyBzYXlpbmcNCj4gdGhleSBoYWQgYmVlbiBwaWNrZWQg
dXAgc28gSSBtZXJnZWQgdGhlbSBsYXN0IG5pZ2h0IHdoaWxlIHRyeWluZyB0bw0KPiBtYWtlIGEg
ZGVudCBpbiB0aGUgcmV2aWV3IGJhY2tsb2cuICBNeSBhcG9sb2dpZXMgZm9yIHRoZSBjb25mdXNp
b24uDQo+DQo+IFJlZ2FyZGxlc3MsIGJvdGggYXJlIG5vdyBpbiB0aGUgc2VsaW51eC9kZXYgYnJh
bmNoIGFuZCB3aWxsIGJlIHNlbnQgdXANCj4gdG8gTGludXMgZHVyaW5nIHRoZSBuZXh0IG1lcmdl
IHdpbmRvdy4gIFBsZWFzZSBub3RlIHRoZSBzbWFsbCB0d2VhayB0bw0KPiB0aGUgc2VsaW51eGZz
L21tYXAgcGF0Y2gncyBzdWJqZWN0IGxpbmUuDQo+DQo+IDc4MjZkZTJmY2Q1MCBzZWxpbnV4OiBj
b252ZXJ0IHNlbGludXhmcyBtbWFwIGhvb2tzIHRvIG1tYXBfcHJlcGFyZQ0KPiBjYWU1YWM0NjM5
MDIgc2VsaW51eDogY29udmVydCBWTUEgZmxhZyB0ZXN0cyB0byB1c2Ugdm1hX2ZsYWdzX3QNCg0K
TEdUTSBhbmQgdGhhbmtzIHZlcnkgbXVjaCBmb3IgdGFraW5nIHRoZXNlIDopDQoNCj4NCj4gLS0N
Cj4gcGF1bC1tb29yZS5jb20NCg0KLS0NCkNoZWVycywgTG9yZW56bw0K
