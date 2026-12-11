Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE92606A31A
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 17:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=QgwMFMyj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ni0bQkvp
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id D9FCA5036E
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 17:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797011931;
	bh=Il+W+IVff3V4O+I5cqKVqtqzDdQNo+GHCSLxErP1BwU=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=QgwMFMyjRzzn2VyC5fotzXRPeC002MNZUO7Kt7V/slP2yQw92a3xOQ4zkSekq0eEQ
	 BCc6KBEXwgc4dRO0xtbm+y1jueaNvSAq6zsv4dSKgaqoN7mWXY6HIPy//xFyHCddli
	 qtVDqOq+1mp1EhDGaU77y7dWlnmCJNeJ8D+bI5DR/Admh6xQGtnYDivV04MQKy3Gg1
	 aohHkSNuMe6CXrJGXaXF/nUSyTxjsuodo7aVMsj41yzIsuWEPTQiIuRys3ejS9K7ze
	 PXplFs8XYhg0imddQef6LyQM7rVGkmulQsykWXHrNWczDatq76xf8BaVgZRsb+HQDE
	 kLd9JHw7L7haA==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id CC11C44ED2
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 17:58:45 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ni0bQkvp;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 306C24696A;
	Fri, 11 Dec 2026 17:58:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACC671F01563;
	Fri, 11 Dec 2026 17:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011925;
	bh=rg+LugedIJCyBq0KKd0zqPnkaN82bdIEcDpqOmeoCVk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ni0bQkvpZ3zYddV52q7Jr//1Qk3KslP2QUaZ27vlvRAuGwK0ZREk61HvyvIxwXUgk
	 4oQg47pyHodKT049AXhREbApddcPrZPfMiAJp6MQNRDz6ugjOQBo4aTX+O5Hj8UsmH
	 FwimrEbwJbtxVLmjmOe0JPgDE1fmLO+90gS+S/D39ls8ys5dMY6ezweA0wsKxt3+zf
	 9mDf/DIdqQNh5mYNQuIR4VFn5sFk/f14AcaQwGtem9wbonPRkGYvIPP3hs8kHEKNnH
	 uMUUhJ0PpRG7cVECkYuL3hzbEJF0/s+ExGDH0AHJRi8AL9V9KnvU7GSwxGTN8kvZcQ
	 re7ZeU5ecxDmA==
Message-ID: <sashiko-outbox-264191@kernel.org>
Subject: Re: [PATCH v4 2/9] arm64: Add support for MEMBLOCK_PTEMAP
To: "Vincent Donnefort" <vdonnefort@google.com>, catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210175209.224169-3-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-3-vdonnefort@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:58:43 +0000
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.50 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_TWELVE(0.00)[22];
	REPLYTO_DOM_NEQ_FROM_DOM(0.00)[];
	REPLYTO_DOM_NEQ_TO_DOM(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	REPLYTO_DN_EQ_FROM_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+];
	RCVD_COUNT_TWO(0.00)[2];
	MISSING_XM_UA(0.00)[];
	DNSWL_BLOCKED(0.00)[172.234.252.31:from,100.103.45.18:received];
	ALIAS_RESOLVED(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	TAGGED_RCPT(0.00)[dt];
	FROM_NO_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	HAS_REPLYTO(0.00)[sashiko-reviews@lists.linux.dev]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: CC11C44ED2
X-Spamd-Bar: ------
Message-ID-Hash: 6MCECHBXBY56PNRZ7YBXRUIRYOZJPVSF
X-Message-ID-Hash: 6MCECHBXBY56PNRZ7YBXRUIRYOZJPVSF
X-MailFrom: sashiko-bot@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-mm@kvack.org, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/6MCECHBXBY56PNRZ7YBXRUIRYOZJPVSF/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: sashiko-bot--- via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: mm: map_mem() maps MEMBLOCK_PTEMAP after kernel linear
  aliases
--

commit 4c41f4b786816194b864bbf6ca068246f21f3d80
Author: Vincent Donnefort <vdonnefort@google.com>

arm64: Add support for MEMBLOCK_PTEMAP

This commit switches map_mem() from for_each_mem_range() to
for_each_mem_region() and adds NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS
when mapping memblock regions marked with MEMBLOCK_PTEMAP.

> diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
> index 19459a4a870a2..f90138dcfcc2a 100644
> --- a/arch/arm64/mm/mmu.c
> +++ b/arch/arm64/mm/mmu.c

[ ... ]

> @@ -1237,17 +1241,21 @@ static void __init map_mem(void)
>  		 * regions. The cost is at most one page of unmapped gap at
>  		 * each boundary.
>  		 */
> -		start =3D PAGE_ALIGN(start);
> -		end =3D end & PAGE_MASK;
> +		start =3D PAGE_ALIGN(r->base);
> +		end =3D PAGE_ALIGN_DOWN(r->base + r->size);
>  		if (start >=3D end)
>  			continue;
> +
> +		if (memblock_is_ptemap(r))
> +			rflags |=3D NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS;
> +
>  		/*
>  		 * The linear map must allow allocation tags reading/writing
>  		 * if MTE is present. Otherwise, it has the same attributes as
>  		 * PAGE_KERNEL.
>  		 */
>  		__map_memblock(start, end, pgprot_tagged(PAGE_KERNEL),
> -			       flags);
> +			       rflags);

[Severity: Medium]
Can mapping MEMBLOCK_PTEMAP regions after the kernel linear aliases
trigger a BUG_ON() panic during early boot?

When force_pte_mapping() is false, map_mem() maps [kernel_start,
init_begin) and [init_end, kernel_end) first without NO_BLOCK_MAPPINGS
or NO_CONT_MAPPINGS, installing block or PTE_CONT mappings.

If a MEMBLOCK_PTEMAP region overlaps either range, re-mapping it here
with NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS hits BUG_ON(pud_leaf(pud)),
BUG_ON(pmd_leaf(pmd)), or BUG_ON(!pgattr_change_is_safe(...)) in
init_pte() when clearing PTE_CONT.

For a static reg lendable-dma-pool DT node (added in commit
"dma-mapping: Introduce lendable-dma-pool"),
early_init_dt_reserve_memory() skips memblock_is_region_reserved() when
nomap is false, and rmem_lendable_fixup() does not check for overlap.

Mapping MEMBLOCK_PTEMAP regions before the kernel linear aliases,
alongside arm64_kfence_map_pool(), would preserve map_mem()'s
finer-before-coarse ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175209.2241=
69-1-vdonnefort@google.com?part=3D2
